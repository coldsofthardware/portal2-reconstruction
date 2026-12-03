/* Force-included compatibility header for the MSVC x86 port.
   Removes GNU visibility attributes; DLL export control is entirely
   done through .def files so exact symbol sets match the documentation. */
#pragma once

#ifdef _WIN32
#define __attribute__(x)
#endif

/* libstdc++ leaks these transitively where MSVC does not; including them
   here keeps the sources untouched. */
#include <iterator>
#include <algorithm>
#include <cstring>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <string>
#include <vector>
#include <memory>

/* Windows port shims:
   - mkstemp does not exist in MSVC; implemented via _mktemp + _open.
   - std::filesystem::path::c_str() is wide on Windows, so the Linux-side
     narrow POSIX calls fail to compile; wide overloads convert through
     UTF-8 (all filenames in these libraries are ASCII-safe). */
#ifdef _WIN32
#ifndef NOMINMAX
#define NOMINMAX
#endif
#include <windows.h>
#include <io.h>
#include <fcntl.h>
#include <direct.h>
#include <sys/stat.h>
#include <filesystem>

static inline int mkstemp(char *tmpl) {
    if (!_mktemp(tmpl))
        return -1;
    return _open(tmpl, _O_RDWR | _O_CREAT | _O_EXCL | _O_BINARY, _S_IREAD | _S_IWRITE);
}

static inline std::string win32_narrow(const wchar_t *wide) {
    return std::filesystem::path(wide).string();
}

/* POSIX rename atomically replaces an existing destination; the MSVC CRT
   rename refuses to. MoveFileEx with REPLACE_EXISTING matches the POSIX
   contract closely enough for this single-process backend. */
static inline int win32_rename_narrow(const char *from, const char *to) {
    return MoveFileExA(from, to, MOVEFILE_REPLACE_EXISTING | MOVEFILE_WRITE_THROUGH) ? 0 : -1;
}

static inline int rename(const char *from, const char *to) {
    return win32_rename_narrow(from, to);
}

static inline int rename(const char *from, const wchar_t *to) {
    return rename(from, win32_narrow(to).c_str());
}

static inline int stat(const wchar_t *path, struct stat *out) {
    return stat(win32_narrow(path).c_str(), out);
}

#define NOMINMAX
#ifndef O_DIRECTORY
#define O_DIRECTORY 0
#define O_NOFOLLOW 0
#define O_CLOEXEC 0
#endif

/* Directories cannot be opened with _open on Windows; the workshop store
   lock only needs a lockable object, so redirect directory opens to a
   `.flock` file inside the directory. */
static inline int win32_open_shim(const char *path, int flags) {
    std::string resolved = path;
    std::error_code ec;
    if (std::filesystem::is_directory(std::filesystem::path(resolved), ec))
        resolved += "/.flock";
    (void)flags;
    return _open(resolved.c_str(), _O_RDWR | _O_CREAT | _O_BINARY, _S_IREAD | _S_IWRITE);
}
static inline int win32_open_shim(const wchar_t *path, int flags) {
    return win32_open_shim(win32_narrow(path).c_str(), flags);
}
#define open win32_open_shim

// POSIX unsetenv: MSVC CRT has no direct equivalent; _putenv with an empty
// value removes the variable, and MSVC _putenv copies its argument.
#include <string>
inline int setenv(const char *name, const char *value, int overwrite) {
    if (!overwrite && getenv(name))
        return 0;
    const std::string form = std::string(name) + "=" + value;
    return _putenv(form.c_str());
}

inline void unsetenv(const char *name) {
    const std::string form = std::string(name) + "=";
    _putenv(form.c_str());
}

static inline char *mkdtemp(char *tmpl) {
    if (!_mktemp(tmpl))
        return nullptr;
    return _mkdir(tmpl) == 0 ? tmpl : nullptr;
}

/* renameat2/RENAME_EXCHANGE has no Windows atomic equivalent; approximate
   with a rotate through a temporary name. Correct for the local single-process
   workshop backend, not crash-atomic. */
static inline int renameat2(int, const wchar_t *from, int, const wchar_t *to, unsigned) {
    namespace fs = std::filesystem;
    std::error_code ec;
    fs::path src(from), dst(to);
    fs::path old = dst.parent_path() / (dst.filename().wstring() + L".old-exchange");
    fs::remove_all(old, ec);
    if (fs::exists(dst, ec))
        fs::rename(dst, old, ec);
    fs::rename(src, dst, ec);
    if (ec)
        return -1;
    fs::remove_all(old, ec);
    return 0;
}
#define AT_FDCWD -100
#define RENAME_EXCHANGE 2

static inline int rename(const wchar_t *from, const wchar_t *to) {
    return rename(win32_narrow(from).c_str(), win32_narrow(to).c_str());
}

static inline int unlink(const wchar_t *path) {
    return _wunlink(path);
}
#endif

// With /MT every module has its own CRT copy and its own cached environment
// block: variables the host process sets through its CRT are invisible to
// the DLL's std::getenv. Route getenv through the Win32 process environment,
// which _putenv/SetEnvironmentVariable both update, restoring the single
// shared environment POSIX semantics the libraries expect.
inline const char *win32_process_getenv(const char *name) {
    static thread_local char buffer[32768];
    const DWORD count = GetEnvironmentVariableA(name, buffer, sizeof(buffer));
    if (!count || count >= sizeof(buffer))
        return nullptr;
    return buffer;
}
#define getenv win32_process_getenv