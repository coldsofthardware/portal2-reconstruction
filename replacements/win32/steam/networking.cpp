// SteamNetworking005 — real UDP transport for offline/LAN co-op.
//
// Each instance binds a UDP socket derived from its per-instance identity
// (STEAM_FAKE_INSTANCE). Same-host peer discovery is file-backed through the
// shared filesystem: every instance publishes its endpoint to
// steam_fake_network/peers/<steamid>. Cross-host peers can be injected with
// STEAM_FAKE_PEERS="id=ip:port,id=ip:port".
//
// Wire format: [sender steamid u64 LE][channel u8][payload]. UDP source alone
// cannot identify the steam peer when instances share a host.
//
// EP2PSend semantics are flattened to plain datagrams — loopback loss is
// effectively nil, and the game layer re-transmits what matters.

#include "vtables.hpp"
#include "async.hpp"
#include "storage.hpp"

#include <winsock2.h>
#include <ws2tcpip.h>

#include <atomic>
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <deque>
#include <fstream>
#include <mutex>
#include <set>
#include <thread>
#include <vector>

namespace steam {

namespace {

constexpr std::uint16_t base_port = 43800;
constexpr std::size_t max_channels = 8;
constexpr std::size_t max_packet = 1200;

struct P2PSessionState {
    std::uint8_t active;
    std::uint8_t connecting;
    std::uint8_t error;
    std::uint8_t relay;
    std::int32_t bytes_queued;
    std::int32_t packets_queued;
    std::uint32_t remote_ip;
    std::uint16_t remote_port;
};

#pragma pack(push, 1)
struct SessionRequest {
    std::uint64_t peer;
};
#pragma pack(pop)

struct Packet {
    std::uint64_t from;
    std::vector<std::uint8_t> data;
};

struct Transport {
    SOCKET fd = INVALID_SOCKET;
    std::uint16_t port = 0;
    std::thread receiver;
    std::atomic<bool> running{false};
    std::mutex mutex;
    std::deque<Packet> queues[max_channels];
    std::set<std::uint64_t> known;
    std::set<std::uint64_t> accepted;
    bool relay_allowed = false;

    static Transport &get() {
        static Transport transport;
        return transport;
    }

    bool tracing() { return std::getenv("STEAM_FAKE_TRACE") != nullptr; }

    storage::fs::path peers_dir() { return storage::fs::path{"steam_fake_network"} / "peers"; }

    void publish_endpoint() {
        std::error_code error;
        storage::fs::create_directories(peers_dir(), error);
        std::ofstream file(peers_dir() / std::to_string(local_id.value), std::ios::trunc);
        file << "127.0.0.1 " << port << "\n";
    }

    bool endpoint_for(std::uint64_t peer, sockaddr_in &out) {
        // Env override first: STEAM_FAKE_PEERS="id=ip:port,id=ip:port"
        if (const char *env = std::getenv("STEAM_FAKE_PEERS")) {
            const std::string list{env};
            const std::string needle = std::to_string(peer) + "=";
            if (const auto at = list.find(needle); at != std::string::npos) {
                const auto rest = list.substr(at + needle.size());
                const auto colon = rest.find(':');
                if (colon != std::string::npos) {
                    out.sin_family = AF_INET;
                    out.sin_addr.s_addr = inet_addr(rest.substr(0, colon).c_str());
                    out.sin_port = htons(static_cast<std::uint16_t>(std::atoi(rest.substr(colon + 1).c_str())));
                    return true;
                }
            }
        }
        std::ifstream file(peers_dir() / std::to_string(peer));
        char ip[64] = {};
        unsigned port = 0;
        if (file >> ip >> port) {
            out.sin_family = AF_INET;
            out.sin_addr.s_addr = inet_addr(ip);
            out.sin_port = htons(static_cast<std::uint16_t>(port));
            return true;
        }
        return false;
    }

    void receive_loop() {
        while (running.load()) {
            DWORD timeout = 100;
            setsockopt(fd, SOL_SOCKET, SO_RCVTIMEO, reinterpret_cast<const char *>(&timeout), sizeof(timeout));
            std::uint8_t buffer[2048];
            sockaddr_in source{};
            int length = sizeof(source);
            const auto got = recvfrom(fd, reinterpret_cast<char *>(buffer), sizeof(buffer), 0,
                                      reinterpret_cast<sockaddr *>(&source), &length);
            if (got < 9)
                continue;
            std::uint64_t sender;
            std::memcpy(&sender, buffer, 8);
            const std::uint8_t channel = buffer[8];
            if (channel >= max_channels)
                continue;
            Packet packet{sender, std::vector<std::uint8_t>(buffer + 9, buffer + got)};
            bool fresh = false;
            {
                std::lock_guard<std::mutex> lock(mutex);
                fresh = known.insert(sender).second;
                queues[channel].push_back(std::move(packet));
            }
            if (fresh) {
                // k_iSteamNetworkingCallbacks + 2 = 1202
                if (auto event = async::Event::broadcast(1202)) {
                    SessionRequest request{sender};
                    event->publish(request);
                }
                if (tracing())
                    std::fprintf(stderr, "[net] session request from %llx\n",
                                 static_cast<unsigned long long>(sender));
            }
        }
    }

    bool ensure() {
        if (fd != INVALID_SOCKET)
            return true;
        static const bool wsa_ready = [] { WSADATA data{}; return WSAStartup(MAKEWORD(2, 2), &data) == 0; }();
        if (!wsa_ready)
            return false;
        fd = socket(AF_INET, SOCK_DGRAM, 0);
        if (fd == INVALID_SOCKET)
            return false;
        const std::uint16_t offset = static_cast<std::uint16_t>(local_id.value - base_id);
        for (std::uint16_t attempt = 0; attempt < 32; ++attempt) {
            sockaddr_in address{};
            address.sin_family = AF_INET;
            address.sin_addr.s_addr = htonl(INADDR_ANY);
            address.sin_port = htons(base_port + offset + attempt);
            if (bind(fd, reinterpret_cast<sockaddr *>(&address), sizeof(address)) == 0) {
                port = base_port + offset + attempt;
                break;
            }
        }
        if (!port) {
            closesocket(fd);
            fd = INVALID_SOCKET;
            return false;
        }
        publish_endpoint();
        running.store(true);
        receiver = std::thread([this] { receive_loop(); });
        receiver.detach();
        if (tracing())
            std::fprintf(stderr, "[net] listening on 0.0.0.0:%u id=%llx\n", port,
                         static_cast<unsigned long long>(local_id.value));
        return true;
    }
};

}  // namespace

bool Networking005::SendP2PPacket(SteamId target, const void *data, std::uint32_t size,
                                  int, int channel) {
    auto &transport = Transport::get();
    if (!transport.ensure() || !data || !size)
        return false;
    if (channel < 0)
        channel = 0;
    if (transport.tracing())
        std::fprintf(stderr, "[net] send %u bytes to %llx ch%d\n", size,
                     static_cast<unsigned long long>(target.value), channel);
    sockaddr_in endpoint{};
    if (!transport.endpoint_for(target.value, endpoint))
        return false;
    std::vector<std::uint8_t> frame(9 + size);
    std::memcpy(frame.data(), &local_id.value, 8);
    frame[8] = static_cast<std::uint8_t>(channel);
    std::memcpy(frame.data() + 9, data, size);
    const auto sent = sendto(transport.fd, reinterpret_cast<const char *>(frame.data()), static_cast<int>(frame.size()), 0,
                             reinterpret_cast<sockaddr *>(&endpoint), sizeof(endpoint));
    return sent == static_cast<int>(frame.size());
}

bool Networking005::IsP2PPacketAvailable(std::uint32_t *size, int channel) {
    auto &transport = Transport::get();
    if (!transport.ensure())
        return false;
    if (channel < 0)
        channel = 0;
    if (channel >= static_cast<int>(max_channels))
        return false;
    std::lock_guard<std::mutex> lock(transport.mutex);
    auto &queue = transport.queues[channel];
    if (queue.empty())
        return false;
    if (size)
        *size = static_cast<std::uint32_t>(queue.front().data.size());
    return true;
}

bool Networking005::ReadP2PPacket(void *buffer, std::uint32_t capacity, std::uint32_t *size,
                                  SteamId *sender, int channel) {
    auto &transport = Transport::get();
    if (!transport.ensure())
        return false;
    if (channel < 0)
        channel = 0;
    if (channel >= static_cast<int>(max_channels))
        return false;
    std::lock_guard<std::mutex> lock(transport.mutex);
    auto &queue = transport.queues[channel];
    if (queue.empty())
        return false;
    Packet packet = std::move(queue.front());
    queue.pop_front();
    const std::uint32_t copy = std::min<std::uint32_t>(capacity, packet.data.size());
    if (buffer && copy)
        std::memcpy(buffer, packet.data.data(), copy);
    if (size)
        *size = static_cast<std::uint32_t>(packet.data.size());
    if (sender)
        sender->value = packet.from;
    return true;
}

bool Networking005::AcceptP2PSessionWithUser(SteamId peer) {
    auto &transport = Transport::get();
    if (!transport.ensure())
        return false;
    std::lock_guard<std::mutex> lock(transport.mutex);
    transport.accepted.insert(peer.value);
    if (transport.tracing())
        std::fprintf(stderr, "[net] accepted session %llx\n",
                     static_cast<unsigned long long>(peer.value));
    return true;
}

bool Networking005::CloseP2PSessionWithUser(SteamId peer) {
    auto &transport = Transport::get();
    std::lock_guard<std::mutex> lock(transport.mutex);
    transport.accepted.erase(peer.value);
    transport.known.erase(peer.value);
    for (auto &queue : transport.queues) {
        for (auto it = queue.begin(); it != queue.end();) {
            if (it->from == peer.value)
                it = queue.erase(it);
            else
                ++it;
        }
    }
    return true;
}

bool Networking005::CloseP2PChannelWithUser(SteamId peer, int channel) {
    auto &transport = Transport::get();
    if (channel < 0 || channel >= static_cast<int>(max_channels))
        return false;
    std::lock_guard<std::mutex> lock(transport.mutex);
    auto &queue = transport.queues[channel];
    for (auto it = queue.begin(); it != queue.end();) {
        if (it->from == peer.value)
            it = queue.erase(it);
        else
            ++it;
    }
    return true;
}

bool Networking005::GetP2PSessionState(SteamId peer, P2PSessionState_t *state) {
    auto &transport = Transport::get();
    if (!state)
        return false;
    auto *out = reinterpret_cast<P2PSessionState *>(state);
    std::lock_guard<std::mutex> lock(transport.mutex);
    const bool known = transport.known.count(peer.value) != 0;
    out->active = known ? 1 : 0;
    out->connecting = 0;
    out->error = 0;
    out->relay = 0;
    out->bytes_queued = 0;
    out->packets_queued = 0;
    out->remote_ip = 0;
    out->remote_port = 0;
    sockaddr_in endpoint{};
    if (transport.endpoint_for(peer.value, endpoint)) {
        out->remote_ip = ntohl(endpoint.sin_addr.s_addr);
        out->remote_port = ntohs(endpoint.sin_port);
    }
    return true;
}

bool Networking005::AllowP2PPacketRelay(bool allow) {
    Transport::get().relay_allowed = allow;
    return true;
}

}  // namespace steam
