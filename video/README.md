# Lesson videos

Animated, narrated videos, made with [HyperFrames](https://github.com/heygen-com/hyperframes) (video) and [Chatterbox](https://github.com/resemble-ai/chatterbox) (voice). The site does not use this folder. Each lesson has its own folder; `common/` holds what they share.

| Folder | Lesson |
| --- | --- |
| `chem34-c-fuels` | Chemistry 3/4: Fuels: fossil fuels and biofuels |
| `chem34-c-food-energy` | Chemistry 3/4: Photosynthesis, respiration and food as fuel |
| `eng34-units12` | English Language: Units 1 and 2 for Units 3 and 4 |

Run these inside a lesson folder:

1. `script.txt` is the narration; its first line is the title. Edit it, then run `python ../common/voice.py [chapters]` (needs `pip install chatterbox-tts soundfile`). `voice-ref.wav` is a computer-generated clip that sets the accent. `EXPRESS` in `voice.py` sets how animated the voice is; exclamation marks in the script make it over-act, so there are none. `retakes.json` gives a line another take, as `{"start of the line": 21}`. It writes the audio, captions and `timings.json`.
2. `common/assets/stage.js` is the animation engine, `common/assets/art.js` holds shared artwork and the lesson's `assets/scenes*.js` hold its scenes. `at("fuel", "3:oxygen")` is the moment the voice says "oxygen" in line 3 of that chapter (lines count from 0), and `say(...)` circles or underlines something at that moment, so changing the script retimes the pictures. Run `node ../common/check-cues.mjs` after editing the script: it lists cues whose words are gone.
3. `node ../common/check-frames.mjs` (after `python3 ../common/mk.py`) draws the whole film quickly and lists any moment where a scene fails; such a frame would be solid red in the video. Always run it before rendering.
4. `bash ../common/render.sh out.mp4` builds and renders (needs Node 22.19+ and FFmpeg; it fetches HyperFrames 0.10.81).
