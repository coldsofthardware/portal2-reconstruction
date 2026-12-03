/* Minimal dlfcn.h shim for MSVC mapping to the Win32 loader.
   RTLD_DEFAULT is implemented by searching the exe module first and then
   every module currently loaded in the process, matching the Linux
   global-scope lookup the libraries rely on for host singletons. */
#pragma once
#include <windows.h>
#include <psapi.h>

#define RTLD_NOW 2
#define RTLD_LOCAL 0
#define RTLD_DEFAULT ((void *)0)
#define RTLD_NEXT ((void *)-1)

static inline void *dlopen(const char *file, int) {
    if (!file)
        return (void *)GetModuleHandleA(nullptr);
    return (void *)LoadLibraryA(file);
}

static inline void *dlsym(void *handle, const char *name) {
    if (handle == RTLD_DEFAULT || handle == RTLD_NEXT) {
        HMODULE exe = GetModuleHandleA(nullptr);
        if (exe) {
            if (void *found = (void *)GetProcAddress(exe, name))
                return found;
        }
        HMODULE modules[256];
        DWORD needed = 0;
        if (EnumProcessModules(GetCurrentProcess(), modules, sizeof(modules), &needed)) {
            DWORD count = needed / sizeof(HMODULE);
            if (count > 256)
                count = 256;
            for (DWORD i = 0; i < count; ++i) {
                if (void *found = (void *)GetProcAddress(modules[i], name))
                    return found;
            }
        }
        return nullptr;
    }
    return (void *)GetProcAddress((HMODULE)handle, name);
}

static inline int dlclose(void *handle) {
    return FreeLibrary((HMODULE)handle) ? 0 : -1;
}

static inline const char *dlerror() { return "win32 loader error"; }
