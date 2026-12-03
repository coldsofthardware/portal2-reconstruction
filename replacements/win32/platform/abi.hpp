#pragma once

#if defined(_WIN32)
#define P2_EXPORT
#define P2_PROTECTED
#define P2_HOST_EXPORT __declspec(dllexport)
#define P2_THISCALL __thiscall
#else
#define P2_EXPORT __attribute__((visibility("default")))
#define P2_PROTECTED __attribute__((visibility("protected")))
#define P2_HOST_EXPORT P2_EXPORT
#define P2_THISCALL
#endif

namespace platform {

template<class Function>
struct MemberCall;

template<class Result, class... Args>
struct MemberCall<Result (*)(void *, Args...)> {
    using Type = Result (P2_THISCALL *)(void *, Args...);
};

template<class Function>
using Member = typename MemberCall<Function>::Type;

}  // namespace platform
