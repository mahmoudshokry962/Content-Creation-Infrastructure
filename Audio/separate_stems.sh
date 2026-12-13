#!/usr/bin/env bash
# فصل الصوت عن الموسيقى (Demucs).
# الاستخدام: bash separate_stems.sh mix.mp3
set -euo pipefail

IN="${1:?الاستخدام: separate_stems.sh mix.mp3}"

python -c "import demucs" 2>/dev/null || { echo "Demucs مش متثبت — pip install demucs"; exit 1; }

mkdir -p outputs/stems
python -m demucs --two-stems=vocals -o outputs/stems "$IN"

echo "تم — outputs/stems/ (vocals = الكلام، no_vocals = الموسيقى)"
