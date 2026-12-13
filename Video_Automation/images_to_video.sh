#!/usr/bin/env bash
# صور + صوت → فيديو.
# الاستخدام: bash images_to_video.sh images/ voice.wav out.mp4 [5]
set -euo pipefail

IMG_DIR="${1:?الاستخدام: images_to_video.sh images/ voice.wav out.mp4 [ثواني_للصورة]}"
AUDIO="${2:-}"
OUT="${3:-outputs/video_raw.mp4}"
PER_IMAGE="${4:-5}"

mkdir -p "$(dirname "$OUT")" outputs/tmp
shopt -s nullglob
IMAGES=("$IMG_DIR"/*.{jpg,jpeg,png})
[ ${#IMAGES[@]} -gt 0 ] || { echo "مفيش صور في $IMG_DIR"; exit 1; }

# ١) قائمة دمج: كل صورة تقف PER_IMAGE ثانية
LIST=outputs/tmp/list.txt
: > "$LIST"
for f in "${IMAGES[@]}"; do
  echo "file '$(realpath "$f")'" >> "$LIST"
  echo "duration $PER_IMAGE" >> "$LIST"
done
# آخر صورة بتتكرر (شرط FFmpeg)
echo "file '$(realpath "${IMAGES[-1]}")'" >> "$LIST"

# ٢) بناء الفيديو
if [ -n "$AUDIO" ] && [ -f "$AUDIO" ]; then
  ffmpeg -hide_banner -loglevel warning -y -f concat -safe 0 -i "$LIST" -i "$AUDIO" \
    -vf "scale=1920:1080:force_original_aspect_ratio=decrease,pad=1920:1080:(ow-iw)/2:(oh-ih)/2,format=yuv420p" \
    -c:v libx264 -crf 20 -preset medium -r 30 -c:a aac -b:a 192k -shortest "$OUT"
else
  ffmpeg -hide_banner -loglevel warning -y -f concat -safe 0 -i "$LIST" \
    -vf "scale=1920:1080:force_original_aspect_ratio=decrease,pad=1920:1080:(ow-iw)/2:(oh-ih)/2,format=yuv420p" \
    -c:v libx264 -crf 20 -preset medium -r 30 "$OUT"
fi

echo "تم — $OUT"
