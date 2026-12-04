#!/bin/bash
# Two-instance lobby test: host (instance 0) and joiner (instance 1) share a
# scratch directory so the file-backed lobby store is visible to both.
set -u
BIN="$1"
LIB="$2"
SCRATCH="$(mktemp -d /tmp/lobby-test-XXXXXX)"
trap 'rm -rf "$SCRATCH"' EXIT
cd "$SCRATCH" || exit 1

STEAM_FAKE_INSTANCE=0 STEAM_FAKE_NET_ROLE=host "$BIN" "$LIB" >host.log 2>&1 &
HOST=$!
sleep 1
STEAM_FAKE_INSTANCE=1 STEAM_FAKE_NET_ROLE=join "$BIN" "$LIB" >join.log 2>&1
JOIN_RC=$?

wait $HOST
HOST_RC=$?

echo "--- host.log"; cat host.log
echo "--- join.log"; cat join.log
if [ $HOST_RC -ne 0 ] || [ $JOIN_RC -ne 0 ]; then
    echo "LOBBY TEST FAILED host=$HOST_RC join=$JOIN_RC"
    exit 1
fi
echo "LOBBY TEST PASSED"
