#pragma once

#include "windows.hpp"

#include <cstdlib>
#include <optional>
#include <string>

#if !defined(_WIN32)
#include <dlfcn.h>
#include <strings.h>
#endif

namespace platform {

inline std::optional<std::string> environment(const char *name) {
#if defined(_WIN32)
    const DWORD size = GetEnvironmentVariableA(name, nullptr, 0);
    if (!size)
        return std::nullopt;
    std::string value(size, '\0');
    const DWORD length = GetEnvironmentVariableA(name, value.data(), size);
    if (!length || length >= size)
        return std::nullopt;
    value.resize(length);
    return value;
#else
    const char *value = std::getenv(name);
    return value ? std::optional<std::string>(value) : std::nullopt;
#endif
}

inline void *host_symbol(const char *name) {
#if defined(_WIN32)
    // Steam and Source can load localize from a launcher rather than the game EXE.
    for (const auto module : {GetModuleHandleW(nullptr), GetModuleHandleW(L"tier0.dll"),
                              GetModuleHandleW(L"vstdlib.dll"), GetModuleHandleW(L"engine.dll")}) {
        if (const auto address = module ? GetProcAddress(module, name) : nullptr)
            return reinterpret_cast<void *>(address);
    }
    return nullptr;
#else
    return dlsym(RTLD_DEFAULT, name);
#endif
}

inline int insensitive_compare(const char *left, const char *right, std::size_t length) {
#if defined(_WIN32)
    return _strnicmp(left, right, length);
#else
    return strncasecmp(left, right, length);
#endif
}

}  // namespace platform
