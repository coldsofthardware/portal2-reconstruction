#pragma once

#include <cstddef>
#include <cstdint>
#include <cstdlib>

namespace steam {

using Call = std::uint64_t;
using Handle = std::int32_t;
using AppId = std::uint32_t;

// Retain the SDK aggregate type. Microsoft x86 virtual methods receive a
// hidden result buffer with this in ECX. The SysV compiler uses its own ABI.
#pragma pack(push, 1)
struct SteamId {
    std::uint64_t value;
};
#pragma pack(pop)

struct Context {
    void (*create)(void **);
    std::uint32_t generation;
    void *interface;
};

static_assert(sizeof(void *) == 4 && sizeof(bool) == 1);
static_assert(sizeof(Context) == 12 && alignof(Context) == 4 && offsetof(Context, interface) == 8);
static_assert(sizeof(SteamId) == 8 && alignof(SteamId) == 1);

inline constexpr AppId app_id = 620;
inline constexpr std::uint64_t base_id = 0x0110000100000001ULL;

// Per-instance identity: two co-op instances on one host must be distinguishable.
// STEAM_FAKE_INSTANCE=n shifts the id by n. Initialized once at library load.
inline const SteamId local_id = [] {
    std::uint64_t id = base_id;
    if (const char *env = std::getenv("STEAM_FAKE_INSTANCE"))
        id += std::strtoull(env, nullptr, 10);
    return SteamId{id};
}();
inline constexpr Handle local_handle = 1;

}  // namespace steam
