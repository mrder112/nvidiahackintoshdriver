#!/usr/bin/env bash
set -euo pipefail

OUT_DIR="${1:-./hardware-report}"
mkdir -p "$OUT_DIR"

echo "[*] Collecting host diagnostics into: $OUT_DIR"

{
  echo "=== date ==="
  date -u
  echo
  echo "=== uname ==="
  uname -a
  echo
  echo "=== lspci -nn ==="
  if command -v lspci >/dev/null 2>&1; then
    lspci -nn
  else
    echo "lspci not found"
  fi
  echo
  echo "=== lsusb ==="
  if command -v lsusb >/dev/null 2>&1; then
    lsusb
  else
    echo "lsusb not found"
  fi
  echo
  echo "=== dmidecode (system/baseboard/bios) ==="
  if command -v dmidecode >/dev/null 2>&1; then
    dmidecode -t system -t baseboard -t bios || true
  else
    echo "dmidecode not found"
  fi
} > "$OUT_DIR/report.txt"

echo "[*] Done: $OUT_DIR/report.txt"
