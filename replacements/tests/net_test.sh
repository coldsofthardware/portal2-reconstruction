#!/bin/bash
# Two-instance P2P wire test: receiver (instance 1) and sender (instance 0)
# share a scratch directory so the file-backed peer registry is visible to both.
set -u
BIN="$1"
LIB="$2"
SCRATCH="$(mktemp -d /tmp/net-test-XXXXXX)"
trap 'rm -rf "$SCRATCH"' EXIT
cd "$SCRATCH" || exit 1

STEAM_FAKE_INSTANCE=1 STEAM_FAKE_NET_ROLE=recv "$BIN" "$LIB" >recv.log 2>&1 &
RECV=$!
sleep 1
STEAM_FAKE_INSTANCE=0 STEAM_FAKE_NET_ROLE=send "$BIN" "$LIB" >send.log 2>&1
SEND_RC=$?

wait $RECV
RECV_RC=$?

echo "--- send.log"; cat send.log
echo "--- recv.log"; cat recv.log
if [ $SEND_RC -ne 0 ] || [ $RECV_RC -ne 0 ]; then
    echo "NET TEST FAILED send=$SEND_RC recv=$RECV_RC"
    exit 1
fi
echo "NET TEST PASSED"
