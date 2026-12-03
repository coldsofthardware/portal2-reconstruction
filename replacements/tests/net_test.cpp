// Two-instance P2P wire smoke test. Role-driven through STEAM_FAKE_NET_ROLE:
//   send: transmit 3 tagged datagrams to the peer instance
//   recv: poll up to 15s and verify all 3 arrive intact, in order, with correct sender
// Instances are differentiated by STEAM_FAKE_INSTANCE (0 = sender, 1 = receiver).

#include <cassert>
#include <cstring>
#include <dlfcn.h>
#include <iostream>
#include <string>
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

constexpr std::uint64_t base = 0x0110000100000001ULL;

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
    void *net = find(1, "SteamNetworking005");
    if (!net) {
        std::cerr << "no networking interface\n";
        return 1;
    }
    using Send = bool (*)(void *, IdProbe, const void *, unsigned, int, int);
    using Avail = bool (*)(void *, unsigned *, int);
    using Read = bool (*)(void *, void *, unsigned, unsigned *, IdProbe *, int);

    const bool sender = std::string_view{role} == "send";
    // The two instances share a working copy of the peer registry only when run
    // from the same directory — the launcher handles that.
    if (sender) {
        // wait for the receiver's endpoint to publish
        IdProbe peer{base + 1};
        bool up = false;
        for (int i = 0; i < 100 && !up; ++i) {
            const char *ping = "probe";
            up = slot<Send>(net, 0)(net, peer, ping, 5, 0, 0);
            if (!up) usleep(100000);
        }
        if (!up) {
            std::cerr << "peer endpoint never appeared\n";
            return 1;
        }
        for (int n = 0; n < 3; ++n) {
            std::string payload = "ping" + std::to_string(n);
            if (!slot<Send>(net, 0)(net, peer, payload.data(), payload.size(), 0, 0)) {
                std::cerr << "send failed at " << n << '\n';
                return 1;
            }
        }
        std::cout << "sent 3\n";
        return 0;
    }

    int got = 0;
    for (int waited = 0; waited < 150 && got < 3; ++waited) {
        unsigned size = 0;
        if (!slot<Avail>(net, 1)(net, &size, 0)) {
            usleep(100000);
            continue;
        }
        // skip the sender's initial probe datagrams
        char buffer[128] = {};
        unsigned out = 0;
        IdProbe from{};
        if (!slot<Read>(net, 2)(net, buffer, sizeof(buffer), &out, &from, 0))
            continue;
        if (std::string_view{buffer, out} == "probe")
            continue;
        const std::string expect = "ping" + std::to_string(got);
        if (std::string_view{buffer, out} != expect) {
            std::cerr << "payload mismatch: got '" << std::string(buffer, out) << "' want '" << expect << "'\n";
            return 1;
        }
        if (from.value != base + 0) {
            std::cerr << "wrong sender id\n";
            return 1;
        }
        ++got;
    }
    if (got != 3) {
        std::cerr << "only got " << got << "/3\n";
        return 1;
    }
    std::cout << "received 3/3 intact, correct order, correct sender\n";
    return 0;
}
