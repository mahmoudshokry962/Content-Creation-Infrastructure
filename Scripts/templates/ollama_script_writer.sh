#!/usr/bin/env bash
# قالب جاهز: فكرة → سكريبت، بموديل محلي مجاني.
# الاستخدام: bash ollama_script_writer.sh "فكرة الفيديو" out.txt [model]
set -euo pipefail

IDEA="${1:?الاستخدام: ollama_script_writer.sh \"فكرة الفيديو\" out.txt [model]}"
OUT="${2:-script.txt}"
MODEL="${3:-qwen2.5:7b}"

command -v ollama >/dev/null || { echo "Ollama مش متثبت — شوف SETUP.md"; exit 1; }

{
  echo "اكتب سكريبت فيديو عربي عن: $IDEA"
  echo
  echo "الشروط: جمل قصيرة، عربي مبسط، خطاف في أول ٥ ثواني،"
  echo "٣ نقاط حل، وطلب واضح في الآخر. من غير مقدمات."
} | ollama run "$MODEL" | tee "$OUT"

echo
echo "تم — السكريبت في: $OUT"
