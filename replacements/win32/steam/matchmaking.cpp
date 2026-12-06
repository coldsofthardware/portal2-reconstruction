// File-backed multi-process lobby backend.
//
// The earlier single-user design kept lobbies in per-process memory, which made
// lobby-based co-op impossible: two game instances could never see each other.
// Every piece of shared state now lives under steam_fake_lobbies/<id>/ so any
// instance on the host observes the same lobby world:
//
//   steam_fake_lobbies/
//     counter                       id allocator, flock-serialized
//     <lobbyid>/
//       meta                        type max_members owner joinable has_server ip port server_id
//       members                     one steamid per line
//       lock                        flock target for read-modify-write mutations
//       data/<keyenc>               lobby key-value pairs (atomic tmp+rename writes)
//       memberdata/<userid>/<keyenc> per-member key-value pairs
//       chat/<seq>                  binary entries: u64 user + u32 len + payload bytes
//
// Keys are percent-encoded for filesystem safety. Cross-instance change
// notification works through a pump-hooked watcher: each process fingerprints
// the lobbies it belongs to (members, data, chat, server fields) and fires the
// ordinary lobby callbacks (505/506/507/509) locally when remote instances
// mutate the files. Local mutations update the fingerprint cache immediately
// so a process never re-notifies itself.
//
// Stale members after a crash are currently accepted — documented limitation.

#include "async.hpp"
#include "vtables.hpp"
#include "storage.hpp"
#include "platform/windows.hpp"

#include <algorithm>
#include <atomic>

#include <cstdio>
#include <cstring>
#include <cstdlib>
#include <filesystem>
#include <fstream>
#include <sstream>
#include <map>
#include <mutex>
#include <optional>
#include <set>
#include <string>
#include <chrono>
#include <thread>
#include <vector>

namespace steam {
namespace {

bool tracing() {
    return std::getenv("STEAM_FAKE_TRACE") != nullptr;
}

#define TRACE(...)                                     \
    do {                                               \
        if (tracing()) {                               \
            std::fprintf(stderr, "[mm] " __VA_ARGS__); \
            std::fprintf(stderr, "\n");                \
        }                                              \
    } while (0)

namespace fs = std::filesystem;

#if defined(_WIN32)
#pragma pack(push, 8)
#else
#pragma pack(push, 4)
#endif
struct LobbyEnter {
    std::uint64_t lobby;
    std::uint32_t permissions;
    bool locked;
    std::uint32_t response;
};
struct LobbyCreated {
    std::int32_t result;
    std::uint64_t lobby;
};
struct LobbyDataUpdate {
    std::uint64_t lobby;
    std::uint64_t member;
    std::uint8_t success;
};
struct LobbyChatUpdate {
    std::uint64_t lobby;
    std::uint64_t changed;
    std::uint64_t making_change;
    std::uint32_t state_change;
};
struct LobbyChatMsg {
    std::uint64_t lobby;
    std::uint64_t user;
    std::uint8_t entry_type;
    std::uint32_t chat_id;
};
struct LobbyGameCreated {
    std::uint64_t lobby;
    std::uint64_t server;
    std::uint32_t ip;
    std::uint16_t port;
};
struct GameLobbyJoinRequested {
    std::uint64_t lobby;
    std::uint64_t friend_id;
};
struct LobbyMatchList {
    std::uint32_t count;
};
#pragma pack(pop)

constexpr std::int32_t result_ok = 1;
constexpr std::uint32_t enter_success = 1;
constexpr std::uint32_t enter_does_not_exist = 6;
constexpr std::uint32_t state_entered = 0x0001;
constexpr std::uint32_t state_left = 0x0002;
constexpr std::uint8_t chat_entry_message = 1;

// ---------------------------------------------------------------------------
// store primitives

fs::path lobby_root() { return fs::path{"steam_fake_lobbies"}; }
fs::path lobby_dir(std::uint64_t id) { return lobby_root() / std::to_string(id); }

std::string key_encode(const char *key) {
    std::string out;
    for (const unsigned char *p = reinterpret_cast<const unsigned char *>(key); *p; ++p) {
        const bool safe = (*p >= 'a' && *p <= 'z') || (*p >= 'A' && *p <= 'Z') ||
                          (*p >= '0' && *p <= '9') || *p == '_' || *p == '-' || *p == '.';
        if (safe) {
            out.push_back(static_cast<char>(*p));
        } else {
            char hex[4];
            std::snprintf(hex, sizeof(hex), "%%%02X", *p);
            out += hex;
        }
    }
    return out.empty() ? "_" : out;
}

std::string key_decode(const std::string &encoded) {
    std::string out;
    for (std::size_t i = 0; i < encoded.size(); ++i) {
        if (encoded[i] == '%' && i + 2 < encoded.size()) {
            out.push_back(static_cast<char>(std::strtoul(encoded.substr(i + 1, 2).c_str(), nullptr, 16)));
            i += 2;
        } else {
            out.push_back(encoded[i]);
        }
    }
    return out;
}

bool atomic_write(const fs::path &path, const std::string &content) {
    return storage::write(path, content.data(), content.size());
}

// RAII byte-range lock on a small lock file. Serializes read-modify-write
// sequences across processes on the host.
class FileLock {
public:
    explicit FileLock(const fs::path &path) {
        std::error_code error;
        fs::create_directories(path.parent_path(), error);
        handle_ = CreateFileW(path.c_str(), GENERIC_READ | GENERIC_WRITE,
                              FILE_SHARE_READ | FILE_SHARE_WRITE | FILE_SHARE_DELETE,
                              nullptr, OPEN_ALWAYS, FILE_ATTRIBUTE_NORMAL, nullptr);
        if (handle_ == INVALID_HANDLE_VALUE)
            return;
        locked_ = LockFileEx(handle_, LOCKFILE_EXCLUSIVE_LOCK, 0, 1, 0, &overlapped_) != 0;
    }
    ~FileLock() {
        if (locked_)
            UnlockFileEx(handle_, 0, 1, 0, &overlapped_);
        if (handle_ != INVALID_HANDLE_VALUE)
            CloseHandle(handle_);
    }
    FileLock(const FileLock &) = delete;
    FileLock &operator=(const FileLock &) = delete;
    bool held() const { return locked_; }
private:
    HANDLE handle_ = INVALID_HANDLE_VALUE;
    OVERLAPPED overlapped_{};
    bool locked_ = false;
};

struct LobbyLock {
    explicit LobbyLock(std::uint64_t id) : lock(lobby_dir(id) / "lock") {}
    bool held() const { return lock.held(); }
private:
    FileLock lock;
};

struct Meta {
    bool exists = false;
    int type = 0;
    int max_members = 250;
    std::uint64_t owner = 0;
    bool joinable = true;
    bool has_server = false;
    std::uint32_t server_ip = 0;
    std::uint16_t server_port = 0;
    std::uint64_t server_id = 0;
};

Meta read_meta(std::uint64_t id) {
    Meta meta{};
    std::ifstream file(lobby_dir(id) / "meta");
    if (!file)
        return meta;
    int joinable = 1, has_server = 0;
    unsigned ip = 0, port = 0;
    std::uint64_t server = 0;
    if (file >> meta.type >> meta.max_members >> meta.owner >> joinable >> has_server >> ip >> port >> server) {
        meta.exists = true;
        meta.joinable = joinable != 0;
        meta.has_server = has_server != 0;
        meta.server_ip = static_cast<std::uint32_t>(ip);
        meta.server_port = static_cast<std::uint16_t>(port);
        meta.server_id = server;
    }
    return meta;
}

bool write_meta(std::uint64_t id, const Meta &meta) {
    char line[256];
    std::snprintf(line, sizeof(line), "%d %d %llu %d %d %u %u %llu\n",
                  meta.type, meta.max_members,
                  static_cast<unsigned long long>(meta.owner),
                  meta.joinable ? 1 : 0, meta.has_server ? 1 : 0,
                  meta.server_ip, meta.server_port,
                  static_cast<unsigned long long>(meta.server_id));
    return atomic_write(lobby_dir(id) / "meta", line);
}

std::optional<std::string> read_text_shared(const fs::path &path) {
#if defined(_WIN32)
    // Readers must permit replacement/delete. MSVC iostreams do not expose
    // FILE_SHARE_DELETE, and without it a scan can both fail during an atomic
    // install and block another process's install from completing.
    for (int attempt = 0; attempt < 20; ++attempt) {
        const HANDLE handle = CreateFileW(path.c_str(), GENERIC_READ,
                                          FILE_SHARE_READ | FILE_SHARE_WRITE | FILE_SHARE_DELETE,
                                          nullptr, OPEN_EXISTING, FILE_ATTRIBUTE_NORMAL, nullptr);
        if (handle == INVALID_HANDLE_VALUE) {
            const DWORD error = GetLastError();
            if (error == ERROR_FILE_NOT_FOUND || error == ERROR_PATH_NOT_FOUND)
                return std::nullopt;
            if (error != ERROR_SHARING_VIOLATION && error != ERROR_LOCK_VIOLATION && error != ERROR_DELETE_PENDING)
                return std::nullopt;
            std::this_thread::sleep_for(std::chrono::milliseconds(1));
            continue;
        }
        std::string content;
        char buffer[4096];
        DWORD count = 0;
        while (ReadFile(handle, buffer, sizeof(buffer), &count, nullptr) && count)
            content.append(buffer, count);
        CloseHandle(handle);
        return content;
    }
    return std::nullopt;
#else
    std::ifstream file(path, std::ios::binary);
    if (!file)
        return std::nullopt;
    return std::string(std::istreambuf_iterator<char>(file), std::istreambuf_iterator<char>());
#endif
}

std::vector<std::uint64_t> read_members(std::uint64_t id) {
    std::vector<std::uint64_t> members;
    const auto content = read_text_shared(lobby_dir(id) / "members");
    if (!content)
        return members;
    std::istringstream file(*content);
    std::uint64_t member;
    while (file >> member)
        members.push_back(member);
    return members;
}

bool write_members(std::uint64_t id, const std::vector<std::uint64_t> &members) {
    std::string content;
    for (const auto member : members) {
        content += std::to_string(member);
        content += '\n';
    }
    return atomic_write(lobby_dir(id) / "members", content);
}

bool member_of(const std::vector<std::uint64_t> &members, std::uint64_t user) {
    for (const auto member : members)
        if (member == user)
            return true;
    return false;
}

fs::path heartbeat_path(std::uint64_t lobby, std::uint64_t member) {
    return lobby_dir(lobby) / "heartbeats" / std::to_string(member);
}

void touch_heartbeat(std::uint64_t lobby, std::uint64_t member) {
    const fs::path path = heartbeat_path(lobby, member);
    std::error_code error;
    bool write = !fs::exists(path, error);
    if (!write) {
        const auto modified = fs::last_write_time(path, error);
        if (!error && fs::file_time_type::clock::now() - modified > std::chrono::seconds(2))
            write = true;
    }
    if (write)
        atomic_write(path, "1");
}

bool lobby_session_ready(std::uint64_t lobby) {
    std::ifstream file(lobby_dir(lobby) / "data" / key_encode("game:state"));
    std::string value;
    return static_cast<bool>(file >> value) && !value.empty();
}

void prune_stale_members(std::uint64_t lobby, std::vector<std::uint64_t> &members) {
    // Crashed processes cannot run LeaveLobby. Members heartbeat themselves while
    // alive; remove only files old enough that a just-created join cannot be
    // mistaken for a crashed stale member. Reread under the lobby lock so pruning
    // cannot overwrite a join that completed after the unlocked snapshot.
    LobbyLock lock(lobby);
    members = read_members(lobby);
    const auto now = fs::file_time_type::clock::now();
    std::error_code error;
    const auto members_modified = fs::last_write_time(lobby_dir(lobby) / "members", error);
    bool changed = false;
    for (auto it = members.begin(); it != members.end();) {
        const std::uint64_t member = *it;
        if (member == local_id.value) {
            ++it;
            continue;
        }
        const fs::path heartbeat = heartbeat_path(lobby, member);
        const bool exists = fs::exists(heartbeat, error);
        bool stale = false;
        if (exists) {
            const auto modified = fs::last_write_time(heartbeat, error);
            stale = !error && now - modified > std::chrono::seconds(12);
        } else if (!error && now - members_modified > std::chrono::seconds(12)) {
            stale = true;
        }
        if (stale) {
            it = members.erase(it);
            changed = true;
        } else {
            ++it;
        }
    }
    if (changed)
        write_members(lobby, members);
}

std::uint64_t allocate_lobby_id() {
    std::error_code error;
    fs::create_directories(lobby_root(), error);
    const fs::path counter = lobby_root() / "counter";
    FileLock counter_lock(lobby_root() / "counter.lock");
    if (!counter_lock.held())
        return 0;
    std::uint64_t next = 1;
    {
        std::ifstream file(counter);
        file >> next;
    }
    {
        std::ofstream file(counter, std::ios::trunc);
        file << (next + 1) << '\n';
    }
    // Chat-account-type lobby steam id: universe 1, type chat (4), lobby instance flag.
    return (1ULL << 56) | (4ULL << 52) | 0x40000ULL | (next & 0xfffff);
}

std::vector<std::uint64_t> list_lobbies() {
    std::vector<std::uint64_t> ids;
    std::error_code error;
    if (!fs::exists(lobby_root(), error))
        return ids;
    for (const auto &entry : fs::directory_iterator(lobby_root(), error)) {
        if (!entry.is_directory())
            continue;
        const std::uint64_t id = std::strtoull(entry.path().filename().string().c_str(), nullptr, 10);
        if (!id)
            continue;
        if (read_meta(id).exists)
            ids.push_back(id);
    }
    std::sort(ids.begin(), ids.end());
    return ids;
}

void destroy_lobby(std::uint64_t id) {
    std::error_code error;
    fs::remove_all(lobby_dir(id), error);
}

// lobby data helpers — return values must outlive the call, so they rotate
// through a thread-local ring of backing strings.
const char *ring(const std::string &value) {
    constexpr std::size_t slots = 16;
    thread_local std::string backing[slots];
    thread_local std::size_t next = 0;
    backing[next] = value;
    const char *out = backing[next].c_str();
    next = (next + 1) % slots;
    return out;
}

std::string read_value(const fs::path &path) {
    std::ifstream file(path, std::ios::binary);
    if (!file)
        return {};
    return std::string(std::istreambuf_iterator<char>(file), std::istreambuf_iterator<char>());
}

// ---------------------------------------------------------------------------
// cross-instance watcher

struct Observed {
    std::vector<std::uint64_t> members;
    std::string data_fingerprint;
    std::size_t chat_count = 0;
    bool has_server = false;
    bool initialized = false;
};

std::mutex watch_mutex;
std::map<std::uint64_t, Observed> observed;

std::string fingerprint_tree(const fs::path &root) {
    std::string fingerprint;
    std::error_code error;
    if (!fs::exists(root, error))
        return fingerprint;
    std::vector<std::string> entries;
    for (const auto &entry : fs::recursive_directory_iterator(root, error)) {
        if (!entry.is_regular_file())
            continue;
        if (entry.path().filename().string().rfind("tmp_", 0) == 0)
            continue;
        const auto modified = fs::last_write_time(entry.path(), error);
        entries.push_back(entry.path().filename().string() + "=" +
                          std::to_string(entry.file_size(error)) + ":" +
                          std::to_string(modified.time_since_epoch().count()));
    }
    std::sort(entries.begin(), entries.end());
    for (const auto &entry : entries) {
        fingerprint += entry;
        fingerprint += ';';
    }
    return fingerprint;
}

std::size_t count_chat(const fs::path &root) {
    std::error_code error;
    if (!fs::exists(root, error))
        return 0;
    std::size_t count = 0;
    for (const auto &entry : fs::directory_iterator(root, error))
        if (entry.is_regular_file() && entry.path().filename().string().rfind("tmp_", 0) != 0)
            ++count;
    return count;
}

void seed_observed(std::uint64_t id, const std::vector<std::uint64_t> &members) {
    std::lock_guard lock(watch_mutex);
    Observed state{};
    state.members = members;
    state.data_fingerprint = fingerprint_tree(lobby_dir(id) / "data") +
                             fingerprint_tree(lobby_dir(id) / "memberdata");
    state.chat_count = count_chat(lobby_dir(id) / "chat");
    state.has_server = read_meta(id).has_server;
    state.initialized = true;
    observed[id] = state;
}

fs::path invite_root() { return fs::path{"steam_fake_invites"}; }

void scan_invites() {
    // Without a Steam overlay there is no invite acceptance UI. The offline
    // backend therefore accepts delivered invites automatically unless the
    // operator explicitly disables that semantic deviation.
    if (const char *disabled = std::getenv("STEAM_FAKE_INVITE_AUTO_ACCEPT"))
        if (!std::strcmp(disabled, "0"))
            return;
    const fs::path inbox = invite_root() / std::to_string(local_id.value);
    std::error_code error;
    if (!fs::exists(inbox, error))
        return;
    std::vector<fs::path> delivered;
    for (const auto &entry : fs::directory_iterator(inbox, error)) {
        if (!entry.is_regular_file())
            continue;
        const std::uint64_t lobby = std::strtoull(entry.path().filename().string().c_str(), nullptr, 10);
        if (!lobby || !read_meta(lobby).exists)
            continue;
        std::uint64_t inviter = 0;
        {
            std::ifstream file(entry.path(), std::ios::binary);
            file >> inviter;
        }
        if (auto event = async::Event::broadcast(333))
            event->publish(GameLobbyJoinRequested{lobby, inviter});
        if (tracing())
            std::fprintf(stderr, "[mm] invite auto-accepted: %llx from %llx\n",
                         static_cast<unsigned long long>(lobby),
                         static_cast<unsigned long long>(inviter));
        delivered.push_back(entry.path());
    }
    for (const auto &path : delivered)
        fs::remove(path, error);
}

void scan() {
    scan_invites();
    std::vector<std::uint64_t> ids = list_lobbies();
    std::lock_guard lock(watch_mutex);
    for (const auto id : ids) {
        auto members = read_members(id);
        prune_stale_members(id, members);
        const bool ours = member_of(members, local_id.value);
        if (ours)
            touch_heartbeat(id, local_id.value);
        auto it = observed.find(id);
        if (!ours) {
            // A valid lobby always has an owner. An empty/unreadable snapshot is
            // usually an atomic-install race, not proof that we left; retaining
            // the baseline is what lets the next scan still report the join.
            if (members.empty() && it != observed.end())
                continue;
            if (it != observed.end())
                observed.erase(it);
            continue;
        }
        if (it == observed.end()) {
            // First sight: adopt current state as the baseline so history
            // does not replay. Join/leave callbacks for ourselves already
            // fired locally in JoinLobby/CreateLobby.
            Observed baseline{};
            baseline.members = members;
            baseline.data_fingerprint = fingerprint_tree(lobby_dir(id) / "data") +
                                        fingerprint_tree(lobby_dir(id) / "memberdata");
            baseline.chat_count = count_chat(lobby_dir(id) / "chat");
            baseline.has_server = read_meta(id).has_server;
            baseline.initialized = true;
            observed[id] = baseline;
            continue;
        }
        Observed &state = it->second;
        // membership deltas
        for (const auto member : members) {
            if (!member_of(state.members, member)) {
                if (auto event = async::Event::broadcast(506))
                    event->publish(LobbyChatUpdate{id, member, member, state_entered});
                if (tracing())
                    std::fprintf(stderr, "[mm] watch: %llx joined %llx\n",
                                 static_cast<unsigned long long>(member),
                                 static_cast<unsigned long long>(id));
            }
        }
        for (const auto member : state.members) {
            if (!member_of(members, member)) {
                if (auto event = async::Event::broadcast(506))
                    event->publish(LobbyChatUpdate{id, member, member, state_left});
                if (tracing())
                    std::fprintf(stderr, "[mm] watch: %llx left %llx\n",
                                 static_cast<unsigned long long>(member),
                                 static_cast<unsigned long long>(id));
            }
        }
        state.members = members;
        // data fingerprint deltas
        const std::string fingerprint = fingerprint_tree(lobby_dir(id) / "data") +
                                        fingerprint_tree(lobby_dir(id) / "memberdata");
        if (fingerprint != state.data_fingerprint) {
            state.data_fingerprint = fingerprint;
            if (auto event = async::Event::broadcast(505))
                event->publish(LobbyDataUpdate{id, id, 1});
        }
        // chat growth
        const std::size_t chat = count_chat(lobby_dir(id) / "chat");
        if (chat > state.chat_count) {
            // read the new entries in order to attribute them
            std::vector<std::string> entries;
            std::error_code error;
            for (const auto &entry : fs::directory_iterator(lobby_dir(id) / "chat", error))
                if (entry.is_regular_file() && entry.path().filename().string().rfind("tmp_", 0) != 0)
                    entries.push_back(entry.path().filename().string());
            std::sort(entries.begin(), entries.end());
            for (std::size_t index = state.chat_count; index < chat && index < entries.size(); ++index) {
                std::ifstream file(lobby_dir(id) / "chat" / entries[index], std::ios::binary);
                std::uint64_t user = 0;
                file.read(reinterpret_cast<char *>(&user), 8);
                if (auto event = async::Event::broadcast(507))
                    event->publish(LobbyChatMsg{id, user, chat_entry_message, static_cast<std::uint32_t>(index)});
            }
            state.chat_count = chat;
        }
        // game server appearance
        const Meta meta = read_meta(id);
        if (meta.has_server && !state.has_server) {
            if (auto event = async::Event::broadcast(509))
                event->publish(LobbyGameCreated{id, meta.server_id, meta.server_ip, meta.server_port});
            if (tracing())
                std::fprintf(stderr, "[mm] watch: game server appeared in %llx\n",
                             static_cast<unsigned long long>(id));
        }
        state.has_server = meta.has_server;
    }
}

// After a local mutation, adopt the post-write state so the watcher does not
// re-notify us about our own change.
void adopt(std::uint64_t id) {
    std::lock_guard lock(watch_mutex);
    auto it = observed.find(id);
    if (it == observed.end())
        return;
    it->second.members = read_members(id);
    it->second.data_fingerprint = fingerprint_tree(lobby_dir(id) / "data") +
                                  fingerprint_tree(lobby_dir(id) / "memberdata");
    it->second.chat_count = count_chat(lobby_dir(id) / "chat");
    it->second.has_server = read_meta(id).has_server;
}

struct PollerRegistration {
    PollerRegistration() { async::register_poller(scan); }
};
PollerRegistration poller_registration;

void broadcast_data_update(std::uint64_t lobby, std::uint64_t member) {
    if (auto event = async::Event::broadcast(505))
        event->publish(LobbyDataUpdate{lobby, member, 1});
}

void broadcast_chat_update(std::uint64_t lobby, std::uint64_t changed, std::uint32_t state) {
    if (auto event = async::Event::broadcast(506))
        event->publish(LobbyChatUpdate{lobby, changed, local_id.value, state});
}

}  // namespace

Call Matchmaking009::RequestLobbyList() {
    TRACE("RequestLobbyList");
    auto event = async::Event::result(510);
    if (!event)
        return 0;
    LobbyMatchList reply{};
    std::uint32_t count = 0;
    for (const auto id : list_lobbies()) {
        const Meta meta = read_meta(id);
        if (meta.exists && meta.type != 0)
            ++count;
    }
    reply.count = count;
    return event->publish(reply);
}

SteamId Matchmaking009::GetLobbyByIndex(int index) {
    std::vector<std::uint64_t> visible;
    for (const auto id : list_lobbies()) {
        const Meta meta = read_meta(id);
        if (meta.exists && meta.type != 0)
            visible.push_back(id);
    }
    if (index < 0 || index >= static_cast<int>(visible.size()))
        return SteamId{0};
    return SteamId{visible[static_cast<std::size_t>(index)]};
}

Call Matchmaking009::CreateLobby(int type, int max_members) {
    TRACE("CreateLobby type=%d max=%d", type, max_members);
    auto event = async::Event::result(513);
    if (!event)
        return 0;
    const std::uint64_t id = allocate_lobby_id();
    if (!id)
        return event->publish(LobbyCreated{0, 0});
    {
        LobbyLock lock(id);
        Meta meta{};
        meta.exists = true;
        meta.type = type;
        meta.max_members = max_members > 0 ? max_members : 250;
        meta.owner = local_id.value;
        meta.joinable = true;
        write_meta(id, meta);
        write_members(id, {local_id.value});
        touch_heartbeat(id, local_id.value);
    }
    seed_observed(id, {local_id.value});
    if (auto enter = async::Event::broadcast(504))
        enter->publish(LobbyEnter{id, 0, type == 0, enter_success});
    return event->publish(LobbyCreated{result_ok, id});
}

Call Matchmaking009::JoinLobby(SteamId steam_id) {
    TRACE("JoinLobby id=%llx", (unsigned long long)steam_id.value);
    auto event = async::Event::result(504);
    if (!event)
        return 0;
    const std::uint64_t id = steam_id.value;
    // Same-host joins are much faster than real Steam network delivery. Give the
    // owner a short bounded window to finish initial lobby metadata before a
    // client can compress the join handshake into the owner's setup path.
    for (int attempt = 0; attempt < 50 && !lobby_session_ready(id); ++attempt)
        std::this_thread::sleep_for(std::chrono::milliseconds(10));
    Meta meta{};
    std::vector<std::uint64_t> members;
    {
        LobbyLock lock(id);
        meta = read_meta(id);
        if (!meta.exists) {
            if (auto enter = async::Event::broadcast(504))
                enter->publish(LobbyEnter{id, 0, false, enter_does_not_exist});
            return event->publish(LobbyEnter{id, 0, false, enter_does_not_exist});
        }
        members = read_members(id);
        if (!member_of(members, local_id.value)) {
            if (static_cast<int>(members.size()) >= meta.max_members) {
                if (auto enter = async::Event::broadcast(504))
                    enter->publish(LobbyEnter{id, 0, false, 3});
                return event->publish(LobbyEnter{id, 0, false, 3});
            }
            members.push_back(local_id.value);
            if (!write_members(id, members)) {
                if (auto enter = async::Event::broadcast(504))
                    enter->publish(LobbyEnter{id, 0, false, 2});
                return event->publish(LobbyEnter{id, 0, false, 2});
            }
            touch_heartbeat(id, local_id.value);
            broadcast_chat_update(id, local_id.value, state_entered);
        }
    }
    seed_observed(id, members);
    if (auto enter = async::Event::broadcast(504))
        enter->publish(LobbyEnter{id, 0, meta.type == 0, enter_success});
    return event->publish(LobbyEnter{id, 0, meta.type == 0, enter_success});
}

void Matchmaking009::LeaveLobby(SteamId steam_id) {
    TRACE("LeaveLobby id=%llx", (unsigned long long)steam_id.value);
    const std::uint64_t id = steam_id.value;
    bool destroy = false;
    {
        LobbyLock lock(id);
        auto members = read_members(id);
        for (auto it = members.begin(); it != members.end(); ++it) {
            if (*it == local_id.value) {
                members.erase(it);
                write_members(id, members);
                broadcast_chat_update(id, local_id.value, state_left);
                break;
            }
        }
        destroy = members.empty();
    }
    {
        std::lock_guard lock(watch_mutex);
        observed.erase(id);
    }
    if (destroy)
        destroy_lobby(id);
}

bool Matchmaking009::InviteUserToLobby(SteamId lobby_id, SteamId invitee) {
    TRACE("InviteUserToLobby lobby=%llx invitee=%llx",
          static_cast<unsigned long long>(lobby_id.value),
          static_cast<unsigned long long>(invitee.value));
    if (!lobby_id.value || !invitee.value || !read_meta(lobby_id.value).exists)
        return false;
    const fs::path inbox = invite_root() / std::to_string(invitee.value);
    const std::string content = std::to_string(local_id.value) + " " + std::to_string(app_id) + "\n";
    return atomic_write(inbox / std::to_string(lobby_id.value), content);
}

int Matchmaking009::GetNumLobbyMembers(SteamId steam_id) {
    TRACE("GetNumLobbyMembers id=%llx", (unsigned long long)steam_id.value);
    return static_cast<int>(read_members(steam_id.value).size());
}

SteamId Matchmaking009::GetLobbyMemberByIndex(SteamId steam_id, int index) {
    const auto members = read_members(steam_id.value);
    if (index < 0 || index >= static_cast<int>(members.size()))
        return SteamId{0};
    return SteamId{members[static_cast<std::size_t>(index)]};
}

const char *Matchmaking009::GetLobbyData(SteamId steam_id, const char *key) {
    TRACE("GetLobbyData id=%llx key=%s", (unsigned long long)steam_id.value, key ? key : "(null)");
    if (!key)
        return "";
    return ring(read_value(lobby_dir(steam_id.value) / "data" / key_encode(key)));
}

bool Matchmaking009::SetLobbyData(SteamId steam_id, const char *key, const char *value) {
    TRACE("SetLobbyData id=%llx key=%s val=%s", (unsigned long long)steam_id.value, key ? key : "(null)", value ? value : "(null)");
    if (!key || !value)
        return false;
    const std::uint64_t id = steam_id.value;
    if (!read_meta(id).exists)
        return false;
    if (!atomic_write(lobby_dir(id) / "data" / key_encode(key), value))
        return false;
    adopt(id);
    broadcast_data_update(id, id);
    return true;
}

int Matchmaking009::GetLobbyDataCount(SteamId steam_id) {
    std::error_code error;
    const fs::path root = lobby_dir(steam_id.value) / "data";
    if (!fs::exists(root, error))
        return 0;
    int count = 0;
    for (const auto &entry : fs::directory_iterator(root, error))
        if (entry.is_regular_file() && entry.path().filename().string().rfind("tmp_", 0) != 0)
            ++count;
    return count;
}

bool Matchmaking009::GetLobbyDataByIndex(SteamId steam_id, int index, char *key, int key_size, char *value, int value_size) {
    std::error_code error;
    const fs::path root = lobby_dir(steam_id.value) / "data";
    if (!fs::exists(root, error))
        return false;
    std::vector<std::string> names;
    for (const auto &entry : fs::directory_iterator(root, error))
        if (entry.is_regular_file() && entry.path().filename().string().rfind("tmp_", 0) != 0)
            names.push_back(entry.path().filename().string());
    std::sort(names.begin(), names.end());
    if (index < 0 || index >= static_cast<int>(names.size()))
        return false;
    const std::string &name = names[static_cast<std::size_t>(index)];
    if (key && key_size > 0) {
        const std::string decoded = key_decode(name);
        std::strncpy(key, decoded.c_str(), static_cast<std::size_t>(key_size) - 1);
        key[key_size - 1] = 0;
    }
    if (value && value_size > 0) {
        const std::string content = read_value(root / name);
        std::strncpy(value, content.c_str(), static_cast<std::size_t>(value_size) - 1);
        value[value_size - 1] = 0;
    }
    return true;
}

bool Matchmaking009::DeleteLobbyData(SteamId steam_id, const char *key) {
    if (!key)
        return false;
    std::error_code error;
    const bool removed = fs::remove(lobby_dir(steam_id.value) / "data" / key_encode(key), error);
    if (removed)
        adopt(steam_id.value);
    return removed;
}

const char *Matchmaking009::GetLobbyMemberData(SteamId steam_id, SteamId user, const char *key) {
    TRACE("GetLobbyMemberData key=%s", key ? key : "(null)");
    if (!key)
        return "";
    return ring(read_value(lobby_dir(steam_id.value) / "memberdata" / std::to_string(user.value) / key_encode(key)));
}

void Matchmaking009::SetLobbyMemberData(SteamId steam_id, const char *key, const char *value) {
    TRACE("SetLobbyMemberData key=%s val=%s", key ? key : "(null)", value ? value : "(null)");
    if (!key || !value)
        return;
    const std::uint64_t id = steam_id.value;
    if (!atomic_write(lobby_dir(id) / "memberdata" / std::to_string(local_id.value) / key_encode(key), value))
        return;
    adopt(id);
    broadcast_data_update(id, local_id.value);
}

bool Matchmaking009::SendLobbyChatMsg(SteamId steam_id, const void *body, int size) {
    TRACE("SendLobbyChatMsg id=%llx size=%d", (unsigned long long)steam_id.value, size);
    if (!body || size <= 0)
        return false;
    const std::uint64_t id = steam_id.value;
    const auto members = read_members(id);
    if (!member_of(members, local_id.value))
        return false;
    std::uint32_t chat_id = 0;
    {
        LobbyLock lock(id);
        // allocate the next sequence number inside the lock
        std::error_code error;
        fs::create_directories(lobby_dir(id) / "chat", error);
        std::size_t count = count_chat(lobby_dir(id) / "chat");
        chat_id = static_cast<std::uint32_t>(count);
        char name[32];
        std::snprintf(name, sizeof(name), "%08u", chat_id + 1);
        std::string entry(8 + 4 + static_cast<std::size_t>(size), '\0');
        const std::uint64_t user = local_id.value;
        std::memcpy(entry.data(), &user, 8);
        const std::uint32_t length = static_cast<std::uint32_t>(size);
        std::memcpy(entry.data() + 8, &length, 4);
        std::memcpy(entry.data() + 12, body, static_cast<std::size_t>(size));
        if (!atomic_write(lobby_dir(id) / "chat" / name, entry))
            return false;
    }
    adopt(id);
    if (auto event = async::Event::broadcast(507))
        event->publish(LobbyChatMsg{id, local_id.value, chat_entry_message, chat_id});
    return true;
}

int Matchmaking009::GetLobbyChatEntry(SteamId steam_id, int chat_id, SteamId *user, void *data, int size, int *entry_type) {
    std::error_code error;
    const fs::path root = lobby_dir(steam_id.value) / "chat";
    if (!fs::exists(root, error))
        return 0;
    std::vector<std::string> entries;
    for (const auto &entry : fs::directory_iterator(root, error))
        if (entry.is_regular_file() && entry.path().filename().string().rfind("tmp_", 0) != 0)
            entries.push_back(entry.path().filename().string());
    std::sort(entries.begin(), entries.end());
    if (chat_id < 0 || chat_id >= static_cast<int>(entries.size()))
        return 0;
    const std::string content = read_value(root / entries[static_cast<std::size_t>(chat_id)]);
    if (content.size() < 12)
        return 0;
    std::uint64_t sender = 0;
    std::uint32_t length = 0;
    std::memcpy(&sender, content.data(), 8);
    std::memcpy(&length, content.data() + 8, 4);
    if (user)
        *user = SteamId{sender};
    if (entry_type)
        *entry_type = chat_entry_message;
    const int payload = static_cast<int>(content.size() - 12);
    if (data && size > 0) {
        const int copy = payload > size ? size : payload;
        std::memcpy(data, content.data() + 12, static_cast<std::size_t>(copy));
        return copy;
    }
    return payload;
}

bool Matchmaking009::RequestLobbyData(SteamId steam_id) {
    TRACE("RequestLobbyData id=%llx", (unsigned long long)steam_id.value);
    if (!read_meta(steam_id.value).exists)
        return false;
    broadcast_data_update(steam_id.value, steam_id.value);
    return true;
}

void Matchmaking009::SetLobbyGameServer(SteamId steam_id, std::uint32_t ip, std::uint16_t port, SteamId server) {
    TRACE("SetLobbyGameServer id=%llx ip=%x port=%u server=%llx", (unsigned long long)steam_id.value, ip, port, (unsigned long long)server.value);
    const std::uint64_t id = steam_id.value;
    {
        LobbyLock lock(id);
        Meta meta = read_meta(id);
        if (!meta.exists)
            return;
        meta.has_server = true;
        meta.server_ip = ip;
        meta.server_port = port;
        meta.server_id = server.value;
        write_meta(id, meta);
    }
    adopt(id);
    if (auto event = async::Event::broadcast(509))
        event->publish(LobbyGameCreated{id, server.value, ip, port});
}

bool Matchmaking009::GetLobbyGameServer(SteamId steam_id, std::uint32_t *ip, std::uint16_t *port, SteamId *server) {
    TRACE("GetLobbyGameServer id=%llx", (unsigned long long)steam_id.value);
    const Meta meta = read_meta(steam_id.value);
    if (!meta.exists || !meta.has_server)
        return false;
    if (ip)
        *ip = meta.server_ip;
    if (port)
        *port = meta.server_port;
    if (server)
        *server = SteamId{meta.server_id};
    return true;
}

bool Matchmaking009::SetLobbyMemberLimit(SteamId steam_id, int limit) {
    const std::uint64_t id = steam_id.value;
    LobbyLock lock(id);
    Meta meta = read_meta(id);
    if (!meta.exists)
        return false;
    meta.max_members = limit;
    return write_meta(id, meta);
}

int Matchmaking009::GetLobbyMemberLimit(SteamId steam_id) {
    const Meta meta = read_meta(steam_id.value);
    return meta.exists ? meta.max_members : 0;
}

bool Matchmaking009::SetLobbyType(SteamId steam_id, int type) {
    TRACE("SetLobbyType id=%llx type=%d", (unsigned long long)steam_id.value, type);
    const std::uint64_t id = steam_id.value;
    {
        LobbyLock lock(id);
        Meta meta = read_meta(id);
        if (!meta.exists)
            return false;
        meta.type = type;
        if (!write_meta(id, meta))
            return false;
    }
    adopt(id);
    broadcast_data_update(id, id);
    return true;
}

bool Matchmaking009::SetLobbyJoinable(SteamId steam_id, bool joinable) {
    const std::uint64_t id = steam_id.value;
    LobbyLock lock(id);
    Meta meta = read_meta(id);
    if (!meta.exists)
        return false;
    meta.joinable = joinable;
    return write_meta(id, meta);
}

SteamId Matchmaking009::GetLobbyOwner(SteamId steam_id) {
    TRACE("GetLobbyOwner id=%llx", (unsigned long long)steam_id.value);
    const Meta meta = read_meta(steam_id.value);
    return meta.exists ? SteamId{meta.owner} : SteamId{0};
}

bool Matchmaking009::SetLobbyOwner(SteamId steam_id, SteamId owner) {
    const std::uint64_t id = steam_id.value;
    LobbyLock lock(id);
    Meta meta = read_meta(id);
    if (!meta.exists || meta.owner != local_id.value)
        return false;
    if (!member_of(read_members(id), owner.value))
        return false;
    meta.owner = owner.value;
    return write_meta(id, meta);
}

bool Matchmaking009::SetLinkedLobby(SteamId steam_id, SteamId linked) {
    // Rarely used (steamworks lobby metadata linkage); no persistent effect needed
    // for Portal 2's flows — report success when the lobby exists.
    return read_meta(steam_id.value).exists;
}

}  // namespace steam
