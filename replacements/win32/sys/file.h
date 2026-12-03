/* Minimal sys/file.h shim for MSVC: flock(2) over the Win32 file-locking API. */
#pragma once
#include <io.h>
#include <windows.h>

#define LOCK_SH 1
#define LOCK_EX 2
#define LOCK_NB 4
#define LOCK_UN 8

static inline int flock(int fd, int op) {
    HANDLE handle = (HANDLE)_get_osfhandle(fd);
    if (handle == INVALID_HANDLE_VALUE)
        return -1;
    if (op & LOCK_UN)
        return UnlockFile(handle, 0, 0, 1, 0) ? 0 : -1;
    DWORD flags = 0;
    if (!(op & LOCK_SH))
        flags |= LOCKFILE_EXCLUSIVE_LOCK;
    if (op & LOCK_NB)
        flags |= LOCKFILE_FAIL_IMMEDIATELY;
    OVERLAPPED overlapped{};
    return LockFileEx(handle, flags, 0, 1, 0, &overlapped) ? 0 : -1;
}
