#!/usr/bin/env bash
# Keep tier0/vstdlib singletons shared across all runtime modules. Without one
# shared inode, the loader can instantiate duplicate KeyValues symbol tables.
set -euo pipefail

if [ "$#" -ne 1 ]; then
  echo "usage: $0 /path/to/runtime-root" >&2
  exit 2
fi
GAME="$(cd "$1" && pwd)"

sync_pair() {
  local dir="$1" canonical="$2" alias="$3"
  if [ -f "$dir/$canonical" ]; then
    rm -f "$dir/$alias"
    ln "$dir/$canonical" "$dir/$alias"
  fi
}

sync_pair "$GAME/bin" libtier0.so libtier0_linux.so
sync_pair "$GAME/bin" libvstdlib.so libvstdlib_linux.so
