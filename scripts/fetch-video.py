#!/usr/bin/env python3
"""YouTube 영상 1편의 영어 자막을 raw/videos/에 새 파일로 저장한다.

사용: scripts/fetch-video.py <youtube-url> <channel-slug> <title-slug>
결과: raw/videos/YYYY-MM-DD-<channel-slug>-<title-slug>.md

- 새 파일만 만든다. 같은 이름이나 같은 video_id가 이미 있으면 거부한다 (raw/는 immutable).
- 게시자가 올린 영어 자막을 우선하고, 없으면 원어 자동 자막(en-orig)을 쓴다.
- raw/videos/는 저작권 때문에 git에 올리지 않는다 (.gitignore).
"""
import datetime
import glob
import json
import os
import re
import subprocess
import sys
import tempfile

ROOT = os.path.dirname(os.path.dirname(os.path.realpath(__file__)))
OUT = os.path.join(ROOT, "raw", "videos")
PARAGRAPH_SECONDS = 30


def die(msg):
    sys.exit(f"⛔ {msg}")


def stamp(sec):
    h, rest = divmod(int(sec), 3600)
    m, s = divmod(rest, 60)
    return f"{h}:{m:02d}:{s:02d}" if h else f"{m}:{s:02d}"


def ytdlp(*args):
    try:
        r = subprocess.run(["yt-dlp", "--ignore-config", "--no-playlist", "-q", "--no-warnings", *args],
                           capture_output=True, text=True, timeout=300)
    except FileNotFoundError:
        die("yt-dlp가 없습니다.")
    except subprocess.TimeoutExpired:
        die("yt-dlp가 5분 안에 끝나지 않았습니다.")
    if r.returncode:
        die(f"yt-dlp 실패: {r.stderr.strip()[-500:]}")
    return r.stdout


def pick_track(info):
    manual = info.get("subtitles") or {}
    keys = sorted(k for k in manual if k == "en" or k.startswith("en-"))
    for k in ["en", "en-US", "en-GB", *keys]:
        if k in manual:
            return k, "manual"
    auto = info.get("automatic_captions") or {}
    # en-orig가 원어 인식 결과다. 'en'만 있으면 다른 언어에서 번역된 것일 수 있어 원어가 영어일 때만 쓴다.
    if "en-orig" in auto:
        return "en-orig", "auto"
    if "en" in auto and (info.get("language") or "").startswith("en"):
        return "en", "auto"
    die("영어 자막이 없습니다. 저장하지 않았습니다.")


def read_cues(path):
    with open(path, encoding="utf-8") as f:
        events = json.load(f).get("events", [])
    cues = []
    for e in events:
        if e.get("aAppend"):
            continue
        text = " ".join("".join(s.get("utf8", "") for s in e.get("segs", [])).split())
        if text:
            cues.append((e.get("tStartMs", 0) / 1000, text))
    return cues


def render(cues, chapters):
    """챕터를 제목으로, 자막을 약 30초 단위 문단으로 묶는다. 문구는 바꾸지 않는다."""
    out, para, start = [], [], None
    pending = sorted(chapters, key=lambda c: c["start_time"])

    def flush():
        nonlocal para, start
        if para:
            out.append(f"[{stamp(start)}] {' '.join(para)}\n")
        para, start = [], None

    for t, text in cues:
        while pending and t >= pending[0]["start_time"]:
            flush()
            c = pending.pop(0)
            out.append(f"### {stamp(c['start_time'])} {c['title']}\n")
        if start is not None and t - start >= PARAGRAPH_SECONDS:
            flush()
        if start is None:
            start = t
        para.append(text)
    flush()
    return "\n".join(out)


def main():
    if len(sys.argv) != 4:
        die(__doc__)
    url, channel, slug = sys.argv[1:]
    m = re.fullmatch(r"https://(?:www\.youtube\.com/watch\?v=|youtu\.be/)([\w-]{11})", url, re.A)
    if not m:
        die("https://www.youtube.com/watch?v=<id> 형식의 URL만 받습니다.")
    vid = m[1]
    for s in (channel, slug):
        if not re.fullmatch(r"[a-z0-9]+(?:-[a-z0-9]+)*", s):
            die(f"slug는 소문자 kebab-case여야 합니다: {s}")

    if os.path.realpath(OUT) != OUT:
        die("raw/videos가 symlink입니다.")
    for f in glob.glob(os.path.join(OUT, "*.md")):
        with open(f, encoding="utf-8") as fh:
            if f'video_id: "{vid}"' in fh.read(4000):
                die(f"이미 저장된 영상입니다: {os.path.relpath(f, ROOT)}")

    url = f"https://www.youtube.com/watch?v={vid}"
    info = json.loads(ytdlp("-J", "--skip-download", url))
    if info.get("live_status") in ("is_live", "is_upcoming"):
        die("아직 끝나지 않은 라이브스트림입니다.")
    lang, kind = pick_track(info)
    with tempfile.TemporaryDirectory() as tmp:
        ytdlp("--skip-download", "--write-subs" if kind == "manual" else "--write-auto-subs",
              "--sub-langs", lang, "--sub-format", "json3", "-o", os.path.join(tmp, "cap"), url)
        files = glob.glob(os.path.join(tmp, "*.json3"))
        if len(files) != 1:
            die(f"자막 파일을 받지 못했습니다 ({lang}).")
        cues = read_cues(files[0])
    if not cues:
        die("자막이 비어 있습니다.")

    d = datetime.datetime.strptime(info["upload_date"], "%Y%m%d").date().isoformat()
    duration = info.get("duration") or 0
    q = lambda s: json.dumps(s, ensure_ascii=False)
    desc = "\n".join("> " + line for line in (info.get("description") or "").splitlines())
    body = f"""---
title: {q(info['title'])}
source_url: {q(url)}
video_id: "{vid}"
author: {q(info.get('channel') or '')}
date: {d}
duration: "{stamp(duration)}"
caption_track: {q(lang)}
caption_kind: {kind}
fetched: {datetime.date.today().isoformat()}
tags: [video, transcript]
---

# {info['title']}

## Description

{desc}

## Transcript

{render(cues, info.get('chapters') or [])}"""

    os.makedirs(OUT, exist_ok=True)
    path = os.path.join(OUT, f"{d}-{channel}-{slug}.md")
    try:
        with open(path, "x", encoding="utf-8") as f:  # 'x': 있으면 실패 (덮어쓰지 않음)
            f.write(body)
    except FileExistsError:
        die(f"같은 이름의 파일이 있습니다: {os.path.relpath(path, ROOT)}")
    os.chmod(path, 0o444)
    words = sum(len(t.split()) for _, t in cues)
    print(f"✓ {os.path.relpath(path, ROOT)}")
    print(f"  {kind}/{lang} · {stamp(duration)} · {words} words · 마지막 자막 {stamp(cues[-1][0])}")


if __name__ == "__main__":
    main()
