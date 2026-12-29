# Lesson video: Fuels (Chemistry 3/4, `c-fuels`)

Animated, narrated video, made with [HyperFrames](https://github.com/heygen-com/hyperframes) (video) and [Chatterbox](https://github.com/resemble-ai/chatterbox) (voice). The site does not use this folder.

1. `script.txt` is the narration. Edit it, then run `python voice.py voice-ref.wav [chapters]` (needs `pip install chatterbox-tts soundfile`). `voice-ref.wav` is a computer-generated clip that sets the accent. `EXPRESS` in `voice.py` sets how animated the voice is; exclamation marks in the script make it over-act, so there are none. `retakes.json` gives a line another take, as `{"start of the line": 21}`. It writes the audio, captions and `timings.json`.
2. `assets/stage.js` is the animation engine, `assets/art.js` holds shared artwork and `assets/scenes*.js` hold the scenes. `at("fuel", "3:oxygen")` is the moment the voice says "oxygen" in line 3 of that chapter (lines count from 0), and `say(...)` circles or underlines something at that moment, so changing the script retimes the pictures. Run `node check-cues.mjs` after editing the script: it lists cues whose words are gone.
3. `bash render.sh out.mp4` builds and renders (needs Node 22.19+, FFmpeg and `npm i hyperframes@0.10.81`).
