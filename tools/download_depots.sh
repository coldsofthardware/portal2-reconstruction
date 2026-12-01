#!/usr/bin/env bash
set -euo pipefail

if [ "$#" -lt 1 ]; then
  cat >&2 <<'EOF'
usage: STEAM_USERNAME='name' ./tools/download_depots.sh /path/to/steamcmd

Downloads the legal Portal 2 depots required by this overlay. Steam Guard may
prompt interactively. Do not put your password on the command line.
EOF
  exit 2
fi

STEAMCMD_DIR="$(cd "$1" && pwd)"
STEAMCMD="$STEAMCMD_DIR/steamcmd.sh"
if [ ! -x "$STEAMCMD" ]; then
  echo "error: $STEAMCMD is not executable; install/extract SteamCMD there first" >&2
  exit 1
fi
if [ -z "${STEAM_USERNAME:-}" ]; then
  echo "error: set STEAM_USERNAME in the environment; SteamCMD will prompt for password/guard" >&2
  exit 1
fi

"$STEAMCMD" \
  +@sSteamCmdForcePlatformType linux \
  +login "$STEAM_USERNAME" \
  +download_depot 620 621 4599777261270266522 \
  +download_depot 620 661 \
  +download_depot 629 629 780654472080164614 \
  +quit

cat <<EOF

Downloaded depots should now be under:
  $STEAMCMD_DIR/linux32/steamapps/content/app_620/depot_621
  $STEAMCMD_DIR/linux32/steamapps/content/app_620/depot_661
  $STEAMCMD_DIR/linux32/steamapps/content/app_629/depot_629
EOF
