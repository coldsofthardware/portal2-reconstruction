[Linux](https://github.com/coldsofthardware/portal2-reconstruction/tree/linux) | Windows

# Portal 2 Reconstruction for Windows

This branch contains the Windows reconstruction overlay and build notes for the incomplete Portal 2 source archive. It is a work in progress. The Linux branch already reaches menu-driven single-player and the PuzzleMaker editor; this branch is being built to reach the same behavior on Windows.

> Legal notice: this repository does not contain the Portal 2 source archive, game assets, Steam depot content, credentials, or Valve's proprietary binaries. You must already have the legal right to use those materials. Steam depot downloads happen through your own Steam account with SteamCMD.

## Current status

The Windows branch now boots and renders on the reference Windows worker. Visual C++ 2010/MSVC 10.0 builds the generated 65-project `game.sln` for `Release|Win32` with exit code 0. Published local outputs include `portal2.exe`, `engine.dll`, `vphysics.dll`, `client.dll`, `server.dll`, `matchmaking.dll`, and `gc.dll`. The separate compile-tools solution also builds `vbsp.exe`, `vvis.exe`, `vvis_dll.dll`, `vrad.exe`, and `vrad_dll.dll` with MSVC 10.0. A separate audio project set builds `soundsystem.dll` and `vaudio_speex.dll`; `vaudio_miles` remains a depot fallback because its Miles SDK headers are absent.

A clean hybrid runtime assembled from the legal depots plus the locally built binaries now reaches:

- the localized main menu, rendered in software on a VM with no D3D9 adapter (`docs/evidence/menu-localized.png`);
- menu-driven single-player into `sp_a1_intro1` with the intro room rendering (`docs/evidence/sp_a1_intro1-intro-room.png`);
- mouse look, keyboard movement, Escape pause menu, and portal firing on portalable surfaces (`docs/evidence/portal-fired-chamber.png`);
- the PuzzleMaker editor UI with item palette and chamber viewport (`docs/evidence/puzzlemaker-editor.png`), including `.p2c` autosave to `portal2\puzzles\0\autosave.p2c`;
- the PuzzleMaker compile pipeline: `preview.vmf` export (622,888 bytes), then VBSP and VVIS completing with the locally rebuilt `vbsp.exe`/`vvis.exe` — including `preview.prt` generation with **no leak** — and the locally rebuilt `vrad.exe` validated standalone on the exported map (exit code 0, lighting written to `preview.bsp`). Linux compile-to-preview is now fixed as well; remaining Windows-specific work is software-renderer stability during uninterrupted compile-to-preview.

The renderer chain is depot 622's `dxvk_d3d9.dll` in front of a 32-bit Vulkan loader and Mesa Lavapipe x86, installed by `tools\install_software_renderer.ps1`. None of those binaries are committed; sources, hashes, and licenses are pinned in that script.

## Evidence

### Menu and gameplay

![Localized Portal 2 main menu](docs/evidence/menu-localized.png)

![Rendered sp_a1_intro1 intro room](docs/evidence/sp_a1_intro1-intro-room.png)

![Portal gun fired onto a portalable chamber surface](docs/evidence/portal-fired-chamber.png)

### PuzzleMaker

![PuzzleMaker editor with item palette and chamber viewport](docs/evidence/puzzlemaker-editor.png)

![PuzzleMaker building-test-chamber compile dialog](docs/evidence/puzzlemaker-compile-dialog.png)

What is already here:

- a curated `overlay/` directory with replacement `ivp`, `vphysics`, `responserules`, generated protobuf, JSON parser/unit-test support, and selected offline matchmaking fixes;
- PowerShell scripts for applying the overlay, generating projects, downloading the required depots, assembling a provenance-inventoried runtime, and installing the software-rendering chain;
- a technical handoff in `docs/windows-reconstruction-brief.md` with verified depot IDs, manifests, toolchain evidence, and the parity checklist.

What is not proven yet:

- one uninterrupted in-game compile reaching VRAD completion: the pipeline stages all pass, but Lavapipe intermittently crashes the 32-bit process (WER-confirmed `vulkan_lvp.dll` access violations) during heavy shader work, and the continuous compile-to-preview run has not survived past VVIS yet;
- overall runtime stability under the software renderer, including a rarer `tier0.dll` fatal exit during heavy loads;
- fresh-machine end-to-end reproduction.

## Why Windows may be easier in one place

The archive already includes several Windows libraries that were missing or harder to use on Linux. The most important one is `lib/common/puzzlemaker_lib.lib`, a 64 MiB static library containing the PuzzleMaker implementation. The original client project file already links it on Win32, so the Windows build should use that path instead of the Linux `dlopen` integration.

Embedded build paths show that `puzzlemaker_lib.lib` and `libprotobuf.lib` were compiled with Visual Studio 2010. The archive's project generator defaults to Visual Studio 2013 project files. That difference matters when diagnosing linker errors.

## Binary releases

Research binary snapshots are published on the [GitHub Releases](https://github.com/coldsofthardware/portal2-reconstruction/releases) page. They are not standalone game packages. They contain only reconstruction binaries built from this project; they do not include game assets, VPKs, Steam depot content, the Portal 2 source archive, Steam API binaries, SDL, DXVK/Vulkan renderer support binaries, or credentials. Follow the depot, runtime assembly, and renderer setup instructions below before using them.

Windows binary archives are produced by the Blacksmith CI build job and include `SHA256SUMS.txt` for the compiled `.exe` and `.dll` outputs.

## Repository layout

```text
overlay/                    Windows source overlay
overlay/MANIFEST.txt        overlay inventory
tools/apply_overlay.ps1     copy the overlay into a source tree
tools/generate_projects.ps1 generate and repair VPC solutions
tools/build_projects.ps1    ordered incremental project build helper
tools/download_depots.ps1   download required Steam depots with SteamCMD
tools/assemble_runtime.ps1  assemble a clean hybrid runtime and provenance inventory
tools/install_software_renderer.ps1  hash-pinned DXVK/Vulkan/Lavapipe software rendering
docs/                       Windows build notes and handoff documentation
```

This branch intentionally excludes the Linux overlay, Linux makefiles, SDL/TOGL changes, and Linux runtime screenshots.

## Source archive

You need a Portal 2 source tree containing the expected root directories, including `engine/`, `game/`, `public/`, `lib/`, and `vpc_scripts/`.

A public mirror referenced for convenience is:

- <https://github.com/3kh0/portal-2>

That mirror is unverified, unaffiliated with this project, and may change or disappear. If you already possess the original archive, use that instead.

## Toolchain direction

Visual C++ 2010 (`v100`, MSVC 16.0) is the proven toolchain: the full 65-project game solution, compile tools, and audio modules all build `Release|Win32` with exit code 0. It is also the toolchain that compiled the archive's important proprietary `.lib` files (`puzzlemaker_lib.lib`, `libprotobuf.lib`), so it is the correct ABI match. Visual Studio 2013 hits `_MSC_VER`/CRT object mismatches against those prebuilt libraries, and Visual Studio 2022 is incompatible without major CRT and source adaptation; neither should be used for the game solution. The scripts stamp generated projects to `v100` automatically.

The detailed installer URL, size, hash, and project-generation command are in `docs/windows-reconstruction-brief.md`.

## Expected workflow

The scripts are present but still being validated on Windows. Read them before running them.

1. Clone this repository and check out `windows`.
2. Put a legal Portal 2 source tree in a separate work directory.
3. Apply the overlay:

   ```powershell
   powershell -ExecutionPolicy Bypass -File tools\apply_overlay.ps1 -SourceRoot C:\path\to\portal2-source
   ```

4. Download depots through SteamCMD with your own account:

   ```powershell
   powershell -ExecutionPolicy Bypass -File tools\download_depots.ps1 -SteamUserName your_steam_name
   ```

   Steam Guard may require an interactive code. Do not put your password or guard code in the script, shell history, git, or logs.

5. Generate Visual Studio projects from the source root using the command in `docs/windows-reconstruction-brief.md`.
6. Build support libraries first, then replacement physics/response-rules components, then client/server and runtime modules.
7. Assemble a separate hybrid runtime directory from legal depot files and locally built outputs. Do not test inside a stock Steam installation.
8. On a machine without a D3D9-capable adapter, install the software-rendering chain:

   ```powershell
   powershell -ExecutionPolicy Bypass -File tools\install_software_renderer.ps1
   ```

   Launch through the generated `runtime\launch_portal2_software.cmd`. The active chain is the locally rebuilt `shaderapidx9.dll` rendering through depot DXVK `d3d9.dll` into the Khronos Vulkan loader and Mesa Lavapipe; Valve's `shaderapivk.dll` is not used.

## Continuous integration

`.github/workflows/windows-ci.yml` runs two jobs:

1. `validate` — fast overlay/script validation on `blacksmith-2vcpu-windows-2025` for every push and pull request.
2. `build` — the full unattended compile on `blacksmith-4vcpu-windows-2025`: clones the public source mirror at the pinned commit `cbd804efac775f8b8a2d64b8b4d8960a3a8712bb` (LFS smudge disabled; the only LFS object is the unused Maya FBX SDK library), silently installs hash-pinned Visual C++ 2010 Express, applies the overlay, generates and builds `game.sln` and `compiletools.sln` with MSVC 10.0 for `Release|Win32`, verifies the exact expected outputs (`portal2.exe`, `engine.dll`, `client.dll`, `server.dll`, `matchmaking.dll`, `gc.dll`, `vphysics.dll`, `vbsp.exe`, `vvis.exe`, `vrad.exe`) with sizes and SHA-256 hashes in the console log, uploads the compiled `.exe`/`.dll` outputs plus `SHA256SUMS.txt` as a short-lived build artifact, then deletes the source tree, toolchain payload, staging copy, and build tree in an `if: always()` cleanup step.

The toolchain installer is CI-specific: it skips SQL Server Express, Silverlight, and Help Viewer by pre-creating their documented setup-detection registry keys because those optional components are irrelevant to command-line compilation, and it disables Program Compatibility Assistant during the ephemeral install because PCA otherwise blocks the 2010-era installer on invisible prompts. `-NoDetectionSkip` or `P2_NO_DETECTION_SKIP=1` performs the genuine full install instead.

Trigger choice: the build job runs on the same triggers as validation (push and pull request to `windows`, plus manual `workflow_dispatch`) because the operator requires CI to actually build the executables, not merely validate. The first successful end-to-end run completed in under nine minutes; the 240-minute timeout is headroom for runner or installer variance. No secrets are needed: no Steam login, no depot download, no runtime assembly — this is compile validation only. The artifact contains compiled validation binaries, not game assets or a complete runnable runtime; because this is a public repository, it is visible to anyone with read access until its seven-day retention expires.

The two CI helper scripts also work locally: `tools\ci_install_toolchain.ps1` (idempotent toolchain install) and `tools\ci_build_windows.ps1` (clone/overlay/generate/build/verify). The Visual C++ 2010 Express ISO is pinned to Internet Archive item `visual_studio_2010_express`, file `en_visual_studio_2010_vc_express_x86_dvd_75fbb2e1.iso`, 416,380,928 bytes, SHA-256 `75252dd4464c5e1f67886215262c6a401f0e5653a6880813f034acfd64f9a946`; silent install is `setup.exe /q /full /norestart`, exit code 0.

## Depot inputs

The current verified depot IDs are:

| Content | Depot | Manifest |
|---|---:|---:|
| Shared Portal 2 content | `621` | `4599777261270266522` |
| Windows support binaries | `622` | `2202889899553513457` |
| Windows client/server binaries | `624` | `3651103799462409440` |
| Portal 2 Authoring Tools | `629` | `780654472080164614` |

Depot files are inputs for a legal local hybrid runtime. They are not committed to this repository.

## Contributing notes

Work on this branch should stay Windows-specific. Shared replacement code can be copied or adapted when it is platform-neutral, but Linux-only fixes belong on the Linux branch unless the same Windows failure is proven.

Useful contributions right now are exact build logs, missing-file inventories, generated-project inspection, toolset compatibility results, and small reproducible fixes. Broad rewrites based on guesses are not useful yet.
