#!/usr/bin/env bash
# صوت/فيديو → نص + ترجمة SRT.
# الاستخدام: bash transcribe_whisper.sh audio.wav [ar] [medium]
set -euo pipefail

IN="${1:?الاستخدام: transcribe_whisper.sh audio.wav [language] [model]}"
LANG_CODE="${2:-ar}"
MODEL="${3:-medium}"

command -v whisper >/dev/null || { echo "Whisper مش متثبت — pip install openai-whisper"; exit 1; }

mkdir -p outputs
whisper "$IN" --model "$MODEL" --language "$LANG_CODE" \
  --output_format srt --output_dir outputs --task transcribe

echo "تم — outputs/"
