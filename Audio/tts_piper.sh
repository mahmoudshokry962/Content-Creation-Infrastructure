#!/usr/bin/env bash
# نص → صوت، بـ Piper (مجاني، بدون إنترنت بعد تحميل الصوت).
# الاستخدام: bash tts_piper.sh script.txt out.wav [voice.onnx]
set -euo pipefail

IN="${1:?الاستخدام: tts_piper.sh script.txt out.wav [voice.onnx]}"
OUT="${2:-voice_raw.wav}"
VOICE="${3:-models/piper/ar_JO-kareem-medium.onnx}"

command -v piper >/dev/null || { echo "Piper مش متثبت — شوف SETUP.md"; exit 1; }
[ -f "$VOICE" ] || { echo "ملف الصوت مش موجود: $VOICE"; exit 1; }

mkdir -p "$(dirname "$OUT")"
piper --model "$VOICE" --output_file "$OUT" < "$IN"

echo "تم — $OUT"
