/* MSVC x86 thiscall bridge for the validation harnesses.
 *
 * The replacement libraries are real C++ classes; under MSVC their virtual
 * methods use the thiscall convention (this in ecx, remaining args pushed
 * right-to-left on the stack, callee cleans). The Linux harnesses call
 * vtable slots as plain cdecl function pointers with the object passed as
 * an explicit first stack argument, matching i386 SysV. That does not work
 * on Windows, so slot() returns a small invoker object instead; its
 * operator() packs the trailing arguments into a byte buffer and transfers
 * control through thiscall_bridge below, which reproduces the exact stack
 * layout a thiscall callee expects.
 *
 * Argument packing: every trivially copyable argument occupies its size
 * rounded up to a multiple of 4 bytes, in declaration order — the MSVC x86
 * pushing rules for both cdecl and thiscall. Return values come back in
 * edx:eax, covering scalars and the 8-byte CSteamID aggregate, which MSVC
 * returns in edx:eax rather than through a hidden pointer. */
#pragma once

#include <cstdint>
#include <cstring>
#include <type_traits>

// VMAPI/VMTHIS adapt the harnesses fake-interface free functions to the
// thiscall contract: the first parameter binds ecx (the object), the second
// absorbs edx, and the real arguments land on the stack exactly where a
// thiscall callee expects them. On Linux the macros reduce to the original
// cdecl form with an explicit leading object parameter.
#ifdef _WIN32
#define VMAPI __fastcall
#define VMTHIS void *, void *,
#define VMTHIS0 void *, void *
#else
#define VMAPI
#define VMTHIS void *,
#define VMTHIS0 void *
#endif

namespace vcall {

static __declspec(naked) std::uint64_t __cdecl bridge_impl(void *, void *,
                                                           const unsigned char *,
                                                           std::uint32_t) {
    __asm {
        push ebp
        mov ebp, esp
        push esi
        push edi
        push ebx
        mov ebx, [ebp + 20]        // byte count
        add ebx, 3
        and ebx, 0xFFFFFFFC        // round allocation up to 4
        sub esp, ebx
        mov edi, esp
        mov esi, [ebp + 16]        // source buffer
        xor edx, edx
    copyloop:
        cmp edx, ebx
        jae copied
        mov al, [esi + edx]
        mov [edi + edx], al
        inc edx
        jmp copyloop
    copied:
        mov ecx, [ebp + 8]         // this
        mov eax, [ebp + 12]        // target function
        call eax
        // edx:eax now hold the return value; the callee has cleaned the
        // argument bytes, so esp is back at the pre-call frame position.
        lea esp, [ebp - 12]
        pop ebx
        pop edi
        pop esi
        pop ebp
        ret
    }
}

namespace detail {

template <typename T>
inline void pack_one(unsigned char *&out, const T &value) {
    static_assert(std::is_trivially_copyable<T>::value, "vcall args must be trivially copyable");
    constexpr std::size_t slot = (sizeof(T) + 3u) & ~std::size_t(3u);
    unsigned char zero[slot] = {};
    std::memcpy(out, zero, slot);
    std::memcpy(out, &value, sizeof(T));
    out += slot;
}

// Reference parameters pass the object's address, matching how the
// callee receives them; value parameters copy the object itself. The
// arguments have already been converted to the declared types by the
// typed operator() signature, so no further adjustment is needed here.
template <typename Declared, typename Given>
inline void pack_as(unsigned char *&out, const Given &value) {
    if constexpr (std::is_reference<Declared>::value) {
        using Pointee = typename std::remove_reference<Declared>::type;
        const Pointee *pointer = &value;
        pack_one(out, pointer);
    } else {
        pack_one(out, value);
    }
}

template <typename Fn>
struct traits;

template <typename R, typename... A>
struct traits<R (*)(A...)> {
    using result = R;
};

// x86 MSVC returns float and double in the x87 ST(0) register rather than
// edx:eax. This variant performs the same call and then moves ST(0) into
// edx:eax as a double-precision bit pattern; cast_result converts it back
// to the callee's floating type.
static __declspec(naked) std::uint64_t __cdecl bridge_impl_float(void *, void *,
                                                                 const unsigned char *,
                                                                 std::uint32_t) {
    __asm {
        push ebp
        mov ebp, esp
        push esi
        push edi
        push ebx
        mov ebx, [ebp + 20]
        add ebx, 3
        and ebx, 0xFFFFFFFC
        sub esp, ebx
        mov edi, esp
        mov esi, [ebp + 16]
        xor edx, edx
    copyloopf:
        cmp edx, ebx
        jae copiedf
        mov al, [esi + edx]
        mov [edi + edx], al
        inc edx
        jmp copyloopf
    copiedf:
        mov ecx, [ebp + 8]
        mov eax, [ebp + 12]
        call eax
        sub esp, 8
        fstp qword ptr [esp]
        mov eax, [esp]
        mov edx, [esp + 4]
        add esp, 8
        lea esp, [ebp - 12]
        pop ebx
        pop edi
        pop esi
        pop ebp
        ret
    }
}

template <typename R, bool is_class = std::is_class<R>::value>
struct memory_return {
    static constexpr bool value = false;
    static constexpr std::size_t bytes = 1;
};
template <typename R>
struct memory_return<R, true> {
    static constexpr bool value = sizeof(R) > 4;
    static constexpr std::size_t bytes = value ? sizeof(R) : 1;
};

template <typename R>
inline R cast_result(std::uint64_t bits) {
    if constexpr (std::is_void<R>::value) {
        return;
    } else if constexpr (std::is_same<R, float>::value) {
        double d;
        std::memcpy(&d, &bits, 8);
        return static_cast<float>(d);
    } else if constexpr (std::is_same<R, double>::value) {
        double d;
        std::memcpy(&d, &bits, 8);
        return d;
    } else if constexpr (std::is_reference<R>::value) {
        using Target = typename std::remove_reference<R>::type;
        Target *pointer = nullptr;
        std::memcpy(&pointer, &bits, sizeof(pointer));
        return *pointer;
    } else if constexpr (sizeof(R) <= 8 && std::is_trivially_copyable<R>::value) {
        R out{};
        std::memcpy(&out, &bits, sizeof(R));
        return out;
    } else {
        static_assert(sizeof(R) <= 8, "vcall: unsupported return type size");
    }
}

}  // namespace detail

template <typename Fn>
struct Invoker;

// The invoker is specialized on the full cdecl function type so call sites
// convert arguments exactly as they would through a plain function pointer:
// passing int where the interface method takes a uint64 must widen to an
// 8-byte stack argument, not pack the 4 bytes of the literal.
template <typename R, typename... A>
struct Invoker<R (*)(void *, A...)> {
    void *target;

    explicit operator bool() const { return target != nullptr; }
    friend bool operator==(const Invoker &inv, std::nullptr_t) { return inv.target == nullptr; }
    friend bool operator!=(const Invoker &inv, std::nullptr_t) { return inv.target != nullptr; }

    R operator()(void *object, A... args) const {
        unsigned char buffer[256];
        unsigned char *cursor = buffer;
        // MSVC x86 returns class-type aggregates larger than 4 bytes through
        // a hidden pointer occupying the first stack slot (verified
        // empirically against cl v143: the thiscall callee does ret 4 on the
        // hidden pointer and writes the result through it). 8-byte scalars
        // still come back in edx:eax.
        constexpr bool memret = detail::memory_return<R>::value;
        unsigned char result[detail::memory_return<R>::bytes] = {};
        if constexpr (memret) {
            void *pointer = result;
            detail::pack_one(cursor, pointer);
        }
        if constexpr (sizeof...(A) > 0) {
            (detail::pack_as<A>(cursor, args), ...);
        }
        const std::size_t used = static_cast<std::size_t>(cursor - buffer);
        const bool floating = std::is_floating_point<R>::value;
        const std::uint64_t bits =
            (floating ? &detail::bridge_impl_float : &bridge_impl)(
                object, target, buffer, static_cast<std::uint32_t>(used));
        if constexpr (!std::is_void<R>::value) {
            if constexpr (memret) {
                R out{};
                std::memcpy(&out, result, sizeof(R));
                return out;
            } else {
                return detail::cast_result<R>(bits);
            }
        }
    }
};

template <typename Fn>
inline Invoker<Fn> invoker(void *object, unsigned index) {
    void *const *table;
    std::memcpy(&table, object, sizeof(table));
    return Invoker<Fn>{table[index]};
}

}  // namespace vcall
