# Lesson video: Fuels (Chemistry 3/4, `c-fuels`)

Animated, narrated video, made with [HyperFrames](https://github.com/heygen-com/hyperframes) (video) and [Chatterbox](https://github.com/resemble-ai/chatterbox) (voice). The site does not use this folder.

Chapters 1 to 3 have the animated style; chapters 4 to 13 exist only as narration and as flat scenes in `film.tpl` and `build.py`, to be redrawn.

1. `script.txt` is the narration. Edit it, then run `python voice.py voice-ref.wav [chapters]` (needs `pip install chatterbox-tts soundfile`). `voice-ref.wav` is a computer-generated clip that sets the accent. Lines with an exclamation mark are read with more energy; `retakes.json` gives a line another take. It writes the audio, captions and `timings.json`.
2. `assets/stage.js` is the animation engine and `assets/scenes*.js` hold the scenes. `at("fuel", "3:oxygen")` is the moment the voice says "oxygen" in line 3 of that chapter (lines count from 0), and `say(...)` circles or underlines something at that moment, so changing the script retimes the pictures.
3. `bash render.sh out.mp4` builds and renders (needs Node 22.19+, FFmpeg and `npm i hyperframes@0.10.81`).
