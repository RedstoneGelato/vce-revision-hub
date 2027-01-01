# Lesson videos

Animated, narrated videos, made with [HyperFrames](https://github.com/heygen-com/hyperframes) (video) and [Chatterbox](https://github.com/resemble-ai/chatterbox) (voice). The site does not use this folder. Each lesson has its own folder; `common/` holds what they share.

| Folder | Lesson |
| --- | --- |
| `chem34-c-fuels` | Chemistry 3/4: Fuels: fossil fuels and biofuels |
| `chem34-c-food-energy` | Chemistry 3/4: Photosynthesis, respiration and food as fuel |
| `chem34-c-enthalpy` | Chemistry 3/4: Exothermic and endothermic reactions, and ΔH |
| `chem34-c-combustion` | Chemistry 3/4: Combustion and thermochemical equations |
| `chem34-c-stoich-fuels` | Chemistry 3/4: Stoichiometry of fuels |
| `chem34-c-energy-calcs` | Chemistry 3/4: Energy calculations and efficiency |
| `chem34-c-calorimetry-fuel` | Chemistry 3/4: Measuring energy with water |
| `chem34-c-solution-calorimetry` | Chemistry 3/4: Solution calorimetry and calibration |
| `chem34-c-redox` | Chemistry 3/4: Redox reactions and oxidation numbers |
| `chem34-c-half-equations` | Chemistry 3/4: Writing half-equations |
| `chem34-c-galvanic` | Chemistry 3/4: Primary galvanic cells |
| `chem34-c-echem-series` | Chemistry 3/4: Using the electrochemical series |
| `chem34-c-fuel-cells` | Chemistry 3/4: Fuel cells |
| `chem34-c-faraday-cells` | Chemistry 3/4: Faraday's laws for galvanic and fuel cells |
| `chem34-c-rates` | Chemistry 3/4: Collision theory and the rate of reaction |
| `chem34-c-catalysts` | Chemistry 3/4: Catalysts |
| `chem34-c-equilibrium` | Chemistry 3/4: Reversible reactions and dynamic equilibrium |
| `chem34-c-kc` | Chemistry 3/4: The equilibrium constant Kc and the reaction quotient Q |
| `chem34-c-ice` | Chemistry 3/4: Equilibrium calculations (ICE tables) |
| `chem34-c-le-chatelier` | Chemistry 3/4: Le Chatelier's principle |
| `chem34-c-industrial` | Chemistry 3/4: Optimising rate and yield in industry |
| `chem34-c-electrolysis` | Chemistry 3/4: Electrolysis: predicting the products |
| `chem34-c-commercial-cells` | Chemistry 3/4: Commercial electrolytic cells and rechargeable cells |
| `chem34-c-green-hydrogen` | Chemistry 3/4: Producing green hydrogen |
| `chem34-c-faraday-electrolysis` | Chemistry 3/4: Faraday's laws in electrolysis |
| `chem34-c-carbon-formulas` | Chemistry 3/4: Carbon compounds: why so many, and how we draw them |
| `chem34-c-naming` | Chemistry 3/4: Naming organic compounds (IUPAC, up to C₈) |
| `chem34-c-properties` | Chemistry 3/4: Physical properties of organic compounds |
| `chem34-c-substitution-addition` | Chemistry 3/4: Substitution and addition reactions |
| `chem34-c-esters-pathways` | Chemistry 3/4: Oxidation, esters and reaction pathways |
| `chem34-c-biomolecule-reactions` | Chemistry 3/4: Condensation and hydrolysis of biomolecules; biodiesel |
| `chem34-c-yield-atom-economy` | Chemistry 3/4: Percentage yield, atom economy and green chemistry |
| `chem34-c-lab-tests` | Chemistry 3/4: Qualitative tests, melting points and distillation |
| `chem34-c-volumetric` | Chemistry 3/4: Degree of unsaturation and redox titrations |
| `chem34-c-mass-spec` | Chemistry 3/4: Mass spectrometry |
| `chem34-c-ir` | Chemistry 3/4: Infrared spectroscopy |
| `chem34-c-nmr-c13` | Chemistry 3/4: ¹³C NMR spectroscopy |
| `chem34-c-nmr-h1` | Chemistry 3/4: ¹H NMR spectroscopy |
| `chem34-c-structure` | Chemistry 3/4: Putting the spectra together |
| `chem34-c-hplc` | Chemistry 3/4: Chromatography and HPLC |
| `chem34-c-medicines` | Chemistry 3/4: Medicines from plants; structure and chirality |
| `chem34-c-enzymes` | Chemistry 3/4: Enzymes and enzyme inhibitors |
| `chem34-c-investigation` | Chemistry 3/4: The scientific investigation and poster |
| `chem34-c-exam-energy` | Chemistry 3/4: Exam practice: energy, fuels and cells (multi-part) |
| `chem34-c-exam-rate` | Chemistry 3/4: Exam practice: rate, equilibrium and electrolysis (multi-part) |
| `chem34-c-exam-organic` | Chemistry 3/4: Exam practice: synthesis and analysis (multi-part) |
| `chem34-overview` | Chemistry 3/4: The whole course, joined up (about 2½ hours, all of Units 3 and 4) |
| `eng34-units12` | English Language: Units 1 and 2 for Units 3 and 4 |

Run these inside a lesson folder:

1. `script.txt` is the narration; its first line is the title. Edit it, then run `python ../common/voice.py [chapters]` (needs `pip install chatterbox-tts soundfile`). `voice-ref.wav` is a computer-generated clip that sets the accent. `EXPRESS` in `voice.py` sets how animated the voice is; exclamation marks in the script make it over-act, so there are none. `retakes.json` gives a line another take, as `{"start of the line": 21}`. It writes the audio, captions and `timings.json`.
2. `common/assets/stage.js` is the animation engine, `common/assets/art.js` holds shared artwork and the lesson's `assets/scenes*.js` hold its scenes. `at("fuel", "3:oxygen")` is the moment the voice says "oxygen" in line 3 of that chapter (lines count from 0), and `say(...)` circles or underlines something at that moment, so changing the script retimes the pictures. Run `node ../common/check-cues.mjs` after editing the script: it lists cues whose words are gone.
3. `node ../common/check-frames.mjs` (after `python3 ../common/mk.py`) draws the whole film quickly and lists any moment where a scene fails; such a frame would be solid red in the video. Always run it before rendering.
4. `node ../common/render.mjs out.mp4` builds and renders about six times faster than `bash ../common/render.sh out.mp4`, which uses HyperFrames itself (Node 22.19+, FFmpeg; it fetches HyperFrames 0.10.81). Both draw the same page.

For the chemistry films: a scene file whose first line mentions `chem.js` also gets `common/assets/chem.js` (equations, energy profiles, working, quiz and exam scenes). `python ../common/estimate.py` makes estimated timings before the voice exists, and `node ../common/shots.mjs name chapter…` lays out a frame from the end of every sentence. `node ../common/overlaps.mjs` lists text that sits on other text or runs off the picture. `python common/speaker.py lesson…` (from `video/`) records several lessons' lines with four workers, and `hear.py` transcribes the result and lists lines whose words differ.
