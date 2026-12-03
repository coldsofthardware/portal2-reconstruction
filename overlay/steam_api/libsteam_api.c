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
static const char *stats_empty_string(void *self) { (void)self; trace_iface("ISteamUserStats::string-method"); return ""; }
static int net_IsP2PPacketAvailable(void *self, unsigned *size, int channel) { (void)self;(void)channel; trace_iface("ISteamNetworking::IsP2PPacketAvailable"); if(size)*size=0; return 0; }
static int mm_GetFavoriteGameCount(void *self) { (void)self; trace_iface("ISteamMatchmaking::GetFavoriteGameCount"); return 0; }
static int mm_GetNumLobbyMembers(void *self) { (void)self; trace_iface("ISteamMatchmaking::GetNumLobbyMembers"); return 0; }
static int mm_GetLobbyMemberLimit(void *self) { (void)self; trace_iface("ISteamMatchmaking::GetLobbyMemberLimit"); return 0; }
static const char *mm_empty_string(void *self) { (void)self; trace_iface("ISteamMatchmaking::string-method"); return ""; }

#define REMOTE_ROOT "steam_fake_remote"

struct callback_entry {
    void *object;
    int type;
};

struct call_result_entry {
    void *object;
    uint64_t call;
};

#define MAX_PENDING_EVENTS 128
#define MAX_EVENT_DATA 10240

struct pending_event {
    int type;
    uint64_t call;
    int is_call_result;
    int size;
    unsigned char data[MAX_EVENT_DATA];
};

#define MAX_CALLBACKS 512
#define MAX_CALL_RESULTS 128
static struct callback_entry g_callbacks[MAX_CALLBACKS];
static size_t g_callback_count;
static struct call_result_entry g_call_results[MAX_CALL_RESULTS];
static size_t g_call_result_count;
static struct pending_event g_pending_events[MAX_PENDING_EVENTS];
static size_t g_pending_event_count;
static uint64_t g_next_api_call = 1;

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

static uint64_t allocate_api_call(void)
{
    pthread_mutex_lock(&g_lock);
    uint64_t call = g_next_api_call++;
    if (!g_next_api_call)
        g_next_api_call = 1;
    pthread_mutex_unlock(&g_lock);
    return call;
}

static int queue_event(int type, uint64_t call, int is_call_result, const void *data, int size)
{
    if (size < 0 || size > MAX_EVENT_DATA)
        return 0;
    pthread_mutex_lock(&g_lock);
    if (g_pending_event_count >= MAX_PENDING_EVENTS) {
        pthread_mutex_unlock(&g_lock);
        return 0;
    }
    struct pending_event *ev = &g_pending_events[g_pending_event_count++];
    ev->type = type;
    ev->call = call;
    ev->is_call_result = is_call_result;
    ev->size = size;
    if (size)
        memcpy(ev->data, data, (size_t)size);
    pthread_mutex_unlock(&g_lock);
    return 1;
}

static int queue_broadcast_event(int type, const void *data, int size)
{
    return queue_event(type, 0, 0, data, size);
}

static uint64_t queue_call_result_event(int type, const void *data, int size)
{
    uint64_t call = allocate_api_call();
    if (!queue_event(type, call, 1, data, size))
        return 0;
    return call;
}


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
static int remote_FileFetch(void *self, const char *file) { (void)self; trace_iface_arg("ISteamRemoteStorage::FileFetch", file); return remote_FileExists(self, file); }
static int remote_FilePersist(void *self, const char *file) { (void)self; trace_iface_arg("ISteamRemoteStorage::FilePersist", file); return remote_FileExists(self, file); }
static void remote_GetFileListFromServer(void *self)
{
    (void)self;
    trace_iface("ISteamRemoteStorage::GetFileListFromServer");
    int32_t data[2] = { 620, 1 };
    queue_broadcast_event(1305, data, sizeof(data));
}
static int remote_SynchronizeToClient(void *self)
{
    (void)self;
    trace_iface("ISteamRemoteStorage::SynchronizeToClient");
    int32_t data[3] = { 620, 1, 0 };
    queue_broadcast_event(1301, data, sizeof(data));
    return 1;
}
static int remote_SynchronizeToServer(void *self)
{
    (void)self;
    trace_iface("ISteamRemoteStorage::SynchronizeToServer");
    int32_t data[3] = { 620, 1, 0 };
    queue_broadcast_event(1302, data, sizeof(data));
    return 1;
}
static int remote_ResetFileRequestState(void *self) { (void)self; trace_iface("ISteamRemoteStorage::ResetFileRequestState"); return 1; }


#pragma pack(push,4)
struct rs_publish_result { int32_t result; uint64_t fileid; uint8_t needs_agreement; };
struct rs_enum_published { int32_t result; int32_t returned; int32_t total; uint64_t ids[50]; };
struct rs_enum_subscribed { int32_t result; int32_t returned; int32_t total; uint64_t ids[50]; uint32_t times[50]; };
struct rs_id_result { int32_t result; uint64_t fileid; };
struct rs_action_result { int32_t result; uint64_t fileid; int32_t action; };
struct rs_enum_action { int32_t result; int32_t action; int32_t returned; int32_t total; uint64_t ids[50]; uint32_t times[50]; };
struct rs_details_result {
    int32_t result; uint64_t fileid; uint32_t creator_app; uint32_t consumer_app;
    char title[129]; char description[8000];
    uint64_t hfile; uint64_t hpreview; uint64_t owner;
    uint32_t time_created; uint32_t time_updated; int32_t visibility;
    uint8_t banned; char tags[1025]; uint8_t tags_truncated;
    char filename[260]; int32_t filesize; int32_t previewsize;
    char url[256]; int32_t filetype; uint8_t accepted;
};
struct rs_download_result {
    int32_t result; uint64_t hfile; uint32_t appid; int32_t size;
    char filename[260]; uint64_t owner;
};
#pragma pack(pop)

#define WORKSHOP_ROOT "steam_fake_workshop"

static int ws_mkdirs(const char *path)
{
    char tmp[512];
    snprintf(tmp, sizeof(tmp), "%s", path);
    for (char *c = tmp + 1; *c; ++c) {
        if (*c == '/') { *c = 0; mkdir(tmp, 0755); *c = '/'; }
    }
    return mkdir(tmp, 0755) == 0 || errno == EEXIST;
}

static uint64_t ws_next_id(void)
{
    char path[256];
    snprintf(path, sizeof(path), "%s/nextid", WORKSHOP_ROOT);
    uint64_t id = 1;
    FILE *f = fopen(path, "rb");
    if (f) { if (fscanf(f, "%llu", (unsigned long long *)&id) != 1) id = 1; fclose(f); }
    if (!id) id = 1;
    ws_mkdirs(WORKSHOP_ROOT);
    f = fopen(path, "wb");
    if (f) { fprintf(f, "%llu\n", (unsigned long long)(id + 1)); fclose(f); }
    return id;
}

static void ws_item_dir(char *out, size_t sz, uint64_t id)
{
    snprintf(out, sz, "%s/items/%llu", WORKSHOP_ROOT, (unsigned long long)id);
}

static int ws_copy_file(const char *src, const char *dst)
{
    FILE *in = fopen(src, "rb");
    if (!in) return 0;
    FILE *outf = fopen(dst, "wb");
    if (!outf) { fclose(in); return 0; }
    char buf[8192];
    size_t n;
    while ((n = fread(buf, 1, sizeof(buf), in)) > 0)
        fwrite(buf, 1, n, outf);
    fclose(in);
    fclose(outf);
    return 1;
}

static int ws_source_path(char *out, size_t sz, const char *file)
{
    int n = snprintf(out, sz, REMOTE_ROOT "/%s", file);
    if (n > 0 && (size_t)n < sz && access(out, R_OK) == 0)
        return 1;
    n = snprintf(out, sz, "%s", file);
    if (n > 0 && (size_t)n < sz && access(out, R_OK) == 0)
        return 1;
    return 0;
}

static void ws_write_meta(uint64_t id, const char *title, const char *desc, int visibility, int type, const char *tags, const char *filename)
{
    char dir[256], mp[300];
    ws_item_dir(dir, sizeof(dir), id);
    ws_mkdirs(dir);
    snprintf(mp, sizeof(mp), "%s/meta", dir);
    FILE *f = fopen(mp, "wb");
    if (!f) return;
    fprintf(f, "title=%s\ndescription=%s\nvisibility=%d\ntype=%d\ntime=%ld\ntags=%s\nfilename=%s\n",
        title ? title : "", desc ? desc : "", visibility, type, (long)time(NULL), tags ? tags : "", filename ? filename : "");
    fclose(f);
}

struct ws_meta {
    char title[129];
    char description[8000];
    char tags[1025];
    char filename[260];
    int visibility;
    int type;
    long timev;
};

static void ws_copystr(char *dst, size_t sz, const char *src)
{
    if (!sz) return;
    size_t n = strlen(src);
    if (n >= sz) n = sz - 1;
    memcpy(dst, src, n);
    dst[n] = 0;
}

static int ws_read_meta(uint64_t id, struct ws_meta *m)
{
    char dir[256], mp[300];
    ws_item_dir(dir, sizeof(dir), id);
    snprintf(mp, sizeof(mp), "%s/meta", dir);
    FILE *f = fopen(mp, "rb");
    if (!f) return 0;
    memset(m, 0, sizeof(*m));
    char line[8500];
    while (fgets(line, sizeof(line), f)) {
        char *nl = strchr(line, '\n');
        if (nl) *nl = 0;
        if (!strncmp(line, "title=", 6)) ws_copystr(m->title, sizeof(m->title), line + 6);
        else if (!strncmp(line, "description=", 12)) ws_copystr(m->description, sizeof(m->description), line + 12);
        else if (!strncmp(line, "tags=", 5)) ws_copystr(m->tags, sizeof(m->tags), line + 5);
        else if (!strncmp(line, "filename=", 9)) ws_copystr(m->filename, sizeof(m->filename), line + 9);
        else if (!strncmp(line, "visibility=", 11)) m->visibility = atoi(line + 11);
        else if (!strncmp(line, "type=", 5)) m->type = atoi(line + 5);
        else if (!strncmp(line, "time=", 5)) m->timev = atol(line + 5);
    }
    fclose(f);
    return 1;
}

static int ws_collect_ids(const char *listfile, uint64_t *ids, uint32_t *times, int maxn)
{
    int count = 0;
    FILE *f = fopen(listfile, "rb");
    if (!f) return 0;
    unsigned long long id;
    unsigned long t;
    while (count < maxn && fscanf(f, "%llu %lu", &id, &t) == 2) {
        ids[count] = id;
        if (times) times[count] = (uint32_t)t;
        ++count;
    }
    fclose(f);
    return count;
}

static int ws_list_has(const char *listfile, uint64_t id)
{
    uint64_t ids[512];
    int n = ws_collect_ids(listfile, ids, NULL, 512);
    for (int i = 0; i < n; ++i)
        if (ids[i] == id) return 1;
    return 0;
}

static void ws_list_add(const char *listfile, uint64_t id)
{
    if (ws_list_has(listfile, id)) return;
    ws_mkdirs(WORKSHOP_ROOT);
    FILE *f = fopen(listfile, "ab");
    if (!f) return;
    fprintf(f, "%llu %lu\n", (unsigned long long)id, (unsigned long)time(NULL));
    fclose(f);
}

static void ws_list_remove(const char *listfile, uint64_t id)
{
    uint64_t ids[512];
    uint32_t times[512];
    int n = ws_collect_ids(listfile, ids, times, 512);
    FILE *f = fopen(listfile, "wb");
    if (!f) return;
    for (int i = 0; i < n; ++i)
        if (ids[i] != id)
            fprintf(f, "%llu %u\n", (unsigned long long)ids[i], times[i]);
    fclose(f);
}

static int ws_enumerate_published(uint64_t *ids, int maxn)
{
    char root[256];
    snprintf(root, sizeof(root), "%s/items", WORKSHOP_ROOT);
    DIR *d = opendir(root);
    if (!d) return 0;
    int count = 0;
    struct dirent *de;
    while (count < maxn && (de = readdir(d)) != NULL) {
        if (de->d_name[0] < '0' || de->d_name[0] > '9') continue;
        ids[count++] = strtoull(de->d_name, NULL, 10);
    }
    closedir(d);
    return count;
}

static void ws_tags_join(char *out, size_t sz, void *parr)
{
    out[0] = 0;
    if (!parr) return;
    struct { int count; const char **strings; } *arr = parr;
    size_t len = 0;
    for (int i = 0; i < arr->count && i < 32; ++i) {
        if (!arr->strings[i]) continue;
        int n = snprintf(out + len, sz - len, "%s%s", len ? "," : "", arr->strings[i]);
        if (n < 0) break;
        len += (size_t)n;
        if (len >= sz) break;
    }
}

static uint64_t remote_PublishWorkshopFile(void *self, const char *file, const char *preview, uint32_t appid, const char *title, const char *desc, int visibility, void *tags, int type)
{
    (void)self;
    trace_iface_arg("ISteamRemoteStorage::PublishWorkshopFile", file ? file : "(null)");
    struct rs_publish_result res;
    memset(&res, 0, sizeof(res));
    char src[512], dir[256], dst[600];
    if (!file || !ws_source_path(src, sizeof(src), file)) {
        res.result = 9;
        return queue_call_result_event(1309, &res, sizeof(res));
    }
    uint64_t id = ws_next_id();
    ws_item_dir(dir, sizeof(dir), id);
    ws_mkdirs(dir);
    snprintf(dst, sizeof(dst), "%s/file", dir);
    ws_copy_file(src, dst);
    if (preview && ws_source_path(src, sizeof(src), preview)) {
        snprintf(dst, sizeof(dst), "%s/preview", dir);
        ws_copy_file(src, dst);
    }
    char tagbuf[1025];
    ws_tags_join(tagbuf, sizeof(tagbuf), tags);
    ws_write_meta(id, title, desc, visibility, type, tagbuf, file);
    (void)appid;
    res.result = 1;
    res.fileid = id;
    res.needs_agreement = 0;
    return queue_call_result_event(1309, &res, sizeof(res));
}

static uint64_t remote_EnumerateUserPublishedFiles(void *self, uint32_t start)
{
    (void)self;
    trace_iface("ISteamRemoteStorage::EnumerateUserPublishedFiles");
    struct rs_enum_published res;
    memset(&res, 0, sizeof(res));
    uint64_t all[512];
    int n = ws_enumerate_published(all, 512);
    res.result = 1;
    res.total = n;
    int outn = 0;
    for (uint32_t i = start; i < (uint32_t)n && outn < 50; ++i)
        res.ids[outn++] = all[i];
    res.returned = outn;
    return queue_call_result_event(1312, &res, sizeof(res));
}

static uint64_t remote_SubscribePublishedFile(void *self, uint64_t id)
{
    (void)self;
    trace_iface("ISteamRemoteStorage::SubscribePublishedFile");
    char lf[256];
    snprintf(lf, sizeof(lf), "%s/subscriptions", WORKSHOP_ROOT);
    struct rs_id_result res;
    memset(&res, 0, sizeof(res));
    char dir[256];
    ws_item_dir(dir, sizeof(dir), id);
    if (id && access(dir, F_OK) == 0) {
        ws_list_add(lf, id);
        res.result = 1;
    } else {
        res.result = 9;
    }
    res.fileid = id;
    return queue_call_result_event(1313, &res, sizeof(res));
}

static uint64_t remote_UnsubscribePublishedFile(void *self, uint64_t id)
{
    (void)self;
    trace_iface("ISteamRemoteStorage::UnsubscribePublishedFile");
    char lf[256];
    snprintf(lf, sizeof(lf), "%s/subscriptions", WORKSHOP_ROOT);
    ws_list_remove(lf, id);
    struct rs_id_result res;
    memset(&res, 0, sizeof(res));
    res.result = 1;
    res.fileid = id;
    return queue_call_result_event(1315, &res, sizeof(res));
}

static uint64_t remote_EnumerateUserSubscribedFiles(void *self, uint32_t start)
{
    (void)self;
    trace_iface("ISteamRemoteStorage::EnumerateUserSubscribedFiles");
    struct rs_enum_subscribed res;
    memset(&res, 0, sizeof(res));
    char lf[256];
    snprintf(lf, sizeof(lf), "%s/subscriptions", WORKSHOP_ROOT);
    uint64_t ids[512];
    uint32_t times[512];
    int n = ws_collect_ids(lf, ids, times, 512);
    res.result = 1;
    res.total = n;
    int outn = 0;
    for (uint32_t i = start; i < (uint32_t)n && outn < 50; ++i) {
        res.ids[outn] = ids[i];
        res.times[outn] = times[i];
        ++outn;
    }
    res.returned = outn;
    return queue_call_result_event(1314, &res, sizeof(res));
}

static const char *ws_action_file(int action)
{
    if (action == 1) return WORKSHOP_ROOT "/completed";
    return WORKSHOP_ROOT "/played";
}

static uint64_t remote_SetUserPublishedFileAction(void *self, uint64_t id, int action)
{
    (void)self;
    trace_iface("ISteamRemoteStorage::SetUserPublishedFileAction");
    ws_list_add(ws_action_file(action), id);
    struct rs_action_result res;
    memset(&res, 0, sizeof(res));
    res.result = 1;
    res.fileid = id;
    res.action = action;
    return queue_call_result_event(1327, &res, sizeof(res));
}

static uint64_t remote_EnumeratePublishedFilesByUserAction(void *self, int action, uint32_t start)
{
    (void)self;
    trace_iface("ISteamRemoteStorage::EnumeratePublishedFilesByUserAction");
    struct rs_enum_action res;
    memset(&res, 0, sizeof(res));
    uint64_t ids[512];
    uint32_t times[512];
    int n = ws_collect_ids(ws_action_file(action), ids, times, 512);
    res.result = 1;
    res.action = action;
    res.total = n;
    int outn = 0;
    for (uint32_t i = start; i < (uint32_t)n && outn < 50; ++i) {
        res.ids[outn] = ids[i];
        res.times[outn] = times[i];
        ++outn;
    }
    res.returned = outn;
    return queue_call_result_event(1328, &res, sizeof(res));
}

static uint64_t remote_GetPublishedFileDetails(void *self, uint64_t id, uint32_t maxage)
{
    (void)self; (void)maxage;
    trace_iface("ISteamRemoteStorage::GetPublishedFileDetails");
    struct rs_details_result res;
    memset(&res, 0, sizeof(res));
    struct ws_meta m;
    if (!ws_read_meta(id, &m)) {
        res.result = 9;
        res.fileid = id;
        return queue_call_result_event(1318, &res, sizeof(res));
    }
    char dir[256], fp[320];
    ws_item_dir(dir, sizeof(dir), id);
    res.result = 1;
    res.fileid = id;
    res.creator_app = 620;
    res.consumer_app = 620;
    ws_copystr(res.title, sizeof(res.title), m.title);
    ws_copystr(res.description, sizeof(res.description), m.description);
    res.hfile = id;
    res.hpreview = id;
    res.owner = 0x0110000100000001ULL;
    res.time_created = (uint32_t)m.timev;
    res.time_updated = (uint32_t)m.timev;
    res.visibility = m.visibility;
    ws_copystr(res.tags, sizeof(res.tags), m.tags);
    ws_copystr(res.filename, sizeof(res.filename), m.filename);
    snprintf(fp, sizeof(fp), "%s/file", dir);
    struct stat st;
    if (stat(fp, &st) == 0) res.filesize = (int32_t)st.st_size;
    snprintf(fp, sizeof(fp), "%s/preview", dir);
    if (stat(fp, &st) == 0) res.previewsize = (int32_t)st.st_size;
    res.filetype = m.type;
    res.accepted = 1;
    return queue_call_result_event(1318, &res, sizeof(res));
}

static uint64_t remote_DeletePublishedFile(void *self, uint64_t id)
{
    (void)self;
    trace_iface("ISteamRemoteStorage::DeletePublishedFile");
    struct rs_id_result res;
    memset(&res, 0, sizeof(res));
    res.result = 1;
    res.fileid = id;
    return queue_call_result_event(1311, &res, sizeof(res));
}

static uint64_t remote_UGCDownload(void *self, uint64_t handle, uint32_t priority)
{
    (void)self; (void)priority;
    trace_iface("ISteamRemoteStorage::UGCDownload");
    struct rs_download_result res;
    memset(&res, 0, sizeof(res));
    char dir[256], src[320], cd[256], dst[512];
    ws_item_dir(dir, sizeof(dir), handle);
    snprintf(src, sizeof(src), "%s/file", dir);
    struct stat st;
    if (stat(src, &st) != 0) {
        res.result = 9;
        res.hfile = handle;
        return queue_call_result_event(1317, &res, sizeof(res));
    }
    snprintf(cd, sizeof(cd), "%s/cache", WORKSHOP_ROOT);
    ws_mkdirs(cd);
    snprintf(dst, sizeof(dst), "%s/%llu.ugc", cd, (unsigned long long)handle);
    ws_copy_file(src, dst);
    struct ws_meta m;
    memset(&m, 0, sizeof(m));
    ws_read_meta(handle, &m);
    res.result = 1;
    res.hfile = handle;
    res.appid = 620;
    res.size = (int32_t)st.st_size;
    ws_copystr(res.filename, sizeof(res.filename), m.filename[0] ? m.filename : "ugc_file");
    res.owner = 0x0110000100000001ULL;
    return queue_call_result_event(1317, &res, sizeof(res));
}

struct ws_update_req {
    uint64_t id;
    int used;
    char file[260];
    char preview[260];
    char title[129];
    char desc[8000];
    int visibility;
    char tags[1025];
    int dirty;
};
#define MAX_UPDATE_REQS 32
static struct ws_update_req g_update_reqs[MAX_UPDATE_REQS];
static uint64_t g_next_update_handle = 1;

static uint64_t remote_CreatePublishedFileUpdateRequest(void *self, uint64_t id)
{
    (void)self;
    trace_iface("ISteamRemoteStorage::CreatePublishedFileUpdateRequest");
    for (int i = 0; i < MAX_UPDATE_REQS; ++i) {
        if (!g_update_reqs[i].used) {
            memset(&g_update_reqs[i], 0, sizeof(g_update_reqs[i]));
            g_update_reqs[i].used = 1;
            g_update_reqs[i].id = id;
            g_update_reqs[i].visibility = -1;
            return g_next_update_handle++;
        }
    }
    return (uint64_t)-1;
}

static struct ws_update_req *ws_find_req(uint64_t h)
{
    uint64_t idx = 0;
    /* handles are sequential; find nth used slot matching allocation order — simpler: scan used slots in order */
    uint64_t seq = 1;
    for (int i = 0; i < MAX_UPDATE_REQS; ++i) {
        if (!g_update_reqs[i].used) continue;
        (void)idx;
        if (seq == h) return &g_update_reqs[i];
        ++seq;
    }
    return NULL;
}

static int remote_UpdatePublishedFileFile(void *self, uint64_t h, const char *file)
{
    (void)self;
    trace_iface_arg("ISteamRemoteStorage::UpdatePublishedFileFile", file ? file : "(null)");
    struct ws_update_req *r = ws_find_req(h);
    if (!r || !file) return 0;
    ws_copystr(r->file, sizeof(r->file), file);
    r->dirty = 1;
    return 1;
}
static int remote_UpdatePublishedFilePreviewFile(void *self, uint64_t h, const char *file)
{
    (void)self;
    struct ws_update_req *r = ws_find_req(h);
    if (!r || !file) return 0;
    ws_copystr(r->preview, sizeof(r->preview), file);
    r->dirty = 1;
    return 1;
}
static int remote_UpdatePublishedFileTitle(void *self, uint64_t h, const char *title)
{
    (void)self;
    trace_iface_arg("ISteamRemoteStorage::UpdatePublishedFileTitle", title ? title : "(null)");
    struct ws_update_req *r = ws_find_req(h);
    if (!r || !title) return 0;
    ws_copystr(r->title, sizeof(r->title), title);
    r->dirty = 1;
    return 1;
}
static int remote_UpdatePublishedFileDescription(void *self, uint64_t h, const char *desc)
{
    (void)self;
    struct ws_update_req *r = ws_find_req(h);
    if (!r || !desc) return 0;
    ws_copystr(r->desc, sizeof(r->desc), desc);
    r->dirty = 1;
    return 1;
}
static int remote_UpdatePublishedFileVisibility(void *self, uint64_t h, int vis)
{
    (void)self;
    struct ws_update_req *r = ws_find_req(h);
    if (!r) return 0;
    r->visibility = vis;
    r->dirty = 1;
    return 1;
}
static int remote_UpdatePublishedFileTags(void *self, uint64_t h, void *tags)
{
    (void)self;
    struct ws_update_req *r = ws_find_req(h);
    if (!r) return 0;
    ws_tags_join(r->tags, sizeof(r->tags), tags);
    r->dirty = 1;
    return 1;
}
static int remote_UpdatePublishedFileSetChangeDescription(void *self, uint64_t h, const char *desc)
{
    (void)self; (void)desc;
    struct ws_update_req *r = ws_find_req(h);
    return r ? 1 : 0;
}

struct rs_update_result { int32_t result; uint64_t fileid; uint8_t needs_agreement; };

static uint64_t remote_CommitPublishedFileUpdate(void *self, uint64_t h)
{
    (void)self;
    trace_iface("ISteamRemoteStorage::CommitPublishedFileUpdate");
    struct rs_update_result res;
    memset(&res, 0, sizeof(res));
    struct ws_update_req *r = ws_find_req(h);
    if (!r) {
        res.result = 9;
        return queue_call_result_event(1316, &res, sizeof(res));
    }
    struct ws_meta m;
    memset(&m, 0, sizeof(m));
    ws_read_meta(r->id, &m);
    if (r->title[0]) ws_copystr(m.title, sizeof(m.title), r->title);
    if (r->desc[0]) ws_copystr(m.description, sizeof(m.description), r->desc);
    if (r->tags[0]) ws_copystr(m.tags, sizeof(m.tags), r->tags);
    if (r->visibility >= 0) m.visibility = r->visibility;
    m.timev = time(NULL);
    char dir[256], src[512], dst[600];
    ws_item_dir(dir, sizeof(dir), r->id);
    ws_mkdirs(dir);
    if (r->file[0]) {
        ws_copystr(m.filename, sizeof(m.filename), r->file);
        if (ws_source_path(src, sizeof(src), r->file)) {
            snprintf(dst, sizeof(dst), "%s/file", dir);
            ws_copy_file(src, dst);
        }
    }
    if (r->preview[0] && ws_source_path(src, sizeof(src), r->preview)) {
        snprintf(dst, sizeof(dst), "%s/preview", dir);
        ws_copy_file(src, dst);
    }
    ws_write_meta(r->id, m.title, m.description, m.visibility, m.type, m.tags, m.filename);
    res.result = 1;
    res.fileid = r->id;
    r->used = 0;
    return queue_call_result_event(1316, &res, sizeof(res));
}


#pragma pack(push,4)
struct st_received { uint64_t gameid; int32_t result; uint64_t steamid; };
struct st_stored { uint64_t gameid; int32_t result; };
struct st_ach_stored { uint64_t gameid; uint8_t group; char name[64]; uint32_t cur; uint32_t max; };
struct st_lb_find { uint64_t handle; uint8_t found; };
struct st_lb_downloaded { uint64_t handle; uint64_t entries; int32_t count; };
struct st_lb_uploaded { uint8_t success; uint64_t handle; int32_t score; uint8_t changed; int32_t rank_new; int32_t rank_prev; };
#pragma pack(pop)

#define STATS_ROOT "steam_fake_stats"

static void stats_mkdir(void) { mkdir(STATS_ROOT, 0755); }

static void stats_save_kv(const char *kind, const char *name, double val)
{
    if (!name || !*name) return;
    char line[128], path[256], tmp[270];
    snprintf(path, sizeof(path), "%s/stats.txt", STATS_ROOT);
    snprintf(tmp, sizeof(tmp), "%s/stats.tmp", STATS_ROOT);
    snprintf(line, sizeof(line), "%s %s", kind, name);
    FILE *in = fopen(path, "rb");
    FILE *out = fopen(tmp, "wb");
    if (!out) { if (in) fclose(in); return; }
    int written = 0;
    if (in) {
        char buf[160];
        while (fgets(buf, sizeof(buf), in)) {
            if (!strncmp(buf, line, strlen(line))) {
                fprintf(out, "%s %s %.9g\n", kind, name, val);
                written = 1;
            } else {
                fputs(buf, out);
            }
        }
        fclose(in);
    }
    if (!written)
        fprintf(out, "%s %s %.9g\n", kind, name, val);
    fclose(out);
    rename(tmp, path);
}

static int stats_load_kv(const char *kind, const char *name, double *out)
{
    char path[256], prefix[128], buf[160];
    snprintf(path, sizeof(path), "%s/stats.txt", STATS_ROOT);
    snprintf(prefix, sizeof(prefix), "%s %s ", kind, name);
    FILE *f = fopen(path, "rb");
    if (!f) return 0;
    int found = 0;
    while (fgets(buf, sizeof(buf), f)) {
        if (!strncmp(buf, prefix, strlen(prefix))) {
            *out = strtod(buf + strlen(prefix), NULL);
            found = 1;
            break;
        }
    }
    fclose(f);
    return found;
}

static int ach_get(const char *name, uint32_t *unlocktime)
{
    char path[256], buf[160];
    snprintf(path, sizeof(path), "%s/achievements.txt", STATS_ROOT);
    FILE *f = fopen(path, "rb");
    if (!f) return 0;
    int found = 0;
    size_t nl = strlen(name);
    while (fgets(buf, sizeof(buf), f)) {
        if (!strncmp(buf, name, nl) && buf[nl] == ' ') {
            if (unlocktime) *unlocktime = (uint32_t)strtoul(buf + nl + 1, NULL, 10);
            found = 1;
            break;
        }
    }
    fclose(f);
    return found;
}

static void ach_set(const char *name, int achieved)
{
    char path[256], tmp[270];
    snprintf(path, sizeof(path), "%s/achievements.txt", STATS_ROOT);
    snprintf(tmp, sizeof(tmp), "%s/achievements.tmp", STATS_ROOT);
    stats_mkdir();
    FILE *in = fopen(path, "rb");
    FILE *out = fopen(tmp, "wb");
    if (!out) { if (in) fclose(in); return; }
    size_t nl = strlen(name);
    int written = 0;
    if (in) {
        char buf[160];
        while (fgets(buf, sizeof(buf), in)) {
            if (!strncmp(buf, name, nl) && buf[nl] == ' ') {
                if (achieved) { fprintf(out, "%s %lu\n", name, (unsigned long)time(NULL)); written = 1; }
            } else {
                fputs(buf, out);
            }
        }
        fclose(in);
    }
    if (achieved && !written)
        fprintf(out, "%s %lu\n", name, (unsigned long)time(NULL));
    fclose(out);
    rename(tmp, path);
}

static int stats_RequestCurrentStats_impl(void *self)
{
    (void)self;
    trace_iface("ISteamUserStats::RequestCurrentStats");
    stats_mkdir();
    struct st_received data;
    data.gameid = 620;
    data.result = 1;
    data.steamid = 0x0110000100000001ULL;
    queue_broadcast_event(1101, &data, sizeof(data));
    return 1;
}

static int stats_GetStatInt(void *self, const char *name, int32_t *out)
{
    (void)self;
    trace_iface_arg("ISteamUserStats::GetStat(int)", name ? name : "(null)");
    double v;
    if (!name || !out) return 0;
    if (!stats_load_kv("i", name, &v)) return 0;
    *out = (int32_t)v;
    return 1;
}
static int stats_GetStatFloat(void *self, const char *name, float *out)
{
    (void)self;
    double v;
    if (!name || !out) return 0;
    if (!stats_load_kv("f", name, &v)) return 0;
    *out = (float)v;
    return 1;
}
static int stats_SetStatInt(void *self, const char *name, int32_t v)
{
    (void)self;
    trace_iface_arg("ISteamUserStats::SetStat(int)", name ? name : "(null)");
    if (!name) return 0;
    stats_mkdir();
    stats_save_kv("i", name, (double)v);
    return 1;
}
static int stats_SetStatFloat(void *self, const char *name, float v)
{
    (void)self;
    if (!name) return 0;
    stats_mkdir();
    stats_save_kv("f", name, (double)v);
    return 1;
}
static int stats_GetAchievement_impl(void *self, const char *name, int *achieved)
{
    (void)self;
    trace_iface_arg("ISteamUserStats::GetAchievement", name ? name : "(null)");
    if (!name || !achieved) return 0;
    *achieved = ach_get(name, NULL);
    return 1;
}
static int stats_SetAchievement_impl(void *self, const char *name)
{
    (void)self;
    trace_iface_arg("ISteamUserStats::SetAchievement", name ? name : "(null)");
    if (!name) return 0;
    ach_set(name, 1);
    return 1;
}
static int stats_ClearAchievement_impl(void *self, const char *name)
{
    (void)self;
    if (!name) return 0;
    ach_set(name, 0);
    return 1;
}
static int stats_GetAchievementAndUnlockTime_impl(void *self, const char *name, int *achieved, uint32_t *t)
{
    (void)self;
    if (!name || !achieved) return 0;
    *achieved = ach_get(name, t);
    return 1;
}
static int stats_StoreStats_impl(void *self)
{
    (void)self;
    trace_iface("ISteamUserStats::StoreStats");
    struct st_stored data;
    data.gameid = 620;
    data.result = 1;
    queue_broadcast_event(1102, &data, sizeof(data));
    return 1;
}
static uint32_t stats_GetNumAchievements_impl(void *self)
{
    (void)self;
    trace_iface("ISteamUserStats::GetNumAchievements");
    return 0;
}
static int stats_ResetAllStats_impl(void *self, int achtoo)
{
    (void)self;
    char path[256];
    snprintf(path, sizeof(path), "%s/stats.txt", STATS_ROOT);
    remove(path);
    if (achtoo) {
        snprintf(path, sizeof(path), "%s/achievements.txt", STATS_ROOT);
        remove(path);
    }
    return 1;
}

#define MAX_LEADERBOARDS 64
struct lb_entry { uint64_t steamid; int32_t score; };
struct leaderboard {
    int used;
    char name[128];
    struct lb_entry entries[16];
    int count;
};
static struct leaderboard g_leaderboards[MAX_LEADERBOARDS];

static struct leaderboard *lb_find_or_create(const char *name, int create)
{
    int freeidx = -1;
    for (int i = 0; i < MAX_LEADERBOARDS; ++i) {
        if (g_leaderboards[i].used && !strncmp(g_leaderboards[i].name, name, 127))
            return &g_leaderboards[i];
        if (!g_leaderboards[i].used && freeidx < 0)
            freeidx = i;
    }
    if (!create || freeidx < 0) return NULL;
    memset(&g_leaderboards[freeidx], 0, sizeof(g_leaderboards[freeidx]));
    g_leaderboards[freeidx].used = 1;
    snprintf(g_leaderboards[freeidx].name, 128, "%s", name);
    return &g_leaderboards[freeidx];
}

static uint64_t lb_handle_of(struct leaderboard *lb)
{
    return (uint64_t)(lb - g_leaderboards) + 1;
}
static struct leaderboard *lb_from_handle(uint64_t h)
{
    if (!h || h > MAX_LEADERBOARDS) return NULL;
    struct leaderboard *lb = &g_leaderboards[h - 1];
    return lb->used ? lb : NULL;
}

static uint64_t stats_FindOrCreateLeaderboard_impl(void *self, const char *name, int sort, int display)
{
    (void)self; (void)sort; (void)display;
    trace_iface_arg("ISteamUserStats::FindOrCreateLeaderboard", name ? name : "(null)");
    struct st_lb_find res;
    memset(&res, 0, sizeof(res));
    if (!name) return queue_call_result_event(1104, &res, sizeof(res));
    struct leaderboard *lb = lb_find_or_create(name, 1);
    if (lb) {
        res.handle = lb_handle_of(lb);
        res.found = 1;
    }
    return queue_call_result_event(1104, &res, sizeof(res));
}
static uint64_t stats_FindLeaderboard_impl(void *self, const char *name)
{
    (void)self;
    trace_iface_arg("ISteamUserStats::FindLeaderboard", name ? name : "(null)");
    struct st_lb_find res;
    memset(&res, 0, sizeof(res));
    if (name) {
        struct leaderboard *lb = lb_find_or_create(name, 0);
        if (lb) {
            res.handle = lb_handle_of(lb);
            res.found = 1;
        }
    }
    return queue_call_result_event(1104, &res, sizeof(res));
}
static const char *stats_GetLeaderboardName_impl(void *self, uint64_t h)
{
    (void)self;
    struct leaderboard *lb = lb_from_handle(h);
    return lb ? lb->name : "";
}
static int stats_GetLeaderboardEntryCount_impl(void *self, uint64_t h)
{
    (void)self;
    struct leaderboard *lb = lb_from_handle(h);
    return lb ? lb->count : 0;
}

#define MAX_LB_DOWNLOADS 16
struct lb_download { int used; uint64_t lb; int start; };
static struct lb_download g_lb_downloads[MAX_LB_DOWNLOADS];

static uint64_t stats_DownloadLeaderboardEntries_impl(void *self, uint64_t h, int req, int start, int end)
{
    (void)self; (void)req;
    trace_iface("ISteamUserStats::DownloadLeaderboardEntries");
    struct st_lb_downloaded res;
    memset(&res, 0, sizeof(res));
    struct leaderboard *lb = lb_from_handle(h);
    res.handle = h;
    if (!lb) return queue_call_result_event(1105, &res, sizeof(res));
    int count = end - start + 1;
    if (count < 0) count = 0;
    if (count > lb->count - start) count = lb->count - start;
    if (count < 0) count = 0;
    for (int i = 0; i < MAX_LB_DOWNLOADS; ++i) {
        if (!g_lb_downloads[i].used) {
            g_lb_downloads[i].used = 1;
            g_lb_downloads[i].lb = h;
            g_lb_downloads[i].start = start;
            res.entries = (uint64_t)(i + 1);
            break;
        }
    }
    res.count = count;
    return queue_call_result_event(1105, &res, sizeof(res));
}

static int stats_GetDownloadedLeaderboardEntry_impl(void *self, uint64_t dlhandle, int index, void *entry, int32_t *details, int maxdetails)
{
    (void)self; (void)details; (void)maxdetails;
    struct { uint64_t steamid; int32_t rank; int32_t score; int32_t cdetails; uint64_t ugc; } *e = entry;
    if (!dlhandle || dlhandle > MAX_LB_DOWNLOADS) return 0;
    struct lb_download *dl = &g_lb_downloads[dlhandle - 1];
    if (!dl->used || !e) return 0;
    struct leaderboard *lb = lb_from_handle(dl->lb);
    if (!lb) return 0;
    int idx = dl->start + index;
    if (idx < 0 || idx >= lb->count) return 0;
    e->steamid = lb->entries[idx].steamid;
    e->rank = idx + 1;
    e->score = lb->entries[idx].score;
    e->cdetails = 0;
    e->ugc = 0;
    return 1;
}

static uint64_t stats_UploadLeaderboardScore_impl(void *self, uint64_t h, int method, int32_t score, const int32_t *details, int ndetails)
{
    (void)self; (void)method; (void)details; (void)ndetails;
    trace_iface("ISteamUserStats::UploadLeaderboardScore");
    struct st_lb_uploaded res;
    memset(&res, 0, sizeof(res));
    struct leaderboard *lb = lb_from_handle(h);
    res.handle = h;
    res.score = score;
    if (!lb) return queue_call_result_event(1106, &res, sizeof(res));
    int found = -1;
    for (int i = 0; i < lb->count; ++i)
        if (lb->entries[i].steamid == 0x0110000100000001ULL) { found = i; break; }
    res.rank_prev = found >= 0 ? found + 1 : 0;
    int better = found < 0 || score > lb->entries[found].score;
    if (found < 0 && lb->count < 16) {
        lb->entries[lb->count].steamid = 0x0110000100000001ULL;
        lb->entries[lb->count].score = score;
        ++lb->count;
        res.changed = 1;
    } else if (found >= 0 && better) {
        lb->entries[found].score = score;
        res.changed = 1;
    }
    res.rank_new = res.changed ? 1 : (res.rank_prev ? res.rank_prev : 1);
    res.success = 1;
    return queue_call_result_event(1106, &res, sizeof(res));
}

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
    stats_vt[0]=(void*)stats_RequestCurrentStats_impl; stats_vt[1]=(void*)stats_GetStatInt; stats_vt[2]=(void*)stats_GetStatFloat; stats_vt[3]=(void*)stats_SetStatInt; stats_vt[4]=(void*)stats_SetStatFloat; stats_vt[6]=(void*)stats_GetAchievement_impl; stats_vt[7]=(void*)stats_SetAchievement_impl; stats_vt[8]=(void*)stats_ClearAchievement_impl; stats_vt[9]=(void*)stats_GetAchievementAndUnlockTime_impl; stats_vt[10]=(void*)stats_StoreStats_impl; stats_vt[12]=(void*)stats_empty_string; stats_vt[14]=(void*)stats_GetNumAchievements_impl; stats_vt[15]=(void*)stats_empty_string; stats_vt[21]=(void*)stats_ResetAllStats_impl; stats_vt[22]=(void*)stats_FindOrCreateLeaderboard_impl; stats_vt[23]=(void*)stats_FindLeaderboard_impl; stats_vt[24]=(void*)stats_GetLeaderboardName_impl; stats_vt[25]=(void*)stats_GetLeaderboardEntryCount_impl; stats_vt[28]=(void*)stats_DownloadLeaderboardEntries_impl; stats_vt[30]=(void*)stats_GetDownloadedLeaderboardEntry_impl; stats_vt[31]=(void*)stats_UploadLeaderboardScore_impl;
    net_vt[1]=(void*)net_IsP2PPacketAvailable;
    mm_vt[0]=(void*)mm_GetFavoriteGameCount; mm_vt[12]=(void*)steam_id_return_stub; mm_vt[17]=(void*)mm_GetNumLobbyMembers; mm_vt[18]=(void*)steam_id_return_stub; mm_vt[19]=(void*)mm_empty_string; mm_vt[24]=(void*)mm_empty_string; mm_vt[32]=(void*)mm_GetLobbyMemberLimit; mm_vt[35]=(void*)steam_id_return_stub;
    remote_vt[0]=(void*)remote_FileWrite; remote_vt[1]=(void*)remote_FileRead; remote_vt[2]=(void*)remote_FileForget; remote_vt[3]=(void*)remote_FileDelete; remote_vt[5]=(void*)remote_SetSyncPlatforms; remote_vt[10]=(void*)remote_FileExists; remote_vt[11]=(void*)remote_FilePersisted; remote_vt[12]=(void*)remote_GetFileSize; remote_vt[13]=(void*)remote_GetFileTimestamp; remote_vt[14]=(void*)remote_GetSyncPlatforms; remote_vt[15]=(void*)remote_GetFileCount; remote_vt[16]=(void*)remote_GetFileNameAndSize; remote_vt[17]=(void*)remote_GetQuota; remote_vt[18]=(void*)remote_IsCloudEnabledForAccount; remote_vt[19]=(void*)remote_IsCloudEnabledForApp; remote_vt[20]=(void*)remote_SetCloudEnabledForApp; remote_vt[25]=(void*)remote_GetCachedUGCCount;
    remote_vt[21]=(void*)remote_UGCDownload; remote_vt[33]=(void*)remote_PublishWorkshopFile; remote_vt[34]=(void*)remote_CreatePublishedFileUpdateRequest; remote_vt[35]=(void*)remote_UpdatePublishedFileFile; remote_vt[36]=(void*)remote_UpdatePublishedFilePreviewFile; remote_vt[37]=(void*)remote_UpdatePublishedFileTitle; remote_vt[38]=(void*)remote_UpdatePublishedFileDescription; remote_vt[39]=(void*)remote_UpdatePublishedFileVisibility; remote_vt[40]=(void*)remote_UpdatePublishedFileTags; remote_vt[41]=(void*)remote_CommitPublishedFileUpdate; remote_vt[42]=(void*)remote_GetPublishedFileDetails; remote_vt[43]=(void*)remote_DeletePublishedFile; remote_vt[44]=(void*)remote_EnumerateUserPublishedFiles; remote_vt[45]=(void*)remote_SubscribePublishedFile; remote_vt[46]=(void*)remote_EnumerateUserSubscribedFiles; remote_vt[47]=(void*)remote_UnsubscribePublishedFile; remote_vt[48]=(void*)remote_UpdatePublishedFileSetChangeDescription; remote_vt[54]=(void*)remote_SetUserPublishedFileAction; remote_vt[55]=(void*)remote_EnumeratePublishedFilesByUserAction;
    remote_vt[27]=(void*)remote_GetFileListFromServer; remote_vt[28]=(void*)remote_FileFetch; remote_vt[29]=(void*)remote_FilePersist; remote_vt[30]=(void*)remote_SynchronizeToClient; remote_vt[31]=(void*)remote_SynchronizeToServer; remote_vt[32]=(void*)remote_ResetFileRequestState;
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

typedef void (*run_callback_fn)(void *object, void *param);
typedef void (*run_call_result_fn)(void *object, void *param, int io_failure, uint32_t call_low, uint32_t call_high);

void SteamAPI_RunCallbacks(void)
{
    for (;;) {
        struct pending_event ev;
        pthread_mutex_lock(&g_lock);
        if (!g_pending_event_count) {
            pthread_mutex_unlock(&g_lock);
            break;
        }
        ev = g_pending_events[0];
        memmove(&g_pending_events[0], &g_pending_events[1], sizeof(g_pending_events[0]) * (g_pending_event_count - 1));
        --g_pending_event_count;
        pthread_mutex_unlock(&g_lock);

        if (ev.is_call_result) {
            void *object = NULL;
            pthread_mutex_lock(&g_lock);
            for (size_t i = 0; i < g_call_result_count; ++i) {
                if (g_call_results[i].call == ev.call) {
                    object = g_call_results[i].object;
                    g_call_results[i] = g_call_results[g_call_result_count - 1];
                    --g_call_result_count;
                    break;
                }
            }
            pthread_mutex_unlock(&g_lock);
            if (object) {
                void **vt = *(void ***)object;
                if (vt && vt[1]) {
                    run_call_result_fn run = (run_call_result_fn)vt[1];
                    run(object, ev.data, 0, (uint32_t)ev.call, (uint32_t)(ev.call >> 32));
                }
            }
        } else {
            void *objects[MAX_CALLBACKS];
            size_t count = 0;
            pthread_mutex_lock(&g_lock);
            for (size_t i = 0; i < g_callback_count && count < MAX_CALLBACKS; ++i) {
                if (g_callbacks[i].type == ev.type)
                    objects[count++] = g_callbacks[i].object;
            }
            pthread_mutex_unlock(&g_lock);
            for (size_t i = 0; i < count; ++i) {
                void **vt = *(void ***)objects[i];
                if (vt && vt[0])
                    ((run_callback_fn)vt[0])(objects[i], ev.data);
            }
        }
    }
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
        ((create_fn_t)u[0])(&u[2]);
    }
    if (trace_enabled()) {
        char args[128];
        snprintf(args, sizeof(args), "%p iface=%p", context, u ? (void *)u[2] : NULL);
        trace2("SteamInternal_ContextInit", args, u ? (long)&u[1] : 0);
    }
    return u ? (void *)&u[2] : NULL;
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
