// Universal benign stub for interfaces the game only checks for non-null
// presence during its all-or-nothing client initialization chain.
// On x86 cdecl a single no-arg-shaped function body is ABI-compatible with
// any signature: caller cleans the stack, eax=0 is the universal result.
#include "vtables.hpp"

#include <array>
#include <cstdio>
#include <cstdlib>

namespace steam {

namespace {

int null_method() { return 0; }

using Method = int (*)();
alignas(void *) std::array<Method, 256> universal_vtable{};
alignas(void *) void *universal_object = nullptr;

struct UniversalInit {
    UniversalInit() {
        universal_vtable.fill(&null_method);
        universal_object = &universal_vtable;
    }
};

UniversalInit universal_init;

}  // namespace

void *stub_interface() {
    if (std::getenv("STEAM_FAKE_TRACE")) {
        void *caller = __builtin_return_address(0);
        std::fprintf(stderr, "[stub] handed out from %p\n", caller);
    }
    return &universal_object;
}

}  // namespace steam
