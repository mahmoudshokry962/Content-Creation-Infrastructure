#!/usr/bin/env bash
# تكبير صورة ٤× — Real-ESRGAN (محتاج الملف التنفيذي في مجلد tools).
# الاستخدام: bash upscale.sh in.png out.png
set -euo pipefail

IN="${1:?الاستخدام: upscale.sh in.png out.png}"
OUT="${2:-${IN%.*}_4x.png}"
BIN="${REALESRGAN_BIN:-./tools/realesrgan-ncnn-vulkan}"

[ -x "$BIN" ] || { echo "مش لاقي $BIN — نزّله من صفحة Real-ESRGAN releases وحطه في tools/"; exit 1; }

"$BIN" -i "$IN" -o "$OUT" -n realesrgan-x4plus
echo "تم — $OUT"
