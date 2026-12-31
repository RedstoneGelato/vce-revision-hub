#!/bin/bash
# Run in a lesson folder, after voice.py: build the page, render, then set loudness to -16 LUFS and add captions as a subtitle track.
set -e
python3 "$(dirname "$0")/mk.py"
HYPERFRAMES_NO_TELEMETRY=1 npx -y hyperframes@0.10.81 render --output raw.mp4 --quiet
ffmpeg -v error -y -i raw.mp4 -i assets/captions.vtt -map 0:v -map 0:a -map 1 -c:v copy -af loudnorm=I=-16:TP=-1.5:LRA=9 -ar 48000 -c:a aac -b:a 160k -c:s mov_text -metadata:s:s:0 language=eng -movflags +faststart "${1:-out.mp4}"
