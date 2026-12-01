#!/bin/bash
# Keep tier0/vstdlib singletons shared across all runtime modules.
# Some Portal 2 Linux projects link libtier0.so/libvstdlib.so while the
# reconstructed support projects link libtier0_linux.so/libvstdlib_linux.so.
# If both names exist as separate files, the dynamic loader creates duplicate
# copies of their global state (notably the KeyValues symbol table). Hardlink
# the names so every module resolves the same inode and therefore one instance.
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
GAME="${PORTAL2_RUNTIME_ROOT:-$(cd "$ROOT/.." && pwd)/game}"

sync_pair() {
  local dir="$1" canonical="$2" alias="$3"
  if [ -f "$dir/$canonical" ]; then
    rm -f "$dir/$alias"
    ln "$dir/$canonical" "$dir/$alias"
  fi
}

sync_pair "$GAME/bin" libtier0.so libtier0_linux.so
sync_pair "$GAME/bin" libvstdlib.so libvstdlib_linux.so

# Keep linker-visible copies identical as well. This does not change the
# DT_NEEDED names, but prevents accidental content divergence between builds.
if [ -f "$ROOT/lib/public/linux32/libtier0.so" ]; then
  rm -f "$ROOT/lib/public/libtier0_linux.so"
  ln "$ROOT/lib/public/linux32/libtier0.so" "$ROOT/lib/public/libtier0_linux.so"
fi
if [ -f "$ROOT/lib/public/linux32/libvstdlib.so" ]; then
  rm -f "$ROOT/lib/public/libvstdlib_linux.so"
  ln "$ROOT/lib/public/linux32/libvstdlib.so" "$ROOT/lib/public/libvstdlib_linux.so"
fi
