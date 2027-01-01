// Canvas stage for lesson films. Every frame is a pure function of the film time t, so any frame can be rendered on its own.
// A shot is { from, to, draw(t) , via }. draw() names things with box()/text({name}); say() circles or underlines them when the voice gets there.
"use strict";
const W = 1920, H = 1080, TAU = Math.PI * 2;
const mk = () => Object.assign(document.createElement("canvas"), { width: W, height: H }).getContext("2d");
const main = document.getElementById("cv").getContext("2d"), bufA = mk(), bufB = mk();
let c = main;                      // the context every helper draws on
let boxes = {};                    // name -> screen rectangle, refilled every frame
const clamp = (x, a = 0, b = 1) => Math.min(b, Math.max(a, x)), lerp = (a, b, x) => a + (b - a) * x;
const E = { lin: x => x, io: x => x < .5 ? 4 * x ** 3 : 1 - (-2 * x + 2) ** 3 / 2, out: x => 1 - (1 - x) ** 4, in: x => x ** 3, sine: x => (1 - Math.cos(Math.PI * x)) / 2,
  back: x => x <= 0 ? 0 : 1 + 2.7 * (x - 1) ** 3 + 1.7 * (x - 1) ** 2, // exactly 0 at the start: rounding gives a tiny negative size, which the canvas rejects
  spring: x => x >= 1 ? 1 : 1 - Math.exp(-6.5 * x) * Math.cos(11 * x) };
const seg = (t, a, d, e = E.io) => e(clamp((t - a) / d));               // 0 -> 1 over [a, a + d]
const span = (t, a, b, f = .35) => clamp((t - a) / f) * clamp((b - t) / f); // on between a and b, with soft ends
const rnd = i => { const x = Math.sin(i * 127.1 + 311.7) * 43758.5453; return x - Math.floor(x); };
const wob = (t, i = 0, k = 1) => (Math.sin(t * k * 1.7 + i * 2.1) + Math.sin(t * k * 2.9 + i * 5.3) * .6) / 1.6;
const mix = (a, b, x) => { const p = h => [1, 3, 5].map(i => parseInt(h.slice(i, i + 2), 16)), A = p(a), B = p(b); return "#" + A.map((v, i) => Math.round(lerp(v, B[i], clamp(x))).toString(16).padStart(2, "0")).join(""); };

// ---- cues: at("fuel", "3:combustion") = when the voice reaches that word in line 3 of the scene ----
const lineOf = (id, n) => T.lines[T.scenes.find(s => s.id === id).line + n];
const at = (id, cue) => {
  const [n, word] = String(cue).split(":"), l = lineOf(id, +n), i = word ? l.text.indexOf(word) : 0;
  if (!l || i < 0) throw new Error(`cue ${id} ${cue}`);
  const s = l.sentences.findLast(s => s.at <= i);
  return Math.max(0, s.start + (s.end - s.start) * (i - s.at) / s.len - .12);
};
// ---- drawing helpers ----
const put = (o, f) => { c.save(); c.translate(o.x || 0, o.y || 0); if (o.r) c.rotate(o.r); if (o.s !== undefined || o.sx) c.scale(o.sx ?? o.s, o.sy ?? o.s ?? 1); if (o.a !== undefined) c.globalAlpha *= clamp(o.a); if (!(o.a <= 0)) f(); c.restore(); };
const lin = (x0, y0, x1, y1, ...st) => { const g = c.createLinearGradient(x0, y0, x1, y1); st.forEach((s, i) => g.addColorStop(Array.isArray(s) ? s[0] : i / (st.length - 1), Array.isArray(s) ? s[1] : s)); return g; };
const rad = (x, y, r, ...st) => { const g = c.createRadialGradient(x, y, 0, x, y, r); st.forEach((s, i) => g.addColorStop(Array.isArray(s) ? s[0] : i / (st.length - 1), Array.isArray(s) ? s[1] : s)); return g; };
const fillAll = f => { c.save(); c.setTransform(1, 0, 0, 1, 0, 0); c.fillStyle = f; c.fillRect(0, 0, W, H); c.restore(); };
const rect = (x, y, w, h, f, r = 0) => { c.fillStyle = f; c.beginPath(); c.roundRect(x, y, w, h, r); c.fill(); };
const circ = (x, y, r, f) => { c.fillStyle = f; c.beginPath(); c.arc(x, y, Math.max(0, r), 0, TAU); c.fill(); };
const oval = (x, y, rx, ry, f, a = 0) => { c.fillStyle = f; c.beginPath(); c.ellipse(x, y, rx, ry, a, 0, TAU); c.fill(); };
const poly = (p, f, close = true) => { c.beginPath(); p.forEach(([x, y], i) => i ? c.lineTo(x, y) : c.moveTo(x, y)); if (close) c.closePath(); if (f) { c.fillStyle = f; c.fill(); } };
const stroke = (p, col, w, dash, off = 0) => { c.save(); c.lineCap = c.lineJoin = "round"; c.strokeStyle = col; c.lineWidth = w; if (dash) { c.setLineDash(dash); c.lineDashOffset = off; } poly(p, null, false); c.stroke(); c.restore(); };
const path = (d, f, s, w = 6) => { const p = new Path2D(d); if (f) { c.fillStyle = f; c.fill(p); } if (s) { c.save(); c.strokeStyle = s; c.lineWidth = w; c.lineCap = c.lineJoin = "round"; c.stroke(p); c.restore(); } };
const glow = (x, y, r, col, a = 1) => { c.save(); c.globalCompositeOperation = "lighter"; c.globalAlpha *= a; circ(x, y, r, rad(x, y, r, col, "rgba(0,0,0,0)")); c.restore(); };
const box = (name, x, y, w, h) => { const m = c.getTransform(), P = [[x, y], [x + w, y], [x, y + h], [x + w, y + h]].map(([a, b]) => [m.a * a + m.c * b + m.e, m.b * a + m.d * b + m.f]), X = P.map(p => p[0]), Y = P.map(p => p[1]); boxes[name] = { x: Math.min(...X), y: Math.min(...Y), w: Math.max(...X) - Math.min(...X), h: Math.max(...Y) - Math.min(...Y) }; };
// text with _4_ subscripts and ^-1^ superscripts; pop: words arrive one by one from time `from`
const runs = s => s.split(/(_[^_]+_|\^[^^]+\^)/).filter(Boolean).map(p => /^_/.test(p) ? [p.slice(1, -1), .72, .2] : /^\^/.test(p) ? [p.slice(1, -1), .72, -.36] : [p, 1, 0]);
const font = (o, k = 1) => `${o.weight || 600} ${(o.size || 48) * k}px "${o.face || "Space Grotesk"}", "Space Grotesk", sans-serif`;
const measure = (s, o) => runs(s).reduce((w, [p, k]) => { c.font = font(o, k); return w + c.measureText(p).width; }, 0);
function text(s, x, y, o = {}) {
  const w = measure(s, o), size = o.size || 48; let X = x - (o.align === "mid" ? w / 2 : o.align === "end" ? w : 0);
  if (o.name) box(o.name, X, y - size * .74, w, size * .94);
  const words = o.from === undefined ? [s] : s.split(/(?<= )/); c.save(); c.lineJoin = "round";
  if (window.TX && (o.from === undefined || o.t > o.from + words.length * (o.gap ?? .09) + .5)) { const m = c.getTransform(), k = Math.hypot(m.a, m.b); TX.push({ s, x: m.a * X + m.c * y + m.e, y: m.b * X + m.d * y + m.f - size * k * .72, w: w * k, h: size * k * .9, a: c.globalAlpha, r: Math.abs(m.b) > .05 }); } // for common/overlaps.mjs
  words.forEach((wd, i) => { const p = o.from === undefined ? 1 : seg(o.t, o.from + i * (o.gap ?? .09), .42, E.out), ww = measure(wd, o);
    if (p > 0) put({ x: X, y: y + (1 - p) * size * .5, a: p }, () => { let q = 0; for (const [part, k, dy] of runs(wd)) { c.font = font(o, k); if (o.halo) { c.strokeStyle = o.halo; c.lineWidth = size * .2; c.strokeText(part, q, dy * size); } c.fillStyle = o.fill || "#fff"; c.fillText(part, q, dy * size); q += c.measureText(part).width; } });
    X += ww; });
  c.restore(); return w;
}
// ---- camera: keys [time, x, y, scale, seconds] ; the shot is drawn in world units ----
const camera = (t, keys, f) => { let [, x, y, s] = keys[0]; for (const [k, X, Y, S, d = 1.6] of keys.slice(1)) { const p = seg(t, k, d); x = lerp(x, X, p); y = lerp(y, Y, p); s = Math.exp(lerp(Math.log(s), Math.log(S), p)); } c.save(); c.translate(W / 2, H / 2); c.scale(s, s); c.translate(-x, -y); f({ x, y, s }); c.restore(); };
// ---- highlighter ----
const notes = [];
const say = (id, cue, name, o = {}) => { const from = at(id, cue) + (o.lag || 0); notes.push({ name, from, to: from + (o.hold || 2.4), ...o }); };
function drawNotes(t) {
  for (const n of notes) {
    if (t < n.from || t > n.to + .25 || !boxes[n.name]) continue;
    const b = boxes[n.name], p = seg(t, n.from, n.kind === "under" ? .4 : .55, E.io), a = clamp((n.to + .25 - t) / .25), boil = Math.floor(t * 6) % 3, col = n.col || "#ffc21a", P = [];
    if (n.kind === "under") { for (let i = 0; i <= 24 * p; i++) P.push([b.x - 8 + (b.w + 16) * i / 24, b.y + b.h + 12 + Math.sin(i * .55 + boil) * 3 - i * .2]); }
    else { const pad = n.pad ?? 26, rx = b.w / 2 * 1.12 + pad, ry = b.h / 2 * 1.12 + pad; for (let i = 0; i <= 80 * p; i++) { const k = i / 80, an = -2.3 + k * TAU * 1.13, j = 1 + .022 * Math.sin(an * 2 + boil * 1.3) + .05 * (k - .5); P.push([b.x + b.w / 2 + Math.cos(an) * rx * j, b.y + b.h / 2 + Math.sin(an) * ry * j]); } }
    if (n.spot) { c.save(); c.globalAlpha = .5 * p * a; c.fillStyle = "#06100e"; c.beginPath(); c.rect(0, 0, W, H); const pad = n.pad ?? 26; c.ellipse(b.x + b.w / 2, b.y + b.h / 2, b.w / 2 * 1.12 + pad, b.h / 2 * 1.12 + pad, 0, 0, TAU, true); c.fill(); c.restore(); }
    c.save(); c.globalAlpha = a; if (P.length > 1) { stroke(P, "rgba(20,14,0,.45)", 17); stroke(P, col, 10); } c.restore();
  }
}
// ---- shots and the ways between them ----
const shots = [];
const shot = (from, draw, via = { kind: "cut", d: 0 }) => { const i = shots.findLastIndex(s => s.from <= from); shots.splice(i + 1, 0, { from, draw, via }); };  // kept in order of time, so a later file can add chapters in the middle
const into = (g, s, t) => { const keep = c; c = g; c.reset(); try { s.draw(t); } catch (e) { c.reset(); c.fillStyle = "#c00"; c.fillRect(0, 0, W, H); c.fillStyle = "#fff"; c.font = "40px monospace"; c.fillText(`${t.toFixed(2)} ${e.message}`.slice(0, 80), 40, 500); console.error(t, e); } c = keep; };
const zoomed = (g, x, y, s, a, blur = 0) => { c.save(); c.globalAlpha = a; if (blur > .6) c.filter = `blur(${blur.toFixed(1)}px)`; c.translate(x, y); c.scale(s, s); c.translate(-x, -y); c.drawImage(g.canvas, 0, 0); c.restore(); };
function frame(t) {
  boxes = {}; c = main; c.setTransform(1, 0, 0, 1, 0, 0); c.globalAlpha = 1; c.filter = "none";
  let i = shots.findLastIndex(s => t >= s.from - (s.via.d || 0) / 2); if (i < 0) i = 0;
  const s = shots[i], v = s.via, p = v.d ? clamp((t - (s.from - v.d / 2)) / v.d) : 1;
  if (p >= 1 || !i) { into(bufA, s, t); c.drawImage(bufA.canvas, 0, 0); }
  else {
    into(bufA, shots[i - 1], t); const old = boxes; boxes = {}; into(bufB, s, t);
    let { x = W / 2, y = H / 2 } = v; if (v.on && old[v.on]) { const b = old[v.on]; x = b.x + b.w / 2; y = b.y + b.h / 2; }
    if (v.kind === "zoom") { // fly into the point (x, y); the next world opens out of it
      const e = E.in(p), k = E.out(clamp((p - .45) / .55)); c.fillStyle = v.fill || "#0b1513"; c.fillRect(0, 0, W, H); zoomed(bufA, x, y, 1 + e * 14, 1, e * 10);
      const R = Math.hypot(W, H) * E.io(clamp((p - .35) / .5)); if (R > 1) { c.save(); c.beginPath(); c.arc(lerp(x, W / 2, k), lerp(y, H / 2, k), R, 0, TAU); c.clip(); zoomed(bufB, W / 2, H / 2, lerp(1.6, 1, k), 1, (1 - k) * 8); c.restore(); }
    } else if (v.kind === "out") { // pull back: the old world shrinks into a point of the new one
      const e = E.io(p); zoomed(bufB, x, y, lerp(5, 1, E.out(p)), 1, (1 - p) * 9); c.save(); c.beginPath(); c.arc(x, y, lerp(1300, 0, e), 0, TAU); c.clip(); zoomed(bufA, x, y, lerp(1, .15, e), 1); c.restore();
    } else if (v.kind === "whip") { const e = E.io(p), dx = (v.dir || 1) * W, b = Math.sin(Math.PI * p) * 22; c.save(); c.filter = `blur(${b.toFixed(1)}px)`; c.drawImage(bufA.canvas, -dx * e, 0); c.drawImage(bufB.canvas, dx * (1 - e), 0); c.restore();
    } else if (v.kind === "drop") { const e = E.io(p), b = Math.sin(Math.PI * p) * 16; c.save(); c.filter = `blur(${b.toFixed(1)}px)`; c.drawImage(bufA.canvas, 0, -H * e); c.drawImage(bufB.canvas, 0, H * (1 - e)); c.restore();
    } else { // flood: a wave of colour sweeps over and drains into the next world
      const edge = q => { c.beginPath(); c.moveTo(-10, H + 10); for (let X = -10; X <= W + 40; X += 30) c.lineTo(X, H * (1.25 - 1.5 * q) + Math.sin(X * .006 + p * 9) * 55 + Math.sin(X * .013 - p * 7) * 25); c.lineTo(W + 10, H + 10); c.closePath(); };
      c.drawImage(bufA.canvas, 0, 0); edge(E.io(clamp(p / .72))); c.fillStyle = v.fill || "#0f7a6c"; c.fill(); c.save(); edge(E.io(clamp((p - .16) / .84))); c.clip(); c.drawImage(bufB.canvas, 0, 0); c.restore(); }
  }
  if (p >= .9) drawNotes(t);
  // thin chapter bar along the bottom
  T.scenes.forEach((q, k) => { const D = T.duration, x = 40 + (W - 80) * q.start / D, w = (W - 80) * (q.end - q.start) / D - 6; rect(x, H - 16, w, 6, "rgba(255,255,255,.28)", 3); if (t > q.start) rect(x, H - 16, w * clamp((t - q.start) / (q.end - q.start)), 6, "#ffc21a", 3); });
}

// ================= artwork =================
const cloud = (x, y, s, a = .9) => put({ x, y, s, a }, () => { c.beginPath(); [[0, 0, 46], [50, -22, 58], [112, -10, 50], [160, 6, 36], [70, 12, 50]].forEach(([X, Y, r]) => { c.moveTo(X + r, Y); c.arc(X, Y, r, 0, TAU); }); c.fillStyle = "#fff"; c.fill(); });
const sun = (x, y, r, t) => { glow(x, y, r * 4, "rgba(255,214,120,.55)"); for (let i = 0; i < 12; i++) put({ x, y, r: i * TAU / 12 + t * .12 }, () => rect(r * 1.28, -r * .06, r * (.3 + .1 * Math.sin(t * 2 + i)), r * .12, "#ffd76a", r * .06)); circ(x, y, r, rad(x - r * .3, y - r * .3, r * 1.4, "#fff3c0", "#ffc83d")); };
const flameShape = (h, w, t, seed) => { const L = [], R = [], n = 16; for (let i = 0; i <= n; i++) { const k = i / n, prof = Math.sin(Math.PI * Math.pow(k, .62)) * (1 - k * .55) * w, sway = wob(t * 2.4 - k * 3.2, seed, 1.6) * w * .55 * k * k + Math.sin(t * 9 - k * 7 + seed) * w * .08 * k; L.push([sway - prof * (1 + .1 * wob(t * 3 + k * 4, seed + 1)), -h * k]); R.push([sway + prof * (1 + .1 * wob(t * 3 + k * 4, seed + 7)), -h * k]); } return [...L, ...R.reverse()]; };
const blob = (p, f) => { c.beginPath(); p.forEach(([x, y], i) => { const [X, Y] = p[(i + 1) % p.length]; i ? c.quadraticCurveTo(x, y, (x + X) / 2, (y + Y) / 2) : c.moveTo((x + X) / 2, (y + Y) / 2); }); c.closePath(); c.fillStyle = f; c.fill(); };
const flame = (x, y, s, t, o = {}) => put({ x, y, s }, () => { const C = o.blue ? ["#1f5fd0", "#4d95ff", "#cfe6ff"] : ["#e2451a", "#ff9422", "#ffe27a"], S = o.seed || 0; glow(0, -90, 330, o.blue ? "rgba(70,140,255,.35)" : "rgba(255,140,40,.45)", .85 + .15 * wob(t, S, 5));
  blob(flameShape(235, 80, t, S), C[0]); if (!o.blue) { put({ x: -34, s: .62 }, () => blob(flameShape(230, 66, t + 3, S + 3), C[0])); put({ x: 38, s: .55 }, () => blob(flameShape(235, 66, t + 5, S + 5), C[0])); } blob(flameShape(172, 57, t + 1, S + 1), C[1]); blob(flameShape(108, 34, t + 2, S + 2), C[2]);
  if (o.sparks) for (let i = 0; i < 14; i++) { const k = (t * (.35 + rnd(i) * .3) + rnd(i + 40)) % 1; circ((rnd(i + 9) - .5) * 130 + wob(t, i) * 40 * k, -120 - k * 330, 4.5 * (1 - k), `rgba(255,${170 + 60 * rnd(i)},90,${1 - k})`); } });
const puffs = (x, y, t, o = {}) => { for (let i = 0; i < (o.n || 7); i++) { const k = (t * (o.v || .35) + i / (o.n || 7)) % 1; circ(x + (o.dx || 0) * k + wob(t, i) * 14, y + (o.dy ?? -200) * k, (o.r || 40) * (.35 + k), `rgba(${o.col || "230,234,235"},${(o.a || .5) * (1 - k) * Math.min(1, k * 6)})`); } };
const wave = (x, y, w, h, t, top, bot, o = {}) => { c.beginPath(); c.moveTo(x, y + h); for (let i = 0; i <= w; i += 16) c.lineTo(x + i, y + Math.sin(i * .022 + t * 2.4) * (o.amp ?? 7) + Math.sin(i * .009 - t * 1.6) * (o.amp ?? 7) * .8); c.lineTo(x + w, y + h); c.closePath(); c.fillStyle = lin(0, y, 0, y + h, top, bot); c.fill(); };
const ELEM = { C: ["#6d7b78", "#2b3533", "#111817", 46, "#fff"], H: ["#ffffff", "#e8eeec", "#a9b7b3", 33, "#22302d"], O: ["#ff9a83", "#d8402a", "#8a1d10", 43, "#fff"] };
const atom = (e, x, y, s = 1, name) => { const [hi, mid, lo, r, ink] = ELEM[e], R = r * s; circ(x + R * .1, y + R * .16, R * 1.02, "rgba(0,0,0,.25)"); circ(x, y, R, rad(x - R * .35, y - R * .4, R * 1.55, hi, [.45, mid], lo)); oval(x - R * .34, y - R * .46, R * .26, R * .16, "rgba(255,255,255,.55)", -.6); c.font = `600 ${R * .95}px "Space Grotesk"`; c.fillStyle = ink; c.textAlign = "center"; c.fillText(e, x, y + R * .34); c.textAlign = "left"; if (name) box(name, x - R, y - R, R * 2, R * 2); };
const bond = (x1, y1, x2, y2, n = 1, s = 1, a = 1) => { const L = Math.hypot(x2 - x1, y2 - y1) || 1, px = -(y2 - y1) / L, py = (x2 - x1) / L; c.save(); c.globalAlpha *= a; for (const k of n === 1 ? [0] : [-9 * s, 9 * s]) { stroke([[x1 + px * k, y1 + py * k], [x2 + px * k, y2 + py * k]], "#5d6b68", (n === 1 ? 17 : 11) * s); stroke([[x1 + px * k, y1 + py * k], [x2 + px * k, y2 + py * k]], "#c9d4d0", (n === 1 ? 9 : 5) * s); } c.restore(); };
const MOL = { ch4: [[["C", 0, 0], ["H", -86, 34], ["H", 86, 34], ["H", 0, -92], ["H", 10, 96]], [[0, 1], [0, 2], [0, 3], [0, 4]]], o2: [[["O", -46, 0], ["O", 46, 0]], [[0, 1, 2]]], co2: [[["C", 0, 0], ["O", -96, 0], ["O", 96, 0]], [[0, 1, 2], [0, 2, 2]]], h2o: [[["O", 0, 0], ["H", -62, 44], ["H", 62, 44]], [[0, 1], [0, 2]]],
  octane: [[...Array(8)].flatMap((_, i) => [["C", i * 78 - 273, i % 2 ? 22 : -22]]).concat([...Array(8)].flatMap((_, i) => [["H", i * 78 - 273 - 16, i % 2 ? 96 : -96], ["H", i * 78 - 273 + 34, i % 2 ? 84 : -84]]), [["H", -344, 8], ["H", 344, -8]]), [...[...Array(7)].map((_, i) => [i, i + 1]), ...[...Array(8)].flatMap((_, i) => [[i, 8 + 2 * i], [i, 9 + 2 * i]]), [0, 24], [7, 25]]] };
const molecule = (kind, x, y, s, r = 0, t = 0, name) => { const [A, B] = MOL[kind], co = Math.cos(r), si = Math.sin(r), P = A.map(([e, X, Y], i) => { const jx = X + wob(t, i, 3) * 3, jy = Y + wob(t, i + 9, 3) * 3; return [e, x + (jx * co - jy * si) * s, y + (jx * si + jy * co) * s]; }); B.forEach(([i, j, n]) => bond(P[i][1], P[i][2], P[j][1], P[j][2], n || 1, s)); P.forEach(([e, X, Y]) => atom(e, X, Y, s)); if (name) { const X = P.map(p => p[1]), Y = P.map(p => p[2]), m = 40 * s; box(name, Math.min(...X) - m, Math.min(...Y) - m, Math.max(...X) - Math.min(...X) + 2 * m, Math.max(...Y) - Math.min(...Y) + 2 * m); } };
const along = (p, k) => { const L = p.slice(1).map((q, i) => Math.hypot(q[0] - p[i][0], q[1] - p[i][1])), S = L.reduce((a, b) => a + b, 0); let d = clamp(k) * S, i = 0; while (i < L.length - 1 && d > L[i]) d -= L[i++]; const f = d / (L[i] || 1); return [lerp(p[i][0], p[i + 1][0], f), lerp(p[i][1], p[i + 1][1], f), i, S]; };
const pipe = (p, k, col, w, t, flow) => { if (k <= 0) return; const e = along(p, k), q = [...p.slice(0, e[2] + 1), [e[0], e[1]]]; stroke(q, "rgba(0,0,0,.35)", w + 12); stroke(q, col, w); stroke(q.map(([x, y]) => [x - w * .16, y - w * .16]), "rgba(255,255,255,.22)", w * .22); if (flow && k >= 1) for (let i = 0; i < flow; i++) { const [x, y] = along(p, (t * 90 / e[3] + i / flow) % 1); circ(x, y, w * .27, "#ffe9a8"); } };
const wheel = (x, y, r, a) => { circ(x, y, r, "#1d2523"); circ(x, y, r * .55, "#c9d2cf"); for (let i = 0; i < 5; i++) put({ x, y, r: a + i * TAU / 5 }, () => rect(0, -r * .06, r * .5, r * .12, "#5b6865")); circ(x, y, r * .15, "#1d2523"); };
const car = (x, y, s, t, col = "#e0563b") => put({ x, y: y + Math.sin(t * 17) * 2, s }, () => { oval(0, 34, 210, 16, "rgba(0,0,0,.28)"); path("M-190 10V-44Q-190 -66 -160 -70L-112 -128Q-102 -142 -84 -142H52Q72 -142 84 -128L130 -72L172 -62Q194 -56 194 -34V10Z", lin(0, -142, 0, 10, col, mix(col, "#200804", .45))); path("M-92 -76L-62 -120H-10V-76ZM12 -76V-120H48Q58 -120 64 -112L92 -76Z", lin(0, -120, 0, -76, "#e8f6fb", "#93bccb")); rect(176, -44, 16, 16, "#ffe9a0", 5); rect(-192, -44, 12, 16, "#8d1c12", 4); glow(230, -36, 90, "rgba(255,230,150,.35)"); [-108, 108].forEach(X => wheel(X, 8, 38, t * 14)); });
const gull = (x, y, s, t, i) => put({ x, y, s }, () => { const f = Math.sin(t * 7 + i) * 16; path(`M-34 ${-f}Q-16 -16 0 0Q16 -16 34 ${-f}`, null, "#48545a", 6); });
const tree = (x, y, s, t, i, col) => put({ x, y, s, r: Math.sin(t * .9 + i) * .012 }, () => { rect(-9, -60, 18, 62, "#5b3d25"); [[0, -205, 74], [0, -150, 92], [0, -92, 108]].forEach(([X, Y, w], k) => poly([[X, Y - 70], [X - w / 1.5, Y + 40], [X + w / 1.5, Y + 40]], mix(col, "#0b1f17", k * .16))); });
