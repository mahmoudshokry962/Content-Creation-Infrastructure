#!/usr/bin/env bash
# توحيد مقاس كل صور مجلد (مع الحفاظ على النسبة + خلفية سودة).
# الاستخدام: bash batch_resize.sh images/ 1920x1080
set -euo pipefail

DIR="${1:?الاستخدام: batch_resize.sh images/ 1920x1080}"
SIZE="${2:-1920x1080}"
OUT="${DIR%/}_resized"

mkdir -p "$OUT"
shopt -s nullglob
for f in "$DIR"/*.{jpg,jpeg,png,webp}; do
  ffmpeg -hide_banner -loglevel error -y -i "$f" \
    -vf "scale=${SIZE%x*}:${SIZE#*x}:force_original_aspect_ratio=decrease,pad=${SIZE%x*}:${SIZE#*x}:(ow-iw)/2:(oh-ih)/2:black" \
    "$OUT/$(basename "${f%.*}").png"
  echo "✓ $(basename "$f")"
done
echo "تم — $OUT"
