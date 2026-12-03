// Local lobby backend. Lobbies are ephemeral by nature - retail keeps them
// server-side and they die with the session, so there is deliberately no disk
// persistence here. Single-user world: every lobby is local, the local user
// is the only real member.
#include "async.hpp"
#include "vtables.hpp"

#include <cstdio>
#include <cstring>
#include <cstdlib>
#include <map>
#include <mutex>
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

#pragma pack(push, 4)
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

struct ChatEntry {
    std::uint64_t user;
    std::vector<char> bytes;
};

struct Lobby {
    std::uint64_t id;
    int type;
    int max_members;
    std::uint64_t owner;
    bool joinable = true;
    std::vector<std::uint64_t> members;
    std::map<std::string, std::string> data;
    std::map<std::uint64_t, std::map<std::string, std::string>> member_data;
    std::vector<ChatEntry> chat;
    bool has_server = false;
    std::uint32_t server_ip = 0;
    std::uint16_t server_port = 0;
    std::uint64_t server_id = 0;
    std::uint64_t linked = 0;
};

std::mutex mutex;
std::vector<Lobby> lobbies;
std::uint64_t next_id = 1;

// Chat-account-type lobby steam id: universe 1, type chat (4), lobby instance flag.
std::uint64_t make_lobby_id() {
    return (1ULL << 56) | (4ULL << 52) | 0x40000ULL | (next_id++ & 0xfffff);
}

Lobby *find(std::uint64_t id) {
    for (auto &lobby : lobbies)
        if (lobby.id == id)
            return &lobby;
    return nullptr;
}

bool member_of(const Lobby &lobby, std::uint64_t user) {
    for (auto member : lobby.members)
        if (member == user)
            return true;
    return false;
}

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
    {
        std::lock_guard lock(mutex);
        reply.count = static_cast<std::uint32_t>(lobbies.size());
    }
    return event->publish(reply);
}

SteamId Matchmaking009::GetLobbyByIndex(int index) {
    std::lock_guard lock(mutex);
    if (index < 0 || index >= static_cast<int>(lobbies.size()))
        return SteamId{0};
    return SteamId{lobbies[static_cast<std::size_t>(index)].id};
}

Call Matchmaking009::CreateLobby(int type, int max_members) {
    TRACE("CreateLobby type=%d max=%d", type, max_members);
    auto event = async::Event::result(513);
    if (!event)
        return 0;
    std::uint64_t id;
    {
        std::lock_guard lock(mutex);
        id = make_lobby_id();
        Lobby lobby{};
        lobby.id = id;
        lobby.type = type;
        lobby.max_members = max_members > 0 ? max_members : 250;
        lobby.owner = local_id.value;
        lobby.members.push_back(local_id.value);
        lobbies.push_back(std::move(lobby));
    }
    if (auto enter = async::Event::broadcast(504))
        enter->publish(LobbyEnter{id, 0, type == 0, enter_success});
    return event->publish(LobbyCreated{result_ok, id});
}

Call Matchmaking009::JoinLobby(SteamId steam_id) {
    TRACE("JoinLobby id=%llx", (unsigned long long)steam_id.value);
    auto event = async::Event::result(504);
    if (!event)
        return 0;
    std::lock_guard lock(mutex);
    Lobby *lobby = find(steam_id.value);
    if (!lobby)
        return event->publish(LobbyEnter{steam_id.value, 0, false, enter_does_not_exist});
    if (!member_of(*lobby, local_id.value)) {
        if (static_cast<int>(lobby->members.size()) >= lobby->max_members)
            return event->publish(LobbyEnter{steam_id.value, 0, false, 3});
        lobby->members.push_back(local_id.value);
        broadcast_chat_update(lobby->id, local_id.value, state_entered);
    }
    return event->publish(LobbyEnter{lobby->id, 0, lobby->type == 0, enter_success});
}

void Matchmaking009::LeaveLobby(SteamId steam_id) {
    TRACE("LeaveLobby id=%llx", (unsigned long long)steam_id.value);
    std::lock_guard lock(mutex);
    Lobby *lobby = find(steam_id.value);
    if (!lobby)
        return;
    for (auto it = lobby->members.begin(); it != lobby->members.end(); ++it) {
        if (*it == local_id.value) {
            lobby->members.erase(it);
            broadcast_chat_update(lobby->id, local_id.value, state_left);
            break;
        }
    }
}

bool Matchmaking009::InviteUserToLobby(SteamId, SteamId) {
    TRACE("InviteUserToLobby");
    return true;
}

int Matchmaking009::GetNumLobbyMembers(SteamId steam_id) {
    TRACE("GetNumLobbyMembers id=%llx", (unsigned long long)steam_id.value);
    std::lock_guard lock(mutex);
    Lobby *lobby = find(steam_id.value);
    return lobby ? static_cast<int>(lobby->members.size()) : 0;
}

SteamId Matchmaking009::GetLobbyMemberByIndex(SteamId steam_id, int index) {
    std::lock_guard lock(mutex);
    Lobby *lobby = find(steam_id.value);
    if (!lobby || index < 0 || index >= static_cast<int>(lobby->members.size()))
        return SteamId{0};
    return SteamId{lobby->members[static_cast<std::size_t>(index)]};
}

const char *Matchmaking009::GetLobbyData(SteamId steam_id, const char *key) {
    TRACE("GetLobbyData id=%llx key=%s", (unsigned long long)steam_id.value, key ? key : "(null)");
    std::lock_guard lock(mutex);
    Lobby *lobby = find(steam_id.value);
    if (!lobby || !key)
        return "";
    auto it = lobby->data.find(key);
    return it == lobby->data.end() ? "" : it->second.c_str();
}

bool Matchmaking009::SetLobbyData(SteamId steam_id, const char *key, const char *value) {
    TRACE("SetLobbyData id=%llx key=%s val=%s", (unsigned long long)steam_id.value, key ? key : "(null)", value ? value : "(null)");
    std::lock_guard lock(mutex);
    Lobby *lobby = find(steam_id.value);
    if (!lobby || !key || !value)
        return false;
    lobby->data[key] = value;
    broadcast_data_update(lobby->id, lobby->id);
    return true;
}

int Matchmaking009::GetLobbyDataCount(SteamId steam_id) {
    std::lock_guard lock(mutex);
    Lobby *lobby = find(steam_id.value);
    return lobby ? static_cast<int>(lobby->data.size()) : 0;
}

bool Matchmaking009::GetLobbyDataByIndex(SteamId steam_id, int index, char *key, int key_size, char *value, int value_size) {
    std::lock_guard lock(mutex);
    Lobby *lobby = find(steam_id.value);
    if (!lobby || index < 0 || index >= static_cast<int>(lobby->data.size()))
        return false;
    auto it = lobby->data.begin();
    std::advance(it, index);
    if (key && key_size > 0) {
        std::strncpy(key, it->first.c_str(), static_cast<std::size_t>(key_size) - 1);
        key[key_size - 1] = 0;
    }
    if (value && value_size > 0) {
        std::strncpy(value, it->second.c_str(), static_cast<std::size_t>(value_size) - 1);
        value[value_size - 1] = 0;
    }
    return true;
}

bool Matchmaking009::DeleteLobbyData(SteamId steam_id, const char *key) {
    std::lock_guard lock(mutex);
    Lobby *lobby = find(steam_id.value);
    if (!lobby || !key)
        return false;
    return lobby->data.erase(key) != 0;
}

const char *Matchmaking009::GetLobbyMemberData(SteamId steam_id, SteamId user, const char *key) {
    TRACE("GetLobbyMemberData key=%s", key ? key : "(null)");
    std::lock_guard lock(mutex);
    Lobby *lobby = find(steam_id.value);
    if (!lobby || !key)
        return "";
    auto member = lobby->member_data.find(user.value);
    if (member == lobby->member_data.end())
        return "";
    auto it = member->second.find(key);
    return it == member->second.end() ? "" : it->second.c_str();
}

void Matchmaking009::SetLobbyMemberData(SteamId steam_id, const char *key, const char *value) {
    TRACE("SetLobbyMemberData key=%s val=%s", key ? key : "(null)", value ? value : "(null)");
    std::lock_guard lock(mutex);
    Lobby *lobby = find(steam_id.value);
    if (!lobby || !key || !value)
        return;
    lobby->member_data[local_id.value][key] = value;
    broadcast_data_update(lobby->id, local_id.value);
}

bool Matchmaking009::SendLobbyChatMsg(SteamId steam_id, const void *body, int size) {
    TRACE("SendLobbyChatMsg id=%llx size=%d", (unsigned long long)steam_id.value, size);
    std::lock_guard lock(mutex);
    Lobby *lobby = find(steam_id.value);
    if (!lobby || !body || size <= 0 || !member_of(*lobby, local_id.value))
        return false;
    ChatEntry entry{};
    entry.user = local_id.value;
    entry.bytes.assign(static_cast<const char *>(body), static_cast<const char *>(body) + size);
    lobby->chat.push_back(std::move(entry));
    std::uint32_t chat_id = static_cast<std::uint32_t>(lobby->chat.size() - 1);
    if (auto event = async::Event::broadcast(507))
        event->publish(LobbyChatMsg{lobby->id, local_id.value, chat_entry_message, chat_id});
    return true;
}

int Matchmaking009::GetLobbyChatEntry(SteamId steam_id, int chat_id, SteamId *user, void *data, int size, int *entry_type) {
    std::lock_guard lock(mutex);
    Lobby *lobby = find(steam_id.value);
    if (!lobby || chat_id < 0 || chat_id >= static_cast<int>(lobby->chat.size()))
        return 0;
    const ChatEntry &entry = lobby->chat[static_cast<std::size_t>(chat_id)];
    if (user)
        *user = SteamId{entry.user};
    if (entry_type)
        *entry_type = chat_entry_message;
    int copy = static_cast<int>(entry.bytes.size());
    if (data && size > 0) {
        int truncated = copy > size ? size : copy;
        std::memcpy(data, entry.bytes.data(), static_cast<std::size_t>(truncated));
        return truncated;
    }
    return copy;
}

bool Matchmaking009::RequestLobbyData(SteamId steam_id) {
    TRACE("RequestLobbyData id=%llx", (unsigned long long)steam_id.value);
    std::lock_guard lock(mutex);
    if (!find(steam_id.value))
        return false;
    broadcast_data_update(steam_id.value, steam_id.value);
    return true;
}

void Matchmaking009::SetLobbyGameServer(SteamId steam_id, std::uint32_t ip, std::uint16_t port, SteamId server) {
    TRACE("SetLobbyGameServer id=%llx ip=%x port=%u server=%llx", (unsigned long long)steam_id.value, ip, port, (unsigned long long)server.value);
    std::lock_guard lock(mutex);
    Lobby *lobby = find(steam_id.value);
    if (!lobby)
        return;
    lobby->has_server = true;
    lobby->server_ip = ip;
    lobby->server_port = port;
    lobby->server_id = server.value;
    if (auto event = async::Event::broadcast(509))
        event->publish(LobbyGameCreated{lobby->id, server.value, ip, port});
}

bool Matchmaking009::GetLobbyGameServer(SteamId steam_id, std::uint32_t *ip, std::uint16_t *port, SteamId *server) {
    TRACE("GetLobbyGameServer id=%llx", (unsigned long long)steam_id.value);
    std::lock_guard lock(mutex);
    Lobby *lobby = find(steam_id.value);
    if (!lobby || !lobby->has_server)
        return false;
    if (ip)
        *ip = lobby->server_ip;
    if (port)
        *port = lobby->server_port;
    if (server)
        *server = SteamId{lobby->server_id};
    return true;
}

bool Matchmaking009::SetLobbyMemberLimit(SteamId steam_id, int limit) {
    std::lock_guard lock(mutex);
    Lobby *lobby = find(steam_id.value);
    if (!lobby)
        return false;
    lobby->max_members = limit;
    return true;
}

int Matchmaking009::GetLobbyMemberLimit(SteamId steam_id) {
    std::lock_guard lock(mutex);
    Lobby *lobby = find(steam_id.value);
    return lobby ? lobby->max_members : 0;
}

bool Matchmaking009::SetLobbyType(SteamId steam_id, int type) {
    TRACE("SetLobbyType id=%llx type=%d", (unsigned long long)steam_id.value, type);
    std::lock_guard lock(mutex);
    Lobby *lobby = find(steam_id.value);
    if (!lobby)
        return false;
    lobby->type = type;
    broadcast_data_update(lobby->id, lobby->id);
    return true;
}

bool Matchmaking009::SetLobbyJoinable(SteamId steam_id, bool joinable) {
    std::lock_guard lock(mutex);
    Lobby *lobby = find(steam_id.value);
    if (!lobby)
        return false;
    lobby->joinable = joinable;
    return true;
}

SteamId Matchmaking009::GetLobbyOwner(SteamId steam_id) {
    TRACE("GetLobbyOwner id=%llx", (unsigned long long)steam_id.value);
    std::lock_guard lock(mutex);
    Lobby *lobby = find(steam_id.value);
    return lobby ? SteamId{lobby->owner} : SteamId{0};
}

bool Matchmaking009::SetLobbyOwner(SteamId steam_id, SteamId owner) {
    std::lock_guard lock(mutex);
    Lobby *lobby = find(steam_id.value);
    if (!lobby || lobby->owner != local_id.value || !member_of(*lobby, owner.value))
        return false;
    lobby->owner = owner.value;
    return true;
}

bool Matchmaking009::SetLinkedLobby(SteamId steam_id, SteamId linked) {
    std::lock_guard lock(mutex);
    Lobby *lobby = find(steam_id.value);
    if (!lobby)
        return false;
    lobby->linked = linked.value;
    return true;
}

}  // namespace steam
