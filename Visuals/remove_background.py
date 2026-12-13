#!/usr/bin/env python3
"""شيل خلفية كل الصور في مجلد — rembg (MIT).

الاستخدام:
    python remove_background.py images/ images_nobg/
"""
import sys
from pathlib import Path

def main() -> int:
    if len(sys.argv) < 3:
        print("الاستخدام: remove_background.py <مجلد_الدخل> <مجلد_الخرج>")
        return 1

    try:
        from rembg import remove
        from PIL import Image
    except ImportError:
        print("محتاج: pip install 'rembg[cpu]' pillow")
        return 1

    src, dst = Path(sys.argv[1]), Path(sys.argv[2])
    if not src.is_dir():
        print(f"مجلد مش موجود: {src}")
        return 1
    dst.mkdir(parents=True, exist_ok=True)

    exts = {".jpg", ".jpeg", ".png", ".webp"}
    files = [p for p in sorted(src.iterdir()) if p.suffix.lower() in exts]
    if not files:
        print("مفيش صور في المجلد.")
        return 1

    for p in files:
        out = dst / (p.stem + ".png")
        with Image.open(p) as im:
            result = remove(im.convert("RGBA"))
            result.save(out)
        print(f"✓ {p.name} → {out.name}")

    print(f"تم — {len(files)} صورة في {dst}")
    return 0

if __name__ == "__main__":
    raise SystemExit(main())
