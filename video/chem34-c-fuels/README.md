# Lesson video: Fuels (Chemistry 3/4, `c-fuels`)

Narrated video (18 minutes), made with [HyperFrames](https://github.com/heygen-com/hyperframes) (video) and Kokoro (voice, `bf_emma`). The site does not use this folder.

1. `script.txt` is the narration. Edit it, then run `python voice.py kokoro-v1.0.onnx voices-v1.0.bin` (needs `pip install kokoro-onnx soundfile` and the two model files from the [kokoro-onnx releases](https://github.com/thewh1teagle/kokoro-onnx/releases/tag/model-files-v1.0)). It writes the audio, the captions and `timings.json`.
2. `film.tpl` holds the scenes. `data-in="3:carbon"` shows an element when the voice reaches "carbon" in line 3 of that scene (lines count from 0), so changing the script retimes the pictures.
3. `bash render.sh out.mp4` builds, checks and renders (needs Node 22.19+, FFmpeg and `npm i hyperframes@0.10.81`).
