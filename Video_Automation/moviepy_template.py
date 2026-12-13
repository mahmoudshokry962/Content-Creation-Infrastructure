#!/usr/bin/env python3
"""بناء فيديو كامل بكود بايثون — MoviePy (MIT).

الاستخدام:
    python moviepy_template.py images/ voice.wav output.mp4 "عنوان الفيديو"

محتاج: pip install "moviepy<2"  (القالب ده بيستخدم واجهة MoviePy 1.x)
"""
import sys
from pathlib import Path

W, H, FPS = 1920, 1080, 30
PER_IMAGE = 5.0


def main() -> int:
    if len(sys.argv) < 4:
        print('الاستخدام: moviepy_template.py images/ voice.wav out.mp4 ["عنوان"]')
        return 1

    try:
        from moviepy.editor import (
            AudioFileClip, ColorClip, CompositeVideoClip, ImageClip, concatenate_videoclips,
        )
    except ImportError:
        print('محتاج: pip install "moviepy<2"')
        return 1

    src, audio_path, out = Path(sys.argv[1]), sys.argv[2], sys.argv[3]
    title = sys.argv[4] if len(sys.argv) > 4 else ""

    images = sorted(
        p for p in src.iterdir() if p.suffix.lower() in {".jpg", ".jpeg", ".png"}
    ) if src.is_dir() else []
    if not images:
        print(f"مفيش صور في {src}")
        return 1

    audio = AudioFileClip(audio_path) if Path(audio_path).exists() else None

    # كل صورة: تتظبط على المقاس وتقف PER_IMAGE ثانية
    clips = []
    for p in images:
        clips.append(
            ImageClip(str(p)).resize(height=H).on_color(
                size=(W, H), color=(0, 0, 0), pos="center"
            ).set_duration(PER_IMAGE).crossfadein(0.4)
        )
    video = concatenate_videoclips(clips, method="compose")

    # لو الصوت أطول، نمدد آخر صورة لحد ما يخلص
    if audio is not None and audio.duration > video.duration:
        extra = audio.duration - video.duration
        video = concatenate_videoclips([video, clips[-1].set_duration(extra)], method="compose")
        video = video.set_audio(audio)

    if title:
        try:
            from moviepy.editor import TextClip
            txt = (TextClip(title, fontsize=64, color="white", method="caption", size=(W - 200, None))
                   .set_position(("center", H - 200)).set_duration(video.duration).crossfadein(0.5))
            video = CompositeVideoClip([video, txt])
        except Exception as e:  # الخطوط مش دايماً متاحة
            print(f"تحذير: العنوان ماتكتبش ({e}) — الفيديو هيتعمل من غيره")

    Path(out).parent.mkdir(parents=True, exist_ok=True)
    video.write_videofile(out, fps=FPS, codec="libx264", audio_codec="aac", preset="medium", threads=4)
    print(f"تم — {out}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
