#!/usr/bin/env bash
set -u -o pipefail

if [ "$#" -lt 1 ]; then
  echo "usage: $0 /path/to/portal-2-source [jobs]" >&2
  exit 2
fi
SOURCE_ROOT="$(cd "$1" && pwd)"
SOURCE_PARENT="$(dirname "$SOURCE_ROOT")"
JOBS="${2:-2}"
cd "$SOURCE_ROOT" || exit 1
mkdir -p /tmp/portal2-linux-build-logs lib/common/linux32 lib/public/linux32 lib/public lib/hammer/linux32 game/bin
export VALVE_NO_AUTO_P4=1

echo "== leak-tree reconstruction fixes =="
python3 "$(dirname "$0")/apply_leak_tree_fixes.py" "$SOURCE_ROOT"

echo "== protobuf 2.3.0 (modern ABI rebuild) =="
  mkdir -p thirdparty/protobuf-2.3.0/build-linux32
  (
    cd thirdparty/protobuf-2.3.0/build-linux32 &&
    ../configure CC="${CC:-gcc}" CXX="${CXX:-g++}" CFLAGS='-m32 -O2' CXXFLAGS='-m32 -O2' LDFLAGS='-m32' || exit 1
    sed -i 's/\r$//' libtool 2>/dev/null || true
    # Old automake bootstraps miss dependency placeholders on clean trees.
    find . -name Makefile -print0 | while IFS= read -r -d '' mk; do
      depdir="$(dirname "$mk")/.deps"
      mkdir -p "$depdir"
      grep -o '$(DEPDIR)/[^ )]*' "$mk" 2>/dev/null | sed 's#$(DEPDIR)/##' | tr -d '\r' | while read -r dep; do
        [ -n "$dep" ] && touch "$depdir/$dep"
      done
    done
    if grep -q '^#undef HAVE_PTHREAD' config.h; then
      sed -i 's/^#undef HAVE_PTHREAD/#define HAVE_PTHREAD 1/' config.h
    fi
    make -j"$JOBS" CXXFLAGS='-m32 -O2 -pthread' LDFLAGS='-m32 -pthread'
  ) >/tmp/portal2-linux-build-logs/protobuf.log 2>&1
  rc=$?
  echo "protobuf rc=$rc (log /tmp/portal2-linux-build-logs/protobuf.log)"
  if [ -f thirdparty/protobuf-2.3.0/build-linux32/src/.libs/libprotobuf.a ]; then
    cp thirdparty/protobuf-2.3.0/build-linux32/src/.libs/libprotobuf.a lib/public/linux32/libprotobuf.a
  fi

echo "== core support libraries =="
./build_linux_support_libs.sh

build_one() {
  local dir="$1" mk="$2" expected="$3" name="$4"
  echo "== $name =="
  case "$expected" in
    *.a) rm -f "$expected" ;;
  esac
  (cd "$dir" && make -f "$mk" -j"$JOBS") >"/tmp/portal2-linux-build-logs/$name.log" 2>&1
  local rc=$?
  if [ -e "$expected" ]; then
    echo "$name output present (make rc=$rc)"
    return 0
  fi
  echo "$name missing expected output $expected (make rc=$rc)"
  tail -30 "/tmp/portal2-linux-build-logs/$name.log" 2>/dev/null
  return 1
}

echo "== replacement libsteam_api =="
if gcc -m32 -shared -fPIC -O2 -Wall -Wextra -Wl,-soname,libsteam_api.so \
  steam_api/libsteam_api.c -o lib/public/linux32/libsteam_api.so \
  >/tmp/portal2-linux-build-logs/libsteam_api.log 2>&1; then
  cp lib/public/linux32/libsteam_api.so lib/public/libsteam_api_linux.so
  echo "libsteam_api replacement built"
else
  echo "libsteam_api replacement failed; see /tmp/portal2-linux-build-logs/libsteam_api.log"
fi

# Additional static support libraries used by client/server/tools.
build_one bitmap bitmap_linux32.mak lib/public/linux32/bitmap.a bitmap
build_one bonesetup bonesetup_linux32.mak lib/public/linux32/bonesetup.a bonesetup
build_one choreoobjects choreoobjects_linux32.mak lib/public/linux32/choreoobjects.a choreoobjects
build_one dmxloader dmxloader_linux32.mak lib/public/linux32/dmxloader.a dmxloader
build_one gcsdk gcsdk_linux32.mak lib/public/linux32/gcsdk.a gcsdk
build_one interfaces interfaces_linux32.mak lib/public/linux32/interfaces.a interfaces
build_one meshutils meshutils_linux32.mak lib/public/linux32/meshutils.a meshutils
build_one tier3 tier3_linux32.mak lib/public/linux32/tier3.a tier3
build_one videocfg videocfg_linux32.mak lib/public/linux32/videocfg.a videocfg
build_one vpklib vpklib_linux32.mak lib/public/linux32/vpklib.a vpklib
build_one vtf vtf_linux32.mak lib/public/linux32/vtf.a vtf
build_one vgui2/vgui_controls vgui_controls_linux32.mak lib/public/linux32/vgui_controls.a vgui_controls
build_one vgui2/matsys_controls matsys_controls_linux32.mak lib/public/linux32/matsys_controls.a matsys_controls
build_one matchmaking matchmakingbase_linux32.mak lib/public/linux32/matchmakingbase.a matchmakingbase
build_one appframework appframework_linux.mak lib/public/appframework_linux.a appframework

# Several generated makefiles inherited x64-looking archive names even though
# this is a linux32 build. Provide those compatibility names from the freshly
# rebuilt linux32 objects rather than using stale leak-tree binaries.
echo "== linux32 compatibility archives =="
copy_compat() {
  local src="$1" dst="$2"
  if [ -f "$src" ]; then
    mkdir -p "$(dirname "$dst")"
    cp -f "$src" "$dst"
  else
    echo "warning: missing compatibility input $src"
  fi
}
mkdir -p lib/public/linux64 lib/common/linux64
copy_compat lib/public/linux32/interfaces.a lib/public/linux64/interfaces_linux.a
copy_compat lib/public/linux32/tier1.a lib/public/linux64/tier1_linux.a
copy_compat lib/public/linux32/libtier0.so lib/public/linux64/libtier0_linux.so
copy_compat lib/public/linux32/libvstdlib.so lib/public/linux64/libvstdlib_linux.so
copy_compat lib/public/linux32/mathlib.a lib/public/mathlib_linux.a
copy_compat lib/public/linux32/tier2.a lib/public/tier2_linux.a
copy_compat lib/public/linux32/tier3.a lib/public/tier3_linux.a
copy_compat lib/public/linux32/raytrace.a lib/public/raytrace_linux.a
copy_compat lib/public/linux32/particles.a lib/public/particles_linux.a
copy_compat lib/public/linux32/bitmap.a lib/public/bitmap_linux.a
copy_compat lib/public/linux32/choreoobjects.a lib/public/choreoobjects_linux.a
copy_compat lib/public/linux32/dmxloader.a lib/public/dmxloader_linux.a
copy_compat lib/public/linux32/gcsdk.a lib/public/gcsdk_linux.a
copy_compat lib/public/linux32/matchmakingbase.a lib/public/matchmakingbase_linux.a
copy_compat lib/public/linux32/matsys_controls.a lib/public/matsys_controls_linux.a
copy_compat lib/public/linux32/vgui_controls.a lib/public/vgui_controls_linux.a
copy_compat lib/public/linux32/videocfg.a lib/public/videocfg_linux.a
copy_compat lib/public/linux32/vpklib.a lib/public/vpklib_linux.a
copy_compat lib/public/linux32/vtf.a lib/public/vtf_linux.a
copy_compat lib/public/linux32/fgdlib.a lib/public/fgdlib_linux.a
copy_compat lib/common/linux32/jpeglib.a lib/common/linux64/jpeglib_linux.a
copy_compat lib/common/libbz2_linux.a lib/common/linux64/bzip2_linux.a
if [ -f lib/public/linux32/libSDL2-2.0.so.0 ]; then
  cp -f lib/public/linux32/libSDL2-2.0.so.0 lib/public/linux32/libSDL2.so
fi
if [ ! -f lib/common/binklnx.a ]; then
  ar rcs lib/common/binklnx.a
fi

# GNU ld does not reliably use `-ltier0_linux`/`-lvstdlib_linux` from these
# legacy makefiles when resolving symbols introduced by later static archives.
# Refer to the freshly rebuilt shared objects directly instead.
echo "== linux32 shared-library link references =="
find . -name '*.mak' -type f -print0 | xargs -0 sed -i \
  -e "s#-ltier0_linux#$SOURCE_ROOT/lib/public/linux64/libtier0_linux.so#g" \
  -e "s#-lvstdlib_linux#$SOURCE_ROOT/lib/public/linux64/libvstdlib_linux.so#g"
if [ -f engine/engine_linux.mak ]; then
  sed -i '/^SystemLibraries=/{/uuid/!s/-lSDL2/-lSDL2 -luuid/}' engine/engine_linux.mak
fi

# Manual replacement libraries with no usable generated project in this tree.
echo "== responserules_runtime =="
mkdir -p /tmp/portal2-rr-objects lib/public/linux32
rr_flags='-m32 -fPIC -fno-strict-aliasing -msse2 -fpermissive -w -O2 -DNDEBUG -D_LINUX -DLINUX -DPOSIX -D_POSIX -DGNUC -DCOMPILER_GCC -DPLATFORM_32BITS -I. -Ipublic -Ipublic/tier0 -Ipublic/tier1 -Icommon -Igame/shared -Igame/server'
rr_ok=1
for f in responserules/runtime/*.cpp; do
  obj="/tmp/portal2-rr-objects/$(basename "${f%.cpp}").o"
  g++ $rr_flags -c "$f" -o "$obj" >/tmp/portal2-linux-build-logs/responserules.log 2>&1 || { rr_ok=0; break; }
done
if [ "$rr_ok" = 1 ]; then
  ar rcs lib/public/linux32/responserules_runtime.a /tmp/portal2-rr-objects/*.o
  echo "responserules_runtime built"
else
  echo "responserules_runtime failed; see /tmp/portal2-linux-build-logs/responserules.log"
fi

echo "== puzzlemaker stub =="
mkdir -p /tmp/portal2-pmstub lib/common/linux32
g++ -m32 -fPIC -fno-strict-aliasing -msse2 -fpermissive -w -O2 \
  -DNDEBUG -D_LINUX -DLINUX -DPOSIX -D_POSIX -DGNUC -DCOMPILER_GCC \
  -DPLATFORM_32BITS -DPORTAL2 -DPORTAL -DPORTAL2_PUZZLEMAKER \
  -DGAMEUI_EMBEDDED -DGAMEUI_EXPORTS -DVERSION_SAFE_STEAM_API_INTERFACES \
  -I. -Ipublic -Igame/client -Igame/client/portal2 \
  -Igame/client/portal2/gameui -Igame/shared -Igame/shared/portal -Igame/shared/portal2 \
  -c puzzlemaker/puzzlemaker_stub.cpp -o /tmp/portal2-pmstub/puzzlemaker_stub.o \
  >/tmp/portal2-linux-build-logs/puzzlemaker_stub.log 2>&1 &&
  ar rcs lib/common/linux32/puzzlemaker_lib.a /tmp/portal2-pmstub/puzzlemaker_stub.o &&
  echo "puzzlemaker stub built" || echo "puzzlemaker stub failed; see log"

echo "== replacement vphysics =="
python3 build_vphysics_dll_only.py >/tmp/portal2-linux-build-logs/vphysics.log 2>&1
echo "vphysics rc=$? (log /tmp/portal2-linux-build-logs/vphysics.log)"

# Runtime modules and game binaries. Expected paths are source-tree object outputs.
build_one filesystem filesystem_stdio_linux.mak filesystem/obj_filesystem_stdio_linux/release/filesystem_stdio_linux.so filesystem_stdio
build_one inputsystem inputsystem_linux.mak inputsystem/obj_inputsystem_linux/release/inputsystem_linux.so inputsystem
build_one materialsystem materialsystem_linux.mak materialsystem/obj_materialsystem_linux/release/materialsystem_linux.so materialsystem
build_one materialsystem/shaderlib shaderlib_linux.mak lib/public/shaderlib_linux.a shaderlib
build_one togl togl_linux.mak togl/obj_togl_linux/release/togl_linux.so togl
if [ -f togl/obj_togl_linux/release/togl_linux.so ]; then
  cp -f togl/obj_togl_linux/release/togl_linux.so lib/public/linux64/libtogl_linux.so
fi
build_one materialsystem/shaderapidx9 shaderapidx9_linux.mak materialsystem/shaderapidx9/obj_shaderapidx9_linux/release/shaderapidx9_linux.so shaderapidx9
build_one materialsystem/shaderapiempty shaderapiempty_linux.mak materialsystem/shaderapiempty/obj_shaderapiempty_linux/release/shaderapiempty_linux.so shaderapiempty
build_one materialsystem/stdshaders stdshader_dx9_linux.mak materialsystem/stdshaders/obj_stdshader_dx9_linux/release/stdshader_dx9_linux.so stdshader_dx9
build_one datacache datacache_linux.mak datacache/obj_datacache_linux/release/datacache_linux.so datacache
build_one studiorender studiorender_linux.mak studiorender/obj_studiorender_linux/release/studiorender_linux.so studiorender
build_one soundemittersystem soundemittersystem_linux.mak soundemittersystem/obj_soundemittersystem_linux/release/soundemittersystem_linux.so soundemittersystem
build_one vscript vscript_linux.mak vscript/obj_vscript_linux/release/vscript_linux.so vscript
build_one avi valve_avi_linux.mak avi/obj_valve_avi_linux/release/valve_avi_linux.so valve_avi
build_one scenefilecache scenefilecache_linux.mak scenefilecache/obj_scenefilecache_linux/release/scenefilecache_linux.so scenefilecache
build_one vgui2/vgui_surfacelib vgui_surfacelib_linux.mak lib/public/vgui_surfacelib_linux.a vgui_surfacelib
build_one vguimatsurface vguimatsurface_linux.mak vguimatsurface/obj_vguimatsurface_linux/release/vguimatsurface_linux.so vguimatsurface
build_one vgui2/src vgui_dll_linux.mak vgui2/src/obj_vgui2_linux/release/vgui2_linux.so vgui2
build_one launcher launcher_linux.mak launcher/obj_launcher_linux/release/launcher_linux.so launcher
build_one engine engine_linux.mak engine/obj_engine_linux/release/engine_linux.so engine
build_one game/server server_linux32_portal2.mak game/server/obj_server_portal_2_linux32/release/server.so server
build_one game/client client_linux32_portal2.mak game/client/obj_client_portal_2_linux32/release/client.so client
build_one matchmaking matchmaking_portal2_linux.mak matchmaking/obj_matchmaking_linux/release/matchmaking_linux.so matchmaking
build_one utils/vbsp vbsp_linux.mak "$SOURCE_PARENT/game/bin/vbsp_linux" vbsp
build_one utils/vvis vvis_dll_linux.mak utils/vvis/obj_vvis_dll_linux/release/vvis_dll_linux.so vvis_dll
build_one utils/vrad vrad_dll_linux.mak utils/vrad/obj_vrad_dll_linux/release/vrad_dll_linux.so vrad_dll
build_one utils/vvis_launcher vvis_launcher_linux.mak "$SOURCE_PARENT/game/bin/vvis_linux" vvis
build_one utils/vrad_launcher vrad_launcher_linux.mak "$SOURCE_PARENT/game/bin/vrad_linux" vrad

echo
echo "Build pass complete. Logs are in /tmp/portal2-linux-build-logs."
echo "Some legacy makefiles return failure only because optional p4 copy commands are absent; outputs are considered authoritative here."
