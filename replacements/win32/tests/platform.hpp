#pragma once

#include "platform/abi.hpp"
#include "platform/files.hpp"
#include "platform/windows.hpp"

#include <cassert>
#include <cstdlib>
#include <filesystem>

#if !defined(_WIN32)
#include <dlfcn.h>
#endif

namespace harness {

inline void *load(const char *name) {
#if defined(_WIN32)
    return LoadLibraryA(name);
#else
    return dlopen(name, RTLD_NOW | RTLD_LOCAL);
#endif
}
inline void *symbol(void *module, const char *name) {
#if defined(_WIN32)
    return reinterpret_cast<void *>(GetProcAddress(static_cast<HMODULE>(module), name));
#else
    return dlsym(module, name);
#endif
}
inline bool unload(void *module) {
#if defined(_WIN32)
    return FreeLibrary(static_cast<HMODULE>(module)) != 0;
#else
    return dlclose(module) == 0;
#endif
}
inline std::string error() {
#if defined(_WIN32)
    return "Win32 error " + std::to_string(GetLastError());
#else
    const char *message = dlerror();
    return message ? message : "dynamic loader failed";
#endif
}
inline void environment(const char *name, const char *value) {
#if defined(_WIN32)
    if (!SetEnvironmentVariableA(name, value))
        assert(!value && GetLastError() == ERROR_ENVVAR_NOT_FOUND);
#else
    assert((value ? setenv(name, value, 1) : unsetenv(name)) == 0);
#endif
}
inline std::filesystem::path temp_directory() {
    auto temp = platform::make_temp_directory(std::filesystem::temp_directory_path());
    assert(temp);
    return *temp;
}

}  // namespace harness
