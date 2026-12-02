// Original offline-compatible Steam API replacement for the Portal 2 reconstruction.
// Implements the boot/listen-server surface used by the hybrid runtime without
// Valve's libsteam_api binary. Online services are intentionally fail-closed.
#define _GNU_SOURCE
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <unistd.h>
#include <time.h>
#include <sys/stat.h>
#include <dirent.h>
#include <errno.h>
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

static int interfaces_enabled(void)
{
    const char *v = getenv("STEAM_FAKE_INTERFACES");
    return v && *v && strcmp(v, "0") != 0;
}

static int loggedon_enabled(void)
{
    const char *v = getenv("STEAM_FAKE_LOGGEDON");
    return v && *v && strcmp(v, "0") != 0;
}

static int generic_zero(void)
{
    return 0;
}

static uint64_t generic_zero64(void)
{
    return 0;
}

__asm__(
".text\n"
".globl steam_id_return_stub\n"
".type steam_id_return_stub,@function\n"
"steam_id_return_stub:\n"
"movl 4(%esp),%eax\n"
"movl $0x00000001,(%eax)\n"
"movl $0x01100001,4(%eax)\n"
"ret $4\n"
);
extern void steam_id_return_stub(void);

struct iface_object {
    void **vtable;
};

#define CLIENT_VT_SLOTS 64
#define USER_VT_SLOTS 40
#define UTILS_VT_SLOTS 40
#define APPS_VT_SLOTS 40
#define FRIENDS_VT_SLOTS 88
#define GC_VT_SLOTS 8
#define REMOTE_VT_SLOTS 72
#define STATS_VT_SLOTS 56
#define NET_VT_SLOTS 32
#define MM_VT_SLOTS 48
static void *client_vt[CLIENT_VT_SLOTS];
static void *user_vt[USER_VT_SLOTS];
static void *utils_vt[UTILS_VT_SLOTS];
static void *apps_vt[APPS_VT_SLOTS];
static void *friends_vt[FRIENDS_VT_SLOTS];
static void *gc_vt[GC_VT_SLOTS];
static void *remote_vt[REMOTE_VT_SLOTS];
static void *stats_vt[STATS_VT_SLOTS];
static void *net_vt[NET_VT_SLOTS];
static void *mm_vt[MM_VT_SLOTS];
static struct iface_object client_obj = { client_vt };
static struct iface_object user_obj = { user_vt };
static struct iface_object utils_obj = { utils_vt };
static struct iface_object apps_obj = { apps_vt };
static struct iface_object friends_obj = { friends_vt };
static struct iface_object gc_obj = { gc_vt };
static struct iface_object remote_obj = { remote_vt };
static struct iface_object stats_obj = { stats_vt };
static struct iface_object net_obj = { net_vt };
static struct iface_object mm_obj = { mm_vt };

static void trace_iface(const char *name)
{
    if (trace_enabled()) {
        pthread_mutex_lock(&g_lock);
        fprintf(g_trace, "iface:%s\n", name);
        pthread_mutex_unlock(&g_lock);
    }
}

static void trace_iface_arg(const char *name, const char *arg)
{
    if (trace_enabled()) {
        pthread_mutex_lock(&g_lock);
        fprintf(g_trace, "iface:%s(%s)\n", name, arg ? arg : "");
        pthread_mutex_unlock(&g_lock);
    }
}

static int client_CreateSteamPipe(void *self) { (void)self; trace_iface("ISteamClient::CreateSteamPipe"); return 1; }
static int client_BReleaseSteamPipe(void *self, int pipe) { (void)self; (void)pipe; trace_iface("ISteamClient::BReleaseSteamPipe"); return 1; }
static int client_ConnectToGlobalUser(void *self, int pipe) { (void)self; (void)pipe; trace_iface("ISteamClient::ConnectToGlobalUser"); return 1; }
static int client_CreateLocalUser(void *self, int *pipe, int type) { (void)self; (void)type; trace_iface("ISteamClient::CreateLocalUser"); if (pipe && !*pipe) *pipe = 1; return 1; }
static void client_ReleaseUser(void *self, int pipe, int user) { (void)self; (void)pipe; (void)user; trace_iface("ISteamClient::ReleaseUser"); }
static void *client_GetISteamUser(void *self, int user, int pipe, const char *version) { (void)self; (void)user; (void)pipe; (void)version; trace_iface("ISteamClient::GetISteamUser"); return &user_obj; }
static void *client_GetISteamFriends(void *self, int user, int pipe, const char *version) { (void)self; (void)user; (void)pipe; (void)version; trace_iface("ISteamClient::GetISteamFriends"); return &friends_obj; }
static void *client_GetISteamUtils(void *self, int pipe, const char *version) { (void)self; (void)pipe; (void)version; trace_iface("ISteamClient::GetISteamUtils"); return &utils_obj; }
static void *client_GetISteamApps(void *self, int user, int pipe, const char *version) { (void)self; (void)user; (void)pipe; (void)version; trace_iface("ISteamClient::GetISteamApps"); return &apps_obj; }
static int stats_RequestCurrentStats(void *self) { (void)self; trace_iface("ISteamUserStats::RequestCurrentStats"); return 0; }
static const char *stats_empty_string(void *self) { (void)self; trace_iface("ISteamUserStats::string-method"); return ""; }
static unsigned stats_GetNumAchievements(void *self) { (void)self; trace_iface("ISteamUserStats::GetNumAchievements"); return 0; }
static int net_IsP2PPacketAvailable(void *self, unsigned *size, int channel) { (void)self;(void)channel; trace_iface("ISteamNetworking::IsP2PPacketAvailable"); if(size)*size=0; return 0; }
static int mm_GetFavoriteGameCount(void *self) { (void)self; trace_iface("ISteamMatchmaking::GetFavoriteGameCount"); return 0; }
static int mm_GetNumLobbyMembers(void *self) { (void)self; trace_iface("ISteamMatchmaking::GetNumLobbyMembers"); return 0; }
static int mm_GetLobbyMemberLimit(void *self) { (void)self; trace_iface("ISteamMatchmaking::GetLobbyMemberLimit"); return 0; }
static const char *mm_empty_string(void *self) { (void)self; trace_iface("ISteamMatchmaking::string-method"); return ""; }

#define REMOTE_ROOT "steam_fake_remote"

static int remote_name_valid(const char *file)
{
    if (!file || !*file || file[0] == '/' || strstr(file, "..") || strchr(file, '\\'))
        return 0;
    return 1;
}

static int remote_path(char *out, size_t outsz, const char *file)
{
    if (!remote_name_valid(file))
        return 0;
    int n = snprintf(out, outsz, REMOTE_ROOT "/%s", file);
    return n > 0 && (size_t)n < outsz;
}

static void remote_mkdirs(const char *path)
{
    char tmp[512];
    snprintf(tmp, sizeof(tmp), "%s", path);
    for (char *p = tmp + 1; *p; ++p) {
        if (*p == '/') {
            *p = 0;
            mkdir(tmp, 0777);
            *p = '/';
        }
    }
}

static int remote_FileWrite(void *self, const char *file, const void *data, int size)
{
    (void)self;
    trace_iface_arg("ISteamRemoteStorage::FileWrite", file);
    char path[512];
    if (size < 0 || !data || !remote_path(path, sizeof(path), file))
        return 0;
    remote_mkdirs(path);
    FILE *f = fopen(path, "wb");
    if (!f)
        return 0;
    int ok = fwrite(data, 1, (size_t)size, f) == (size_t)size;
    if (fclose(f) != 0)
        ok = 0;
    return ok;
}

static int remote_FileRead(void *self, const char *file, void *data, int size)
{
    (void)self;
    trace_iface_arg("ISteamRemoteStorage::FileRead", file);
    char path[512];
    if (size < 0 || !data || !remote_path(path, sizeof(path), file))
        return 0;
    FILE *f = fopen(path, "rb");
    if (!f)
        return 0;
    size_t n = fread(data, 1, (size_t)size, f);
    fclose(f);
    return (int)n;
}

static int remote_unlink_impl(const char *file)
{
    char path[512];
    if (!remote_path(path, sizeof(path), file))
        return 0;
    return remove(path) == 0;
}

static int remote_FileForget(void *self, const char *file) { (void)self; trace_iface_arg("ISteamRemoteStorage::FileForget", file); return remote_unlink_impl(file); }
static int remote_FileDelete(void *self, const char *file) { (void)self; trace_iface_arg("ISteamRemoteStorage::FileDelete", file); return remote_unlink_impl(file); }

static int remote_FileExists(void *self, const char *file)
{
    (void)self;
    trace_iface_arg("ISteamRemoteStorage::FileExists", file);
    char path[512];
    struct stat st;
    return remote_path(path, sizeof(path), file) && stat(path, &st) == 0 && S_ISREG(st.st_mode);
}

static int remote_FilePersisted(void *self, const char *file) { return remote_FileExists(self, file); }

static int remote_GetFileSize(void *self, const char *file)
{
    (void)self;
    trace_iface_arg("ISteamRemoteStorage::GetFileSize", file);
    char path[512];
    struct stat st;
    if (!remote_path(path, sizeof(path), file) || stat(path, &st) != 0 || !S_ISREG(st.st_mode))
        return 0;
    return (int)st.st_size;
}

static int64_t remote_GetFileTimestamp(void *self, const char *file)
{
    (void)self;
    trace_iface_arg("ISteamRemoteStorage::GetFileTimestamp", file);
    char path[512];
    struct stat st;
    if (!remote_path(path, sizeof(path), file) || stat(path, &st) != 0 || !S_ISREG(st.st_mode))
        return 0;
    return (int64_t)st.st_mtime;
}

static int remote_SetSyncPlatforms(void *self, const char *file, int platform) { (void)self;(void)file;(void)platform; trace_iface("ISteamRemoteStorage::SetSyncPlatforms"); return 1; }
static int remote_GetSyncPlatforms(void *self, const char *file) { (void)self; (void)file; return 1; }
static int remote_count_recursive(const char *dir, const char *prefix)
{
    int count = 0;
    DIR *d = opendir(dir);
    if (!d) return 0;
    struct dirent *de;
    while ((de = readdir(d))) {
        if (!strcmp(de->d_name, ".") || !strcmp(de->d_name, "..")) continue;
        char path[512], rel[512];
        snprintf(path, sizeof(path), "%s/%s", dir, de->d_name);
        snprintf(rel, sizeof(rel), "%s%s%s", prefix, *prefix ? "/" : "", de->d_name);
        struct stat st;
        if (stat(path, &st) != 0) continue;
        if (S_ISDIR(st.st_mode)) count += remote_count_recursive(path, rel);
        else if (S_ISREG(st.st_mode)) ++count;
    }
    closedir(d);
    return count;
}

static int remote_find_recursive(const char *dir, const char *prefix, int *index, char *out, size_t outsz, int *size)
{
    DIR *d = opendir(dir);
    if (!d) return 0;
    struct dirent *de;
    int found = 0;
    while (!found && (de = readdir(d))) {
        if (!strcmp(de->d_name, ".") || !strcmp(de->d_name, "..")) continue;
        char path[512], rel[512];
        snprintf(path, sizeof(path), "%s/%s", dir, de->d_name);
        snprintf(rel, sizeof(rel), "%s%s%s", prefix, *prefix ? "/" : "", de->d_name);
        struct stat st;
        if (stat(path, &st) != 0) continue;
        if (S_ISDIR(st.st_mode)) {
            found = remote_find_recursive(path, rel, index, out, outsz, size);
        } else if (S_ISREG(st.st_mode)) {
            if ((*index)-- == 0) {
                snprintf(out, outsz, "%s", rel);
                if (size) *size = (int)st.st_size;
                found = 1;
            }
        }
    }
    closedir(d);
    return found;
}

static int remote_GetFileCount(void *self) { (void)self; trace_iface("ISteamRemoteStorage::GetFileCount"); return remote_count_recursive(REMOTE_ROOT, ""); }
static const char *remote_GetFileNameAndSize(void *self, int index, int *size)
{
    (void)self;
    trace_iface("ISteamRemoteStorage::GetFileNameAndSize");
    static char name[512];
    name[0]=0;
    if(size)*size=0;
    remote_find_recursive(REMOTE_ROOT, "", &index, name, sizeof(name), size);
    return name;
}
static int remote_GetQuota(void *self, int *total, int *avail) { (void)self; trace_iface("ISteamRemoteStorage::GetQuota"); if(total)*total=100000000; if(avail)*avail=100000000; return 1; }
static int remote_IsCloudEnabledForAccount(void *self) { (void)self; trace_iface("ISteamRemoteStorage::IsCloudEnabledForAccount"); return 1; }
static int remote_IsCloudEnabledForApp(void *self) { (void)self; trace_iface("ISteamRemoteStorage::IsCloudEnabledForApp"); return 1; }
static void remote_SetCloudEnabledForApp(void *self, int enabled) { (void)self;(void)enabled; trace_iface("ISteamRemoteStorage::SetCloudEnabledForApp"); }
static int remote_GetCachedUGCCount(void *self) { (void)self; trace_iface("ISteamRemoteStorage::GetCachedUGCCount"); return 0; }

static int gc_SendMessage(void *self, unsigned type, const void *data, unsigned size) { (void)self;(void)type;(void)data;(void)size; trace_iface("ISteamGameCoordinator::SendMessage"); return 3; }
static int gc_IsMessageAvailable(void *self, unsigned *size) { (void)self; trace_iface("ISteamGameCoordinator::IsMessageAvailable"); if(size)*size=0; return 0; }
static int gc_RetrieveMessage(void *self, unsigned *type, void *dest, unsigned destsize, unsigned *size) { (void)self;(void)dest;(void)destsize; trace_iface("ISteamGameCoordinator::RetrieveMessage"); if(type)*type=0; if(size)*size=0; return 1; }

static void *client_GetISteamMatchmaking(void *self, int user, int pipe, const char *version) { (void)self;(void)user;(void)pipe;(void)version; trace_iface("ISteamClient::GetISteamMatchmaking"); return &mm_obj; }
static void *client_GetISteamUserStats(void *self, int user, int pipe, const char *version) { (void)self;(void)user;(void)pipe;(void)version; trace_iface("ISteamClient::GetISteamUserStats"); return &stats_obj; }
static void *client_GetISteamNetworking(void *self, int user, int pipe, const char *version) { (void)self;(void)user;(void)pipe;(void)version; trace_iface("ISteamClient::GetISteamNetworking"); return &net_obj; }
static void *client_GetISteamGenericInterface(void *self, int user, int pipe, const char *version)
{
    (void)self; (void)user; (void)pipe;
    trace_iface(version ? version : "ISteamClient::GetISteamGenericInterface(null)");
    if (!version) return NULL;
    if (!strncmp(version, "SteamUser", 9)) return &user_obj;
    if (!strncmp(version, "SteamUtils", 10)) return &utils_obj;
    if (!strncmp(version, "STEAMAPPS_INTERFACE_VERSION", 27) || !strncmp(version, "SteamApps", 9)) return &apps_obj;
    if (!strncmp(version, "SteamFriends", 12) || !strncmp(version, "STEAMFRIENDS", 12)) return &friends_obj;
    if (!strncmp(version, "SteamGameCoordinator", 20)) return &gc_obj;
    if (!strncmp(version, "STEAMREMOTESTORAGE", 18) || !strncmp(version, "SteamRemoteStorage", 18)) return &remote_obj;
    if (!strncmp(version, "SteamMatchMaking", 16) || !strncmp(version, "STEAMMATCHMAKING", 16)) return &mm_obj;
    if (!strncmp(version, "STEAMUSERSTATS", 14) || !strncmp(version, "SteamUserStats", 14)) return &stats_obj;
    if (!strncmp(version, "SteamNetworking", 15) || !strncmp(version, "STEAMNETWORKING", 15)) return &net_obj;
    return NULL;
}
static void client_RunFrame(void *self) { (void)self; }
static unsigned client_GetIPCCallCount(void *self) { (void)self; return 0; }
static int client_BShutdownIfAllPipesClosed(void *self) { (void)self; return 0; }

static int user_GetHSteamUser(void *self) { (void)self; trace_iface("ISteamUser::GetHSteamUser"); return 1; }
static int user_BLoggedOn(void *self) { (void)self; trace_iface("ISteamUser::BLoggedOn"); return loggedon_enabled(); }
static int user_GetUserDataFolder(void *self, char *buf, int size) { (void)self; trace_iface("ISteamUser::GetUserDataFolder"); if (buf && size > 1) { strncpy(buf, ".", (size_t)size); buf[size-1]=0; return 1; } return 0; }
static int user_GetAvailableVoice(void *self, unsigned *compressed, unsigned *uncompressed, unsigned rate) { (void)self; (void)rate; trace_iface("ISteamUser::GetAvailableVoice"); if (compressed) *compressed=0; if (uncompressed) *uncompressed=0; return 3; }
static int user_GetVoice(void *self, int wantc, void *dest, unsigned destsz, unsigned *written, int wantu, void *udest, unsigned udestsz, unsigned *uwritten, unsigned rate) { (void)self;(void)wantc;(void)dest;(void)destsz;(void)wantu;(void)udest;(void)udestsz;(void)rate; trace_iface("ISteamUser::GetVoice"); if(written)*written=0; if(uwritten)*uwritten=0; return 3; }
static unsigned user_GetVoiceOptimalSampleRate(void *self) { (void)self; trace_iface("ISteamUser::GetVoiceOptimalSampleRate"); return 8000; }
static int user_UserHasLicenseForApp(void *self) { (void)self; trace_iface("ISteamUser::UserHasLicenseForApp"); return 0; }
static int user_GetPlayerSteamLevel(void *self) { (void)self; trace_iface("ISteamUser::GetPlayerSteamLevel"); return 0; }

static unsigned utils_GetSecondsSinceAppActive(void *self) { (void)self; return 0; }
static unsigned utils_GetSecondsSinceComputerActive(void *self) { (void)self; return 0; }
static int utils_GetConnectedUniverse(void *self) { (void)self; trace_iface("ISteamUtils::GetConnectedUniverse"); return 1; }
static unsigned utils_GetServerRealTime(void *self) { (void)self; return (unsigned)time(NULL); }
static const char *utils_GetIPCountry(void *self) { (void)self; trace_iface("ISteamUtils::GetIPCountry"); return "US"; }
static unsigned char utils_GetCurrentBatteryPower(void *self) { (void)self; return 255; }
static unsigned utils_GetAppID(void *self) { (void)self; trace_iface("ISteamUtils::GetAppID"); return 620; }
static int utils_IsAPICallCompleted(void *self, uint64_t call, int *failed) { (void)self;(void)call; if(failed)*failed=1; return 1; }
static int utils_GetAPICallFailureReason(void *self, uint64_t call) { (void)self;(void)call; return 3; }
static int utils_IsOverlayEnabled(void *self) { (void)self; return 0; }
static const char *utils_GetSteamUILanguage(void *self) { (void)self; trace_iface("ISteamUtils::GetSteamUILanguage"); return "english"; }

static int apps_BIsSubscribed(void *self) { (void)self; trace_iface("ISteamApps::BIsSubscribed"); return 1; }
static const char *apps_GetCurrentGameLanguage(void *self) { (void)self; trace_iface("ISteamApps::GetCurrentGameLanguage"); return "english"; }
static const char *apps_GetAvailableGameLanguages(void *self) { (void)self; trace_iface("ISteamApps::GetAvailableGameLanguages"); return "english"; }
static int apps_BIsSubscribedApp(void *self, unsigned appid) { (void)self;(void)appid; trace_iface("ISteamApps::BIsSubscribedApp"); return 1; }
static int apps_BIsDlcInstalled(void *self, unsigned appid) { (void)self;(void)appid; trace_iface("ISteamApps::BIsDlcInstalled"); return 0; }
static int apps_GetDLCCount(void *self) { (void)self; return 0; }
static int apps_BIsAppInstalled(void *self, unsigned appid) { (void)self;(void)appid; return appid == 620; }
static const char *apps_GetLaunchQueryParam(void *self, const char *key) { (void)self;(void)key; return ""; }
static int apps_GetAppBuildId(void *self) { (void)self; return 0; }

static const char *friends_GetPersonaName(void *self) { (void)self; trace_iface("ISteamFriends::GetPersonaName"); return "Portal2Offline"; }
static int friends_GetPersonaState(void *self) { (void)self; trace_iface("ISteamFriends::GetPersonaState"); return loggedon_enabled() ? 1 : 0; }
static int friends_GetFriendCount(void *self, int flags) { (void)self;(void)flags; return 0; }
static const char *friends_GetFriendPersonaName(void *self) { (void)self; trace_iface("ISteamFriends::GetFriendPersonaName"); return ""; }
static const char *friends_GetPlayerNickname(void *self) { (void)self; return ""; }
static const char *friends_GetFriendPersonaNameHistory(void *self) { (void)self; return ""; }
static unsigned friends_GetUserRestrictions(void *self) { (void)self; return 0; }
static int friends_SetRichPresence(void *self, const char *key, const char *value) { (void)self;(void)key;(void)value; trace_iface("ISteamFriends::SetRichPresence"); return 1; }
static void friends_ClearRichPresence(void *self) { (void)self; trace_iface("ISteamFriends::ClearRichPresence"); }
static const char *friends_GetFriendRichPresence(void *self) { (void)self; return ""; }

static void init_interface_vtables(void)
{
    static int init;
    if (init) return;
    init = 1;
    for (int i=0;i<CLIENT_VT_SLOTS;i++) client_vt[i]=(void*)generic_zero;
    for (int i=0;i<USER_VT_SLOTS;i++) user_vt[i]=(void*)generic_zero;
    for (int i=0;i<UTILS_VT_SLOTS;i++) utils_vt[i]=(void*)generic_zero;
    for (int i=0;i<APPS_VT_SLOTS;i++) apps_vt[i]=(void*)generic_zero;
    for (int i=0;i<FRIENDS_VT_SLOTS;i++) friends_vt[i]=(void*)generic_zero;
    for (int i=0;i<GC_VT_SLOTS;i++) gc_vt[i]=(void*)generic_zero64;
    for (int i=0;i<REMOTE_VT_SLOTS;i++) remote_vt[i]=(void*)generic_zero64;
    for (int i=0;i<STATS_VT_SLOTS;i++) stats_vt[i]=(void*)generic_zero64;
    for (int i=0;i<NET_VT_SLOTS;i++) net_vt[i]=(void*)generic_zero64;
    for (int i=0;i<MM_VT_SLOTS;i++) mm_vt[i]=(void*)generic_zero64;
    client_vt[0]=(void*)client_CreateSteamPipe; client_vt[1]=(void*)client_BReleaseSteamPipe; client_vt[2]=(void*)client_ConnectToGlobalUser; client_vt[3]=(void*)client_CreateLocalUser; client_vt[4]=(void*)client_ReleaseUser;
    client_vt[5]=(void*)client_GetISteamUser; client_vt[8]=(void*)client_GetISteamFriends; client_vt[9]=(void*)client_GetISteamUtils; client_vt[10]=(void*)client_GetISteamMatchmaking; client_vt[12]=(void*)client_GetISteamGenericInterface; client_vt[13]=(void*)client_GetISteamUserStats; client_vt[15]=(void*)client_GetISteamApps; client_vt[16]=(void*)client_GetISteamNetworking;
    client_vt[19]=(void*)client_RunFrame; client_vt[20]=(void*)client_GetIPCCallCount; client_vt[22]=(void*)client_BShutdownIfAllPipesClosed;
    user_vt[0]=(void*)user_GetHSteamUser; user_vt[1]=(void*)user_BLoggedOn; user_vt[2]=(void*)steam_id_return_stub; user_vt[6]=(void*)user_GetUserDataFolder; user_vt[9]=(void*)user_GetAvailableVoice; user_vt[10]=(void*)user_GetVoice; user_vt[12]=(void*)user_GetVoiceOptimalSampleRate; user_vt[17]=(void*)user_UserHasLicenseForApp; user_vt[23]=(void*)user_GetPlayerSteamLevel; user_vt[28]=(void*)steam_id_return_stub;
    utils_vt[0]=(void*)utils_GetSecondsSinceAppActive; utils_vt[1]=(void*)utils_GetSecondsSinceComputerActive; utils_vt[2]=(void*)utils_GetConnectedUniverse; utils_vt[3]=(void*)utils_GetServerRealTime; utils_vt[4]=(void*)utils_GetIPCountry; utils_vt[8]=(void*)utils_GetCurrentBatteryPower; utils_vt[9]=(void*)utils_GetAppID; utils_vt[11]=(void*)utils_IsAPICallCompleted; utils_vt[12]=(void*)utils_GetAPICallFailureReason; utils_vt[17]=(void*)utils_IsOverlayEnabled; utils_vt[27]=(void*)utils_GetSteamUILanguage;
    apps_vt[0]=(void*)apps_BIsSubscribed; apps_vt[4]=(void*)apps_GetCurrentGameLanguage; apps_vt[5]=(void*)apps_GetAvailableGameLanguages; apps_vt[6]=(void*)apps_BIsSubscribedApp; apps_vt[7]=(void*)apps_BIsDlcInstalled; apps_vt[10]=(void*)apps_GetDLCCount; apps_vt[19]=(void*)apps_BIsAppInstalled; apps_vt[20]=(void*)steam_id_return_stub; apps_vt[21]=(void*)apps_GetLaunchQueryParam; apps_vt[23]=(void*)apps_GetAppBuildId;
    stats_vt[0]=(void*)stats_RequestCurrentStats; stats_vt[12]=(void*)stats_empty_string; stats_vt[14]=(void*)stats_GetNumAchievements; stats_vt[15]=(void*)stats_empty_string; stats_vt[24]=(void*)stats_empty_string;
    net_vt[1]=(void*)net_IsP2PPacketAvailable;
    mm_vt[0]=(void*)mm_GetFavoriteGameCount; mm_vt[12]=(void*)steam_id_return_stub; mm_vt[17]=(void*)mm_GetNumLobbyMembers; mm_vt[18]=(void*)steam_id_return_stub; mm_vt[19]=(void*)mm_empty_string; mm_vt[24]=(void*)mm_empty_string; mm_vt[32]=(void*)mm_GetLobbyMemberLimit; mm_vt[35]=(void*)steam_id_return_stub;
    remote_vt[0]=(void*)remote_FileWrite; remote_vt[1]=(void*)remote_FileRead; remote_vt[2]=(void*)remote_FileForget; remote_vt[3]=(void*)remote_FileDelete; remote_vt[5]=(void*)remote_SetSyncPlatforms; remote_vt[10]=(void*)remote_FileExists; remote_vt[11]=(void*)remote_FilePersisted; remote_vt[12]=(void*)remote_GetFileSize; remote_vt[13]=(void*)remote_GetFileTimestamp; remote_vt[14]=(void*)remote_GetSyncPlatforms; remote_vt[15]=(void*)remote_GetFileCount; remote_vt[16]=(void*)remote_GetFileNameAndSize; remote_vt[17]=(void*)remote_GetQuota; remote_vt[18]=(void*)remote_IsCloudEnabledForAccount; remote_vt[19]=(void*)remote_IsCloudEnabledForApp; remote_vt[20]=(void*)remote_SetCloudEnabledForApp; remote_vt[25]=(void*)remote_GetCachedUGCCount;
    gc_vt[0]=(void*)gc_SendMessage; gc_vt[1]=(void*)gc_IsMessageAvailable; gc_vt[2]=(void*)gc_RetrieveMessage;
    friends_vt[0]=(void*)friends_GetPersonaName; friends_vt[2]=(void*)friends_GetPersonaState; friends_vt[3]=(void*)friends_GetFriendCount; friends_vt[7]=(void*)friends_GetFriendPersonaName; friends_vt[9]=(void*)friends_GetFriendPersonaNameHistory; friends_vt[11]=(void*)friends_GetPlayerNickname; friends_vt[42]=(void*)friends_GetUserRestrictions; friends_vt[43]=(void*)friends_SetRichPresence; friends_vt[44]=(void*)friends_ClearRichPresence; friends_vt[45]=(void*)friends_GetFriendRichPresence;
}

int SteamAPI_IsSteamRunning(void)
{
    int running = interfaces_enabled();
    trace2("SteamAPI_IsSteamRunning", "", running);
    return running;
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
    int ok = interfaces_enabled();
    trace2("SteamAPI_InitSafe", "", ok);
    return ok;
}

int SteamAPI_Init(void)
{
    int ok = interfaces_enabled();
    trace2("SteamAPI_Init", "", ok);
    return ok;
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
    init_interface_vtables();
    void *r = interfaces_enabled() ? (void *)&client_obj : NULL;
    trace2("SteamClient", "", (long)r);
    return r;
}

void *SteamInternal_CreateInterface(const char *version)
{
    init_interface_vtables();
    void *r = (interfaces_enabled() && version && !strncmp(version, "SteamClient", 11)) ? (void *)&client_obj : NULL;
    trace2("SteamInternal_CreateInterface", version ? version : "(null)", (long)r);
    return r;
}

void *SteamInternal_FindOrCreateUserInterface(int user, const char *version)
{
    char args[256];
    snprintf(args, sizeof(args), "%d,%s", user, version ? version : "(null)");
    void *r = NULL;
    if (interfaces_enabled() && version) {
        if (!strncmp(version, "SteamUser", 9)) r = &user_obj;
        else if (!strncmp(version, "SteamUtils", 10)) r = &utils_obj;
        else if (!strncmp(version, "STEAMAPPS", 9) || !strncmp(version, "SteamApps", 9)) r = &apps_obj;
        else if (!strncmp(version, "SteamFriends", 12) || !strncmp(version, "STEAMFRIENDS", 12)) r = &friends_obj;
    }
    trace2("SteamInternal_FindOrCreateUserInterface", args, (long)r);
    return r;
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
