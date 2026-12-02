// Original offline-compatible Steam API replacement for the Portal 2 reconstruction.
// Implements the boot/listen-server surface used by the hybrid runtime without
// Valve's libsteam_api binary. Online services are intentionally fail-closed.
#define _GNU_SOURCE
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <unistd.h>
#include <pthread.h>

static pthread_mutex_t g_lock = PTHREAD_MUTEX_INITIALIZER;
static FILE *g_trace;
static int g_trace_checked;

static int trace_enabled(void)
{
    if (!g_trace_checked) {
        const char *path = getenv("STEAM_FAKE_TRACE");
        if (path && *path) {
            g_trace = fopen(path, "a");
            if (g_trace)
                setvbuf(g_trace, NULL, _IONBF, 0);
        }
        g_trace_checked = 1;
    }
    return g_trace != NULL;
}

static void trace2(const char *name, const char *args, long result)
{
    if (!trace_enabled())
        return;
    pthread_mutex_lock(&g_lock);
    fprintf(g_trace, "%s(%s)=%ld\n", name, args ? args : "", result);
    pthread_mutex_unlock(&g_lock);
}

static int appid_file_is_numeric(void)
{
    char buf[64];
    FILE *f = fopen("steam_appid.txt", "rb");
    if (!f)
        return 0;
    size_t n = fread(buf, 1, sizeof(buf) - 1, f);
    fclose(f);
    buf[n] = 0;
    char *end = NULL;
    (void)strtoul(buf, &end, 10);
    return end != buf;
}

int SteamAPI_IsSteamRunning(void)
{
    trace2("SteamAPI_IsSteamRunning", "", 0);
    return 0;
}

int SteamAPI_RestartAppIfNecessary(uint32_t appid)
{
    char args[64];
    snprintf(args, sizeof(args), "%u", appid);
    int restart = !appid_file_is_numeric();
    trace2("SteamAPI_RestartAppIfNecessary", args, restart);
    return restart;
}

int SteamAPI_InitSafe(void)
{
    trace2("SteamAPI_InitSafe", "", 0);
    return 0;
}

int SteamAPI_Init(void)
{
    trace2("SteamAPI_Init", "", 0);
    return 0;
}

void SteamAPI_Shutdown(void)
{
    trace2("SteamAPI_Shutdown", "", 0);
}

void SteamAPI_RunCallbacks(void)
{
}

int SteamAPI_GetHSteamUser(void)
{
    return 0;
}

int SteamAPI_GetHSteamPipe(void)
{
    return 0;
}

int GetHSteamUser(void)
{
    return SteamAPI_GetHSteamUser();
}

int GetHSteamPipe(void)
{
    return SteamAPI_GetHSteamPipe();
}

void *SteamClient(void)
{
    trace2("SteamClient", "", 0);
    return NULL;
}

void *SteamInternal_CreateInterface(const char *version)
{
    trace2("SteamInternal_CreateInterface", version ? version : "(null)", 0);
    return NULL;
}

void *SteamInternal_FindOrCreateUserInterface(int user, const char *version)
{
    char args[256];
    snprintf(args, sizeof(args), "%d,%s", user, version ? version : "(null)");
    trace2("SteamInternal_FindOrCreateUserInterface", args, 0);
    return NULL;
}

void *SteamInternal_FindOrCreateGameServerInterface(int user, const char *version)
{
    char args[256];
    snprintf(args, sizeof(args), "%d,%s", user, version ? version : "(null)");
    trace2("SteamInternal_FindOrCreateGameServerInterface", args, 0);
    return NULL;
}

void *SteamInternal_ContextInit(void *context)
{
    uint32_t *u = (uint32_t *)context;
    if (u && u[0]) {
        typedef int (*create_fn_t)(uint32_t *);
        ((create_fn_t)u[0])(&u[1]);
    }
    if (trace_enabled()) {
        char args[128];
        snprintf(args, sizeof(args), "%p iface=%p", context, u ? (void *)u[1] : NULL);
        trace2("SteamInternal_ContextInit", args, u ? (long)&u[1] : 0);
    }
    return u ? (void *)&u[1] : NULL;
}

struct callback_entry {
    void *object;
    int type;
};

struct call_result_entry {
    void *object;
    uint64_t call;
};

#define MAX_CALLBACKS 512
#define MAX_CALL_RESULTS 128
static struct callback_entry g_callbacks[MAX_CALLBACKS];
static size_t g_callback_count;
static struct call_result_entry g_call_results[MAX_CALL_RESULTS];
static size_t g_call_result_count;

static int register_callback_object(void *callback, int type)
{
    int rc = 0;
    if (!callback)
        return -1;
    pthread_mutex_lock(&g_lock);
    for (size_t i = 0; i < g_callback_count; ++i) {
        if (g_callbacks[i].object == callback) {
            g_callbacks[i].type = type;
            pthread_mutex_unlock(&g_lock);
            return 1;
        }
    }
    if (g_callback_count < MAX_CALLBACKS) {
        g_callbacks[g_callback_count].object = callback;
        g_callbacks[g_callback_count].type = type;
        ++g_callback_count;
        rc = (int)g_callback_count;
    } else {
        rc = -2;
    }
    pthread_mutex_unlock(&g_lock);
    return rc;
}

static int unregister_callback_object(void *callback)
{
    int removed = 0;
    if (!callback)
        return 0;
    pthread_mutex_lock(&g_lock);
    for (size_t i = 0; i < g_callback_count;) {
        if (g_callbacks[i].object == callback) {
            g_callbacks[i] = g_callbacks[g_callback_count - 1];
            --g_callback_count;
            ++removed;
        } else {
            ++i;
        }
    }
    pthread_mutex_unlock(&g_lock);
    return removed;
}

static int register_call_result_object(void *callback, uint64_t call)
{
    int rc = 0;
    if (!callback)
        return -1;
    pthread_mutex_lock(&g_lock);
    for (size_t i = 0; i < g_call_result_count; ++i) {
        if (g_call_results[i].object == callback && g_call_results[i].call == call) {
            pthread_mutex_unlock(&g_lock);
            return 1;
        }
    }
    if (g_call_result_count < MAX_CALL_RESULTS) {
        g_call_results[g_call_result_count].object = callback;
        g_call_results[g_call_result_count].call = call;
        ++g_call_result_count;
        rc = (int)g_call_result_count;
    } else {
        rc = -2;
    }
    pthread_mutex_unlock(&g_lock);
    return rc;
}

static int unregister_call_result_object(void *callback, uint64_t call)
{
    int removed = 0;
    if (!callback)
        return 0;
    pthread_mutex_lock(&g_lock);
    for (size_t i = 0; i < g_call_result_count;) {
        if (g_call_results[i].object == callback && (!call || g_call_results[i].call == call)) {
            g_call_results[i] = g_call_results[g_call_result_count - 1];
            --g_call_result_count;
            ++removed;
        } else {
            ++i;
        }
    }
    pthread_mutex_unlock(&g_lock);
    return removed;
}

void SteamAPI_RegisterCallback(void *callback, int type)
{
    char args[96];
    snprintf(args, sizeof(args), "%p,%d", callback, type);
    trace2("SteamAPI_RegisterCallback", args, register_callback_object(callback, type));
}

void SteamAPI_UnregisterCallback(void *callback)
{
    char args[64];
    snprintf(args, sizeof(args), "%p", callback);
    trace2("SteamAPI_UnregisterCallback", args, unregister_callback_object(callback));
}

void SteamAPI_RegisterCallResult(void *callback, uint64_t call)
{
    char args[96];
    snprintf(args, sizeof(args), "%p,%llu", callback, (unsigned long long)call);
    trace2("SteamAPI_RegisterCallResult", args, register_call_result_object(callback, call));
}

void SteamAPI_UnregisterCallResult(void *callback, uint64_t call)
{
    char args[96];
    snprintf(args, sizeof(args), "%p,%llu", callback, (unsigned long long)call);
    trace2("SteamAPI_UnregisterCallResult", args, unregister_call_result_object(callback, call));
}

void SteamAPI_SetTryCatchCallbacks(int enabled)
{
    char args[32];
    snprintf(args, sizeof(args), "%d", enabled);
    trace2("SteamAPI_SetTryCatchCallbacks", args, 0);
}

void SteamAPI_UseBreakpadCrashHandler(const char *version, const char *date, const char *time,
                                      int full_memory_dumps, void *context, void *callback)
{
    (void)version; (void)date; (void)time; (void)full_memory_dumps; (void)context; (void)callback;
    trace2("SteamAPI_UseBreakpadCrashHandler", "", 0);
}

void SteamAPI_SetMiniDumpComment(const char *comment)
{
    trace2("SteamAPI_SetMiniDumpComment", comment ? comment : "(null)", 0);
}

void SteamAPI_WriteMiniDump(uint32_t code, void *exception_info, uint32_t build_id)
{
    (void)code; (void)exception_info; (void)build_id;
    trace2("SteamAPI_WriteMiniDump", "", 0);
}

int SteamGameServer_InitSafe(uint32_t ip, uint16_t steam_port, uint16_t game_port,
                             uint16_t query_port, int server_mode, const char *version)
{
    char args[256];
    snprintf(args, sizeof(args), "%u,%u,%u,%u,%d,%s", ip, steam_port, game_port, query_port,
             server_mode, version ? version : "(null)");
    trace2("SteamGameServer_InitSafe", args, 0);
    return 0;
}

int SteamGameServer_Init(uint32_t ip, uint16_t steam_port, uint16_t game_port,
                         uint16_t query_port, int server_mode, const char *version)
{
    return SteamGameServer_InitSafe(ip, steam_port, game_port, query_port, server_mode, version);
}

void SteamGameServer_Shutdown(void)
{
    trace2("SteamGameServer_Shutdown", "", 0);
}

void SteamGameServer_RunCallbacks(void)
{
}

int SteamGameServer_GetHSteamUser(void)
{
    return 0;
}

int SteamGameServer_GetHSteamPipe(void)
{
    return 0;
}

uint32_t SteamGameServer_GetIPCCallCount(void)
{
    return 0;
}

void *g_pSteamClientGameServer = NULL;
