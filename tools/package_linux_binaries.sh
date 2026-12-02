#!/usr/bin/env bash
set -euo pipefail

if [ "$#" -ne 2 ]; then
  cat >&2 <<'EOF'
usage: ./tools/package_linux_binaries.sh /path/to/runtime /path/to/output.tar.gz

Packages only locally reconstructed Linux binaries from an assembled runtime.
Official depot binaries, game assets, VPKs, FGDs, proprietary Steam libraries,
SDL, and other proprietary runtime content are deliberately excluded. The
reconstruction's own replacement libsteam_api.so is included when present.
EOF
  exit 2
fi

RUNTIME_ROOT="$(cd "$1" && pwd)"
OUTPUT="$2"
STAGE="$(mktemp -d)"
trap 'rm -rf "$STAGE"' EXIT

copy_file() {
  local src="$1" rel="$2"
  if [ ! -f "$RUNTIME_ROOT/$src" ]; then
    echo "error: missing reconstructed binary $src" >&2
    exit 1
  fi
  mkdir -p "$STAGE/$(dirname "$rel")"
  cp -a "$RUNTIME_ROOT/$src" "$STAGE/$rel"
}

link_file() {
  local target="$1" rel="$2"
  mkdir -p "$STAGE/$(dirname "$rel")"
  rm -f "$STAGE/$rel"
  ln "$STAGE/$target" "$STAGE/$rel"
}

copy_file portal2_linux portal2_linux

for name in \
  datacache engine filesystem_stdio inputsystem launcher materialsystem \
  scenefilecache shaderapidx9 shaderapiempty soundemittersystem stdshader_dx9 \
  studiorender valve_avi vgui2 vguimatsurface vrad_dll vscript vvis_dll; do
  copy_file "bin/${name}_linux.so" "bin/${name}_linux.so"
  link_file "bin/${name}_linux.so" "bin/${name}.so"
done

copy_file bin/libtogl_linux.so bin/libtogl_linux.so
link_file bin/libtogl_linux.so bin/libtogl.so
copy_file bin/libtier0.so bin/libtier0.so
link_file bin/libtier0.so bin/libtier0_linux.so
copy_file bin/libvstdlib.so bin/libvstdlib.so
link_file bin/libvstdlib.so bin/libvstdlib_linux.so

# Original offline replacement for the Steam API bootstrap surface. Include it
# only when the runtime copy carries the replacement marker; never package an
# official/proprietary Steam binary by accident.
if grep -aq STEAM_FAKE_TRACE "$RUNTIME_ROOT/bin/libsteam_api.so" 2>/dev/null; then
  copy_file bin/libsteam_api.so bin/libsteam_api.so
else
  echo "warning: bin/libsteam_api.so is not the reconstruction replacement; omitting it" >&2
fi

# vphysics.so and vphysics_linux.so are kept exactly as validated in the
# runtime. They can differ because they were produced by separate replacement
# build iterations, but both are reconstruction outputs rather than depot files.
copy_file bin/vphysics.so bin/vphysics.so
copy_file bin/vphysics_linux.so bin/vphysics_linux.so

copy_file portal2/bin/client.so portal2/bin/client.so
link_file portal2/bin/client.so portal2/bin/client_linux.so
copy_file portal2/bin/server.so portal2/bin/server.so
link_file portal2/bin/server.so portal2/bin/server_linux.so
copy_file portal2/bin/matchmaking_linux.so portal2/bin/matchmaking_linux.so

for tool in vbsp_linux vvis_linux vrad_linux; do
  copy_file "bin/$tool" "bin/$tool"
  mkdir -p "$STAGE/bin/linux32"
  ln -sf "../$tool" "$STAGE/bin/linux32/$tool"
done

(
  cd "$STAGE"
  find . -type f ! -name SHA256SUMS.txt -printf '%P\0' | sort -z | xargs -0 sha256sum > SHA256SUMS.txt
)

mkdir -p "$(dirname "$OUTPUT")"
tar --numeric-owner --owner=0 --group=0 -C "$STAGE" -czf "$OUTPUT" .
echo "wrote $OUTPUT"
tar -tzf "$OUTPUT" | grep -c '^' | sed 's/^/entries: /'
ls -l "$OUTPUT"
