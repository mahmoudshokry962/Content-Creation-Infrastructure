# التثبيت — خطوة بخطوة

محتاج تتثبت **مرة واحدة بس** على الجهاز. بعد كده كل حاجة جاهزة.

## ١. البرامج الأساسية

| البرنامج | ليه | منين |
|---|---|---|
| Python 3.10 أو أحدث | كل الأدوات بتشتغل بيه | python.org/downloads |
| FFmpeg | محرك الصوت والفيديو | ffmpeg.org/download.html |
| Git | نسخ الملفات ورفعها | git-scm.com |

**تأكد إنهم اتثبتوا:**

```bash
python --version
ffmpeg -version
git --version
```

## ٢. مكتبات بايثون

من جوه المستودع:

```bash
python -m pip install --upgrade pip
python -m pip install -r requirements.txt
```

## ٣. موديلات محلية (تتحمّل مرة واحدة، مش بتترفع على GitHub)

**الصوت (Piper):** نزّل ملف الصوت العربي (`ar_JO-kareem-medium.onnx` ومعه `.json`) من صفحة Piper releases، وحطهم في `models/piper/`.

**التفريغ (Whisper):** أول تشغيل بينزّل الموديل لوحده. لو عايز تختار الحجم:

```bash
whisper --model medium --help
```

**الصور (InvokeAI أو ComfyUI):** التثبيت بتاعهم لوحده — كل واحد فيه دليل على صفحته. الموديلات بتتحمّل من Hugging Face مجانًا.

## ٤. الموديل اللغوي للسكريبتات (Ollama)

```bash
# تثبيت Ollama من ollama.com وبعدها:
ollama pull qwen2.5:7b
```

كده بقى عندك موديل شغال على الجهاز، مجاني، بدون إنترنت وبدون مفتاح.

## ٥. اختبار سريع إن كل حاجة تمام

```bash
ffmpeg -version | head -1
python -c "import moviepy, PIL; print('python ok')"
```

## ملاحظات

- **مفيش أي مفتاح مطلوب.** لو أداة طلبت مفتاح API، يبقى مش بنستخدمها.
- **المساحة:** موديلات الصور بتاخد مساحة كبيرة (٥–٢٠ جيجا). ابدأ بالصوت والسكريبت لو المساحة ضيقة.
- **كرت الشاشة:** مفيش مشكلة لو مش موجود. Whisper وPiper شغالين على المعالج عادي. توليد الصور أبطأ بس شغال.
