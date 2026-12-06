# Portal 2 Win32 replacement DLLs

This port uses the v0.1 Windows handoff sources as its baseline. It builds
four 32-bit Microsoft ABI DLLs with the static Microsoft C and C++ runtimes
(`/MT`), without MFC or ATL.

| Artifact | Export surface |
| --- | --- |
| `steam_api.dll` | 31 cdecl functions and `g_pSteamClientGameServer` |
| `localize.dll` | `CreateInterface` with `Localize_001` |
| `vaudio_speex.dll` | `CreateInterface` with `vaudio_speex` |
| `puzzlemaker_dll.dll` | `CreateInterface` and `g_pPuzzleMaker` |

## Build and test

Use Visual Studio 2022 with C++ Desktop Development, the Windows SDK, and
the ClangCL toolset. Run these commands from the repository root.

```powershell
cmake -S replacements/win32 -B build/win32 -G "Visual Studio 17 2022" -A Win32 -T ClangCL
cmake --build build/win32 --config Release --parallel
ctest --test-dir build/win32 -C Release --output-on-failure
```

CMake downloads and verifies the Xiph Speex 1.0.5 source tarball before
building it as a Win32 static library. An extracted copy of that source can
be supplied with `-DSPEEX105_SOURCE=<path>`. The DLLs appear in
`build/win32/bin/Release`. The Windows replacement workflow publishes
these DLLs, Speex notices, and SHA-256 sums as `portal2-win32-dlls` after
the harnesses pass.

## ABI and persistence

The flat exports use cdecl. The DLLs use native x86 C++ virtual methods,
and raw vtable callers use thiscall. In a Microsoft x86 compiler probe, a
free function returning an eight-byte POD uses EDX:EAX, while a virtual
method returning the SDK-shaped Steam ID aggregate uses a hidden result
buffer with the object pointer in ECX. The Steam harness exercises the
return slots and the context interface pointer at byte 8. The Win32
Steam SDK selects eight-byte packing for the affected callback types and
leaderboard entries. The Microsoft ABI reverses the two `CCallbackBase::Run`
overloads and the overload groups in UserStats and Localize. Localize and
voice use the Win32 vtable slot counts and Localize uses 16-bit wide characters.

Runtime switches include `STEAM_FAKE_INTERFACES` and `STEAM_FAKE_LOGGED_ON`.
Cloud, Workshop, stats, and leaderboard persistence use the existing
relative directories and file formats. Workshop updates use a staged
backup and restore it on an install failure. A process exit between the
two directory renames can interrupt the replacement and leave the backup
in the staging directory.

## Scope of validation

The harnesses cover Steam factories, callback dispatch, storage and
persistence, localization loading and formatting, the Speex 1.0.5
decode golden vectors, and the headless PuzzleMaker facade. The Speex
encoder is checked for a conforming stream rather than byte-for-byte
parity with the retail encoder. The test suite requires neither Steam
nor game data.

The Release build used clang-cl 19.1.7 and Windows SDK 10.0.26100. The
four Win32 executables pass natively on Windows Server 2022; the earlier
handoff binaries also ran under Wine 11.23 in a Debian QEMU guest.

| Check | Result | Evidence |
| --- | --- | --- |
| PE architecture and export surface | Pass | Four Intel i386 DLLs with 32, 1, 1, and 2 exports in the table's order. All objects select `libcmt.lib`. Each DLL imports only `KERNEL32.dll`. |
| Steam bootstrap and callback dispatch | Pass | Restart matrix, context offset, versioned interfaces, Steam ID returns, byte-matched broadcasts and call results, cancellation, reentrancy, and queue capacity. |
| Steam persistence | Pass | Cloud and Workshop updates, stats and achievements after unload and reload, and leaderboard score and entry payloads after reload. |
| Localize | Pass | UTF-8 and UTF-16 conversion, callback, formatting, language fallback, and save and reload fixtures. Retail Windows conditional symbols beyond `$WIN32` need runtime evidence. |
| Voice | Pass | Frame sizes, queueing, truncation, reset, and the retail decoded PCM golden vector. |
| PuzzleMaker | Pass | Headless lifecycle, v14 load and save, and documented refusal cases. |
| Native Windows game | Pass | On Windows Server 2022/Tesla T4, `steam_api.dll` passed an in-game 8/8 systems validation covering boot, save/load, level transition, console/menu survival, and portal firing; localized campaign matrix evidence is recorded in the project validation logs. |

Game validation requires a prepared Windows Portal 2 installation.
Back up the original DLLs used by that installation before substituting
any of these. The December 2026 validation runtime passed the 63-map
campaign matrix, the 8/8 systems harness, workshop publish/enumerate/
download/play, real UI co-op invites, and full-chamber two-instance co-op
completion/transition with the replacement `steam_api.dll`. In-game
workshop quick-play enumeration, download, and play also passed. External
Steam-overlay workshop browsing remains unavailable because there is no
Steam Community In-Game overlay/browser implementation. PuzzleMaker is
the headless handoff facade.
