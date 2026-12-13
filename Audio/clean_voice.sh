#!/usr/bin/env bash
# تحسين الصوت: شيل الدوشة + ظبط المستوى لمعيار يوتيوب.
# الاستخدام: bash clean_voice.sh raw.wav clean.wav
set -euo pipefail

IN="${1:?الاستخدام: clean_voice.sh raw.wav clean.wav}"
OUT="${2:-clean.wav}"

# highpass: شيل الدوشة الواطية | afftdn: تقليل ضوضاء ثابت | loudnorm: مستوى -16 LUFS
ffmpeg -hide_banner -loglevel warning -y -i "$IN" \
  -af "highpass=f=80,lowpass=f=12000,afftdn=nf=-25,loudnorm=I=-16:TP=-1.5:LRA=11" \
  -ar 48000 -ac 1 "$OUT"

echo "تم — $OUT (مستوى -16 LUFS)"
