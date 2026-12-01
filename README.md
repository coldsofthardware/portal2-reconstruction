![Portal 2 Linux reconstruction banner](docs/screenshots/banner.png)

# Portal 2 Linux Source Reconstruction Overlay

A private overlay for making the incomplete Portal 2 source archive compile and run as a hybrid 32-bit Linux build.

The reconstructed runtime can currently reach the localized main menu, start normal menu-driven single-player, load `sp_a1_intro1`, render the intro room, accept mouse/keyboard input, open the pause menu, and launch Valve's native Linux PuzzleMaker editor. It is still a research/reconstruction environment, not a finished retail-equivalent port.

> **Important legal note:** this repository does not contain the Portal 2 source archive, Steam depot content, or Valve's proprietary binaries. You must already have the legal right to possess and use those materials. The depot bootstrap uses your own Steam account through SteamCMD.

## Screenshots

### Main menu

![Localized main menu](docs/screenshots/menu-main.png)
![In-game pause menu](docs/screenshots/menu-pause.png)

### In game

![Intro chamber](docs/screenshots/ingame-intro.png)
![Blue portal test](docs/screenshots/ingame-portal.png)

### PuzzleMaker

![Native PuzzleMaker editor](docs/screenshots/puzzlemaker-editor.png)
![PuzzleMaker compile attempt](docs/screenshots/puzzlemaker-compile.png)

## What works

- 32-bit Linux `portal2_linux` launcher.
- Rebuilt `engine_linux.so`, `client.so`, `server.so`, replacement `vphysics.so`, input/materials/VGUI/filesystem/sound/render support modules.
- Localized main menu and pause menu.
- Normal menu-driven single-player initialization into `sp_a1_intro1`.
- Mouse look, keyboard movement, and portal firing in tested chambers.
- Native Valve `puzzlemaker_dll.so` loaded as a hybrid runtime component.
- PuzzleMaker editor UI, item palette, viewport rendering, autosave, and VMF export.
- Reconstructed `vbsp_linux`, `vvis_linux`, `vrad_linux`, `vvis_dll_linux.so`, and `vrad_dll_linux.so` compile tools.

## What does not work yet

- PuzzleMaker F9 preview still fails because the exported default chamber compiles as leaky; both reconstructed VBSP and Valve's official Linux VBSP agree on the leak.
- Console text input is not fully verified and may crash.
- Some HUD/material/gesture content is mismatched or missing.
- The replacement Havok memory code emits an unresolved memory-pool warning.
- Steam stats, achievements, workshop publishing, matchmaking, and online functionality are not proven.
- Queued material rendering remains effectively single-threaded on Linux.
- This repository's build scripts are a faithful automation of the commands used during development. Overlay application, a clean-copy support-library build (`mathlib` through `vstdlib`), and a clean-copy modern-ABI protobuf build have been smoke-tested, but the complete game build has not yet been validated end-to-end from a completely fresh machine.

## Repository contents

```text
overlay/                  source-level additions and edits, 724 files
overlay/MANIFEST.txt      authoritative added/changed overlay inventory
tools/apply_overlay.sh    copy overlay files into a source tree
tools/install_deps_ubuntu.sh
tools/build_linux.sh      best-effort Linux build automation
tools/download_depots.sh  SteamCMD depot downloader
tools/setup_runtime.sh    depot + rebuilt-binary runtime assembler
tools/sync_linux_runtime.sh
docs/screenshots/         banner and verification screenshots
```

The overlay is source code, project files, generated makefiles, adaptation code, scripts, and documentation. It deliberately excludes generated object files, depot assets, compiled proprietary binaries, Steam credentials, and runtime caches.

## Getting the source archive

A public mirror referenced for convenience is:

- <https://github.com/3kh0/portal-2>

The mirror was observed at `main` commit `cbd804efac775f8b8a2d64b8b4d8960a3a8712bb` while preparing this repository. It is unverified, unaffiliated, and may disappear or change. This project does not redistribute that archive.

If you already possess the original `portal2_src.7z`, use that instead. The archive must extract to a tree containing `engine/`, `game/`, `public/`, `vpc_scripts/`, and the other source-root directories.

## Requirements

Tested development machine:

- Ubuntu 22.04 x86_64
- GCC/G++ 11 multilib
- 32-bit libc, SDL2, OpenGL, X11, compression, UUID, and audio development packages
- SteamCMD
- A Steam account that owns Portal 2
- Roughly 20 GB free disk space for depots, source, objects, and runtime
- Python 3

On Ubuntu, install packages with:

```bash
sudo ./tools/install_deps_ubuntu.sh
```

## Quick start

Use a scratch directory such as `~/portal2-reconstruction`:

```bash
mkdir -p ~/portal2-reconstruction
cd ~/portal2-reconstruction
```

### 1. Obtain the source tree

Either extract your legally obtained archive:

```bash
mkdir portal2-src
7z x /path/to/portal2_src.7z -oportal2-src
```

Or clone the unverified public mirror linked above:

```bash
git clone https://github.com/3kh0/portal-2 portal2-src
```

The scripts expect `portal2-src` to be the source root itself, not a parent directory.

### 2. Apply this overlay

Clone this private repository somewhere outside the source tree, then run:

```bash
./tools/apply_overlay.sh ~/portal2-reconstruction/portal2-src
```

The script byte-copies the overlay into the source root. It does not delete existing files. The exact files are listed in `overlay/MANIFEST.txt`.

### 3. Install SteamCMD

```bash
mkdir -p ~/steamcmd
curl -L https://steamcdn-a.akamaihd.net/client/installer/steamcmd_linux.tar.gz \
  | tar xz -C ~/steamcmd
```

### 4. Download the required legal depots

Use your Steam account. Do not put the password on the command line; SteamCMD prompts for it and for Steam Guard when required.

```bash
STEAM_USERNAME='your-steam-login-name' \
  ./tools/download_depots.sh ~/steamcmd
```

Required downloads:

| Purpose | App | Depot | Manifest | Approximate role |
|---|---:|---:|---:|---|
| Historical shared Portal 2 content | 620 | 621 | `4599777261270266522` | game assets, VPKs, sound/material/model/script content, older SDK content |
| Current official Linux binaries | 620 | 661 | current/default | selected hybrid binaries and reference implementation |
| Portal 2 Authoring Tools | 629 | 629 | `780654472080164614` | PuzzleMaker `sdk_content` and authoring support files |

The historical depot 621 manifest is intentionally old because its content layout is closer to the source archive era.

### 5. Build the Linux binaries

```bash
./tools/build_linux.sh ~/portal2-reconstruction/portal2-src 2
```

Build logs are written under `/tmp/portal2-linux-build-logs`.

Some generated makefiles return a nonzero status only because legacy optional `p4` copy commands are absent. The build script treats the existence of the expected output as authoritative and prints both cases.

### 6. Assemble the runtime tree

Choose an empty or disposable runtime directory:

```bash
mkdir -p ~/portal2-reconstruction/runtime
./tools/setup_runtime.sh \
  ~/portal2-reconstruction/portal2-src \
  ~/steamcmd \
  ~/portal2-reconstruction/runtime
```

This step copies the large depot content, merges `sdk_content`, copies selected official Linux binaries, collects rebuilt binaries, creates required aliases, applies the `sdk_content` game path fix, creates the PuzzleMaker compile-tool layout, and hardlinks the critical `libtier0`/`libvstdlib` singleton pairs.

### 7. Run

```bash
cd ~/portal2-reconstruction/runtime
PORTAL2_NO_LAUNCHERMGR_REQUIRED_IN_MATERIAL_SYSTEM=1 \
LD_LIBRARY_PATH=bin \
./portal2_linux \
  -game portal2 -novid -nocrashdialog -windowed -noborder -w 640 -h 480
```

For console logging add `-condebug`; output goes to `portal2/console.log` under the runtime directory.

## Proprietary binary placement

These files are not committed. `tools/setup_runtime.sh` copies them automatically from the legal depots.

| Official source file | Runtime destination | SHA-256 observed |
|---|---|---|
| `depot_661/bin/linux32/puzzlemaker_dll.so` | `runtime/bin/puzzlemaker_dll.so` | `36f4625fd4f0a0afd03868404e4f1a9817816b42a22d0a8f8bc3971e31bdc5b1` |
| `depot_661/bin/linux32/localize.so` | `runtime/bin/localize.so` | `5cf81780f8f890325c3e77568be9330ab198e1451ba78576d27a1d2175bca2a9` |
| `depot_661/bin/linux32/localize.so` | `runtime/bin/localize_linux.so` | `5cf81780f8f890325c3e77568be9330ab198e1451ba78576d27a1d2175bca2a9` |
| `depot_661/bin/linux32/libsteam_api.so` | `runtime/bin/libsteam_api.so` | `43fc556d8255dd17f15d7ce266c7c7bee3075499fdec350af5ed32b9b7cda0ed` |
| `depot_661/bin/linux32/vaudio_speex.so` | `runtime/bin/vaudio_speex.so` | `0bf4fea428854af427be1e040a74c94e38e0c414ab2deb81786a888798f28f95` |
| `depot_621/bin/libSDL2-2.0.so.0` | `runtime/bin/libSDL2-2.0.so.0` | version-dependent depot runtime library |
| `depot_621/bin/portal2.fgd` | `runtime/bin/portal2.fgd` | compile-tool entity definitions |

Depot content placement:

| Depot path | Runtime destination |
|---|---|
| `depot_621/*` | `runtime/*` |
| `depot_621/sdk_content/*` | merged into `runtime/sdk_content/` |
| `depot_629/sdk_content/*` | merged into `runtime/sdk_content/` first |

If a hash differs, do not panic: depot 661 is downloaded from its current default manifest and may change when Valve updates it. The 2014 shared-content manifest is pinned because that material is the important compatibility input.

## Critical runtime details

### `libtier0`/`libvstdlib` must be singletons

Some modules link `libtier0.so` while others link `libtier0_linux.so`; the same is true for `libvstdlib`. If both names exist as independent files, the dynamic loader can instantiate duplicate global state, including the `KeyValues` symbol table. That caused menu commands such as `Start` to decode as garbage across module boundaries.

`tools/sync_linux_runtime.sh` hardlinks these pairs inside `runtime/bin`:

```text
libtier0.so     <-> libtier0_linux.so
libvstdlib.so   <-> libvstdlib_linux.so
```

Do not replace these with independent copies.

### Command-line compile tools need a materialsystem override

`materialsystem` normally requires an SDL launcher manager. Command-line VBSP/VVIS/VRAD runs need:

```bash
export PORTAL2_NO_LAUNCHERMGR_REQUIRED_IN_MATERIAL_SYSTEM=1
```

`setup_runtime.sh` includes it in the suggested launch command.

### PuzzleMaker compile layout

The native editor expects compile tools under `bin/linux32` and writes VMFs below `sdk_content/maps`. The setup script creates compatibility symlinks and a legacy nested `bin/linux32/bin` module directory. It also inserts:

```text
Game    |gameinfo_path|../sdk_content
```

into `portal2/gameinfo.txt` when absent, allowing compile tools to write to `sdk_content`.

## Known reconstruction architecture

- `puzzlemaker/puzzlemaker_stub.cpp` supplies an inert fallback implementation inside `client.so`.
- At UI post-init it `dlopen`s the native `puzzlemaker_dll.so` and replaces `g_pPuzzleMaker` with the DLL-exported implementation when available.
- Replacement `vphysics.so` is built from adapted IVP/Havana/Havok-derived code.
- Bink/Miles are not rebuilt. AVI/video paths use replacement or stubbed implementations; Speex voice uses Valve's official Linux binary.
- ResponseRules is built as a replacement static library.
- The Steam-dependent matchmaking/title-data paths include offline-null guards. This is enough for menu-driven offline single-player, not for a real Steam feature-complete build.

## Troubleshooting

| Symptom | Likely cause | First thing to check |
|---|---|---|
| `Failed to load the launcher` | missing `bin/launcher_linux.so` or wrong working directory | run from runtime root and inspect `LD_LIBRARY_PATH=bin` |
| Immediate module-load failure | missing runtime alias `.so` | compare `runtime/bin` with `setup_runtime.sh` output |
| Menu clicks do nothing or commands decode strangely | duplicate `libtier0`/`libvstdlib` instances | re-run `tools/sync_linux_runtime.sh runtime` |
| Black screen after menu click | stale client/server/matchmaking copies | rerun `setup_runtime.sh` after rebuilding |
| `Can't find background image` | depot content absent/incomplete | verify depot 621 copied into runtime root |
| `shaderapiempty` initialization failure in tools | missing launcher-manager override | export `PORTAL2_NO_LAUNCHERMGR_REQUIRED_IN_MATERIAL_SYSTEM=1` |
| VBSP cannot write `preview.log`/BSP | `sdk_content` not mounted writable | confirm the `../sdk_content` gameinfo line |
| PuzzleMaker compile reports leak | currently unresolved reconstruction bug | inspect `sdk_content/maps/preview.vmf` and VBSP log |

## Development status

This is an active reconstruction repository. The most important next tasks are:

1. Validate the build scripts from a completely clean machine and fresh source extraction.
2. Diagnose PuzzleMaker instance expansion/placement and the `preview.vmf` leak.
3. Inventory and reverse engineer `missionchooser`, `vjobs`, `engine_xlsp`, `p2map_publish`, and SchemaCompiler behavior where relevant.
4. Investigate console input, Havok memory-pool warnings, HUD/material mismatches, stats persistence, and Linux queued rendering.
5. Replace hybrid binary dependencies with clean-room implementations where practical.

## License and redistribution

No license is granted for Valve's source code, assets, binaries, or leaked materials. This repository is private and intended only as a local reconstruction overlay for users who independently possess legal rights to the required materials.
