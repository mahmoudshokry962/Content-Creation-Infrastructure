#!/usr/bin/env bash
# حرق ترجمة SRT على الفيديو (بالعربي).
# الاستخدام: bash subtitles_burn.sh video.mp4 subs.srt final.mp4
set -euo pipefail

VIDEO="${1:?الاستخدام: subtitles_burn.sh video.mp4 subs.srt final.mp4}"
SRT="${2:?محتاج ملف الترجمة}"
OUT="${3:-outputs/final.mp4}"

[ -f "$SRT" ] || { echo "ملف الترجمة مش موجود: $SRT"; exit 1; }
mkdir -p "$(dirname "$OUT")"

STYLE="FontName=Arial,FontSize=22,PrimaryColour=&H00FFFFFF,OutlineColour=&H00000000,BorderStyle=1,Outline=2,Shadow=0,MarginV=60,Alignment=2"

ffmpeg -hide_banner -loglevel warning -y -i "$VIDEO" \
  -vf "subtitles='${SRT}':force_style='${STYLE}'" \
  -c:v libx264 -crf 20 -preset medium -c:a copy "$OUT"

echo "تم — $OUT"
