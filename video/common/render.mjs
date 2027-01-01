// Run in a lesson folder after voice.py: node ../common/render.mjs out.mp4 [workers] [start] [end]
// Same page and same frames as `hyperframes render`, but the canvas is read directly instead of by screenshot, which is several times faster.
// Each worker draws one stretch of the film; the stretches are joined, then the voice (-16 LUFS) and captions are added. Stops if any scene throws.
import { createRequire } from "module"; import { spawn, execFileSync } from "child_process"; import http from "http"; import fs from "fs"; import path from "path"; import { fileURLToPath } from "url";
const { chromium } = createRequire(import.meta.url)("playwright"), FPS = 30;
const [out = "out.mp4", n = 4, from = 0, to] = process.argv.slice(2).map((v, i) => i ? +v : v);
execFileSync("python3", [path.join(path.dirname(fileURLToPath(import.meta.url)), "mk.py")]);
const D = JSON.parse(fs.readFileSync("timings.json")).duration, a0 = Math.round(from * FPS), a1 = Math.round((to ?? D) * FPS), total = a1 - a0, enc = [], bad = [];
const ff = args => execFileSync("ffmpeg", ["-v", "error", "-y", ...args], { stdio: "inherit" });
const srv = http.createServer((q, r) => {
  if (q.method === "POST") { const e = enc[+q.url.slice(2)]; q.pipe(e.stdin, { end: false }); q.on("end", () => r.end()); return; }
  const f = path.join(process.cwd(), decodeURI(q.url.split("?")[0])); fs.existsSync(f) ? r.end(fs.readFileSync(f)) : (r.statusCode = 404, r.end());
}).listen(0);
const url = `http://localhost:${srv.address().port}`, t0 = Date.now(), b = await chromium.launch();
await Promise.all([...Array(n)].map(async (_, w) => {
  const x = a0 + Math.floor(total * w / n), y = a0 + Math.floor(total * (w + 1) / n), e = enc[w] = spawn("ffmpeg", ["-v", "error", "-y", "-f", "image2pipe", "-c:v", "mjpeg", "-framerate", FPS, "-i", "-", "-c:v", "libx264", "-preset", "veryfast", "-crf", "23", "-pix_fmt", "yuv420p", "-threads", "2", `.seg${w}.mp4`], { stdio: ["pipe", "inherit", "inherit"] });
  const p = await b.newPage(); p.on("console", m => m.type() === "error" && !m.text().includes("404") && bad.push(m.text())); p.on("pageerror", m => bad.push(m.message));
  await p.goto(url + "/index.html"); await p.evaluate(() => Promise.all(['600 30px "Space Grotesk"', '600 30px Inter', '500 30px Inter'].map(f => document.fonts.load(f))));
  for (let i = x; i < y && !bad.length; i += 150) await p.evaluate(async ([i, j, w, F]) => { const cv = document.getElementById("cv"); let sent = 0; for (; i < j; i++) { frame(i / F); const g = await new Promise(r => cv.toBlob(r, "image/jpeg", .95)); await sent; sent = fetch("/?" + w, { method: "POST", body: g }); } await sent; }, [i, Math.min(y, i + 150), w, FPS]);
  e.stdin.end(); await new Promise(r => e.on("close", r)); await p.close();
}));
await b.close(); srv.close();
if (bad.length) { console.log("a scene failed:", bad[0]); process.exit(1); }
fs.writeFileSync(".segs.txt", enc.map((_, w) => `file .seg${w}.mp4`).join("\n"));
const part = total !== Math.round(D * FPS);
ff(["-f", "concat", "-safe", "0", "-i", ".segs.txt", ...(part ? ["-c", "copy"] : ["-i", "assets/voice.wav", "-i", "assets/captions.vtt", "-map", "0:v", "-map", "1:a", "-map", "2", "-c:v", "copy", "-af", "loudnorm=I=-16:TP=-1.5:LRA=9", "-ar", "48000", "-c:a", "aac", "-b:a", "160k", "-c:s", "mov_text", "-metadata:s:s:0", "language=eng", "-movflags", "+faststart"]), out]);
enc.forEach((_, w) => fs.unlinkSync(`.seg${w}.mp4`)); fs.unlinkSync(".segs.txt");
console.log(`${out}: ${total} frames in ${((Date.now() - t0) / 1000).toFixed(0)} s (${(total / (Date.now() - t0) * 1000).toFixed(1)} a second)`);
