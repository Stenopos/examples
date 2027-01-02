#!/bin/sh
# Builds showcase/bare_metal.sten for the Raspberry Pi 3 (aarch64, no OS),
# boots it on QEMU's raspi3b, types at its serial shell and checks what it
# answers. Needs qemu-system-aarch64, ld.lld and llvm-objcopy.
#
#   STENOPOS=/path/to/stenopos sh scripts/boot-bare-metal.sh
set -eu
STENOPOS="${STENOPOS:-stenopos}"
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
TMP="$(mktemp -d "${TMPDIR:-/tmp}/bare-metal.XXXXXX")"
trap 'rm -rf "$TMP"' EXIT INT TERM
cd "$ROOT/showcase"
"$STENOPOS" build bare_metal.sten "$TMP/bare_metal" --target aarch64-none --link-script kernel8.ld >/dev/null
llvm-objcopy -O binary "$TMP/bare_metal" "$TMP/kernel8.img"
(sleep 2; printf 'help\rping\rfoo\rhalt\r'; sleep 3) \
    | timeout 15 qemu-system-aarch64 -M raspi3b -kernel "$TMP/kernel8.img" \
        -serial stdio -display none -monitor none >"$TMP/console" 2>&1 || true
tr -d '\r' <"$TMP/console" >"$TMP/seen"
ok=0
for want in "Stenopos OS — Raspberry Pi bare metal (aarch64)" "ping  - reply pong" "pong" "unknown command (try: help)" "halting."; do
    if grep -qF -- "$want" "$TMP/seen"; then
        echo "ok    $want"
    else
        echo "FAIL  missing: $want"
        ok=1
    fi
done
[ "$ok" = 0 ] || { echo "--- console:"; cat "$TMP/seen"; }
exit "$ok"
