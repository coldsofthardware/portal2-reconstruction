#!/bin/bash
set -u
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$ROOT" || exit 1
export VALVE_NO_AUTO_P4=1
mkdir -p lib/common/linux32 lib/public/linux32 lib/public lib/hammer/linux32 game/bin
build_one() {
  local dir="$1" mk="$2" name="$3"
  echo "== $name =="
  (cd "$dir" && make -f "$mk" -j1) >"/tmp/build_${name}.log" 2>&1
  local rc=$?
  echo "$name rc=$rc"
  if [ $rc -ne 0 ]; then tail -40 "/tmp/build_${name}.log"; fi
  return $rc
}
build_one mathlib mathlib_linux32.mak mathlib
build_one tier1 tier1_linux32.mak tier1
build_one tier2 tier2_linux32.mak tier2
build_one raytrace raytrace_linux32.mak raytrace
build_one blobulator blobulator_linux32.mak blobulator
build_one particles particles_linux32.mak particles
build_one utils/jpeglib jpeglib_linux32.mak jpeglib
build_one tier0 tier0_linux32.mak tier0
build_one interfaces interfaces_linux32.mak interfaces
build_one vstdlib vstdlib_linux32.mak vstdlib
# Valve's DLL projects copy into game/bin; the generated game makefiles also
# expect linker-visible copies under lib/public/linux32.
mkdir -p lib/public/linux32 game/bin
for x in tier0 vstdlib; do
  if [ -f "$x/obj_${x}_linux32/release/${x}.so" ]; then
    cp "$x/obj_${x}_linux32/release/${x}.so" "lib/public/linux32/lib${x}.so"
    cp "$x/obj_${x}_linux32/release/${x}.so" "game/bin/lib${x}.so"
  fi
done

# Runtime singleton linking is performed by tools/setup_runtime.sh.
