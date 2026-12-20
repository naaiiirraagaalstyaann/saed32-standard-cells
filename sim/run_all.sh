#!/usr/bin/env bash
# Runs every testbench in this folder with HSPICE.
# Requires: hspice on PATH and ../pdk/saed32nm.lib present.
set -euo pipefail
cd "$(dirname "$0")"

if [ ! -f ../pdk/saed32nm.lib ]; then
  echo "Missing ../pdk/saed32nm.lib - copy or link it from your SAED32/28 PDK install." >&2
  exit 1
fi

for cell in inv nand2 or2; do
  echo "=== ${cell} ==="
  hspice -i "${cell}_tb.sp" -o "../results/${cell}"
done
