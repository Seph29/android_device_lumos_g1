#!/usr/bin/env bash
# Extract the stock kernel and recovery DTBO from the published TWRP image.
# Usage: ./extract-from-img.sh /path/to/twrp_g1.img
set -e
IMG="${1:?usage: extract-from-img.sh <twrp_g1.img>}"
OUT="$(cd "$(dirname "$0")" && pwd)"
unpack_bootimg --boot_img "$IMG" --out "$OUT" --format mkbootimg >/dev/null
mv -f "$OUT/kernel" "$OUT/recovery-kernel"
mv -f "$OUT/recovery_dtbo" "$OUT/recovery-dtbo"
echo "wrote $OUT/recovery-kernel and $OUT/recovery-dtbo"
