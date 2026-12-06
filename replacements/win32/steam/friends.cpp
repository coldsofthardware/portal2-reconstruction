// File-backed Friends/presence implementation for same-host offline instances.
//
// Every process publishes a small heartbeat in steam_fake_presence. Other live
// instances are treated as immediate friends, which gives the Portal 2 match
// framework enough inventory to populate friend/quick-join lists. Lobby
// membership is inferred directly from the file-backed matchmaking store.

#include "vtables.hpp"
#include "interfaces.hpp"
#include "async.hpp"
#include "storage.hpp"
#include "platform/windows.hpp"

#include <algorithm>
#include <chrono>
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <filesystem>
#include <fstream>
#include <optional>
#include <sstream>
#include <string>
#include <thread>
#include <vector>

namespace steam {
namespace {

namespace fs = std::filesystem;

constexpr int friend_flag_immediate = 0x04;
constexpr int relationship_friend = 3;
constexpr int persona_online = 1;
constexpr int persona_offline = 0;

fs::path presence_root() { return fs::path{"steam_fake_presence"}; }
fs::path rich_root() { return fs::path{"steam_fake_richpresence"}; }
fs::path lobby_root() { return fs::path{"steam_fake_lobbies"}; }

std::string local_name() {
    const unsigned instance = static_cast<unsigned>(local_id.value - base_id) + 1;
    return "Portal2-" + std::to_string(instance);
}

const char *ring(const std::string &value) {
    constexpr std::size_t slots = 16;
    thread_local std::string backing[slots];
    thread_local std::size_t next = 0;
    backing[next] = value;
    const char *out = backing[next].c_str();
    next = (next + 1) % slots;
    return out;
}

std::optional<std::string> read_text_shared(const fs::path &path) {
#if defined(_WIN32)
    for (int attempt = 0; attempt < 10; ++attempt) {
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
        char buffer[2048];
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

bool fresh_file(const fs::path &path, int seconds = 15) {
    std::error_code error;
    const auto modified = fs::last_write_time(path, error);
    return !error && fs::file_time_type::clock::now() - modified <= std::chrono::seconds(seconds);
}

std::optional<std::uint64_t> parse_id(const std::string &text) {
    if (text.empty() || text.find_first_not_of("0123456789") != std::string::npos)
        return std::nullopt;
    return std::strtoull(text.c_str(), nullptr, 10);
}

std::vector<std::uint64_t> live_friends() {
    std::vector<std::uint64_t> result;
    std::error_code error;
    if (!fs::exists(presence_root(), error))
        return result;
    for (const auto &entry : fs::directory_iterator(presence_root(), error)) {
        if (!entry.is_regular_file())
            continue;
        const auto id = parse_id(entry.path().filename().string());
        if (!id || *id == local_id.value || !fresh_file(entry.path()))
            continue;
        result.push_back(*id);
    }
    std::sort(result.begin(), result.end());
    result.erase(std::unique(result.begin(), result.end()), result.end());
    return result;
}

bool live_friend(std::uint64_t id) {
    if (id == local_id.value)
        return false;
    return fresh_file(presence_root() / std::to_string(id));
}

std::string persona_name(std::uint64_t id) {
    if (id == local_id.value)
        return local_name();
    if (const auto content = read_text_shared(presence_root() / std::to_string(id))) {
        const auto end = content->find_first_of("\r\n");
        std::string name = content->substr(0, end);
        if (!name.empty())
            return name;
    }
    const unsigned instance = static_cast<unsigned>(id - base_id) + 1;
    return "Portal2-" + std::to_string(instance);
}

std::vector<std::uint64_t> member_ids(const fs::path &path) {
    std::vector<std::uint64_t> result;
    const auto content = read_text_shared(path);
    if (!content)
        return result;
    std::istringstream input(*content);
    std::uint64_t id = 0;
    while (input >> id)
        result.push_back(id);
    return result;
}

std::uint64_t lobby_for(std::uint64_t member) {
    std::error_code error;
    if (!fs::exists(lobby_root(), error))
        return 0;
    for (const auto &entry : fs::directory_iterator(lobby_root(), error)) {
        if (!entry.is_directory())
            continue;
        const auto lobby = parse_id(entry.path().filename().string());
        if (!lobby)
            continue;
        const auto members = member_ids(entry.path() / "members");
        if (std::find(members.begin(), members.end(), member) != members.end())
            return *lobby;
    }
    return 0;
}

void publish_presence() {
    static std::chrono::steady_clock::time_point last{};
    const auto now = std::chrono::steady_clock::now();
    if (now - last < std::chrono::seconds(2))
        return;
    last = now;
    const std::string content = local_name() + "\n";
    storage::write(presence_root() / std::to_string(local_id.value), content.data(), content.size());
}

struct PresencePoller {
    PresencePoller() { async::register_poller(publish_presence); }
};
PresencePoller presence_poller;

int friend_count(int flags) {
    if (!(flags & friend_flag_immediate))
        return 0;
    return static_cast<int>(live_friends().size());
}

SteamId friend_by_index(int index, int flags) {
    if (index < 0 || !(flags & friend_flag_immediate))
        return SteamId{};
    const auto friends = live_friends();
    if (index >= static_cast<int>(friends.size()))
        return SteamId{};
    return SteamId{friends[static_cast<std::size_t>(index)]};
}

bool implements_friend(SteamId id, int flags) {
    return (flags & friend_flag_immediate) && live_friend(id.value);
}

bool friend_game_played(SteamId id, FriendGameInfo_t *info) {
    if (!live_friend(id.value))
        return false;
    if (info) {
        std::memset(info, 0, sizeof(*info));
        info->m_gameID = app_id;
        info->m_steamIDLobby = lobby_for(id.value);
    }
    return true;
}

fs::path rich_path(std::uint64_t id, const char *key) {
    std::string safe;
    for (const unsigned char *p = reinterpret_cast<const unsigned char *>(key ? key : ""); *p; ++p) {
        const bool ordinary = (*p >= 'a' && *p <= 'z') || (*p >= 'A' && *p <= 'Z') ||
                              (*p >= '0' && *p <= '9') || *p == '_' || *p == '-' || *p == '.';
        if (ordinary)
            safe.push_back(static_cast<char>(*p));
        else {
            char hex[4];
            std::snprintf(hex, sizeof(hex), "%%%02X", *p);
            safe += hex;
        }
    }
    return rich_root() / std::to_string(id) / (safe.empty() ? "_" : safe);
}

bool set_rich_presence(const char *key, const char *value) {
    if (!key || !*key)
        return false;
    const std::string content = value ? value : "";
    return storage::write(rich_path(local_id.value, key), content.data(), content.size());
}

const char *friend_rich_presence(SteamId id, const char *key) {
    if (!key)
        return "";
    const auto content = read_text_shared(rich_path(id.value, key));
    return ring(content ? *content : "");
}

void clear_rich_presence() {
    std::error_code error;
    fs::remove_all(rich_root() / std::to_string(local_id.value), error);
}

}  // namespace

const char *Friends015::GetPersonaName() { return ring(local_name()); }
const char *Friends017::GetPersonaName() { return ring(local_name()); }
const char *Friends015::GetFriendPersonaName(SteamId id) { return ring(persona_name(id.value)); }
const char *Friends017::GetFriendPersonaName(SteamId id) { return ring(persona_name(id.value)); }
int Friends015::GetPersonaState() { return logged_on() ? persona_online : persona_offline; }
int Friends017::GetPersonaState() { return logged_on() ? persona_online : persona_offline; }

#define FRIENDS_METHODS(Type) \
    int Type::GetFriendCount(int flags) { return friend_count(flags); } \
    SteamId Type::GetFriendByIndex(int index, int flags) { return friend_by_index(index, flags); } \
    int Type::GetFriendRelationship(SteamId id) { return live_friend(id.value) ? relationship_friend : 0; } \
    int Type::GetFriendPersonaState(SteamId id) { return live_friend(id.value) ? persona_online : persona_offline; } \
    bool Type::GetFriendGamePlayed(SteamId id, FriendGameInfo_t *info) { return friend_game_played(id, info); } \
    bool Type::HasFriend(SteamId id, int flags) { return implements_friend(id, flags); } \
    bool Type::SetRichPresence(const char *key, const char *value) { return set_rich_presence(key, value); } \
    void Type::ClearRichPresence() { clear_rich_presence(); } \
    const char *Type::GetFriendRichPresence(SteamId id, const char *key) { return friend_rich_presence(id, key); }

FRIENDS_METHODS(Friends015)
FRIENDS_METHODS(Friends017)
#undef FRIENDS_METHODS

}  // namespace steam
