// Run in a lesson folder after mk.py: draws the film every 0.2 s in Chromium and lists the times at which a scene throws an error
// (those frames would be red in the video). node ../common/check-frames.mjs [step seconds] [start] [end]
import { createRequire } from "module"; import http from "http"; import fs from "fs"; import path from "path";
const { chromium } = createRequire(import.meta.url)("playwright"), [step = .2, from = 0, to = 1e9] = process.argv.slice(2).map(Number);
const type = { ".html": "text/html", ".js": "text/javascript", ".woff2": "font/woff2" };
const srv = http.createServer((q, r) => { const f = path.join(process.cwd(), decodeURI(q.url.split("?")[0])); fs.existsSync(f) ? (r.setHeader("Content-Type", type[path.extname(f)] || "application/octet-stream"), fs.createReadStream(f).pipe(r)) : (r.statusCode = 404, r.end()); }).listen(0);
const b = await chromium.launch(), p = await b.newPage({ viewport: { width: 1920, height: 1080 } }); p.on("pageerror", e => console.log("page error:", e.message));
await p.goto(`http://localhost:${srv.address().port}/index.html`); await p.evaluate(() => document.fonts.ready);
const end = Math.min(to, await p.evaluate(() => T.duration)); let bad = 0, last = "";
for (let a = from; a < end; a += 20) for (const [t, m] of await p.evaluate(([a, z, step]) => { const out = [], ce = console.error; let t; console.error = (_, e) => out.push([t, e?.message ?? String(e)]); for (t = a; t < z; t += step) frame(t); console.error = ce; return out; }, [a, Math.min(end, a + 20), step])) { bad++; if (m !== last) console.log(t.toFixed(1), m); last = m; }
console.log("bad frames", bad); await b.close(); srv.close(); process.exit(bad ? 1 : 0);
