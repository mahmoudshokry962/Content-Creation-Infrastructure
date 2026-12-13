# وصفات تشغيل جاهزة

كل وصفة من الأول للآخر. الأوامر تتشغّل من جوه مجلد المستودع.

---

## الوصفة ١: فيديو كامل من سكريبت

**اللي محتاجه:** ملف نص فيه السكريبت.

```bash
# ١) النص → صوت
bash Audio/tts_piper.sh script.txt voice_raw.wav

# ٢) تحسين الصوت
bash Audio/clean_voice.sh voice_raw.wav voice.wav

# ٣) الصوت → ترجمة (وقت كل كلمة)
whisper voice.wav --model medium --language ar --output_format srt --output_dir .

# ٤) الصور → فيديو مع الصوت
bash Video_Automation/images_to_video.sh images/ voice.wav video_raw.mp4

# ٥) حرق الترجمة على الفيديو
bash Video_Automation/subtitles_burn.sh video_raw.mp4 voice.srt final.mp4
```

**النتيجة:** `final.mp4` فيه صورة وصوت وترجمة.

---

## الوصفة ٢: تعليق صوتي نضيف بس

```bash
bash Audio/tts_piper.sh script.txt raw.wav models/piper/ar_JO-kareem-medium.onnx
bash Audio/clean_voice.sh raw.wav clean.wav
ffmpeg -y -i clean.wav -af "loudnorm=I=-16:TP=-1.5" -ar 48000 final_voice.wav
```

**المعيار:** صوت مستوى `-16 LUFS` — نفس مستوى يوتيوب، مش عالي ولا واطي.

---

## الوصفة ٣: صور من وصف

```bash
# توليد عبر InvokeAI أو ComfyUI (شغّلهم الأول من عندهم)
# بعدها: شيل الخلفية من الصور اللي محتاجة
python Visuals/remove_background.py images/ images_nobg/

# جهّزهم للفيديو بمقاس واحد
bash Visuals/batch_resize.sh images_nobg/ 1920x1080
```

**القالب الجاهز للتوليد:** `Visuals/README.md` فيه الوصفات الجاهزة.

---

## الوصفة ٤: تسريع فيديو طويل (قص السكوت)

```bash
auto-editor input.mp4 --output fast.mp4 --edit audio:threshold=-30dB
```

بيشيل الأجزاء اللي فيها سكوت بس، ويسيب الكلام. بيوفر نص المدة تقريبًا.

---

## الوصفة ٥: سكريبت من فكرة

```bash
ollama run qwen2.5:7b < Scripts/prompts/script_writing.md
```

أو استخدم القالب الجاهز:

```bash
bash Scripts/templates/ollama_script_writer.sh "فكرة الفيديو" script.txt
```

---

## قاعدة كل وصفة

- المخرجات بتروح في `outputs/` (مستثنى من الرفع).
- مفيش أي خطوة بتطلب مفتاح أو إنترنت مدفوع.
- لو خطوة فشلت، شوف رسالة الخطأ — كل الأدوات بتقول السبب بالواضح.
