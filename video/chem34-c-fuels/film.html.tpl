<!doctype html>
<html lang="en-AU"><head><meta charset="utf-8"><title>Fuels: fossil fuels and biofuels</title>
<script src="assets/gsap.min.js"></script>
<style>
@font-face { font-family: "Space Grotesk"; src: url("assets/fonts/space-grotesk-latin-wght-normal.woff2") format("woff2"); font-weight: 300 700; }
@font-face { font-family: "Inter"; src: url("assets/fonts/inter-latin-wght-normal.woff2") format("woff2"); font-weight: 100 900; }
html, body { margin: 0; width: 1920px; height: 1080px; overflow: hidden; background: #0b1513; }
#root, #cv { position: absolute; inset: 0; width: 1920px; height: 1080px; }
.fonts { position: absolute; left: 0; top: 0; color: #0b1513; font-size: 30px; }
</style></head><body>
<div id="root" data-composition-id="main" data-start="0" data-duration="{{DURATION}}" data-width="1920" data-height="1080">
<audio id="voice" src="assets/voice.wav" data-start="0" data-duration="{{DURATION}}" data-track-index="1" data-volume="1"></audio>
<!-- loads the two fonts before the canvas draws with them -->
<p class="fonts" aria-hidden="true" data-layout-ignore><span style="font:600 30px 'Space Grotesk'">a</span><span style="font:600 30px Inter">a</span></p>
<canvas id="cv" width="1920" height="1080" role="img" aria-label="Animated lesson; the narration and captions carry the content"></canvas>
</div>
<script>const T = {{TIMINGS}};</script>
<script src="assets/stage.js"></script>
{{SCENES}}
<script>
const clock = { v: 0, get t() { return this.v; }, set t(x) { this.v = x; frame(x); } };
const tl = gsap.timeline({ paused: true });
tl.fromTo(clock, { t: 0 }, { t: {{DURATION}}, duration: {{DURATION}}, ease: "none" }, 0);
window.__timelines = window.__timelines || {}; window.__timelines["main"] = tl;
document.fonts.ready.then(() => frame(clock.v));
</script>
</body></html>
