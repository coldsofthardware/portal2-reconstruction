#!/usr/bin/env bash
set -euo pipefail

if [ "$#" -ne 1 ]; then
  echo "usage: $0 /path/to/portal-2-source" >&2
  exit 2
fi

SOURCE_ROOT="$(cd "$1" && pwd)"
REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
OVERLAY="$REPO_ROOT/overlay"

for required in engine game public vpc_scripts; do
  if [ ! -d "$SOURCE_ROOT/$required" ]; then
    echo "error: $SOURCE_ROOT does not look like the Portal 2 source root (missing $required/)" >&2
    exit 1
  fi
done

cp -a "$OVERLAY"/. "$SOURCE_ROOT"/
chmod +x "$SOURCE_ROOT/build_linux_support_libs.sh" \
         "$SOURCE_ROOT/sync_linux_runtime.sh" \
         "$SOURCE_ROOT/build_vphysics_linux32.py" \
         "$SOURCE_ROOT/build_vphysics_dll_only.py" \
         "$SOURCE_ROOT/fix_makefile_case.py" 2>/dev/null || true

# Archive extraction often drops executable bits. Restore the small set needed
# by generated makefiles and the protobuf rebuild.
for f in \
  devtools/gendbg.sh \
  devtools/bin/linux/vpc \
  devtools/bin/linux/ccache \
  gcsdk/bin/linux/protoc \
  thirdparty/protobuf-2.3.0/configure \
  thirdparty/protobuf-2.3.0/missing \
  thirdparty/protobuf-2.3.0/config.guess \
  thirdparty/protobuf-2.3.0/config.sub \
  thirdparty/protobuf-2.3.0/depcomp \
  thirdparty/protobuf-2.3.0/install-sh \
  thirdparty/protobuf-2.3.0/gtest/configure \
  thirdparty/protobuf-2.3.0/gtest/build-aux/missing \
  thirdparty/protobuf-2.3.0/gtest/build-aux/config.guess \
  thirdparty/protobuf-2.3.0/gtest/build-aux/ltmain.sh \
  thirdparty/protobuf-2.3.0/gtest/build-aux/config.sub \
  thirdparty/protobuf-2.3.0/gtest/build-aux/depcomp \
  thirdparty/protobuf-2.3.0/gtest/build-aux/install-sh; do
  [ -e "$SOURCE_ROOT/$f" ] && chmod +x "$SOURCE_ROOT/$f"
done

echo "Applied $(grep -c . "$OVERLAY/MANIFEST.txt") overlay files to $SOURCE_ROOT"
