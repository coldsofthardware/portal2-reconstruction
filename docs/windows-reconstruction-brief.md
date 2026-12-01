# Windows reconstruction brief

This is the working handoff for the `windows` branch. The target is exact functional parity with the Linux reconstruction, not a superficial compile check.

## Parity target

The Windows build is at parity when all of these are true:

1. `portal2.exe` launches the reconstructed/hybrid runtime without using the stock installation as the runtime under test.
2. The localized main menu renders.
3. `PLAY SINGLE PLAYER` starts an offline session from the normal menu path and loads `sp_a1_intro1`.
4. The intro room renders correctly enough to play.
5. Mouse look, keyboard movement, Escape/pause input, and firing a portal work.
6. PuzzleMaker opens, renders its editor UI, and autosaves or saves a `.p2c` file.
7. PuzzleMaker F9/compile at least exports a VMF and reaches the same VBSP/VVIS/VRAD stage as the Linux build.
8. Screenshots prove the menu, intro gameplay, and PuzzleMaker editor.
9. Every source or script change is committed to this branch. Proprietary depot files are not committed.
10. Every stage is documented in Grimoire and pushed.

## Current implementation checkpoint

As of commit `61d0bfd`, the reference Windows worker has proven compilation but not runtime behavior:

- Visual C++ 2010/MSVC 10.0 builds the full generated 65-project `game.sln` as `Release|Win32` with exit code 0 (`871b197`).
- Published local outputs include `portal2.exe`, `engine.dll`, `vphysics.dll`, `client.dll`, `server.dll`, `matchmaking.dll`, and `gc.dll`.
- A separate six-project compile-tools solution builds `vbsp.exe`, `vvis.exe`, `vvis_dll.dll`, `vrad.exe`, and `vrad_dll.dll` with MSVC 10.0 (`61d0bfd`).
- `tools/assemble_runtime.ps1` now implements controlled depot/local runtime assembly and writes `runtime-provenance.csv`.
- SteamCMD is installed on the worker, but the first depot download is waiting on Steam Guard verification.

Treat the remainder of this brief as a mixture of verified history and forward-looking instructions. The active next checkpoint is legal depot download, provenance-reviewed runtime assembly, and first menu render.

## Repository and documentation rules

- Work on `coldsofthardware/portal2-reconstruction`, branch `windows`.
- Do not commit the source archive, game assets, VPKs, depot downloads, Steam credentials, or Valve runtime binaries.
- Do commit overlay source files, generated project/build scripts that are needed, small replacement source files, and scripts that copy depot files into place.
- Use Grimoire append-only documentation. Create a Windows-specific devlog rather than rewriting the Linux devlog. Pull with `git pull --no-rebase origin main` before pushing if needed. Never rebase, amend, or force-push Grimoire `main`.
- Commit working milestones early. Do not wait for a perfect end state.

## Important source-tree facts already verified

- The archive contains a working Windows VPC binary at `devtools/bin/vpc.exe` (`PE32` console executable).
- `vpc_scripts/default.vgc` defines only `PORTAL2`.
- VPC supports `/2013`, `/2012`, `/2010`, and `/2005`; `/2013` is the project-format default in this tree, but `/2010` is now the proven compatibility target. Toolchain evidence is stronger than the project-format default: `lib/common/puzzlemaker_lib.lib` contains 219 embedded `Visual Studio 10.0` path references and `lib/public/libprotobuf.lib` contains 128, so those objects were built with the VS2010 toolchain. The reference worker used a hash-verified Visual C++ 2010 Express ISO (SHA-256 `75252dd4464c5e1f67886215262c6a401f0e5653a6880813f034acfd64f9a946`) and MSVC 10.0/v100. Visual Studio Community 2013 Update 5 remains officially hosted at `https://download.microsoft.com/download/A/A/D/AAD1AA11-FF9A-4B3C-8601-054E89260B78/vs2013.5_ce_enu.iso` (SHA-256 `7de2340d9570895451c5f5d9f2081db860a4f753e7596e31b2742390a6d0e6bc`), but VS2013/v120 hit `_MSC_VER` archive-object mismatches and should not be the first choice. VS2022/v143 is not suitable for this tree without substantial CRT/source adaptation.
- The `game` group contains 74 projects. These project scripts are referenced but missing from the archive and should initially be excluded:
  - `engine_xlsp/engine_xlsp.vpc`
  - `missionchooser/missionchooser.vpc`
  - `utils/p2map_publish/p2map_publish.vpc`
  - `puzzlemaker/puzzlemaker.vpc`
  - `puzzlemaker/puzzlemaker_lib.vpc`
  - `puzzlemaker/puzzlemaker_dll.vpc`
  - `utils/simdtest/simdtest.vpc`
  - `vjobs/vjobs.vpc` (PS3-only anyway)
- PuzzleMaker is not a blocker on Windows. `lib/common/puzzlemaker_lib.lib` is a 64 MiB static library containing the implementation and Qt support code. `game/client/client_portal2.vpc` already links `$LIBCOMMON\puzzlemaker_lib` on Win32. Do not port the Linux `dlopen` PuzzleMaker loader; it is Linux-specific.
- `lib/public/libprotobuf.lib` and `lib/public/libprotobuf.pdb` already exist for Windows.
- `lib/common/binkw32.lib` exists and pairs with the depot `bin/binkw32.dll`.
- `utils/newdat` is absent, but `launcher_main.vpc` post-build runs `game\bin\newdat`. Patch this out for non-retail reconstruction or replace it only after proving it is required.
- Set `VALVE_NO_AUTO_P4=1` before generation/building so Valve's Perforce helper scripts only make outputs writable.

## Branch-local Windows overlay

This branch contains only Windows reconstruction files. Do not copy the Linux branch overlay wholesale; it contains Linux-only makefiles, SDL/TOGL changes, input workarounds, and dynamic-loading hacks. The branch-local `overlay/` directory is the curated 549-file Windows overlay:

- `ivp/`: replacement Havok/IVP source added for the Linux build. Most of it is old portable C++ and should be evaluated for MSVC compilation.
- `vphysics/`: replacement vphysics source and `vphysics.vpc`.
- `responserules/runtime/`: replacement response-rules runtime source and VPC file.
- `game/client/portal2/generated_proto/` and `game/server/portal2/generated_proto/`: regenerated protobuf sources.
- `gcsdk/generated_proto/`: regenerated protobuf sources.
- Selected `matchmaking/` offline/null-safety fixes. Review these before applying; they are runtime fixes, not compile fixes.

Use `tools/apply_overlay.ps1` to copy the seed into a source tree. Use `tools/download_depots.ps1` for the initial depot downloads. Both scripts are starting points and must be tested on Windows before being treated as reliable.

Linux-specific changes that should not be copied unless a Windows failure proves otherwise:

- `appframework/sdlmgr.cpp` adaptation
- `inputsystem/inputsystem.cpp` direct input workaround
- material queued-rendering changes
- `vgui_baseui_interface.cpp` transition hack
- `vpuzzlemaker.cpp` native Linux `dlopen` hook
- generated Linux `.mak`/`.vpj` files

## Depot inputs

Use SteamCMD with the operator's own Steam account. Never reuse session-only credentials from another Devin session; request them in the Windows session if needed. The public repo must only record depot IDs and destination paths.

Verified depot facts:

- App ID: `620`
- Shared content depot: `621`
- Historical content manifest used by Linux: `4599777261270266522`
- Windows support/binary depot: `622`
- Current Windows support manifest observed: `2202889899553513457`
- Windows client/server depot: `624`
- Current Windows client/server manifest observed: `3651103799462409440`
- Authoring Tools app/depot: `629`
- Authoring Tools manifest used on Linux: `780654472080164614`

Relevant observed files:

- Depot 621 root contains `portal2.exe` (historical 32-bit launcher executable) and game content.
- Depot 621 `bin` contains era-matching `vbsp.exe`, `vvis.exe`, and `vrad.exe` compile tools.
- Depot 622 `bin` contains current Windows support binaries including `engine.dll`, `launcher.dll`, `tier0.dll`, `vstdlib.dll`, `filesystem_stdio.dll`, `materialsystem.dll`, `shaderapidx9.dll`, `vgui2.dll`, `vguimatsurface.dll`, `inputsystem.dll`, `soundemittersystem.dll`, `soundsystem.dll`, `vaudio_miles.dll`, `vaudio_speex.dll`, `vphysics.dll`, `studiorender.dll`, `datacache.dll`, `scenefilecache.dll`, `vscript.dll`, `localize.dll`, `steam_api.dll`, `binkw32.dll`, `mss32.dll`, `valve_avi.dll`, compile tools, and shader binaries.
- Depot 624 `portal2/bin` contains current official `client.dll`, `server.dll`, and `matchmaking.dll`.
- Official depot binaries are references and hybrid fallbacks. They are not the deliverable and must not be committed.

## Suggested first build sequence

Start with source generation, not random file edits:

1. Inventory the Windows machine: Visual Studio versions, MSVC toolsets, Windows SDKs, Python, Git, SteamCMD, Steam, DirectX SDK or legacy DX headers/libs.
2. Extract the source archive into a clean workspace. Keep a pristine copy for diffing.
3. Copy the useful replacement source pieces (`ivp`, `vphysics`, `responserules`, generated protobuf) from the Windows branch overlay once they are organized there.
4. Generate projects from the source root. Initial command shape:

   ```bat
   set VALVE_NO_AUTO_P4=1
   devtools\bin\vpc.exe /2010 /portal2 /f /mksln game +game -vjobs -missionchooser -engine_xlsp -p2map_publish -puzzlemaker -puzzlemaker_lib -puzzlemaker_dll -simdtest
   ```

   If `/2013` generation or compilation fails for toolset reasons, compare `/2010` output before patching source.
5. Inspect generated `.vcxproj` files before building. Confirm output names, library paths, whether `newdat` is invoked, and which projects are actually present. If `vpc.exe` accepts `/checkfiles`, run that mode or inspect project inputs before compiling so missing archive files are separated from compiler failures.
6. Build in dependency order. Start with `tier0`, `vstdlib`, `interfaces`, `mathlib`, `tier1`, `tier2`, `tier3`, `bitmap`, `jpeglib`, `lzma`, `bzip2`, `ivp`/`hk` libraries, `vphysics`, `responserules_runtime`, then client/server and core runtime modules.
7. Treat generated build output as data. Missing source files mean incomplete archive/replacement work. Missing `.lib` outputs usually mean dependency order, not middleware.
8. Patch `launcher_main` post-build to remove the missing `newdat` invocation for reconstruction builds.
9. Assemble a clean runtime directory from depot 621 content plus selected depot 622 support binaries. Replace modules with locally built outputs one at a time.
10. First boot target is a menu render. Only after that debug single-player and PuzzleMaker.

## Likely first blockers

- No Visual Studio 2013/2010 toolset installed. If only VS2022 exists, try generated projects with a modern toolset but expect CRT and compiler errors. Do not assume the 64 MiB PuzzleMaker static library will link cleanly against a modern CRT.
- Generated protobuf duplication. Use the regenerated protobuf sources and one consistent `libprotobuf` build/input.
- Missing `newdat` post-build step.
- Missing compile-tool/runtime dependency DLLs in the wrong directory. Source-era tools often resolve support DLLs relative to the executable in non-obvious ways.
- Steam offline initialization. Port the Linux null-safety fixes only after capturing the exact Windows crash/assert.
- PuzzleMaker static library CRT/toolset incompatibility. If it cannot link, use official `client.dll` as a temporary hybrid reference while continuing reconstruction; do not commit it.

## Evidence expected at each checkpoint

For every checkpoint, capture:

- exact command or build script used
- compiler/linker result
- output binary paths and sizes
- runtime log or console output
- screenshot when UI/rendering is involved
- commit hash
- Grimoire commit hash

The parent Linux session will coordinate cross-branch state. Report concrete blockers with exact errors rather than broad status summaries.
