#include "platform/process.hpp"

#include "interfaces.hpp"
#include "vtables.hpp"

#include <array>
#include <cstdio>
#include <cstdlib>
#include <string_view>

namespace steam {
namespace {

bool flag(const char *name) {
    return platform::environment(name) == "1";
}

void trace_line(const char *text) {
    if (!flag("STEAM_FAKE_TRACE"))
        return;
    if (FILE *file = std::fopen("steam_fake_trace.log", "a")) {
        std::fprintf(file, "%s\n", text);
        std::fclose(file);
    }
}

void trace_named(const char *name, const char *version, void *result) {
    if (!flag("STEAM_FAKE_TRACE"))
        return;
    if (FILE *file = std::fopen("steam_fake_trace.log", "a")) {
        std::fprintf(file, "%s version=%s result=%p\n", name, version ? version : "(null)", result);
        std::fclose(file);
    }
}

void trace_interface(const char *version) {
    if (!flag("STEAM_FAKE_TRACE"))
        return;
    if (FILE *file = std::fopen("steam_fake_trace.log", "a")) {
        std::fprintf(file, "iface %s\n", version ? version : "(null)");
        std::fclose(file);
    }
}

bool valid_handle(Handle handle) {
    // The embedded retail contexts ask for the local interface with handle zero.
    return handle == 0 || handle == local_handle;
}

struct Version {
    std::string_view name;
    void *(*get)(Handle);
};

template <typename Interface>
void *instance(Handle user) {
    static std::array<Interface, 2> objects;
    return &objects[user];
}

constexpr Version users[] = {
    {"SteamUser018", instance<User018>}, {"SteamUser021", instance<User021>},
};
constexpr Version friends[] = {
    {"SteamFriends015", instance<Friends015>}, {"SteamFriends017", instance<Friends017>},
};
constexpr Version utils[] = {
    {"SteamUtils007", instance<Utils007>}, {"SteamUtils010", instance<Utils010>},
};
constexpr Version apps[] = {
    {"STEAMAPPS_INTERFACE_VERSION007", instance<Apps007>},
    {"STEAMAPPS_INTERFACE_VERSION008", instance<Apps008>},
};
constexpr Version matchmaking[] = {{"SteamMatchMaking009", instance<Matchmaking009>}};
constexpr Version stats[] = {{"STEAMUSERSTATS_INTERFACE_VERSION011", instance<UserStats011>}};
constexpr Version networking[] = {{"SteamNetworking005", instance<Networking005>}};
constexpr Version remote[] = {{"STEAMREMOTESTORAGE_INTERFACE_VERSION012", instance<RemoteStorage012>}};
constexpr Version ugc[] = {{"STEAMUGC_INTERFACE_VERSION005", instance<UGC005>}};
constexpr Version controllers[] = {{"SteamController003", instance<Controller003>}};
constexpr Version coordinator[] = {{"SteamGameCoordinator001", instance<Coordinator001>}};
constexpr Version http[] = {{"STEAMHTTP002", instance<HTTP002>}};
constexpr Version inventory[] = {{"STEAMINVENTORY_INTERFACE_V001", instance<Inventory001>}};

void *gamesearch_instance(Handle) { return stub_interface(); }
constexpr Version gamesearch[] = {{"SteamMatchGameSearch001", gamesearch_instance}};
constexpr Version gamestats[] = {{"SteamGameStats001", instance<GameStats001>}};
constexpr Version matchmakingservers[] = {{"SteamMatchMakingServers002", instance<MatchmakingServers002>}};

template <std::size_t N>
void *exact(const Version (&versions)[N], Handle user, const char *version) {
    if (!enabled() || !version || !valid_handle(user))
        return nullptr;
    for (const auto &entry : versions) {
        if (entry.name == version)
            return entry.get(user);
    }
    return nullptr;
}

template <std::size_t... Lengths>
void *known(Handle user, const char *version, const Version (&...groups)[Lengths]) {
    void *object = nullptr;
    ((object = exact(groups, user, version)) || ...);
    return object;
}

constexpr Version clients[] = {{"SteamClient017", instance<Client017>},
                               {"SteamClient020", instance<Client020>}};

void zero(std::uint32_t *out) {
    if (out)
        *out = 0;
}

}  // namespace

bool enabled() { return flag("STEAM_FAKE_INTERFACES"); }

bool logged_on() { return enabled() && flag("STEAM_FAKE_LOGGED_ON"); }

void *client() { return create_interface("SteamClient017"); }

void *create_interface(const char *version) {
    return exact(clients, local_handle, version);
}

void *user_interface(Handle user, const char *version) {
    trace_interface(version);
    return known(user, version, users, friends, utils, apps, matchmaking, stats, networking, coordinator, remote, ugc, gamesearch, gamestats, matchmakingservers, http, inventory);
}

#define CLIENT_METHODS(Type) \
    Handle Type::CreateSteamPipe() { return enabled() ? local_handle : 0; } \
    Handle Type::ConnectToGlobalUser(Handle pipe) { return enabled() && valid_handle(pipe) ? local_handle : 0; } \
    void *Type::GetISteamUser(Handle user, Handle pipe, const char *version) { \
        trace_line("client user"); \
        return valid_handle(pipe) ? exact(users, user, version) : nullptr; \
    } \
    void *Type::GetISteamFriends(Handle user, Handle pipe, const char *version) { \
        trace_line("client friends"); \
        return valid_handle(pipe) ? exact(friends, user, version) : nullptr; \
    } \
    void *Type::GetISteamUtils(Handle pipe, const char *version) { \
        trace_line("client utils"); \
        return valid_handle(pipe) ? exact(utils, local_handle, version) : nullptr; \
    } \
    void *Type::GetISteamMatchmaking(Handle user, Handle pipe, const char *version) { \
        trace_line("client matchmaking"); \
        return valid_handle(pipe) ? exact(matchmaking, user, version) : nullptr; \
    } \
    void *Type::GetISteamGenericInterface(Handle user, Handle pipe, const char *version) { \
        trace_line("client generic"); \
        return valid_handle(pipe) ? user_interface(user, version) : nullptr; \
    } \
    void *Type::GetISteamUserStats(Handle user, Handle pipe, const char *version) { \
        trace_line("client userstats"); \
        return valid_handle(pipe) ? exact(stats, user, version) : nullptr; \
    } \
    void *Type::GetISteamApps(Handle user, Handle pipe, const char *version) { \
        trace_line("client apps"); \
        return valid_handle(pipe) ? exact(apps, user, version) : nullptr; \
    } \
    void *Type::GetISteamNetworking(Handle user, Handle pipe, const char *version) { \
        trace_line("client networking"); \
        return valid_handle(pipe) ? exact(networking, user, version) : nullptr; \
    } \
    void *Type::GetISteamRemoteStorage(Handle user, Handle pipe, const char *version) { \
        trace_line("client remote"); \
        return valid_handle(pipe) ? exact(remote, user, version) : nullptr; \
    }

CLIENT_METHODS(Client017)
CLIENT_METHODS(Client020)
#undef CLIENT_METHODS

constexpr Version gameservers[] = {{"SteamGameServer012", instance<GameServer012>}};
constexpr Version gameserverstats[] = {{"SteamGameServerStats001", instance<GameServerStats001>}};

#define CLIENT_GS_METHODS(Type) \
    void *Type::GetISteamGameServer(Handle user, Handle pipe, const char *version) { \
        void *result = valid_handle(pipe) ? exact(gameservers, user, version) : nullptr; \
        trace_named("client gameserver", version, result); \
        return result; \
    } \
    void *Type::GetISteamGameServerStats(Handle user, Handle pipe, const char *version) { \
        void *result = valid_handle(pipe) ? exact(gameserverstats, user, version) : nullptr; \
        trace_named("client gameserverstats", version, result); \
        return result; \
    }

CLIENT_GS_METHODS(Client017)
CLIENT_GS_METHODS(Client020)
#undef CLIENT_GS_METHODS


#define CLIENT_MATCHMAKING_SERVERS_METHODS(Type)     void *Type::GetISteamMatchmakingServers(Handle user, Handle pipe, const char *version) {         void *result = valid_handle(pipe) ? exact(matchmakingservers, user, version) : nullptr;         trace_named("client matchmaking-servers", version, result);         return result;     }

CLIENT_MATCHMAKING_SERVERS_METHODS(Client017)
CLIENT_MATCHMAKING_SERVERS_METHODS(Client020)
#undef CLIENT_MATCHMAKING_SERVERS_METHODS

#define CLIENT_TRACE_STUB_METHODS(Type)     void *Type::GetISteamHTTP(Handle user, Handle pipe, const char *version) {         void *result = valid_handle(pipe) ? exact(http, user, version) : nullptr;         trace_named("client http", version, result);         return result;     }     void *Type::GetISteamInventory(Handle user, Handle pipe, const char *version) {         void *result = valid_handle(pipe) ? exact(inventory, user, version) : nullptr;         trace_named("client inventory", version, result);         return result;     }

CLIENT_TRACE_STUB_METHODS(Client017)
CLIENT_TRACE_STUB_METHODS(Client020)
#undef CLIENT_TRACE_STUB_METHODS

void *Client017::GetISteamUGC(Handle user, Handle pipe, const char *version) {
    void *result = valid_handle(pipe) ? exact(ugc, user, version) : nullptr;
    trace_named("client ugc17", version, result);
    return result;
}
void *Client020::GetISteamUGC(Handle user, Handle pipe, const char *version) {
    void *result = valid_handle(pipe) ? exact(ugc, user, version) : nullptr;
    trace_named("client ugc20", version, result);
    return result;
}

#define CLIENT_CONTROLLER_METHODS(Type)     void *Type::GetISteamController(Handle user, Handle pipe, const char *version) {         void *result = valid_handle(pipe) ? exact(controllers, user, version) : nullptr;         trace_named("client controller", version, result);         return result;     }

CLIENT_CONTROLLER_METHODS(Client017)
CLIENT_CONTROLLER_METHODS(Client020)
#undef CLIENT_CONTROLLER_METHODS

#define USER_METHODS(Type) \
    Handle Type::GetHSteamUser() { return enabled() ? local_handle : 0; } \
    bool Type::BLoggedOn() { return logged_on(); } \
    SteamId Type::GetSteamID() { return enabled() ? local_id : SteamId{}; } \
    int Type::GetAvailableVoice(std::uint32_t *compressed, std::uint32_t *uncompressed, std::uint32_t) { \
        zero(compressed); zero(uncompressed); return 2; \
    } \
    int Type::GetVoice(bool, void *, std::uint32_t, std::uint32_t *compressed, bool, \
                       void *, std::uint32_t, std::uint32_t *uncompressed, std::uint32_t) { \
        zero(compressed); zero(uncompressed); return 2; \
    } \
    int Type::DecompressVoice(const void *, std::uint32_t, void *, std::uint32_t, \
                              std::uint32_t *written, std::uint32_t) { \
        zero(written); return 3; \
    } \
    std::uint32_t Type::GetAuthSessionTicket(void *, int, std::uint32_t *size) { \
        zero(size); return 0; \
    } \
    bool Type::GetEncryptedAppTicket(void *, int, std::uint32_t *size) { \
        zero(size); return false; \
    }

USER_METHODS(User018)
USER_METHODS(User021)
#undef USER_METHODS

int Utils007::GetConnectedUniverse() { return enabled() ? 1 : 0; }
int Utils010::GetConnectedUniverse() { return enabled() ? 1 : 0; }
std::uint32_t Utils007::GetAppID() { return enabled() ? app_id : 0; }
std::uint32_t Utils010::GetAppID() { return enabled() ? app_id : 0; }


}  // namespace steam
