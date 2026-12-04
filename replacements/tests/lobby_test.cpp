// Two-instance file-backed lobby test. Roles through STEAM_FAKE_NET_ROLE:
//   host  (STEAM_FAKE_INSTANCE=0): create public lobby, set data, chat, wait for joiner,
//          verify join callback (506) fires through the pump-hooked watcher
//   join  (STEAM_FAKE_INSTANCE=1): discover the lobby through enumeration, join,
//          verify data/owner visibility, chat roundtrip, verify data-update callback (505)
// Both sides validate cross-instance visibility purely through the interface surface.

#include <cassert>
#include <cstring>
#include <dlfcn.h>
#include <iostream>
#include <string>
#include <string_view>
#include <unistd.h>

namespace {

template <typename Fn>
Fn symbol(void *library, const char *name) {
    void *address = dlsym(library, name);
    if (!address) {
        std::cerr << "missing " << name << '\n';
        std::abort();
    }
    return reinterpret_cast<Fn>(address);
}

template <typename Fn>
Fn slot(void *object, unsigned index) {
    void *const *table;
    std::memcpy(&table, object, sizeof(table));
    return reinterpret_cast<Fn>(table[index]);
}

#pragma pack(push, 1)
struct IdProbe { std::uint64_t value; };
#pragma pack(pop)

#pragma pack(push, 4)
struct ChatUpdateProbe {
    std::uint64_t lobby;
    std::uint64_t changed;
    std::uint64_t making_change;
    std::uint32_t state;
};
struct DataUpdateProbe {
    std::uint64_t lobby;
    std::uint64_t member;
    std::uint8_t success;
};
#pragma pack(pop)

constexpr std::uint64_t base = 0x0110000100000001ULL;

struct ChatProbe {
    virtual void Run(void *payload) {
        const auto *update = static_cast<ChatUpdateProbe *>(payload);
        if (update->state == 1)
            ++joins;
        ++hits;
    }
    virtual void RunResult(void *, bool, unsigned long long) {}
    int hits = 0;
    int joins = 0;
};

struct DataProbe {
    virtual void Run(void *) { ++hits; }
    virtual void RunResult(void *, bool, unsigned long long) {}
    int hits = 0;
};

}  // namespace

int main(int argc, char **argv) {
    assert(argc == 2);
    setenv("STEAM_FAKE_INTERFACES", "1", 1);
    const char *role = std::getenv("STEAM_FAKE_NET_ROLE");
    if (!role) {
        std::cerr << "STEAM_FAKE_NET_ROLE required\n";
        return 1;
    }
    void *library = dlopen(argv[1], RTLD_NOW | RTLD_LOCAL);
    if (!library) {
        std::cerr << dlerror() << '\n';
        return 1;
    }
    auto find = symbol<void *(*)(int, const char *)>(library, "SteamInternal_FindOrCreateUserInterface");
    auto pump = symbol<void (*)()>(library, "SteamAPI_RunCallbacks");
    auto regcb = symbol<void (*)(void *, int)>(library, "SteamAPI_RegisterCallback");
    void *mm = find(1, "SteamMatchMaking009");
    if (!mm) {
        std::cerr << "no matchmaking interface\n";
        return 1;
    }

    using CreateLobby = unsigned long long (*)(void *, int, int);
    using JoinLobby = unsigned long long (*)(void *, IdProbe);
    using GetLobbyByIndex = IdProbe (*)(void *, int);
    using NumMembers = int (*)(void *, IdProbe);
    using MemberByIndex = IdProbe (*)(void *, IdProbe, int);
    using SetData = bool (*)(void *, IdProbe, const char *, const char *);
    using GetData = const char *(*)(void *, IdProbe, const char *);
    using GetOwner = IdProbe (*)(void *, IdProbe);
    using SendChat = bool (*)(void *, IdProbe, const void *, int);
    using GetChat = int (*)(void *, IdProbe, int, IdProbe *, void *, int, int *);
    using SetMemberData = void (*)(void *, IdProbe, const char *, const char *);

    // slots per the Matchmaking009 layout in vtables.hpp:
    // 12 GetLobbyByIndex, 13 CreateLobby, 14 JoinLobby, 17 GetNumLobbyMembers,
    // 18 GetLobbyMemberByIndex, 19 GetLobbyData, 20 SetLobbyData, 25 SetLobbyMemberData,
    // 26 SendLobbyChatMsg, 27 GetLobbyChatEntry, 35 GetLobbyOwner
    const bool host = std::string_view{role} == "host";

    if (host) {
        ChatProbe chatprobe;
        regcb(&chatprobe, 506);
        if (!slot<CreateLobby>(mm, 13)(mm, 2, 4)) {
            std::cerr << "CreateLobby call failed\n";
            return 1;
        }
        pump();
        usleep(300000);
        const IdProbe lobby = slot<GetLobbyByIndex>(mm, 12)(mm, 0);
        if (!lobby.value) {
            std::cerr << "host: lobby not enumerable after create\n";
            return 1;
        }
        if (!slot<SetData>(mm, 20)(mm, lobby, "map", "mp_coop_test")) {
            std::cerr << "host: SetLobbyData failed\n";
            return 1;
        }
        const char *msg = "host-hello";
        if (!slot<SendChat>(mm, 26)(mm, lobby, msg, static_cast<int>(strlen(msg)))) {
            std::cerr << "host: SendLobbyChatMsg failed\n";
            return 1;
        }
        // wait for the joiner — callback must arrive via the watcher, not direct action
        bool joined = false;
        for (int i = 0; i < 300 && !joined; ++i) {
            pump();
            usleep(100000);
            joined = chatprobe.joins > 0 && slot<NumMembers>(mm, 17)(mm, lobby) == 2;
        }
        if (!joined) {
            std::cerr << "host: joiner never appeared (joins=" << chatprobe.joins
                      << " members=" << slot<NumMembers>(mm, 17)(mm, lobby) << ")\n";
            return 1;
        }
        // member identity check: the joiner must be base+1
        bool found_joiner = false;
        for (int i = 0; i < 2; ++i) {
            if (slot<MemberByIndex>(mm, 18)(mm, lobby, i).value == base + 1)
                found_joiner = true;
        }
        if (!found_joiner) {
            std::cerr << "host: joiner id not in member list\n";
            return 1;
        }
        // mutate data so the joiner's watcher fires 505
        slot<SetData>(mm, 20)(mm, lobby, "status", "ready");
        // wait for the joiner's chat reply
        bool reply = false;
        for (int i = 0; i < 200 && !reply; ++i) {
            pump();
            usleep(100000);
            IdProbe from{};
            char buf[64] = {};
            const int got = slot<GetChat>(mm, 27)(mm, lobby, 1, &from, buf, sizeof(buf), nullptr);
            if (got > 0 && std::string_view{buf, static_cast<std::size_t>(got)} == "join-hello")
                reply = true;
        }
        if (!reply) {
            std::cerr << "host: joiner chat never arrived\n";
            return 1;
        }
        std::cout << "host: join callback fired, 2 members, correct identity, chat roundtrip ok\n";
        return 0;
    }

    // joiner
    DataProbe dataprobe;
    regcb(&dataprobe, 505);
    IdProbe lobby{};
    for (int i = 0; i < 300 && !lobby.value; ++i) {
        lobby = slot<GetLobbyByIndex>(mm, 12)(mm, 0);
        if (!lobby.value)
            usleep(100000);
    }
    if (!lobby.value) {
        std::cerr << "join: no lobby ever appeared\n";
        return 1;
    }
    if (!slot<JoinLobby>(mm, 14)(mm, lobby)) {
        std::cerr << "join: JoinLobby call failed\n";
        return 1;
    }
    pump();
    usleep(300000);
    const char *map = slot<GetData>(mm, 19)(mm, lobby, "map");
    if (!map || std::string_view{map} != "mp_coop_test") {
        std::cerr << "join: lobby data mismatch: '" << (map ? map : "(null)") << "'\n";
        return 1;
    }
    if (slot<GetOwner>(mm, 35)(mm, lobby).value != base + 0) {
        std::cerr << "join: wrong owner\n";
        return 1;
    }
    // host's chat message must be visible as entry 0
    {
        IdProbe from{};
        char buf[64] = {};
        const int got = slot<GetChat>(mm, 27)(mm, lobby, 0, &from, buf, sizeof(buf), nullptr);
        if (got <= 0 || std::string_view{buf, static_cast<std::size_t>(got)} != "host-hello") {
            std::cerr << "join: host chat entry missing\n";
            return 1;
        }
        if (from.value != base + 0) {
            std::cerr << "join: chat attribution wrong\n";
            return 1;
        }
    }
    slot<SetMemberData>(mm, 25)(mm, lobby, "ready", "1");
    const char *msg = "join-hello";
    if (!slot<SendChat>(mm, 26)(mm, lobby, msg, static_cast<int>(strlen(msg)))) {
        std::cerr << "join: send chat failed\n";
        return 1;
    }
    // wait for the host's post-join data mutation to arrive through the watcher (505)
    bool updated = false;
    for (int i = 0; i < 300 && !updated; ++i) {
        pump();
        usleep(100000);
        updated = dataprobe.hits > 0 &&
                  std::string_view{slot<GetData>(mm, 19)(mm, lobby, "status")} == "ready";
    }
    if (!updated) {
        std::cerr << "join: data update never observed (hits=" << dataprobe.hits << ")\n";
        return 1;
    }
    std::cout << "join: discovered+joined, data/owner visible, chat attributed, data-update callback fired\n";
    return 0;
}
