#include "platform.hpp"

#include "async.hpp"
#include "vtables.hpp"

#include <array>
#include <cassert>
#include <cstdlib>
#include <cstring>
#include <exception>
#include <filesystem>
#include <fstream>
#include <iostream>
#include <string_view>
#include <type_traits>
#include <vector>

namespace fs = std::filesystem;
using Call = std::uint64_t;

namespace {

template <typename Fn>
Fn symbol(void *library, const char *name) {
    void *address = harness::symbol(library, name);
    if (!address) {
        std::cerr << "Missing symbol " << name << " (" << harness::error() << ")\n";
        std::abort();
    }
    return reinterpret_cast<Fn>(address);
}

template <typename Fn>
platform::Member<Fn> slot(void *object, unsigned index) {
    assert(object);
    void *const *table;
    std::memcpy(&table, object, sizeof(table));
    return reinterpret_cast<platform::Member<Fn>>(table[index]);
}

class TempDirectory {
public:
    TempDirectory() : original_(fs::current_path()) {
        path_ = harness::temp_directory();
        fs::current_path(path_);
    }
    ~TempDirectory() {
        fs::current_path(original_);
        fs::remove_all(path_);
    }
private:
    fs::path original_;
    fs::path path_;
};

struct ContextProbe {
    void (*create)(void **);
    std::uint32_t generation;
    void *interface;
};
static_assert(sizeof(ContextProbe) == 12 && offsetof(ContextProbe, interface) == 8);

#pragma pack(push, 1)
struct IdProbe {
    constexpr IdProbe(std::uint64_t id = 0) : value(id) {}
    std::uint64_t value;
};
#pragma pack(pop)

void create_context(void **out) {
    static unsigned calls = 0;
    *out = reinterpret_cast<void *>(++calls);
}

void test_bootstrap(void *library) {
    using Bool = bool (*)();
    using Number = int (*)();
    using Pointer = void *(*)();
    using Create = void *(*)(const char *);
    using Find = void *(*)(int, const char *);

    harness::environment("STEAM_FAKE_INTERFACES", nullptr);
    assert(!symbol<Bool>(library, "SteamAPI_Init")());
    assert(!symbol<Bool>(library, "SteamAPI_InitSafe")());
    assert(!symbol<Bool>(library, "SteamAPI_IsSteamRunning")());
    assert(!symbol<Pointer>(library, "SteamClient")());
    for (const char *name : {"SteamAPI_GetHSteamUser", "SteamAPI_GetHSteamPipe",
                            "GetHSteamUser", "GetHSteamPipe",
                            "SteamGameServer_GetHSteamUser", "SteamGameServer_GetHSteamPipe",
                            "SteamGameServer_GetIPCCallCount"}) {
        assert(symbol<Number>(library, name)() == 0);
    }
    assert(!*symbol<void **>(library, "g_pSteamClientGameServer"));
    using InitServer = bool (*)(unsigned, std::uint16_t, std::uint16_t,
                                std::uint16_t, int, const char *);
    assert(!symbol<InitServer>(library, "SteamGameServer_InitSafe")(0, 26901, 27015, 65535, 2, "2.0.0.1"));
    assert(!symbol<InitServer>(library, "SteamGameServer_Init")(0, 26901, 27015, 65535, 2, "2.0.0.1"));
    auto create = symbol<Create>(library, "SteamInternal_CreateInterface");
    for (const char *version : {"SteamClient017", "SteamClient020", "SteamUser018",
                                "SteamUser021", "SteamUtils007", "SteamUtils010",
                                "SteamFriends015", "SteamMatchMaking009", ""})
        assert(!create(version));

    auto user = symbol<Find>(library, "SteamInternal_FindOrCreateUserInterface");
    auto server = symbol<Find>(library, "SteamInternal_FindOrCreateGameServerInterface");
    assert(!user(0, "SteamUser021"));
    assert(!server(0, "SteamGameServer012"));

    auto restart = symbol<bool (*)(unsigned)>(library, "SteamAPI_RestartAppIfNecessary");
    harness::environment("SteamAppId", nullptr);
    struct Row { const char *content; bool expected; };
    const Row cases[] = {{nullptr, true}, {"", true}, {"620\n", false}, {"215\n", false},
                         {"1\n", false}, {"junk\n", true}, {"  620  \n", false},
                         {"\t+0tail", true}, {" -123", false}, {"+ 1", true},
                         {"\n620", true}, {"+7tail", false}};
    for (const auto &row : cases) {
        fs::remove("steam_appid.txt");
        if (row.content)
            std::ofstream("steam_appid.txt") << row.content;
        assert(restart(215) == row.expected);
        assert(restart(620) == row.expected);
        assert(!restart(0));
    }
    fs::remove("steam_appid.txt");
    harness::environment("SteamAppId", "620");
    assert(!restart(215));
    harness::environment("SteamAppId", "0");
    assert(restart(215));
    harness::environment("SteamAppId", nullptr);

    auto context_init = symbol<void **(*)(ContextProbe *)>(library, "SteamInternal_ContextInit");
    ContextProbe context{create_context, 0, nullptr};
    assert(context_init(&context) == &context.interface);
    assert(context.interface == reinterpret_cast<void *>(1) && context.generation != 0);
    const auto first_generation = context.generation;
    assert(context_init(&context) == &context.interface);
    assert(context.interface == reinterpret_cast<void *>(1) && context.generation == first_generation);
    symbol<void (*)()>(library, "SteamAPI_Shutdown")();
    assert(context_init(&context) == &context.interface);
    assert(context.interface == reinterpret_cast<void *>(2) && context.generation != first_generation);
    context.create = nullptr;
    assert(context_init(&context) == &context.interface);
    assert(context.interface == reinterpret_cast<void *>(2));
    assert(context_init(nullptr) == nullptr);
    std::cout << "PASS bootstrap, restart matrix and context record\n";
}

void test_interfaces(void *library) {
    harness::environment("STEAM_FAKE_INTERFACES", "1");
    harness::environment("STEAM_FAKE_LOGGED_ON", nullptr);
    auto init = symbol<bool (*)()>(library, "SteamAPI_InitSafe");
    auto create = symbol<void *(*)(const char *)>(library, "SteamInternal_CreateInterface");
    auto find = symbol<void *(*)(int, const char *)>(library, "SteamInternal_FindOrCreateUserInterface");

    assert(init());
    assert(symbol<bool (*)()>(library, "SteamAPI_IsSteamRunning")());
    assert(symbol<int (*)()>(library, "SteamAPI_GetHSteamUser")() == 1);
    auto client = symbol<void *(*)()>(library, "SteamClient")();
    auto old_client = create("SteamClient017");
    assert(client && old_client && old_client == client);
    assert(create("SteamClient020") && create("SteamClient020") != client);
    assert(!create("SteamClient020x") && !create("SteamClient019") && !create(nullptr));
    assert((slot<int (*)(void *)>(client, 0)(client) == 1));

    using Getter = void *(*)(void *, int, int, const char *);
    const struct { unsigned slot; const char *version; } access[] = {
        {5, "SteamUser018"}, {5, "SteamUser021"}, {8, "SteamFriends015"},
        {8, "SteamFriends017"}, {10, "SteamMatchMaking009"},
        {12, "SteamGameCoordinator001"}, {13, "STEAMUSERSTATS_INTERFACE_VERSION011"},
        {15, "STEAMAPPS_INTERFACE_VERSION007"}, {15, "STEAMAPPS_INTERFACE_VERSION008"},
        {11, "SteamMatchMakingServers002"}, {16, "SteamNetworking005"}, {23, "STEAMHTTP002"},
        {34, "STEAMINVENTORY_INTERFACE_V001"},
    };
    for (const auto &row : access) {
        auto get = slot<Getter>(client, row.slot);
        auto object = get(client, 1, 1, row.version);
        assert(object && object == find(1, row.version) && object == get(client, 1, 1, row.version));
        assert(find(0, row.version) && find(0, row.version) != object);
        assert(!get(client, 2, 1, row.version) && !get(client, 1, 2, row.version));
        assert(!get(client, 1, 1, "unknown"));
    }

    auto user = find(1, "SteamUser021");
    assert(slot<int (*)(void *)>(user, 0)(user) == 1);
    assert(!slot<bool (*)(void *)>(user, 1)(user));
    harness::environment("STEAM_FAKE_LOGGED_ON", "1");
    assert(slot<bool (*)(void *)>(user, 1)(user));
    using GetId = IdProbe (*)(void *);
    for (const char *version : {"SteamUser021", "SteamUser018"}) {
        auto object = find(1, version);
        assert(slot<GetId>(object, 2)(object).value == 0x0110000100000001ULL);
    }
    assert(slot<int (*)(void *, IdProbe, unsigned)>(user, 17)(user, {17}, 620) == 2);

    for (const char *version : {"SteamUtils007", "SteamUtils010"}) {
        auto utils = slot<void *(*)(void *, int, const char *)>(client, 9)(client, 1, version);
        assert(slot<int (*)(void *)>(utils, 2)(utils) == 1);
        assert(slot<unsigned (*)(void *)>(utils, 9)(utils) == 620);
    }
    auto friends_iface = static_cast<steam::Friends015 *>(find(1, "SteamFriends015"));
    const std::uint64_t friend_id = 0x0110000100000002ULL;
    fs::create_directories("steam_fake_presence");
    std::ofstream("steam_fake_presence/" + std::to_string(friend_id), std::ios::trunc) << "Portal2-2\n";
    fs::create_directories("steam_fake_lobbies/123");
    std::ofstream("steam_fake_lobbies/123/members", std::ios::trunc) << friend_id << "\n";
    const steam::SteamId friend_steam_id{friend_id};
    assert(friends_iface->GetFriendCount(4) == 1);
    assert(friends_iface->GetFriendByIndex(0, 4).value == friend_id);
    assert(friends_iface->GetFriendRelationship(friend_steam_id) == 3);
    assert(friends_iface->GetFriendPersonaState(friend_steam_id) == 1);
    assert(std::strcmp(friends_iface->GetFriendPersonaName(friend_steam_id), "Portal2-2") == 0);
    steam::FriendGameInfo_t game{};
    assert(friends_iface->GetFriendGamePlayed(friend_steam_id, &game));
    assert(game.m_gameID == 620 && game.m_steamIDLobby == 123);
    assert(friends_iface->HasFriend(friend_steam_id, 4));
    assert(friends_iface->SetRichPresence("status", "testing"));
    assert(std::strcmp(friends_iface->GetFriendRichPresence(steam::SteamId{0x0110000100000001ULL}, "status"), "testing") == 0);
    auto matchmaking = find(1, "SteamMatchMaking009");
    assert(static_cast<steam::Matchmaking009 *>(matchmaking)->GetLobbyOwner(steam::SteamId{0}).value == 0);
    auto coordinator = find(1, "SteamGameCoordinator001");
    assert(!slot<bool (*)(void *, unsigned *)>(coordinator, 1)(coordinator, nullptr));
    auto server_browser = static_cast<steam::MatchmakingServers002 *>(find(1, "SteamMatchMakingServers002"));
    assert(server_browser && !server_browser->RequestInternetServerList(620, nullptr, 0, nullptr));
    assert(server_browser->GetServerCount(nullptr) == 0 && !server_browser->IsRefreshing(nullptr));
    assert(server_browser->PingServer(0, 0, nullptr) == -1);
    auto http = static_cast<steam::HTTP002 *>(find(1, "STEAMHTTP002"));
    assert(http && http->CreateHTTPRequest(0, "http://invalid.test/") == 0);
    steam::Call http_call = 99;
    assert(!http->SendHTTPRequest(1, &http_call) && http_call == 0);
    std::uint32_t body_size = 99;
    assert(!http->GetHTTPResponseBodySize(1, &body_size) && body_size == 0);
    auto inventory = static_cast<steam::Inventory001 *>(find(1, "STEAMINVENTORY_INTERFACE_V001"));
    assert(inventory && inventory->GetResultStatus(-1) == 2);
    steam::SteamInventoryResult inventory_result = 99;
    assert(!inventory->GetAllItems(&inventory_result) && inventory_result == -1);
    std::uint32_t definition_count = 99;
    assert(inventory->GetItemDefinitionIDs(nullptr, &definition_count) && definition_count == 0);
    auto apps = find(1, "STEAMAPPS_INTERFACE_VERSION007");
    assert(!slot<bool (*)(void *)>(apps, 0)(apps));
    assert(slot<GetId>(apps, 20)(apps).value == 0);

    harness::environment("STEAM_FAKE_INTERFACES", nullptr);
    harness::environment("STEAM_FAKE_LOGGED_ON", nullptr);
    assert(!init() && !create("SteamClient020"));
    std::cout << "PASS client factories, exact versions, cache keys and Steam ID return ABI\n";
}

struct Callback {
    // Model the retail CCallbackBase prefix: vtable at +0, flags byte at +4,
    // callback type int at +8. The replacement ABI writes those fields.
    std::uint8_t callback_flags = 0;
    int callback_type = 0;
    Callback *remove = nullptr;
    Callback *add = nullptr;
    unsigned broadcasts = 0;
    unsigned results = 0;
    Call handle = 0;
    std::array<unsigned char, 12> received{};
    virtual void Run(void *data) {
        ++broadcasts;
        std::memcpy(received.data(), data, received.size());
        if (remove)
            steam::async::unregister_callback(remove);
        if (add)
            steam::async::register_callback(add, 1301);
        steam::async::pump();
    }
    virtual void Run(void *data, bool io_failed, Call call) {
        assert(!io_failed);
        ++results;
        handle = call;
        std::memcpy(received.data(), data, received.size());
    }
    virtual int GetCallbackSizeBytes() { return sizeof(received); }
};

#if defined(_WIN32)
__declspec(noinline)
#endif
void test_async() {
    using steam::async::Event;
    using namespace steam::async;
    const std::array<unsigned char, 12> payload{1, 2, 3, 4, 5, 6, 7, 8, 9, 0, 0xff, 13};
    Callback first, second, removed, added, result, wrong;

    first.add = &added;
    first.remove = &removed;
    register_callback(&first, 1301);
    register_callback(&first, 1301);
    register_callback(&second, 1301);
    register_callback(&removed, 1301);
    register_callback(&wrong, 1305);
    Event::broadcast(1301)->publish(payload);
    pump();
    assert(first.broadcasts == 1 && second.broadcasts == 1 && removed.broadcasts == 0);
    assert(added.broadcasts == 0 && wrong.broadcasts == 0);
    assert(first.received == payload && second.received == payload);
    const auto call = Event::result(1309)->publish(payload);
    assert(call);
    register_result(&result, call);
    register_result(&wrong, call ^ (1ULL << 32));
    Event::broadcast(1301)->publish(payload);
    pump();
    pump();
    assert(result.results == 1);
    assert(result.handle == call);
    assert(result.received == payload);
    assert(wrong.results == 0 && added.broadcasts == 1);
    auto cancelled = Event::result(1309)->publish(payload);
    register_result(&result, cancelled);
    unregister_result(&result, cancelled);
    pump();
    assert(result.results == 1);
    for (std::size_t i = 0; i < max_events; ++i)
        Event::broadcast(1301)->publish(payload);
    assert(!Event::result(1309));
    clear();
    pump();
    assert(first.broadcasts == 2);
    Event::broadcast(1301)->publish(payload);
    pump();
    assert(first.broadcasts == 2);
    clear();
    std::cout << "PASS byte-matched broadcast and call result, reentrancy, cancellation and queue capacity\n";
}

struct ExternalCallback {
    std::uint8_t callback_flags = 0;
    int callback_type = 0;
    std::vector<unsigned char> bytes = std::vector<unsigned char>(10240);
    std::size_t expected_size = 0;
    unsigned broadcasts = 0;
    unsigned results = 0;
    Call handle = 0;
    virtual void Run(void *data) {
        ++broadcasts;
        std::memcpy(bytes.data(), data, expected_size);
    }
    virtual void Run(void *data, bool io_failed, Call call) {
        assert(!io_failed);
        ++results;
        handle = call;
        std::memcpy(bytes.data(), data, expected_size);
    }
    virtual int GetCallbackSizeBytes() { return expected_size; }
};

template <typename Integer>
Integer field_at(const ExternalCallback &callback, std::size_t offset) {
    Integer value{};
    std::memcpy(&value, callback.bytes.data() + offset, sizeof(value));
    return value;
}

std::string read_all(const fs::path &path) {
    std::ifstream stream(path, std::ios::binary);
    return {std::istreambuf_iterator<char>(stream), std::istreambuf_iterator<char>()};
}

#if defined(_WIN32)
__declspec(noinline) void test_stats(const char *dll) {
    harness::environment("STEAM_FAKE_INTERFACES", "1");
    auto library = harness::load(dll);
    assert(library);
    constexpr char version[] = "STEAMUSERSTATS_INTERFACE_VERSION011";
    using Factory = void *(*)(int, const char *);
    auto find = symbol<Factory>(library, "SteamInternal_FindOrCreateUserInterface");
    auto stats = find(1, version);
    auto init = symbol<bool (*)()>(library, "SteamAPI_InitSafe");
    assert(init());

    auto set = slot<bool (*)(void *, const char *, int)>(stats, 4);
    assert(set(stats, "wins", 2) && set(stats, "wins", 4));
    auto set_achievement = slot<bool (*)(void *, const char *)>(stats, 7);
    assert(set_achievement(stats, "WIN"));
    assert(read_all("steam_fake_stats/stats.txt") == "i wins 4\n");
    assert(slot<bool (*)(void *, const char *, float)>(stats, 3)(stats, "rate", 1.25f));

    ExternalCallback callback;
    auto register_callback = symbol<void (*)(void *, int)>(library, "SteamAPI_RegisterCallback");
    auto register_result = symbol<void (*)(void *, Call)>(library, "SteamAPI_RegisterCallResult");
    auto pump = symbol<void (*)()>(library, "SteamAPI_RunCallbacks");
    callback.expected_size = 24;
    register_callback(&callback, 1101);
    assert(slot<bool (*)(void *)>(stats, 0)(stats));
    pump();
    assert(callback.broadcasts == 1 && field_at<std::uint64_t>(callback, 0) == 620);
    assert(field_at<int>(callback, 8) == 1);
    constexpr auto local_id = 0x0110000100000001ULL;
    assert(field_at<std::uint64_t>(callback, 12) == local_id);

    auto deliver = [&](Call call, std::size_t size) {
        assert(call);
        callback.expected_size = size;
        const auto previous = callback.results;
        register_result(&callback, call);
        pump();
        assert(callback.results == previous + 1 && callback.handle == call);
    };
    auto create = slot<Call (*)(void *, const char *, int, int)>(stats, 22);
    deliver(create(stats, "wins", 2, 1), 16);
    const auto board = field_at<std::uint64_t>(callback, 0);
    assert(board && field_at<bool>(callback, 8));
    auto upload = slot<Call (*)(void *, std::uint64_t, int, int, const int *, int)>(stats, 31);
    deliver(upload(stats, board, 1, 42, nullptr, 0), 32);
    assert(field_at<bool>(callback, 0) && field_at<std::uint64_t>(callback, 8) == board);
    assert(field_at<int>(callback, 16) == 42 && field_at<bool>(callback, 20));
    assert(read_all("steam_fake_stats/leaderboards.txt") == "wins\t" + std::to_string(local_id) + "\t42\n");
    symbol<void (*)()>(library, "SteamAPI_Shutdown")();
    assert(harness::unload(library));

    library = harness::load(dll);
    assert(library && symbol<bool (*)()>(library, "SteamAPI_InitSafe")());
    stats = symbol<Factory>(library, "SteamInternal_FindOrCreateUserInterface")(1, version);
    int wins = 0;
    float rate = 0;
    bool achieved = false;
    assert(slot<bool (*)(void *, const char *, int *)>(stats, 2)(stats, "wins", &wins) && wins == 4);
    assert(slot<bool (*)(void *, const char *, float *)>(stats, 1)(stats, "rate", &rate) && rate == 1.25f);
    assert(slot<bool (*)(void *, const char *, bool *)>(stats, 6)(stats, "WIN", &achieved) && achieved);
    register_result = symbol<void (*)(void *, Call)>(library, "SteamAPI_RegisterCallResult");
    pump = symbol<void (*)()>(library, "SteamAPI_RunCallbacks");
    deliver(slot<Call (*)(void *, const char *)>(stats, 23)(stats, "wins"), 16);
    const auto restored_board = field_at<std::uint64_t>(callback, 0);
    assert(restored_board && field_at<bool>(callback, 8));
    auto download = slot<Call (*)(void *, std::uint64_t, int, int, int)>(stats, 28);
    deliver(download(stats, restored_board, 0, 0, 0), 24);
    const auto entries = field_at<std::uint64_t>(callback, 8);
    assert(entries && field_at<int>(callback, 16) == 1);
    struct Entry {
        std::uint64_t user;
        int rank, score, detail_count;
        std::uint64_t ugc;
    };
    static_assert(sizeof(Entry) == 32 && offsetof(Entry, ugc) == 24);
    Entry entry{0, 0, 0, -1, UINT64_MAX};
    auto get_entry = slot<bool (*)(void *, std::uint64_t, int, Entry *, int *, int)>(stats, 30);
    assert(get_entry(stats, entries, 0, &entry, nullptr, 0));
    assert(entry.user == local_id && entry.rank == 1 && entry.score == 42);
    assert(entry.detail_count == 0 && entry.ugc == 0);
    symbol<void (*)()>(library, "SteamAPI_Shutdown")();
    assert(harness::unload(library));
    harness::environment("STEAM_FAKE_INTERFACES", nullptr);
    std::cout << "PASS Win32 stats callbacks, leaderboard entry layout and persistence across DLL reload\n";
}
#endif

void test_storage(void *library) {
    harness::environment("STEAM_FAKE_INTERFACES", "1");
    auto find = symbol<void *(*)(int, const char *)>(library, "SteamInternal_FindOrCreateUserInterface");
    auto client = symbol<void *(*)()>(library, "SteamClient")();
    auto get = slot<void *(*)(void *, int, int, const char *)>(client, 17);
    const char *version = "STEAMREMOTESTORAGE_INTERFACE_VERSION012";
    void *storage = get(client, 1, 1, version);
    assert(storage && storage == find(1, version));
    assert(!get(client, 1, 1, "STEAMREMOTESTORAGE_INTERFACE_VERSION016"));

    auto register_callback = symbol<void (*)(void *, int)>(library, "SteamAPI_RegisterCallback");
    auto unregister_callback = symbol<void (*)(void *)>(library, "SteamAPI_UnregisterCallback");
    auto register_result = symbol<void (*)(void *, Call)>(library, "SteamAPI_RegisterCallResult");
    auto pump = symbol<void (*)()>(library, "SteamAPI_RunCallbacks");
    auto shutdown = symbol<void (*)()>(library, "SteamAPI_Shutdown");
    auto init = symbol<bool (*)()>(library, "SteamAPI_InitSafe");
    auto write = slot<bool (*)(void *, const char *, const void *, int)>(storage, 0);
    auto read = slot<int (*)(void *, const char *, void *, int)>(storage, 1);
    auto size = slot<int (*)(void *, const char *)>(storage, 12);
    auto file_exists = slot<bool (*)(void *, const char *)>(storage, 10);

    const std::array<char, 5> config{'h', 'i', '\0', '\n', '!'};
    assert(write(storage, "cfg/Config.CFG", config.data(), config.size()));
    assert(read_all("steam_fake_remote/cfg/config.cfg") == std::string(config.data(), config.size()));
    assert(write(storage, "empty", nullptr, 0));
    assert(file_exists(storage, "empty") && size(storage, "empty") == 0);
    assert(!file_exists(storage, "missing"));
    assert(!write(storage, "../outside", config.data(), config.size()));
    assert(!write(storage, "/tmp/outside", config.data(), config.size()));
    assert(!write(storage, "cfg/config.cfg", nullptr, 1));
    assert(!write(storage, "cfg/config.cfg", config.data(), -1));
    std::error_code symlink_error;
    fs::create_symlink("config.cfg", "steam_fake_remote/cfg/link", symlink_error);
    if (!symlink_error)
        assert(!file_exists(storage, "cfg/link") && !write(storage, "cfg/link", nullptr, 0));
    else
        std::cout << "SKIP symbolic-link check: " << symlink_error.message() << '\n';
    shutdown();
    assert(init());
    std::array<char, 5> restored{};
    assert(size(storage, "cfg/config.cfg") == 5);
    assert(read(storage, "cfg/config.cfg", restored.data(), restored.size()) == 5 && restored == config);
    assert(read(storage, "cfg/config.cfg", restored.data(), 3) == 3);

    ExternalCallback result;
    auto deliver = [&](Call call, std::size_t bytes) {
        assert(call);
        result.expected_size = bytes;
        unsigned previous = result.results;
        register_result(&result, call);
        pump();
        assert(result.results == previous + 1 && result.handle == call);
        pump();
        assert(result.results == previous + 1);
    };

    using IdMethod = Call (*)(void *, std::uint64_t);
    using EnumMethod = Call (*)(void *, std::uint32_t);
    struct Tags { const char *const *strings; int count; };
    auto publish = slot<Call (*)(void *, const char *, const char *, unsigned, const char *,
                                const char *, int, Tags *, int)>(storage, 27);
    auto details = slot<Call (*)(void *, std::uint64_t, unsigned)>(storage, 36);
    auto enumpub = slot<EnumMethod>(storage, 38);
    auto subscribe = slot<IdMethod>(storage, 39);
    auto enumsub = slot<EnumMethod>(storage, 40);
    auto unsubscribe = slot<IdMethod>(storage, 41);
    auto download = slot<Call (*)(void *, std::uint64_t, unsigned)>(storage, 21);
    auto action = slot<Call (*)(void *, std::uint64_t, int)>(storage, 48);
    auto enumaction = slot<Call (*)(void *, int, unsigned)>(storage, 49);
    const char *strings[] = {"Singleplayer", "Easy"};
    Tags tags{strings, 2};
    std::ofstream("fixture.bin", std::ios::binary) << "raw fallback";
    std::ofstream("preview.dat", std::ios::binary) << "thumbnail";
    assert(write(storage, "fixture.bin", config.data(), config.size()));

    // Offsets are independent of the library types and use the SDK platform packing.
#if defined(_WIN32)
    constexpr unsigned id_field = 8, publication_size = 24, mutation_size = 16;
    constexpr unsigned list_size = 416, dates_size = 616, list_ids = 16, list_times = 416;
    constexpr unsigned action_size = 24, action_field = 16;
    constexpr unsigned details_size = 9760, creator = 16, consumer = 20, title = 24, description = 153;
    constexpr unsigned content = 8160, preview = 8168, owner = 8176, created = 8184, updated = 8188;
    constexpr unsigned visibility = 8192, banned = 8196, filename = 9223;
    constexpr unsigned file_bytes = 9484, preview_bytes = 9488, file_type = 9748, accepted = 9752;
    constexpr unsigned download_size = 296, download_app = 16, download_bytes = 20;
    constexpr unsigned download_name = 24, download_owner = 288;
#else
    constexpr unsigned id_field = 4, publication_size = 16, mutation_size = 12;
    constexpr unsigned list_size = 412, dates_size = 612, list_ids = 12, list_times = 412;
    constexpr unsigned action_size = 16, action_field = 12;
    constexpr unsigned details_size = 9748, creator = 12, consumer = 16, title = 20, description = 149;
    constexpr unsigned content = 8152, preview = 8160, owner = 8168, created = 8176, updated = 8180;
    constexpr unsigned visibility = 8184, banned = 8188, filename = 9215;
    constexpr unsigned file_bytes = 9476, preview_bytes = 9480, file_type = 9740, accepted = 9744;
    constexpr unsigned download_size = 288, download_app = 12, download_bytes = 16;
    constexpr unsigned download_name = 20, download_owner = 280;
#endif
    deliver(publish(storage, "fixture.bin", "preview.dat", 620, "Original title", "Notes", 0, &tags, 1), publication_size);
    std::array<unsigned char, publication_size> published{};
    published[0] = published[id_field] = 1;
    assert(std::memcmp(result.bytes.data(), published.data(), published.size()) == 0);
    const auto id = field_at<std::uint64_t>(result, id_field);
    const fs::path item = "steam_fake_workshop/items/1";
    assert(read_all(item / "file") == std::string(config.data(), config.size()));
    assert(read_all(item / "preview") == "thumbnail");
    assert(read_all(item / "meta").find("tags=Singleplayer,Easy\n") != std::string::npos);
    assert(read_all("steam_fake_workshop/nextid") == "2\n");

    deliver(enumpub(storage, 0), list_size);
    assert(field_at<int>(result, 0) == 1 && field_at<int>(result, 4) == 1);
    assert(field_at<int>(result, 8) == 1 && field_at<std::uint64_t>(result, list_ids) == id);
    deliver(enumpub(storage, 1), list_size);
    assert(field_at<int>(result, 4) == 0 && field_at<int>(result, 8) == 1);
    deliver(subscribe(storage, 4444), mutation_size);
    assert(field_at<int>(result, 0) == 9 && field_at<std::uint64_t>(result, id_field) == 4444);
    deliver(subscribe(storage, id), mutation_size);
    assert(field_at<int>(result, 0) == 1 && field_at<std::uint64_t>(result, id_field) == id);
    deliver(action(storage, id, 0), action_size);
    assert(field_at<int>(result, 0) == 1 && field_at<int>(result, action_field) == 0);
    deliver(action(storage, id, 1), action_size);
    assert(field_at<int>(result, 0) == 1 && field_at<int>(result, action_field) == 1);
    assert(read_all("steam_fake_workshop/played").starts_with("1 "));
    assert(read_all("steam_fake_workshop/completed").starts_with("1 "));

    auto open_update = slot<IdMethod>(storage, 28);
    auto field_update = [&](unsigned index) {
        return slot<bool (*)(void *, std::uint64_t, const char *)>(storage, index);
    };
    auto commit = slot<IdMethod>(storage, 35);
    const auto update = open_update(storage, id);
    assert(update != UINT64_MAX);
    std::array<Call, 31> waiting{};
    for (Call &handle : waiting) {
        handle = open_update(storage, id);
        assert(handle != UINT64_MAX && handle != update);
    }
    assert(open_update(storage, id) == UINT64_MAX);
    assert(field_update(31)(storage, update, "Updated title"));
    assert(field_update(32)(storage, update, "Updated description"));
    assert(field_update(42)(storage, update, "Changes"));
    assert(slot<bool (*)(void *, std::uint64_t, int)>(storage, 33)(storage, update, 2));
    assert(slot<bool (*)(void *, std::uint64_t, Tags *)>(storage, 34)(storage, update, nullptr));
    assert(field_update(29)(storage, update, "does-not-exist"));
    deliver(commit(storage, update), publication_size);
    assert(field_at<int>(result, 0) == 2);
    assert(read_all(item / "meta").find("title=Original title\n") != std::string::npos);
    assert(field_update(29)(storage, update, "fixture.bin"));
    assert(field_update(30)(storage, update, "preview.dat"));
    deliver(commit(storage, update), publication_size);
    assert(field_at<int>(result, 0) == 1 && field_at<std::uint64_t>(result, id_field) == id);
    auto recycled = open_update(storage, id);
    assert(recycled != UINT64_MAX && recycled != update && recycled > waiting.back());
    assert(!field_update(31)(storage, update, "stale request"));
    assert(field_update(31)(storage, recycled, "never committed"));

    shutdown();
    assert(init());
    assert(!field_update(31)(storage, recycled, "after shutdown"));
    deliver(enumsub(storage, 0), dates_size);
    assert(field_at<int>(result, 0) == 1 && field_at<int>(result, 4) == 1);
    assert(field_at<std::uint64_t>(result, list_ids) == id && field_at<unsigned>(result, list_times) != 0);
    deliver(enumaction(storage, 1, 0), 616);
    assert(field_at<int>(result, 0) == 1 && field_at<int>(result, 4) == 1);
    assert(field_at<int>(result, 8) == 1 && field_at<std::uint64_t>(result, 16) == id);
    deliver(details(storage, id, 0), details_size);
    assert(field_at<int>(result, 0) == 1 && field_at<std::uint64_t>(result, id_field) == id);
    assert(field_at<unsigned>(result, creator) == 620 && field_at<unsigned>(result, consumer) == 620);
    auto str = [&](unsigned offset) { return reinterpret_cast<const char *>(result.bytes.data() + offset); };
    assert(std::string_view(str(title)) == "Updated title");
    assert(std::string_view(str(description)) == "Updated description");
    assert(field_at<std::uint64_t>(result, content) == id);
    assert(field_at<int>(result, visibility) == 2 && field_at<unsigned char>(result, banned) == 0);
    assert(std::string_view(str(filename)) == "fixture.bin");
    assert(field_at<int>(result, file_bytes) == 5 && field_at<int>(result, preview_bytes) == 9);
    assert(field_at<int>(result, file_type) == 1 && field_at<unsigned>(result, accepted) == 0);
    std::array<unsigned char, details_size> expected{};
    auto place = [&]<typename T>(std::size_t offset, T value) {
        std::memcpy(expected.data() + offset, &value, sizeof(T));
    };
    auto put_string = [&](std::size_t offset, std::string_view value) {
        std::memcpy(expected.data() + offset, value.data(), value.size());
    };
    const auto persisted_meta = read_all(item / "meta");
    auto meta_time = [&](std::string_view field) {
        const auto start = persisted_meta.find(field);
        assert(start != std::string::npos);
        return static_cast<std::uint32_t>(std::stoul(persisted_meta.substr(start + field.size())));
    };
    place(0, std::int32_t(1));
    place(id_field, id);
    place(creator, std::uint32_t(620));
    place(consumer, std::uint32_t(620));
    put_string(title, "Updated title");
    put_string(description, "Updated description");
    place(content, id);
    place(preview, std::uint64_t(UINT64_MAX));
    place(owner, std::uint64_t(0x0110000100000001ULL));
    place(created, meta_time("\ntime="));
    place(updated, meta_time("\nupdated="));
    place(visibility, std::int32_t(2));
    put_string(filename, "fixture.bin");
    place(file_bytes, std::int32_t(5));
    place(preview_bytes, std::int32_t(9));
    place(file_type, std::int32_t(1));
    assert(std::memcmp(result.bytes.data(), expected.data(), expected.size()) == 0);
    deliver(details(storage, 4444, 0), details_size);
    assert(field_at<int>(result, 0) == 9);

    deliver(download(storage, id, 0), download_size);
    assert(field_at<int>(result, 0) == 1 && field_at<std::uint64_t>(result, id_field) == id);
    assert(field_at<unsigned>(result, download_app) == 620 && field_at<int>(result, download_bytes) == 5);
    assert(std::string_view(str(download_name)) == "fixture.bin");
    assert(field_at<std::uint64_t>(result, download_owner) == 0x0110000100000001ULL);
    assert(read_all("steam_fake_workshop/cache/1.ugc") == std::string(config.data(), config.size()));
    auto ugc_read = slot<int (*)(void *, std::uint64_t, void *, int, unsigned, int)>(storage, 24);
    assert(ugc_read(storage, id, restored.data(), 5, 0, 0) == 5 && restored == config);
    assert(ugc_read(storage, id, restored.data(), 5, 0, 0) == 0);
    deliver(unsubscribe(storage, id), mutation_size);
    assert(field_at<int>(result, 0) == 1 && read_all("steam_fake_workshop/subscriptions").empty());
    deliver(slot<IdMethod>(storage, 37)(storage, id), mutation_size);
    assert(field_at<int>(result, 0) == 1 && fs::exists(item / "file"));

    deliver(publish(storage, "fixture.bin", "preview.dat", 620, "Next", "Notes", 0, nullptr, 1), publication_size);
    assert(field_at<std::uint64_t>(result, id_field) == 2);
    for (std::uint64_t published_id = 3; published_id <= 52; ++published_id) {
        deliver(publish(storage, "fixture.bin", "preview.dat", 620, "Page", "", 0, nullptr, 1), publication_size);
        assert(field_at<int>(result, 0) == 1 && field_at<std::uint64_t>(result, id_field) == published_id);
    }
    deliver(enumpub(storage, 0), list_size);
    assert(field_at<int>(result, 4) == 50 && field_at<int>(result, 8) == 52);
    assert(field_at<std::uint64_t>(result, list_ids) == 1 && field_at<std::uint64_t>(result, list_ids + 49 * 8) == 50);
    deliver(enumpub(storage, 50), list_size);
    assert(field_at<int>(result, 4) == 2 && field_at<int>(result, 8) == 52);
    assert(field_at<std::uint64_t>(result, list_ids) == 51 && field_at<std::uint64_t>(result, list_ids + 8) == 52);
    shutdown();
    harness::environment("STEAM_FAKE_INTERFACES", nullptr);
    std::cout << "PASS Cloud disk round-trip, Workshop payloads, updates, errors and persistence\n";
}

}  // namespace

int main(int argc, char **argv) try {
    assert(argc == 2);
    TempDirectory directory;
#if defined(_WIN32)
    test_stats(argv[1]);
#endif
    test_async();
    void *library = harness::load(argv[1]);
    if (!library) {
        std::cerr << harness::error() << '\n';
        return 1;
    }
    test_bootstrap(library);
    test_interfaces(library);
    test_storage(library);
    assert(harness::unload(library));
} catch (const std::exception &error) {
    std::cerr << error.what() << '\n';
    return 1;
}
