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
#include <chrono>
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <deque>
#include <fstream>
#include <mutex>
#include <set>
#include <thread>
#include <unordered_map>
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

    struct ListenSocket {
        std::uint32_t handle = 0;
        int virtual_port = 0;
        std::uint32_t ip = 0;
        std::uint16_t port = 0;
        bool relay = false;
    };

    struct LogicalSocket {
        std::uint32_t handle = 0;
        std::uint64_t peer = 0;
        int virtual_port = 0;
        std::uint32_t peer_socket = 0;
        std::uint32_t listen = 0;
        int state = 10;
        bool outgoing = false;
        int timeout_seconds = 0;
        std::chrono::steady_clock::time_point created{};
        std::chrono::steady_clock::time_point last_connect{};
        std::deque<std::vector<std::uint8_t>> inbox;
    };

    std::unordered_map<std::uint32_t, ListenSocket> listens;
    std::unordered_map<std::uint32_t, LogicalSocket> sockets;
    std::uint32_t next_listen = 0x80000001;
    std::uint32_t next_socket = 1;
    std::thread connector;

#pragma pack(push, 8)
    struct SocketStatus {
        std::uint32_t socket;
        std::uint32_t listen;
        std::uint64_t peer;
        int state;
    };
#pragma pack(pop)
    static_assert(sizeof(SocketStatus) == 24);

    static void socket_status(std::uint32_t socket, std::uint32_t listen, std::uint64_t peer, int state) {
        if (auto event = async::Event::broadcast(1201))
            event->publish(SocketStatus{socket, listen, peer, state});
    }

    static std::uint32_t get32(const std::uint8_t *data) {
        return static_cast<std::uint32_t>(data[0]) |
               (static_cast<std::uint32_t>(data[1]) << 8) |
               (static_cast<std::uint32_t>(data[2]) << 16) |
               (static_cast<std::uint32_t>(data[3]) << 24);
    }

    bool send_socket_frame(std::uint64_t peer, std::uint8_t type, std::uint32_t dest,
                           std::uint32_t source, int virtual_port,
                           const void *data = nullptr, std::uint32_t size = 0) {
        if (!ensure())
            return false;
        sockaddr_in endpoint{};
        if (!endpoint_for(peer, endpoint))
            return false;
        const std::size_t payload_size = 16 + size;
        std::vector<std::uint8_t> frame(9 + payload_size);
        std::memcpy(frame.data(), &local_id.value, 8);
        frame[8] = 7;
        frame[9] = 'S'; frame[10] = 'N'; frame[11] = '1'; frame[12] = type;
        auto write32 = [&](std::size_t at, std::uint32_t value) {
            frame[at] = static_cast<std::uint8_t>(value);
            frame[at + 1] = static_cast<std::uint8_t>(value >> 8);
            frame[at + 2] = static_cast<std::uint8_t>(value >> 16);
            frame[at + 3] = static_cast<std::uint8_t>(value >> 24);
        };
        write32(13, dest);
        write32(17, source);
        write32(21, static_cast<std::uint32_t>(virtual_port));
        if (data && size)
            std::memcpy(frame.data() + 25, data, size);
        const auto sent = sendto(fd, reinterpret_cast<const char *>(frame.data()), static_cast<int>(frame.size()), 0,
                                 reinterpret_cast<sockaddr *>(&endpoint), sizeof(endpoint));
        return sent == static_cast<int>(frame.size());
    }

    void process_socket_packet(std::uint64_t sender, const std::uint8_t *data, std::size_t size) {
        if (size < 16 || data[0] != 'S' || data[1] != 'N' || data[2] != '1')
            return;
        const std::uint8_t type = data[3];
        const std::uint32_t dest = get32(data + 4);
        const std::uint32_t source = get32(data + 8);
        const std::uint32_t virtual_port = get32(data + 12);
        bool send_ack = false;
        std::uint32_t ack_dest = 0;
        std::uint32_t ack_source = 0;
        int ack_port = 0;
        {
            std::lock_guard<std::mutex> lock(mutex);
            if (type == 1) {
                auto existing = sockets.end();
                for (auto it = sockets.begin(); it != sockets.end(); ++it) {
                    if (!it->second.outgoing && it->second.peer == sender &&
                        it->second.peer_socket == source && it->second.virtual_port == static_cast<int>(virtual_port)) {
                        existing = it;
                        break;
                    }
                }
                if (existing != sockets.end()) {
                    send_ack = true;
                    ack_dest = source;
                    ack_source = existing->first;
                    ack_port = existing->second.virtual_port;
                } else {
                    auto listen_it = listens.end();
                    for (auto it = listens.begin(); it != listens.end(); ++it) {
                        if (it->second.virtual_port == static_cast<int>(virtual_port)) {
                            listen_it = it;
                            break;
                        }
                    }
                    if (listen_it != listens.end()) {
                        const std::uint32_t handle = next_socket++;
                        LogicalSocket socket{};
                        socket.handle = handle;
                        socket.peer = sender;
                        socket.virtual_port = static_cast<int>(virtual_port);
                        socket.peer_socket = source;
                        socket.listen = listen_it->first;
                        socket.state = 1;
                        socket.outgoing = false;
                        socket.created = std::chrono::steady_clock::now();
                        sockets.emplace(handle, socket);
                        if (tracing())
                            std::fprintf(stderr, "[net] incoming socket %u from %llx listen %u\n",
                                         handle, static_cast<unsigned long long>(sender), listen_it->first);
                        socket_status(handle, listen_it->first, sender, 1);
                        send_ack = true;
                        ack_dest = source;
                        ack_source = handle;
                        ack_port = static_cast<int>(virtual_port);
                    }
                }
            } else if (type == 2) {
                auto it = sockets.find(dest);
                if (it != sockets.end() && it->second.outgoing && it->second.peer == sender) {
                    const bool fresh = it->second.state != 1;
                    it->second.peer_socket = source;
                    it->second.state = 1;
                    if (fresh) {
                        if (tracing())
                            std::fprintf(stderr, "[net] outgoing socket %u connected to %u\n", dest, source);
                        socket_status(dest, 0, sender, 1);
                    }
                }
            } else if (type == 3) {
                auto it = sockets.find(dest);
                if (it != sockets.end() && it->second.peer == sender &&
                    it->second.peer_socket == source && it->second.state == 1) {
                    if (size > 16)
                        it->second.inbox.emplace_back(data + 16, data + size);
                }
            } else if (type == 4) {
                auto it = sockets.find(dest);
                if (it != sockets.end() && it->second.peer == sender && it->second.state == 1) {
                    it->second.state = 24;
                    socket_status(dest, it->second.listen, sender, 24);
                }
            }
        }
        if (send_ack)
            send_socket_frame(sender, 2, ack_dest, ack_source, ack_port);
    }

    void connector_loop() {
        while (running.load()) {
            std::this_thread::sleep_for(std::chrono::milliseconds(100));
            struct Retry { std::uint64_t peer; std::uint32_t handle; int port; };
            std::vector<Retry> retries;
            std::vector<std::pair<std::uint32_t, std::uint64_t>> timed_out;
            {
                std::lock_guard<std::mutex> lock(mutex);
                const auto now = std::chrono::steady_clock::now();
                for (auto &entry : sockets) {
                    auto &socket = entry.second;
                    if (!socket.outgoing || socket.state == 1 || socket.state >= 21)
                        continue;
                    const auto age = std::chrono::duration_cast<std::chrono::seconds>(now - socket.created).count();
                    if (socket.timeout_seconds > 0 && age > socket.timeout_seconds) {
                        socket.state = 23;
                        timed_out.emplace_back(entry.first, socket.peer);
                        continue;
                    }
                    if (now - socket.last_connect >= std::chrono::milliseconds(500)) {
                        socket.last_connect = now;
                        retries.push_back({socket.peer, entry.first, socket.virtual_port});
                    }
                }
            }
            for (const auto &retry : retries)
                send_socket_frame(retry.peer, 1, 0, retry.handle, retry.port);
            for (const auto &timeout : timed_out)
                socket_status(timeout.first, 0, timeout.second, 23);
        }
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
            if (channel == 7) {
                process_socket_packet(sender, buffer + 9, static_cast<std::size_t>(got - 9));
                continue;
            }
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
        connector = std::thread([this] { connector_loop(); });
        connector.detach();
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


std::uint32_t Networking005::CreateListenSocket(int virtual_port, std::uint32_t ip,
                                                std::uint16_t port, bool relay) {
    auto &transport = Transport::get();
    if (!transport.ensure())
        return 0;
    std::lock_guard<std::mutex> lock(transport.mutex);
    const std::uint32_t handle = transport.next_listen++;
    transport.listens[handle] = Transport::ListenSocket{handle, virtual_port, ip, port, relay};
    if (transport.tracing())
        std::fprintf(stderr, "[net] listen socket %u virtual-port %d\n", handle, virtual_port);
    return handle;
}

std::uint32_t Networking005::CreateP2PConnectionSocket(SteamId target, int virtual_port,
                                                       int timeout_seconds, bool) {
    auto &transport = Transport::get();
    if (!transport.ensure())
        return 0;
    std::uint32_t handle = 0;
    {
        std::lock_guard<std::mutex> lock(transport.mutex);
        handle = transport.next_socket++;
        Transport::LogicalSocket socket{};
        socket.handle = handle;
        socket.peer = target.value;
        socket.virtual_port = virtual_port;
        socket.state = 10;
        socket.outgoing = true;
        socket.timeout_seconds = timeout_seconds;
        socket.created = std::chrono::steady_clock::now();
        socket.last_connect = socket.created;
        transport.sockets.emplace(handle, socket);
    }
    transport.send_socket_frame(target.value, 1, 0, handle, virtual_port);
    if (transport.tracing())
        std::fprintf(stderr, "[net] create outgoing socket %u to %llx virtual-port %d\n",
                     handle, static_cast<unsigned long long>(target.value), virtual_port);
    return handle;
}

std::uint32_t Networking005::CreateConnectionSocket(std::uint32_t, std::uint16_t, int) {
    return 0;
}

bool Networking005::DestroySocket(std::uint32_t handle, bool notify_remote) {
    auto &transport = Transport::get();
    std::uint64_t peer = 0;
    std::uint32_t peer_socket = 0;
    int virtual_port = 0;
    bool existed = false;
    {
        std::lock_guard<std::mutex> lock(transport.mutex);
        auto it = transport.sockets.find(handle);
        if (it == transport.sockets.end())
            return false;
        peer = it->second.peer;
        peer_socket = it->second.peer_socket;
        virtual_port = it->second.virtual_port;
        transport.sockets.erase(it);
        existed = true;
    }
    if (notify_remote && peer_socket)
        transport.send_socket_frame(peer, 4, peer_socket, handle, virtual_port);
    return existed;
}

bool Networking005::DestroyListenSocket(std::uint32_t handle, bool notify_remote) {
    auto &transport = Transport::get();
    struct Close { std::uint64_t peer; std::uint32_t dest; std::uint32_t source; int port; };
    std::vector<Close> closes;
    {
        std::lock_guard<std::mutex> lock(transport.mutex);
        auto it = transport.listens.find(handle);
        if (it == transport.listens.end())
            return false;
        transport.listens.erase(it);
        for (auto socket_it = transport.sockets.begin(); socket_it != transport.sockets.end();) {
            if (socket_it->second.listen == handle) {
                closes.push_back({socket_it->second.peer, socket_it->second.peer_socket,
                                  socket_it->first, socket_it->second.virtual_port});
                socket_it = transport.sockets.erase(socket_it);
            } else {
                ++socket_it;
            }
        }
    }
    if (notify_remote) {
        for (const auto &close : closes)
            transport.send_socket_frame(close.peer, 4, close.dest, close.source, close.port);
    }
    return true;
}

bool Networking005::SendDataOnSocket(std::uint32_t handle, void *data, std::uint32_t size, bool) {
    auto &transport = Transport::get();
    if (!data || !size || size > max_packet)
        return false;
    std::uint64_t peer = 0;
    std::uint32_t peer_socket = 0;
    int virtual_port = 0;
    {
        std::lock_guard<std::mutex> lock(transport.mutex);
        auto it = transport.sockets.find(handle);
        if (it == transport.sockets.end() || it->second.state != 1 || !it->second.peer_socket)
            return false;
        peer = it->second.peer;
        peer_socket = it->second.peer_socket;
        virtual_port = it->second.virtual_port;
    }
    return transport.send_socket_frame(peer, 3, peer_socket, handle, virtual_port, data, size);
}

bool Networking005::IsDataAvailableOnSocket(std::uint32_t handle, std::uint32_t *size) {
    auto &transport = Transport::get();
    std::lock_guard<std::mutex> lock(transport.mutex);
    auto it = transport.sockets.find(handle);
    if (it == transport.sockets.end() || it->second.inbox.empty())
        return false;
    if (size)
        *size = static_cast<std::uint32_t>(it->second.inbox.front().size());
    return true;
}

bool Networking005::RetrieveDataFromSocket(std::uint32_t handle, void *dest, std::uint32_t capacity,
                                           std::uint32_t *size) {
    auto &transport = Transport::get();
    std::lock_guard<std::mutex> lock(transport.mutex);
    auto it = transport.sockets.find(handle);
    if (it == transport.sockets.end() || it->second.inbox.empty())
        return false;
    std::vector<std::uint8_t> packet = std::move(it->second.inbox.front());
    it->second.inbox.pop_front();
    const std::uint32_t copy = std::min<std::uint32_t>(capacity, packet.size());
    if (dest && copy)
        std::memcpy(dest, packet.data(), copy);
    if (size)
        *size = static_cast<std::uint32_t>(packet.size());
    return true;
}

bool Networking005::IsDataAvailable(std::uint32_t listen, std::uint32_t *size, std::uint32_t *socket_handle) {
    auto &transport = Transport::get();
    std::lock_guard<std::mutex> lock(transport.mutex);
    for (const auto &entry : transport.sockets) {
        if (entry.second.listen == listen && !entry.second.inbox.empty()) {
            if (size)
                *size = static_cast<std::uint32_t>(entry.second.inbox.front().size());
            if (socket_handle)
                *socket_handle = entry.first;
            return true;
        }
    }
    return false;
}

bool Networking005::RetrieveData(std::uint32_t listen, void *dest, std::uint32_t capacity,
                                 std::uint32_t *size, std::uint32_t *socket_handle) {
    std::uint32_t handle = 0;
    if (!IsDataAvailable(listen, nullptr, &handle))
        return false;
    if (!RetrieveDataFromSocket(handle, dest, capacity, size))
        return false;
    if (socket_handle)
        *socket_handle = handle;
    return true;
}

bool Networking005::GetSocketInfo(std::uint32_t handle, SteamId *remote, int *status,
                                  std::uint32_t *remote_ip, std::uint16_t *remote_port) {
    auto &transport = Transport::get();
    std::lock_guard<std::mutex> lock(transport.mutex);
    auto it = transport.sockets.find(handle);
    if (it == transport.sockets.end())
        return false;
    if (remote)
        remote->value = it->second.peer;
    if (status)
        *status = it->second.state;
    sockaddr_in endpoint{};
    const bool have_endpoint = transport.endpoint_for(it->second.peer, endpoint);
    if (remote_ip)
        *remote_ip = have_endpoint ? ntohl(endpoint.sin_addr.s_addr) : 0;
    if (remote_port)
        *remote_port = have_endpoint ? ntohs(endpoint.sin_port) : 0;
    return true;
}

bool Networking005::GetListenSocketInfo(std::uint32_t handle, std::uint32_t *ip, std::uint16_t *port) {
    auto &transport = Transport::get();
    std::lock_guard<std::mutex> lock(transport.mutex);
    auto it = transport.listens.find(handle);
    if (it == transport.listens.end())
        return false;
    if (ip)
        *ip = it->second.ip;
    if (port)
        *port = it->second.port;
    return true;
}

int Networking005::GetSocketConnectionType(std::uint32_t handle) {
    auto &transport = Transport::get();
    std::lock_guard<std::mutex> lock(transport.mutex);
    auto it = transport.sockets.find(handle);
    if (it == transport.sockets.end() || it->second.state != 1)
        return 0;
    return 1;
}

int Networking005::GetMaxPacketSize(std::uint32_t) {
    return static_cast<int>(max_packet);
}

}  // namespace steam
