# مجلد السكريبتات — الأفكار والكتابة

## الأدوات

| الأداة | الرخصة | الوظيفة |
|---|---|---|
| **Ollama** | MIT | تشغيل موديل لغوي على الجهاز (مجاني، بدون مفتاح) |
| **llama.cpp** | MIT | بديل أخف على الأجهزة الضعيفة |
| **Argos Translate** | MIT | ترجمة بدون إنترنت |

## القوالب الجاهزة

| الملف | بيستخدم إمتى |
|---|---|
| `prompts/idea_generation.md` | عايز ١٠ أفكار لفيديو في موضوع معين |
| `prompts/script_writing.md` | عندك فكرة وعايز سكريبت كامل |
| `prompts/hooks_titles.md` | عايز أول ٥ ثواني وعناوين تجذب |
| `prompts/research_brief.md` | عايز تجميع معلومات قبل الكتابة |
| `templates/script_outline_template.md` | هيكل السكريبت الفاضي |
| `templates/ollama_script_writer.sh` | سكريبت تشغيل جاهز |

## طريقة الاستخدام

```bash
# الطريقة المباشرة
ollama run qwen2.5:7b < prompts/script_writing.md

# أو القالب الجاهز
bash templates/ollama_script_writer.sh "٣ أخطاء في التصوير بالموبايل" script.txt
```

## ليه موديل محلي؟

لأنه مجاني ١٠٠٪، مفيش مفتاح API، مفيش حد ليه حد على كلامك، وشغال بدون إنترنت بعد التحميل.
