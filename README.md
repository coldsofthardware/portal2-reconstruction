Linux | [Windows](https://github.com/coldsofthardware/portal2-reconstruction/tree/windows)

![Portal 2 reconstruction banner](docs/screenshots/banner.png)

# Portal 2 Reconstruction for Linux

An open build overlay for reconstructing a hybrid 32-bit Linux Portal 2 runtime from the incomplete Portal 2 source archive, legally downloaded Steam depot content, replacement engine components, and selected official Linux binaries.

This branch, `linux`, contains the Linux reconstruction. The Windows reconstruction is on the [`windows`](https://github.com/coldsofthardware/portal2-reconstruction/tree/windows) branch.

> **Legal notice:** this repository does **not** contain the Portal 2 source archive, game assets, Steam depot content, or Valve's proprietary binaries. You must independently have the legal right to possess and use those materials. Depot downloads use your own Steam account through SteamCMD. No Valve content is redistributed here.

## Current status

The Linux reconstruction is a working research build, not a retail-equivalent port.

Verified behavior includes:

- 32-bit `portal2_linux` launcher startup.
- Rebuilt `engine_linux.so`, `client.so`, `server.so`, replacement `vphysics.so`, and core runtime modules.
- Localized main menu and pause menu.
- **Full single-player campaign matrix validation: all 63 story maps load and run, with dialogue audio (Miles MP3 codec chain), save/load round-trips, level transitions, the in-game console, and the pause menu all working.**
- Mouse look, keyboard movement, and portal firing validated in live gameplay.
- **Two-instance co-op over the replacement Steam backend: lobby discovery, session negotiation, P2P transport, listen-server auth, and live entity replication — a second robot's movement visible on the host screen. Splitscreen co-op also runs.**
- **Offline workshop loop closed in both directions: publish a chamber from the PuzzleMaker editor (byte-identical round-trip), then enumerate, download, and play it in the in-game community-chamber browser.**
- Hybrid loading of Valve's native Linux `puzzlemaker_dll.so`.
- PuzzleMaker editor UI, item palette, viewport rendering, autosave, and VMF export.
- Successful in-game VBSP, VVIS, and VRAD compilation of the exported default PuzzleMaker chamber, followed by compile-to-preview map launch.
- Reconstructed `vbsp_linux`, `vvis_linux`, `vrad_linux`, `vvis_dll_linux.so`, and `vrad_dll_linux.so`.
- Original offline `libsteam_api.so` replacement covering matchmaking lobbies, P2P networking, remote storage/workshop, user stats, and game-server surfaces.

Known limitations include:

- PuzzleMaker compile-to-preview works for the default exported chamber; richer custom chambers still need broader validation.
- The PuzzleMaker editor has input-layer defects: the File menu does not open, and Escape/console inside the editor can crash. These are in the proprietary `puzzlemaker_dll.so` Qt integration and are on the reverse-engineering list.
- Validation so far is probe-depth: full puzzle-completion playthroughs and elevator vehicle sequences have not been driven end-to-end.
- Some legacy/dev console noise is expected at startup (missing HL2-era sprites, cut gesture icons); retail produces the same noise.
- Replacement Havok memory code still emits an unresolved memory-pool warning.
- The Steam overlay and its web browser do not exist in the offline replacement; the in-game BROWSE THE WORKSHOP button correctly reports that, matching retail behavior with the overlay disabled.
- Online functionality is local/offline-only by design: lobbies and chambers work between instances on one machine or LAN, but there is no real Steam backend.
- Linux queued material rendering remains effectively single-threaded.
- The build scripts are smoke-tested but not yet proven end-to-end from a completely fresh machine.

## Screenshots

### Menu

![Localized main menu](docs/screenshots/menu-main.png)
![In-game pause menu](docs/screenshots/menu-pause.png)

### In game

![Intro chamber](docs/screenshots/ingame-intro.png)
![Blue portal test](docs/screenshots/ingame-portal.png)

### PuzzleMaker

![Native PuzzleMaker editor](docs/screenshots/puzzlemaker-editor.png)
![PuzzleMaker compile attempt](docs/screenshots/puzzlemaker-compile.png)

## Binary releases

Research binary snapshots are published on the [GitHub Releases](https://github.com/coldsofthardware/portal2-reconstruction/releases) page. They are not standalone game packages. They contain only reconstruction binaries built from this project, including the original offline Steam API replacement when its reconstruction marker is present; they do not include game assets, VPKs, Steam depot content, Valve's official `puzzlemaker_dll.so`, proprietary Steam API libraries, localization/audio binaries, SDL, or renderer support binaries. Follow the depot and runtime assembly instructions below before using them.

The Linux snapshot can be regenerated from an assembled runtime with:

```bash
./tools/package_linux_binaries.sh /path/to/runtime portal2-linux-binaries.tar.gz
```

## Repository layout

```text
overlay/                  source-level additions and edits
overlay/MANIFEST.txt      authoritative overlay inventory
tools/apply_overlay.sh    apply the overlay to a source tree
tools/install_deps_ubuntu.sh
tools/build_linux.sh      Linux build automation
tools/download_depots.sh  SteamCMD depot downloader
tools/setup_runtime.sh    runtime assembler
tools/sync_linux_runtime.sh
tools/package_linux_binaries.sh  reconstruction-only release packaging
docs/screenshots/         banner and verification screenshots
```

The overlay currently contains 727 source-level additions or changes. It excludes generated objects, runtime binaries, depot content, credentials, and proprietary redistributables.

## Source archive

You need a Portal 2 source tree containing the expected root directories, including `engine/`, `game/`, `public/`, and `vpc_scripts/`.

A public mirror referenced for convenience is:

- <https://github.com/3kh0/portal-2>

That mirror is unverified, unaffiliated with this project, and may change or disappear. Its observed `main` commit while this repository was prepared was `cbd804efac775f8b8a2d64b8b4d8960a3a8712bb`. If you already possess the original archive, use that instead.

## Requirements

Tested development environment:

- Ubuntu 22.04 x86_64
- GCC/G++ 11 multilib
- 32-bit libc, SDL2, OpenGL, X11, compression, UUID, and audio development packages
- Python 3
- SteamCMD
- A Steam account that owns Portal 2
- About 20 GB free disk space

Install Ubuntu build dependencies with:

```bash
sudo ./tools/install_deps_ubuntu.sh
```

## Quick start

Create a scratch workspace:

```bash
mkdir -p ~/portal2-reconstruction
cd ~/portal2-reconstruction
```

### 1. Obtain the source tree

Use your existing archive:

```bash
mkdir portal2-src
7z x /path/to/portal2_src.7z -oportal2-src
```

Or clone the public mirror linked above:

```bash
git clone https://github.com/3kh0/portal-2 portal2-src
```

### 2. Apply the overlay

Clone this repository, then run:

```bash
./tools/apply_overlay.sh ~/portal2-reconstruction/portal2-src
```

The script copies the overlay into the source root and restores executable bits commonly lost when the archive is extracted.

### 3. Install SteamCMD

```bash
mkdir -p ~/steamcmd
curl -L https://steamcdn-a.akamaihd.net/client/installer/steamcmd_linux.tar.gz \
  | tar xz -C ~/steamcmd
```

### 4. Download the required depots

Set only your username in the environment. SteamCMD prompts for the password and Steam Guard interactively.

```bash
STEAM_USERNAME='your-steam-login-name' \
  ./tools/download_depots.sh ~/steamcmd
```

Required depots:

| Purpose | App | Depot | Manifest |
|---|---:|---:|---|
| Historical shared Portal 2 content | 620 | 621 | `4599777261270266522` |
| Current official Linux binaries | 620 | 661 | current/default |
| Portal 2 Authoring Tools | 629 | 629 | `780654472080164614` |

### 5. Build

```bash
./tools/build_linux.sh ~/portal2-reconstruction/portal2-src 2
```

Build logs go to `/tmp/portal2-linux-build-logs`.

Some legacy generated makefiles return nonzero status because optional Perforce copy commands are absent even when output generation succeeds. The build script therefore reports both the make status and whether the expected output exists.

### 6. Assemble the runtime

```bash
mkdir -p ~/portal2-reconstruction/runtime
./tools/setup_runtime.sh \
  ~/portal2-reconstruction/portal2-src \
  ~/steamcmd \
  ~/portal2-reconstruction/runtime
```

This step:

- copies the large shared-content depot,
- merges Authoring Tools `sdk_content`,
- copies the selected official Linux binaries,
- collects rebuilt binaries,
- creates required suffixed/unsuffixed module aliases,
- creates the PuzzleMaker compile-tool layout,
- patches `portal2/gameinfo.txt` so compile tools can write to `sdk_content`,
- hardlinks the critical `libtier0` and `libvstdlib` singleton pairs.

### 7. Run

```bash
cd ~/portal2-reconstruction/runtime
PORTAL2_NO_LAUNCHERMGR_REQUIRED_IN_MATERIAL_SYSTEM=1 \
LD_LIBRARY_PATH=bin \
./portal2_linux \
  -game portal2 -novid -nocrashdialog -windowed -noborder -w 640 -h 480
```

Add `-condebug` for console logging. The log is written to `portal2/console.log` inside the runtime directory.

## Proprietary files copied from the depots

These files are not committed. `tools/setup_runtime.sh` copies them automatically. `libsteam_api.so` is normally the reconstruction replacement rather than a depot file; the depot copy remains only a fallback if the replacement build is unavailable.

| Official source file | Runtime destination | SHA-256 observed |
|---|---|---|
| `depot_661/bin/linux32/puzzlemaker_dll.so` | `runtime/bin/puzzlemaker_dll.so` | `36f4625fd4f0a0afd03868404e4f1a9817816b42a22d0a8f8bc3971e31bdc5b1` |
| `depot_661/bin/linux32/localize.so` | `runtime/bin/localize.so` | `5cf81780f8f890325c3e77568be9330ab198e1451ba78576d27a1d2175bca2a9` |
| `depot_661/bin/linux32/localize.so` | `runtime/bin/localize_linux.so` | `5cf81780f8f890325c3e77568be9330ab198e1451ba78576d27a1d2175bca2a9` |
| `depot_661/bin/linux32/vaudio_speex.so` | `runtime/bin/vaudio_speex.so` | `0bf4fea428854af427be1e040a74c94e38e0c414ab2deb81786a888798f28f95` |
| `depot_621/bin/libSDL2-2.0.so.0` | `runtime/bin/libSDL2-2.0.so.0` | depot-version dependent |
| `depot_621/bin/base.fgd` | `runtime/bin/base.fgd` | depot-version dependent |
| `depot_621/bin/halflife2.fgd` | `runtime/bin/halflife2.fgd` | depot-version dependent |
| `depot_621/bin/portal.fgd` | `runtime/bin/portal.fgd` | depot-version dependent |
| `depot_621/bin/portal2.fgd` | `runtime/bin/portal2.fgd` | depot-version dependent |

Depot content placement:

| Depot path | Runtime destination |
|---|---|
| `depot_621/*` | `runtime/*` |
| `depot_621/sdk_content/*` | merged into `runtime/sdk_content/` |
| `depot_629/sdk_content/*` | merged into `runtime/sdk_content/` first |

Depot 661 uses the current default manifest, so hashes may change if Valve updates that depot.

## Important implementation details

### `libtier0` and `libvstdlib` singletons

Some modules link `libtier0.so` while others link `libtier0_linux.so`; the same is true for `libvstdlib`. If those names exist as independent files, the dynamic loader can create duplicate global state, including the `KeyValues` symbol table. That caused menu commands such as `Start` to decode incorrectly across module boundaries.

`tools/sync_linux_runtime.sh` hardlinks these pairs inside `runtime/bin`:

```text
libtier0.so     <-> libtier0_linux.so
libvstdlib.so   <-> libvstdlib_linux.so
```

### Command-line compile tools

VBSP/VVIS/VRAD need this environment variable because `materialsystem` otherwise requires an SDL launcher manager:

```bash
export PORTAL2_NO_LAUNCHERMGR_REQUIRED_IN_MATERIAL_SYSTEM=1
```

### PuzzleMaker compile layout

The native editor expects compile tools under `bin/linux32` and writes VMFs below `sdk_content/maps`. The setup script creates compatibility symlinks, a legacy nested `bin/linux32/bin` module directory, the `portal2/maps/puzzlemaker` preview destination, and this additional game path when absent:

The FGD set is required, not optional. `portal2.fgd` includes `base.fgd`, `portal.fgd`, and `halflife2.fgd`; without those files VBSP cannot remap instanced entity origins correctly and reports false leaks inside otherwise valid PuzzleMaker door/elevator instances.

The compile tools also need the `filesystem_init.cpp` overlay fix. Source-era filesystem logic treated `bin/linux32` as a non-bin executable directory and appended another `bin` component, which broke content/VPK lookup when the editor launched `vbsp_linux` through the Linux compatibility path. The overlay maps `bin/linux32` back to the parent `bin` directory.


```text
Game    |gameinfo_path|../sdk_content
```

## Troubleshooting

| Symptom | Likely cause | First check |
|---|---|---|
| `Failed to load the launcher` | missing `bin/launcher_linux.so` or wrong working directory | run from the runtime root with `LD_LIBRARY_PATH=bin` |
| Immediate module-load failure | missing runtime alias `.so` | compare `runtime/bin` with `setup_runtime.sh` output |
| Menu clicks do nothing | duplicated `libtier0`/`libvstdlib` state | rerun `tools/sync_linux_runtime.sh runtime` |
| `Can't find background image` | depot content absent or incomplete | verify depot 621 copied into the runtime root |
| `shaderapiempty` initialization failure in compile tools | missing launcher-manager override | export `PORTAL2_NO_LAUNCHERMGR_REQUIRED_IN_MATERIAL_SYSTEM=1` |
| VBSP cannot write output | `sdk_content` not mounted writable | confirm the `../sdk_content` game path |
| PuzzleMaker compile reports leak | missing FGD includes, stale unpatched compile tools, or a real chamber leak | confirm the FGD set and rebuild VBSP/VVIS/VRAD after applying the overlay |

## Development roadmap

Near-term goals:

1. Validate the complete build end-to-end from a fresh extraction.
2. Validate uninterrupted PuzzleMaker compile-to-preview handoff from a clean runtime.
3. Continue Windows reconstruction on the `windows` branch.
4. Inventory and reverse engineer `missionchooser`, `vjobs`, `engine_xlsp`, `p2map_publish`, and SchemaCompiler behavior where relevant.
5. Investigate console input, Havok memory-pool warnings, HUD/material mismatches, stats persistence, and Linux queued rendering.
6. Replace hybrid binary dependencies with clean-room implementations where practical.

## License

No license is granted for Valve's source code, assets, binaries, or other proprietary materials. The original overlay scripts and reconstruction-specific code in this repository are provided for research and interoperability purposes; users remain responsible for independently satisfying all legal requirements for the Portal 2 source and game content.
