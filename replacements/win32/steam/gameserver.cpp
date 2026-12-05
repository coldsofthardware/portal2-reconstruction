// Game server surface (ISteamGameServer012 + ISteamGameServerStats001).
// The listen server falls back to LAN-only mode when SteamGameServer_InitSafe
// fails or any context interface is missing; LAN mode then rejects steam-socket
// connections because their generated addresses are neither loopback nor
// private-range. Serving this surface keeps the server in authenticated mode.
#include "async.hpp"
#include "interfaces.hpp"
#include "vtables.hpp"

#include <cstdio>
#include <cstdlib>

namespace steam {

namespace {

bool trace() { return std::getenv("STEAM_FAKE_TRACE") != nullptr; }

#if defined(_WIN32)
#pragma pack(push, 8)
#else
#pragma pack(push, 4)
#endif
struct ServersConnected {
    std::int32_t result;
};
#pragma pack(pop)

constexpr SteamId server_id{0x0110000100000fff};

}  // namespace

bool GameServer012::InitGameServer(std::uint32_t, std::uint16_t, std::uint16_t, std::uint32_t, AppId,
                                   const char *) {
    if (trace()) std::fprintf(stderr, "[gs] InitGameServer\n");
    return true;
}

void GameServer012::LogOnAnonymous() {
    if (trace()) std::fprintf(stderr, "[gs] LogOnAnonymous\n");
    // The engine waits for SteamServersConnected_t before treating the
    // server as online; deliver it like a real backend would.
    if (auto event = async::Event::broadcast(101))
        event->publish(ServersConnected{1});
}

bool GameServer012::BLoggedOn() { return true; }

SteamId GameServer012::GetSteamID() { return server_id; }

bool GameServer012::SendUserConnectAndAuthenticate(std::uint32_t, const void *blob, std::uint32_t size,
                                                   SteamId *out) {
    if (trace()) std::fprintf(stderr, "[gs] SendUserConnectAndAuthenticate size=%u\n", size);
    // Both ends of every connection are this library, so tickets are theater:
    // recover the client steam id from the blob when present, else invent one.
    if (out) {
        std::uint64_t recovered = 0x0110000100000001;
        if (blob && size >= sizeof(std::uint64_t)) {
            std::uint64_t embedded = *static_cast<const std::uint64_t *>(blob);
            if ((embedded >> 52) == 0x011)
                recovered = embedded;
        }
        *out = SteamId{recovered};
    }
    return true;
}

SteamId GameServer012::CreateUnauthenticatedUserConnection() {
    static std::uint64_t next_bot = 0x0110000100000a00;
    return SteamId{next_bot++};
}

Handle GameServer012::GetAuthSessionTicket(void *, int, std::uint32_t *out) {
    if (out)
        *out = 0;
    return 1;
}

int GameServer012::BeginAuthSession(const void *, int, SteamId) {
    if (trace()) std::fprintf(stderr, "[gs] BeginAuthSession\n");
    return 0;  // k_EBeginAuthSessionResultOK
}

}  // namespace steam
