#!/bin/bash
# After voice.py: build, check, render, then set loudness to -16 LUFS and add captions as a subtitle track.
set -e
python3 build.py
npx hyperframes check > check.log
npx hyperframes render --output raw.mp4 --quiet
ffmpeg -v error -y -i raw.mp4 -i assets/captions.vtt -map 0:v -map 0:a -map 1 -c:v copy -af loudnorm=I=-16:TP=-1.5:LRA=7 -ar 48000 -c:a aac -b:a 160k -c:s mov_text -metadata:s:s:0 language=eng -movflags +faststart "${1:-out.mp4}"
