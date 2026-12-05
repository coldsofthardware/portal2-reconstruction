#include "platform/abi.hpp"
#include "platform/process.hpp"

#include "abi.hpp"
#include "async.hpp"
#include "interfaces.hpp"
#include "storage.hpp"

#include <atomic>
#include <cstring>
#include <cstdio>
#include <cstdlib>
#include <mutex>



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
    const auto environment = platform::environment("SteamAppId");
    return environment && environment->size() < 31 && std::strtol(environment->c_str(), nullptr, 10) != 0;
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

P2_EXPORT bool SteamAPI_Init() {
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
P2_EXPORT bool SteamAPI_InitSafe() { return SteamAPI_Init(); }
P2_EXPORT void SteamAPI_Shutdown() {
    steam::async::clear();
    steam::storage::reset_updates();
    auto &state = context_state();
    std::lock_guard lock(state.lock);
    state.initialized = false;
    ++state.generation;
}
P2_EXPORT bool SteamAPI_IsSteamRunning() { return steam::enabled(); }
P2_EXPORT bool SteamAPI_RestartAppIfNecessary(AppId app) {
    return app && !configured_app_id() && !has_app_id();
}

P2_EXPORT void SteamAPI_RunCallbacks() {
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

P2_EXPORT Handle SteamAPI_GetHSteamUser() { return steam::enabled() ? steam::local_handle : 0; }
P2_EXPORT Handle SteamAPI_GetHSteamPipe() { return steam::enabled() ? steam::local_handle : 0; }
P2_EXPORT Handle GetHSteamUser() { return SteamAPI_GetHSteamUser(); }
P2_EXPORT Handle GetHSteamPipe() { return SteamAPI_GetHSteamPipe(); }
P2_EXPORT void *SteamClient() { return steam::client(); }

P2_EXPORT void *SteamInternal_CreateInterface(const char *version) {
    return steam::create_interface(version);
}

P2_EXPORT void *SteamInternal_FindOrCreateUserInterface(Handle user, const char *version) {
    return steam::user_interface(user, version);
}

P2_EXPORT void *SteamInternal_FindOrCreateGameServerInterface(Handle user, const char *version) {
    return steam::user_interface(user, version);
}

P2_EXPORT void **SteamInternal_ContextInit(steam::Context *record) {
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

P2_EXPORT void SteamAPI_RegisterCallback(void *object, int type) {
    steam::async::register_callback(object, type);
}

P2_EXPORT void SteamAPI_UnregisterCallback(void *object) {
    steam::async::unregister_callback(object);
}

P2_EXPORT void SteamAPI_RegisterCallResult(void *object, Call handle) {
    steam::async::register_result(object, handle);
}

P2_EXPORT void SteamAPI_UnregisterCallResult(void *object, Call handle) {
    steam::async::unregister_result(object, handle);
}

P2_EXPORT void SteamAPI_SetTryCatchCallbacks(bool enabled) {
    catch_callbacks.store(enabled, std::memory_order_relaxed);
}

// Retail returns the Steam client install path. With no client present the
// retail behavior is an empty string; consumers treat it as "unknown".
P2_EXPORT const char *SteamAPI_GetSteamInstallPath() {
    return "";
}

P2_EXPORT void SteamAPI_UseBreakpadCrashHandler(const char *, const char *, const char *,
                                                  bool, void *, void (*)(void *)) {}
P2_EXPORT void SteamAPI_SetMiniDumpComment(const char *) {}
P2_EXPORT void SteamAPI_WriteMiniDump(std::uint32_t, void *, std::uint32_t) {}

P2_EXPORT bool SteamGameServer_Init(std::uint32_t, std::uint16_t, std::uint16_t,
                                       std::uint16_t, int, const char *) { return steam::enabled(); }
P2_EXPORT bool SteamGameServer_InitSafe(std::uint32_t, std::uint16_t, std::uint16_t,
                                           std::uint16_t, int, const char *) { return steam::enabled(); }
P2_EXPORT void SteamGameServer_Shutdown() {}
P2_EXPORT void SteamGameServer_RunCallbacks() {}
P2_EXPORT Handle SteamGameServer_GetHSteamUser() { return 0; }
P2_EXPORT Handle SteamGameServer_GetHSteamPipe() { return 0; }
P2_EXPORT std::uint32_t SteamGameServer_GetIPCCallCount() { return 0; }
P2_EXPORT void *g_pSteamClientGameServer = steam::client();

}  // extern "C"
