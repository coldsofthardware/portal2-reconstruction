# Linux build state

Active goal: produce actual Linux binaries from the Portal 2 archive using hybrid replacements.

Completed code/integration work:
- Added `puzzlemaker/puzzlemaker_stub.cpp`, compiled it, and created `lib/common/linux32/puzzlemaker_lib.a`.
- Patched `public/puzzlemaker/puzzlemaker.h` with missing forward declarations needed for standalone compilation.
- Copied CS:GO ResponseRules runtime implementation into `responserules/runtime/`, compiled it, and created `lib/public/linux32/responserules_runtime.a`.
- Fixed `game/server/ai_behavior_standoff.cpp` initializer field types.
- Renamed ai_movesolver local `round` helper to `round_move_suggestion`.
- Patched `devtools/makefile_base_posix.mak` for GCC 11: `gnu++11`, `-fpermissive`, `-Wno-narrowing`.
- Fixed POSIX iconv error checks in `tier1/strtools.cpp` and `vstdlib/vstrtools.cpp`.
- Renamed Blobulator custom `round`/`trunc` helpers to `blob_round`/`blob_trunc` in `blobulator/` and `common/blobulator/`.
- Installed 32-bit uuid development package, GL headers, png/zlib headers.
- Created `thirdparty/libpng-1.5.2/` compatibility headers copied from system libpng.

Built successfully:
- `lib/public/linux32/mathlib.a`
- `lib/public/linux32/tier1.a`
- `lib/public/linux32/tier2.a`
- `lib/public/linux32/raytrace.a`
- `lib/common/linux32/blobulator.a`
- `lib/public/linux32/particles.a`
- `lib/common/linux32/jpeglib.a`
- `lib/public/linux32/libtier0.so` (copy from `tier0/obj_tier0_linux32/release/tier0.so`; make only fails on missing p4 copy commands)
- `lib/public/linux32/libvstdlib.so` (same p4 caveat)
- plus previously built bitmap/bonesetup/choreoobjects/dmxloader/gcsdk/interfaces/matsys_controls/meshutils/tier3/vgui_controls/videocfg/vpklib/vtf/libprotobuf/matchmakingbase.

Current builds:
- server: `cd game/server && make -f server_linux32_portal2.mak -j2`, log `/tmp/server_build.log`, rc file `/tmp/server_build.rc`; was still compiling at ~639 objects.
- client: `cd game/client && make -f client_linux32_portal2.mak -j1`, log `/tmp/client_build.log`, rc file `/tmp/client_build.rc`; restarted after adding libpng headers.

Important facts:
- `missionchooser` has no Linux project, `vjobs` is PS3-only, `engine_xlsp` and `p2map_publish` are commented out of the port group, SchemaCompiler is a build-time Windows-only tool. They are not the immediate Linux runtime blockers.
- True missing runtime pieces remain vphysics/IVP, Bink/video, Miles/audio, full PuzzleMaker editor implementation.
- `nillerusr/source-engine` has `vphysics/` (852K) and `ivp/` (15M) available as replacement source.
- Generated engine makefile: `engine/engine_linux.mak`, but VPC currently emits incorrect `_linux` naming/linux64 library paths instead of existing linux32 conventions; needs adaptation before use.
- Do not trust make failure for tier0/vstdlib if only `/bin/sh: p4: not found`; linked .so outputs are valid.

Next priorities:
1. Finish client/server compile and fix errors iteratively.
2. Link client.so/server.so and resolve missing symbols.
3. Integrate/build replacement vphysics+ivp.
4. Generate/adapt engine makefile and stub/replace Bink+Miles.
5. Build map compilers vbsp/vvis/vrad.

Update after physics integration:
- Copied `nillerusr/source-engine` `vphysics/` and `ivp/` into the Portal tree.
- Wrote `build_vphysics_linux32.py`; it parses the replacement wscripts, compiles with `g++ -m32 -fPIC`, and archives replacement physics libraries.
- Successfully built `lib/common/linux32/hk_base.a`, `hk_math.a`, `havana_constraints.a`, `ivp_compactbuilder.a`, and `ivp_physics.a`.
- Important fix: do not force-include Valve `tier0/platform.h` when compiling low-level IVP code because its `BigFloat`/`LittleFloat` macros collide with legacy q12 functions.
- `./build_vphysics_linux32.py --dll` additionally compiles/links `game/bin/vphysics.so`; output log `/tmp/vphysics_dll_build.log`.
- libpng exact 1.5.2 headers were downloaded from the official pnggroup/libpng v1.5.2 tag and copied into `thirdparty/libpng-1.5.2/`, including `scripts/pnglibconf.h.prebuilt` as `pnglibconf.h`.
- protobuf 2.3.0 is being rebuilt with modern GCC to match cxx11 ABI; build dir `thirdparty/protobuf-2.3.0/build-linux32`, logs `/tmp/protobuf_config.log` and `/tmp/protobuf_build.log`; CRLF line endings had to be stripped from configure/config.guess/config.sub/gtest helper scripts.
- server compile reached link: all server objects compiled. Link failure was only protobuf ABI mismatch (`Message::GetTypeName[abi:cxx11]` missing from old prebuilt `libprotobuf.a`).
- client compile is progressing; count reached about 100 objects.

Latest detailed state:
- `build_vphysics_dll_only.py` was generated because `build_vphysics_linux32.py` had the `--dll` branch before the function definition. Run `python3 build_vphysics_dll_only.py`; log `/tmp/vphysics_dll_build.log`.
- vphysics.dll compile currently fails on 14 replacement-source/Portal-header mismatches. First errors: missing min/max in ledgewriter/trace; missing `vphysics_interfaceV30.h`; `MatrixGetColumn` signature mismatch; `OUT_Z_ARRAY` incompatibility in `vcollide_parse_private.h`; missing `V_strcpy_safe`; Portal `IVPhysicsKeyParser` requires `ParseCollisionRules` and `ParseRagdollAnimatedFriction` implementations absent from TF2 replacement.
- Protobuf fresh configure with proper `CC=gcc CXX=g++ CFLAGS=-m32 CXXFLAGS=-m32` works, but Valve-added `zip_writer` causes automake `.deps` bootstrapping failures. Fix: create empty `.deps/*.Plo` and `.deps/*.Po` files for every `$(DEPDIR)` include, then run make. Last command running: `cd thirdparty/protobuf-2.3.0/build-linux32 && make -j2`, log `/tmp/protobuf_build.log`.
- Once protobuf build succeeds, copy `build-linux32/src/.libs/libprotobuf.a` over `lib/public/linux32/libprotobuf.a`, then rerun server make. Server has all objects compiled and should link or expose next undefined symbols.

Critical continuation details:
- Client compile error fixed in `game/client/clientmode_shared.cpp`: changed `GetLocalTeam() > 0` to `GetLocalTeam() != 0`. Client build restarted with `make -f client_linux32_portal2.mak -j2`, log `/tmp/client_build.log`.
- Protobuf fixes so far: strip CRLF from top-level and gtest configure/helper scripts and `libtool`; configure with `CC=gcc CXX=g++ CFLAGS='-m32 -O2' CXXFLAGS='-m32 -O2' LDFLAGS='-m32'`; create empty `.deps/*.Plo` and `.deps/*.Po` before first make; patch `build-linux32/config.h` `#undef HAVE_PTHREAD` to `#define HAVE_PTHREAD 1`; use make `CXXFLAGS='-m32 -O2 -pthread' LDFLAGS='-m32 -pthread'`; patch `src/google/protobuf/message.cc` adding `#include <istream>` and `#include <ostream>`.
- Protobuf build succeeded. Copy was done: `cp thirdparty/protobuf-2.3.0/build-linux32/src/.libs/libprotobuf.a lib/public/linux32/libprotobuf.a`. Server make restarted; because dependency timestamps changed it is recompiling protobuf-dependent objects before link.

Major milestone:
- `client.so` and `server.so` now compile and link successfully as 32-bit Linux ELF binaries.
- Stripped/copied outputs: `/home/ubuntu/repos/game/portal2/bin/client.so` (21M) and `/home/ubuntu/repos/game/portal2/bin/server.so` (17M).
- Full unstripped outputs remain under `game/client/obj_client_portal_2_linux32/release/client.so` and `game/server/obj_server_portal_2_linux32/release/server.so`.
- Replacement vphysics is nearly compiling. API adaptation work added Portal2/VPhysics031 methods to TF2-derived implementation: collision user data/check/AA trace, material-index save ops hook, object prediction/alternate-gravity/collision-hint methods, environment alternate gravity/prediction/deferred-collide methods, player-contact state, collisionrules and animatedfriction parsers.

Engine/toolchain milestone (latest):
- `game/bin/engine_linux.so` BUILDS successfully as ELF32 i386 shared object. Unstripped object output: `engine/obj_engine_linux/release/engine_linux.so` (85M); copied stripped output: `/home/ubuntu/repos/game/bin/engine_linux.so` (8.7M).
- `game/bin/vvis_dll_linux.so` builds successfully (632K); launcher `game/bin/vvis_linux` builds successfully (50K).
- `game/bin/vrad_dll_linux.so` builds successfully (1.3M); launcher `game/bin/vrad_linux` builds successfully (93K).
- `game/bin/vbsp_linux` builds successfully (1.6M).
- `vphysics.so` was built earlier in `portal2_src_extracted/game/bin/vphysics.so` and copied to `/home/ubuntu/repos/game/bin/vphysics.so`.
- `client.so`/`server.so` are in `/home/ubuntu/repos/game/portal2/bin/`.

Engine fixes applied:
- `avi/bink.cpp` replaced with a real IBik ABI stub (original saved as `avi/bink_original.cpp`); empty `lib/common/binklnx.a` satisfies archival dependency. This means BIK video is unavailable but engine links.
- copied `SDL_mixer.h` into `thirdparty/SDL2/`; installed `libsdl2-mixer-dev` for the header.
- copied real bundled 32-bit `libSDL2-2.0.so.0` over empty `lib/public/linux32/libSDL2.so`.
- engine makefile: added `-DUSE_SDL`, include paths `../thirdparty/SDL2 /usr/include/SDL2`, changed `SystemLibraries` to `-L../lib/public/linux32 -lSDL2`, removed forced PCH includes, fixed pointer comparison in `gl_matsysiface.cpp`.
- built modern `appframework_linux.a` rather than using incompatible prebuilt; needed `-DUSE_SDL`, SDL include paths, output path fix.
- copied modern linux32 libs over `_linux.a` variants to avoid old `_SpewInfo` ABI references. Correct `libsteam_api.so` copied to `libsteam_api_linux.so` because old one lacked `SteamAPI_UseBreakpadCrashHandler`.

Tool makefile fixes:
- Patched `vpc_scripts/projects.vgc` replacing `($LINUX&&!$DEDICATED)` with `$LINUX` because this VPC forces `$DEDICATED=1` for `/linux`.
- Replaced `vpc_scripts/loadaddress.vpc` with minimal empty macros because Linux VPC does not support `$LoadAddressMacroAlias`/`$LoadAddressMacroAuto_Padded` used only for X360.
- Added `fix_makefile_case.py` and normalized case-sensitive filenames/object names in vbsp/vvis/vrad makefiles.
- Removed tcmalloc/gperftools dependencies from tool linker flags.
- Fixed vbsp custom `rint` conflict by renaming to `vbsp_rint`.

Current blocker:
- `launcher/launcher_linux.mak` generated, but full SDL launcher is not built. Removing `-DDEDICATED` exposes real `appframework/sdlmgr.cpp` porting errors: abstract `CSDLMgr`, missing `gGL`/FBO/material-context types, and SDL/GL context differences. If `-DDEDICATED` remains, `sdlmgr.cpp` compiles empty and launcher has unresolved `CreateSDLMgr`.
- `launcher_main` generation fails because old Linux VPC does not understand `$MacroEmptyString` in `launcher_main.vpc` line 20.
- Next implementation step: adapt `appframework/sdlmgr.cpp` to Portal headers (or replace with minimal SDLMgr implementation satisfying `ILauncherMgr`), then patch/generate `launcher_main` manually.

Useful commands:
- engine: `cd engine && make -f engine_linux.mak -j2`
- vvis dll: `cd utils/vvis && make -f vvis_dll_linux.mak -j1`
- vrad dll: `cd utils/vrad && make -f vrad_dll_linux.mak -j1`
- vbsp: `cd utils/vbsp && make -f vbsp_linux.mak -j1`

## Runtime module milestone 2026-11-30
Built/copied into `/home/ubuntu/repos/game/bin`: filesystem_stdio, inputsystem, materialsystem, shaderapidx9, shaderapiempty, datacache, studiorender, soundemittersystem, vscript, valve_avi, vguimatsurface, vgui2, localize, vphysics_linux. Created real replacement `/home/ubuntu/repos/portal2_src_extracted/localize/localize_linux.cpp` implementing Localize_001. Fixed vphysics linking against interfaces.a and libtier0_linux/libvstdlib_linux. First boot now reaches engine/game initialization. Required `filesystem_stdio.so` copy because filesystem_init.cpp hardcodes non-_linux name. Created `/home/ubuntu/repos/game/portal2/gameinfo.txt` and minimal `scripts/game_sounds_manifest.txt`. Current boot command: `cd /home/ubuntu/repos/game && LD_LIBRARY_PATH=bin ./portal2_linux -game portal2 -novid -console -nocrashdialog`. Current stopping point: `Can't find background image 'materials/console/portal2_product_1.vtf'`; this is missing game content/assets, not a module-link failure. Steam API warnings expected without Steam running. OpenGL/SDL initialize successfully. Next: supply/copy real Portal 2 assets/depot (especially portal2 VPKs/materials/scripts), or construct enough placeholder content to continue headless boot; then fix runtime ABI/behavior errors.

## 2026-11-30 asset-integration checkpoint
- Built matchmaking_linux.so successfully.
- Downloaded legal 2014 depot 621 manifest 4599777261270266522 with SteamCMD. First download was sparse/corrupt; pak01_000..004 were repaired/redownloaded and pak01_000 now validates chunk-perfect against the cached Steam manifest.
- Copied content into /home/ubuntu/repos/game and created a real portal2/gameinfo.txt.
- Patched soundemittersystembase.cpp to ignore new_sound_scripts_must_go_below_here and rebuilt soundemittersystem.
- Runtime reached client/game loading. Needed unsuffixed copies of modules: shaderapidx9.so, stdshader_dx9.so, soundemittersystem.so, scenefilecache.so, etc.
- Current boot blockers: vertexlit_and_unlit_generic_vs30/ps30 shader combos report failed loading; then module interface chain continues and executable segfaults. Latest log: /tmp/p2_boot_latest.log.
- Depot final repair may still be running; log /tmp/p2_depot_final.log. Validate/copy any remaining missing or mismatched files before further runtime work.
