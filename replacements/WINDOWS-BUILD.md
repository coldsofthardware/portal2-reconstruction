# Windows compilation task for the replacement libraries

These four libraries are written in portable C++20 and currently target Linux
i386 ELF. The same behavior is needed as 32-bit Windows DLLs:

| Linux artifact | Windows artifact | Exports |
|---|---|---|
| libsteam_api.so | steam_api.dll | 31 documented flat exports + g_pSteamClientGameServer data export |
| localize.so | localize.dll | Localize_001 factory + ILocalize vtable |
| vaudio_speex.so | vaudio_speex.dll | vaudio_speex factory |
| puzzlemaker_dll.so | puzzlemaker_dll.dll | factory + g_pPuzzleMaker |

## What to preserve exactly

- All vtable slot order and struct layouts. Windows i386 uses the same
  packing for the documented structs but watch calling conventions:
  Steam API exports are cdecl on both platforms; interface virtuals are
  thiscall on Windows (MSVC) — the vtables are C++ classes so MSVC handles
  this automatically, but any hand-written assembly stubs (e.g. the CSteamID
  hidden-return-path helpers) must be reviewed: on Windows 32-bit, MSVC
  returns small aggregates like the 8-byte CSteamID in edx:eax instead of
  the hidden-pointer SysV convention. Verify against the retail Windows
  steam_api.dll behavior before copying any Linux-specific shim.
- The environment-variable feature switches (STEAM_FAKE_INTERFACES etc.)
  and the file-backed persistence layout, so both platforms interoperate.
- speex: build Speex 1.0.5 for Win32 or reuse the vendored source list;
  same codec version requirement as Linux (decode parity).

## Build notes

- MSVC 2010+ or Clang-CL both fine; the game loads these by exact DLL name
  from the bin directory.
- No MFC/ATL. /MT static runtime preferred to avoid redist dependencies.
- Validate with the harnesses in tests/ ported the same way — they are
  platform-light (dlopen→LoadLibrary is the only platform seam).
