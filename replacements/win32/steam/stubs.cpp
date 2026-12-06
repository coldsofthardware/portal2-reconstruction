// Universal benign stub for interfaces the game only checks for non-null
// presence during its all-or-nothing client initialization chain.
// This is presence-only: x86 virtual methods use callee cleanup, so invoking
// any stubbed method with stack arguments corrupts the caller's stack. Add a
// typed vtable before exposing an interface whose methods can actually run.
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
    return &universal_object;
}

}  // namespace steam
