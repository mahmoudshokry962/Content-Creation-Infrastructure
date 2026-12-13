#!/usr/bin/env bash
# تسريع الفيديو بقص السكوت — auto-editor.
# الاستخدام: bash cut_silence.sh input.mp4 [output.mp4]
set -euo pipefail

IN="${1:?الاستخدام: cut_silence.sh input.mp4 [output.mp4]}"
OUT="${2:-outputs/fast.mp4}"

command -v auto-editor >/dev/null || { echo "auto-editor مش متثبت — pip install auto-editor"; exit 1; }
mkdir -p "$(dirname "$OUT")"

auto-editor "$IN" --output "$OUT" --edit audio:threshold=-30dB
echo "تم — $OUT"
