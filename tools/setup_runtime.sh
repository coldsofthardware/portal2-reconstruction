#!/usr/bin/env bash
set -euo pipefail

if [ "$#" -ne 3 ]; then
  cat >&2 <<'EOF'
usage: ./tools/setup_runtime.sh /path/to/portal2-source /path/to/steamcmd /path/to/runtime

Builds a runtime tree by combining:
  1. legally downloaded Steam depots,
  2. rebuilt binaries from the overlaid source tree,
  3. selected official Linux depot binaries used by the hybrid runtime.
EOF
  exit 2
fi

SOURCE_ROOT="$(cd "$1" && pwd)"
STEAMCMD_DIR="$(cd "$2" && pwd)"
RUNTIME_ROOT="$3"
mkdir -p "$RUNTIME_ROOT"
RUNTIME_ROOT="$(cd "$RUNTIME_ROOT" && pwd)"
REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
CONTENT="$STEAMCMD_DIR/linux32/steamapps/content"
D621="$CONTENT/app_620/depot_621"
D661="$CONTENT/app_620/depot_661"
D629="$CONTENT/app_629/depot_629"

for depot in "$D621" "$D661" "$D629"; do
  [ -d "$depot" ] || { echo "error: missing depot $depot" >&2; exit 1; }
done

echo "== copying Portal 2 shared content (large) =="
cp -a "$D621"/. "$RUNTIME_ROOT"/

echo "== merging Authoring Tools sdk_content =="
mkdir -p "$RUNTIME_ROOT/sdk_content"
cp -a "$D629/sdk_content"/. "$RUNTIME_ROOT/sdk_content"/
cp -a "$D621/sdk_content"/. "$RUNTIME_ROOT/sdk_content"/ 2>/dev/null || true
for fgd in base.fgd halflife2.fgd portal.fgd portal2.fgd; do
  cp -a "$D621/bin/$fgd" "$RUNTIME_ROOT/bin/$fgd" 2>/dev/null || true
done

echo "== copying selected official Linux hybrid binaries =="
mkdir -p "$RUNTIME_ROOT/bin"
copy_official() {
  local src="$1" dst="$2"
  cp -a "$src" "$dst"
}
copy_official "$D661/bin/linux32/puzzlemaker_dll.so" "$RUNTIME_ROOT/bin/puzzlemaker_dll.so"
if [ -f "$SOURCE_ROOT/lib/public/linux32/libsteam_api.so" ] && grep -aq STEAM_FAKE_TRACE "$SOURCE_ROOT/lib/public/linux32/libsteam_api.so"; then
  cp -a "$SOURCE_ROOT/lib/public/linux32/libsteam_api.so" "$RUNTIME_ROOT/bin/libsteam_api.so"
  echo "  using replacement libsteam_api.so"
else
  copy_official "$D661/bin/linux32/libsteam_api.so" "$RUNTIME_ROOT/bin/libsteam_api.so"
fi
copy_official "$D661/bin/linux32/localize.so" "$RUNTIME_ROOT/bin/localize.so"
copy_official "$D661/bin/linux32/localize.so" "$RUNTIME_ROOT/bin/localize_linux.so"
copy_official "$D661/bin/linux32/vaudio_speex.so" "$RUNTIME_ROOT/bin/vaudio_speex.so"

# Miles audio chain: vaudio_miles + libMiles + the runtime-loaded ASI codec
# plugins. mssmp3.asi is REQUIRED for all MP3 dialogue — the Miles RIB codec
# scan looks inside bin/linux32 (relative to the working directory), and
# retail ships these in bin/linux32 rather than the flattened bin layout.
# Without them every vo line fails with "Can't create mixer".
copy_official "$D661/bin/linux32/vaudio_miles.so" "$RUNTIME_ROOT/bin/vaudio_miles.so"
copy_official "$D661/bin/linux32/libMiles.so" "$RUNTIME_ROOT/bin/libMiles.so"
copy_official "$D661/bin/linux32/crashhandler.so" "$RUNTIME_ROOT/bin/crashhandler.so"
copy_official "$D621/bin/libtcmalloc_minimal.so.4" "$RUNTIME_ROOT/bin/libtcmalloc_minimal.so.4"
mkdir -p "$RUNTIME_ROOT/bin/linux32"
for codec in mssmp3.asi mssvoice.asi binkawin.asi; do
  copy_official "$D621/bin/linux32/$codec" "$RUNTIME_ROOT/bin/$codec"
  copy_official "$D621/bin/linux32/$codec" "$RUNTIME_ROOT/bin/linux32/$codec"
done
copy_official "$D661/bin/linux32/vaudio_miles.so" "$RUNTIME_ROOT/bin/linux32/vaudio_miles.so"
copy_official "$D661/bin/linux32/libMiles.so" "$RUNTIME_ROOT/bin/linux32/libMiles.so"

echo "== collecting rebuilt binaries when present =="
copy_built() {
  local src="$1" dst="$2"
  if [ -f "$SOURCE_ROOT/$src" ]; then
    mkdir -p "$(dirname "$RUNTIME_ROOT/$dst")"
    cp -a "$SOURCE_ROOT/$src" "$RUNTIME_ROOT/$dst"
    echo "  $src -> $dst"
  else
    echo "  missing build output: $src"
  fi
}

copy_built engine/obj_engine_linux/release/engine_linux.so bin/engine_linux.so
copy_built filesystem/obj_filesystem_stdio_linux/release/filesystem_stdio_linux.so bin/filesystem_stdio_linux.so
copy_built inputsystem/obj_inputsystem_linux/release/inputsystem_linux.so bin/inputsystem_linux.so
copy_built materialsystem/obj_materialsystem_linux/release/materialsystem_linux.so bin/materialsystem_linux.so
copy_built materialsystem/shaderapidx9/obj_shaderapidx9_linux/release/shaderapidx9_linux.so bin/shaderapidx9_linux.so
copy_built materialsystem/shaderapiempty/obj_shaderapiempty_linux/release/shaderapiempty_linux.so bin/shaderapiempty_linux.so
copy_built materialsystem/stdshaders/obj_stdshader_dx9_linux/release/stdshader_dx9_linux.so bin/stdshader_dx9_linux.so
copy_built datacache/obj_datacache_linux/release/datacache_linux.so bin/datacache_linux.so
copy_built studiorender/obj_studiorender_linux/release/studiorender_linux.so bin/studiorender_linux.so
copy_built soundemittersystem/obj_soundemittersystem_linux/release/soundemittersystem_linux.so bin/soundemittersystem_linux.so
copy_built vscript/obj_vscript_linux/release/vscript_linux.so bin/vscript_linux.so
copy_built avi/obj_valve_avi_linux/release/valve_avi_linux.so bin/valve_avi_linux.so
copy_built scenefilecache/obj_scenefilecache_linux/release/scenefilecache_linux.so bin/scenefilecache_linux.so
copy_built launcher/obj_launcher_linux/release/launcher_linux.so bin/launcher_linux.so
copy_built togl/obj_togl_linux/release/togl_linux.so bin/libtogl_linux.so
copy_built vgui2/src/obj_vgui2_linux/release/vgui2_linux.so bin/vgui2_linux.so
copy_built vguimatsurface/obj_vguimatsurface_linux/release/vguimatsurface_linux.so bin/vguimatsurface_linux.so
copy_built game/client/obj_client_portal_2_linux32/release/client.so portal2/bin/client.so
copy_built game/server/obj_server_portal_2_linux32/release/server.so portal2/bin/server.so
copy_built matchmaking/obj_matchmaking_linux/release/matchmaking_linux.so portal2/bin/matchmaking_linux.so
copy_built game/bin/vphysics.so bin/vphysics.so
copy_built lib/public/linux32/libtier0.so bin/libtier0.so
copy_built lib/public/linux32/libvstdlib.so bin/libvstdlib.so

# The compile-tool makefiles place executables either in the sibling runtime or
# in the source tree depending on which tree layout was used. Copy whichever exists.
for tool in vbsp_linux vvis_linux vrad_linux; do
  if [ -f "$RUNTIME_ROOT/bin/$tool" ]; then
    :
  elif [ -f "$(dirname "$SOURCE_ROOT")/game/bin/$tool" ]; then
    cp -a "$(dirname "$SOURCE_ROOT")/game/bin/$tool" "$RUNTIME_ROOT/bin/$tool"
  elif [ -f "$SOURCE_ROOT/game/bin/$tool" ]; then
    cp -a "$SOURCE_ROOT/game/bin/$tool" "$RUNTIME_ROOT/bin/$tool"
  else
    echo "  missing build output: $tool"
  fi
done
copy_built utils/vvis/obj_vvis_dll_linux/release/vvis_dll_linux.so bin/vvis_dll_linux.so
copy_built utils/vrad/obj_vrad_dll_linux/release/vrad_dll_linux.so bin/vrad_dll_linux.so

# Direct-compile the tiny launcher executable. It only dlopens bin/launcher_linux.so.
gcc -m32 -O2 -fPIC -pie -DPOSIX -D_POSIX -DLINUX -D_LINUX \
  "$SOURCE_ROOT/launcher_main/main.cpp" -o "$RUNTIME_ROOT/portal2_linux" -ldl

# Runtime modules are looked up through mixed suffixed and unsuffixed names.
alias_module() {
  local name="$1"
  if [ -f "$RUNTIME_ROOT/bin/${name}_linux.so" ]; then
    cp -a "$RUNTIME_ROOT/bin/${name}_linux.so" "$RUNTIME_ROOT/bin/${name}.so"
  fi
}
for name in datacache engine filesystem_stdio inputsystem launcher materialsystem scenefilecache shaderapidx9 shaderapiempty soundemittersystem stdshader_dx9 studiorender valve_avi vgui2 vguimatsurface vphysics vrad_dll vscript vvis_dll; do
  alias_module "$name"
done
if [ -f "$RUNTIME_ROOT/bin/libtogl_linux.so" ]; then
  cp -a "$RUNTIME_ROOT/bin/libtogl_linux.so" "$RUNTIME_ROOT/bin/libtogl.so"
fi
if [ -f "$RUNTIME_ROOT/bin/vphysics.so" ]; then
  cp -a "$RUNTIME_ROOT/bin/vphysics.so" "$RUNTIME_ROOT/bin/vphysics_linux.so"
fi
if [ -f "$RUNTIME_ROOT/portal2/bin/client.so" ]; then
  cp -a "$RUNTIME_ROOT/portal2/bin/client.so" "$RUNTIME_ROOT/portal2/bin/client_linux.so"
fi
if [ -f "$RUNTIME_ROOT/portal2/bin/server.so" ]; then
  cp -a "$RUNTIME_ROOT/portal2/bin/server.so" "$RUNTIME_ROOT/portal2/bin/server_linux.so"
fi

# SDL is a system/runtime dependency. Copy the exact 32-bit runtime beside the
# hybrid modules when available so LD_LIBRARY_PATH=bin is sufficient.
if [ -f "$D621/bin/libSDL2-2.0.so.0" ]; then
  cp -a "$D621/bin/libSDL2-2.0.so.0" "$RUNTIME_ROOT/bin/libSDL2-2.0.so.0"
elif [ -f /usr/lib/i386-linux-gnu/libSDL2-2.0.so.0 ]; then
  cp -a /usr/lib/i386-linux-gnu/libSDL2-2.0.so.0 "$RUNTIME_ROOT/bin/libSDL2-2.0.so.0"
fi

# PuzzleMaker compile tools expect bin/linux32. Keep the nested compatibility
# directory for unpatched depot-era tool binaries; rebuilt tools resolve the
# parent bin directory directly through the filesystem_init.cpp fix.
mkdir -p "$RUNTIME_ROOT/bin/linux32/bin" "$RUNTIME_ROOT/portal2/maps/puzzlemaker"
for tool in vbsp_linux vvis_linux vrad_linux; do
  if [ -f "$RUNTIME_ROOT/bin/$tool" ]; then
    ln -sf "../$tool" "$RUNTIME_ROOT/bin/linux32/$tool"
  fi
done
for f in base.fgd halflife2.fgd portal.fgd portal2.fgd filesystem_stdio.so filesystem_stdio_linux.so materialsystem.so materialsystem_linux.so shaderapiempty.so shaderapiempty_linux.so vphysics.so vphysics_linux.so libtier0.so libtier0_linux.so libvstdlib.so libvstdlib_linux.so; do
  if [ -f "$RUNTIME_ROOT/bin/$f" ]; then
    cp -a "$RUNTIME_ROOT/bin/$f" "$RUNTIME_ROOT/bin/linux32/bin/$f" 2>/dev/null || true
  fi
done

# sdk_content must be a game search path so compile tools may write preview.bsp.
GAMEINFO="$RUNTIME_ROOT/portal2/gameinfo.txt"
if [ -f "$GAMEINFO" ] && ! grep -q '../sdk_content' "$GAMEINFO"; then
  python3 - "$GAMEINFO" <<'PY'
import sys
p=sys.argv[1]
s=open(p).read()
s=s.replace('Game\t\t\t\t|gameinfo_path|.', 'Game\t\t\t\t|gameinfo_path|.\n\t\t\tGame\t\t\t\t|gameinfo_path|../sdk_content', 1)
open(p,'w').write(s)
PY
fi

"$REPO_ROOT/tools/sync_linux_runtime.sh" "$RUNTIME_ROOT"

echo
echo "runtime ready: $RUNTIME_ROOT"
echo "launch with:"
echo "  cd '$RUNTIME_ROOT' && PORTAL2_NO_LAUNCHERMGR_REQUIRED_IN_MATERIAL_SYSTEM=1 LD_LIBRARY_PATH=bin ./portal2_linux -game portal2 -novid -nocrashdialog -windowed -noborder -w 640 -h 480"
