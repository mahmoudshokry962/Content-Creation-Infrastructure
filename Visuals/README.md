# مجلد الصور — توليد، إزالة خلفية، تكبير

## الأدوات

| الأداة | الرخصة | الوظيفة |
|---|---|---|
| **InvokeAI** | Apache-2.0 | توليد صور على الجهاز |
| **ComfyUI** | GPL-3.0 | توليد بشكل خط إنتاج مرئي |
| **Stable Diffusion WebUI** | AGPL-3.0 | واجهة توليد مشهورة (رخصة أقوى) |
| **rembg** | MIT | شيل الخلفية أوتوماتيك |
| **Real-ESRGAN** | BSD-3-Clause | تكبير الصور |
| **Pillow** | MIT-CMU | قص، تحجيم، كتابة |
| **OpenCV** | Apache-2.0 | معالجة صور وفيديو |

## الملفات الجاهزة

| الملف | بيعمل إيه |
|---|---|
| `remove_background.py` | شيل خلفية كل صور مجلد |
| `batch_resize.sh` | توحيد مقاس الصور |
| `upscale.sh` | تكبير صورة ٤× |

## وصفات توليد جاهزة (InvokeAI / ComfyUI)

**خلفية مشهد:**
```
cinematic wide shot, soft morning light, shallow depth of field, no text, no people
```

**شخصية كرتونية:**
```
flat vector illustration, single character, plain white background, full body, friendly expression
```

**عنصر معزول (لإزالة الخلفية بعدها):**
```
single object centered, plain solid white background, studio light, high detail
```

**قواعد التوليد:**
- دايمًا اكتب `no text` — الموديلات بتكتب حروف مكسّرة.
- خلفية بيضاء أو سادة = إزالة خلفية أنضف.
- المقاس 1920×1080 للفيديو الأفقي، 1080×1920 للريلز.
