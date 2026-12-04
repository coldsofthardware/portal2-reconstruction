#include "abi.hpp"
#include "async.hpp"
#include "interfaces.hpp"
#include "storage.hpp"

#include <atomic>
#include <cstring>
#include <cstdio>
#include <cstdlib>
#include <mutex>

#define STEAM_EXPORT __attribute__((visibility("default")))

namespace {

using steam::AppId;
using steam::Call;
using steam::Handle;

std::atomic<bool> catch_callbacks{true};

struct ContextState {
    std::recursive_mutex lock;
    std::uint32_t generation = 1;
    bool initialized = false;
};

ContextState &context_state() {
    static ContextState state;
    return state;
}

bool configured_app_id() {
    const auto *environment = std::getenv("SteamAppId");
    return environment && std::strlen(environment) < 31 && std::strtol(environment, nullptr, 10) != 0;
}

bool has_app_id() {
    std::FILE *file = std::fopen("steam_appid.txt", "r");
    if (!file)
        return false;

    char line[256]{};
    const bool read = std::fgets(line, sizeof(line), file) != nullptr;
    std::fclose(file);
    return read && std::strtol(line, nullptr, 10) != 0;
}

}  // namespace

extern "C" {

STEAM_EXPORT bool SteamAPI_Init() {
    if (!steam::enabled())
        return false;
    auto &state = context_state();
    std::lock_guard lock(state.lock);
    if (!state.initialized) {
        state.initialized = true;
        ++state.generation;
    }
    return true;
}
STEAM_EXPORT bool SteamAPI_InitSafe() { return SteamAPI_Init(); }
STEAM_EXPORT void SteamAPI_Shutdown() {
    steam::async::clear();
    steam::storage::reset_updates();
    auto &state = context_state();
    std::lock_guard lock(state.lock);
    state.initialized = false;
    ++state.generation;
}
STEAM_EXPORT bool SteamAPI_IsSteamRunning() { return steam::enabled(); }
STEAM_EXPORT bool SteamAPI_RestartAppIfNecessary(AppId app) {
    return app && !configured_app_id() && !has_app_id();
}

STEAM_EXPORT void SteamAPI_RunCallbacks() {
    if (steam::enabled() && steam::logged_on()) {
        static bool announced = false;
        if (!announced) {
            announced = true;
            // k_iSteamUserCallbacks + 1: steam servers connected, payload EResult (1 = ok)
            if (auto event = steam::async::Event::broadcast(101))
                event->publish(std::int32_t{1});
        }
    }
    if (!catch_callbacks.load(std::memory_order_relaxed)) {
        steam::async::pump();
        return;
    }
    try {
        steam::async::pump();
    } catch (...) {
        // The callback setting controls whether exceptions cross the pump entry point.
    }
}

STEAM_EXPORT Handle SteamAPI_GetHSteamUser() { return steam::enabled() ? steam::local_handle : 0; }
STEAM_EXPORT Handle SteamAPI_GetHSteamPipe() { return steam::enabled() ? steam::local_handle : 0; }
STEAM_EXPORT Handle GetHSteamUser() { return SteamAPI_GetHSteamUser(); }
STEAM_EXPORT Handle GetHSteamPipe() { return SteamAPI_GetHSteamPipe(); }
STEAM_EXPORT void *SteamClient() { return steam::client(); }

STEAM_EXPORT void *SteamInternal_CreateInterface(const char *version) {
    return steam::create_interface(version);
}

STEAM_EXPORT void *SteamInternal_FindOrCreateUserInterface(Handle user, const char *version) {
    return steam::user_interface(user, version);
}

STEAM_EXPORT void *SteamInternal_FindOrCreateGameServerInterface(Handle user, const char *version) {
    return steam::user_interface(user, version);
}

STEAM_EXPORT void **SteamInternal_ContextInit(steam::Context *record) {
    if (!record)
        return nullptr;
    auto &state = context_state();
    std::lock_guard lock(state.lock);
    if (record->generation != state.generation && record->create) {
        record->create(&record->interface);
        record->generation = state.generation;
    }
    return &record->interface;
}

STEAM_EXPORT void SteamAPI_RegisterCallback(void *object, int type) {
    if (std::getenv("STEAM_FAKE_TRACE"))
        std::fprintf(stderr, "[cb] register type=%d\n", type);
    steam::async::register_callback(object, type);
}

STEAM_EXPORT void SteamAPI_UnregisterCallback(void *object) {
    steam::async::unregister_callback(object);
}

STEAM_EXPORT void SteamAPI_RegisterCallResult(void *object, Call handle) {
    if (std::getenv("STEAM_FAKE_TRACE"))
        std::fprintf(stderr, "[cb] callresult handle=%llu\n", (unsigned long long)handle);
    steam::async::register_result(object, handle);
}

STEAM_EXPORT void SteamAPI_UnregisterCallResult(void *object, Call handle) {
    steam::async::unregister_result(object, handle);
}

STEAM_EXPORT void SteamAPI_SetTryCatchCallbacks(bool enabled) {
    catch_callbacks.store(enabled, std::memory_order_relaxed);
}

STEAM_EXPORT void SteamAPI_UseBreakpadCrashHandler(const char *, const char *, const char *,
                                                  bool, void *, void (*)(void *)) {}
STEAM_EXPORT void SteamAPI_SetMiniDumpComment(const char *) {}
STEAM_EXPORT void SteamAPI_WriteMiniDump(std::uint32_t, void *, std::uint32_t) {}

STEAM_EXPORT bool SteamGameServer_Init(std::uint32_t, std::uint16_t, std::uint16_t,
                                       std::uint16_t, int, const char *) {
    if (std::getenv("STEAM_FAKE_TRACE")) std::fprintf(stderr, "[gs] SteamGameServer_Init\n");
    return steam::enabled();
}
STEAM_EXPORT bool SteamGameServer_InitSafe(std::uint32_t, std::uint16_t, std::uint16_t,
                                           std::uint16_t, int, const char *) {
    if (std::getenv("STEAM_FAKE_TRACE")) std::fprintf(stderr, "[gs] SteamGameServer_InitSafe\n");
    return steam::enabled();
}
STEAM_EXPORT void SteamGameServer_Shutdown() {}
STEAM_EXPORT void SteamGameServer_RunCallbacks() {}
STEAM_EXPORT Handle SteamGameServer_GetHSteamUser() { return 0; }
STEAM_EXPORT Handle SteamGameServer_GetHSteamPipe() { return 0; }
STEAM_EXPORT std::uint32_t SteamGameServer_GetIPCCallCount() { return 0; }
STEAM_EXPORT void *g_pSteamClientGameServer = steam::client();

}  // extern "C"
