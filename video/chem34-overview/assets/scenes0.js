// Parts shared by the chapters of the overview. Uses common/chem.js.
"use strict";
const ETH = { c: "CC", s: [[1, "OH"]] }, eth = (t, x, y, s, o = {}) => orgA(t, x, y, s, ETH, { style: "ball", ...o });
const ETHF = "C_2_H_5_OH", GLUC = "C_6_H_12_O_6_";
// the five big ideas: [name, colour]; idea(i, ...) draws the badge of one
const IDEA = [["energy", "#ffb050"], ["electrons", "#7cc8ff"], ["collisions", "#ff8f7a"], ["shape", "#d8a8ff"], ["counting", "#7cf0b0"]];
const idea = (i, x, y, s, t) => put({ x, y, s }, () => { const col = IDEA[i][1]; circ(0, 0, 108, col); circ(0, 0, 96, "#0e1820");
  if (i === 0) flame(0, 62, .62, t, { seed: 1 });
  if (i === 1) { const u = (t * .5) % 1; stroke([[-66, 26], [66, 26]], "rgba(255,255,255,.35)", 8); electron(-52 + 104 * u, 26 - Math.sin(Math.PI * u) * 62, 24); }
  if (i === 2) { const u = Math.abs(Math.sin(t * 2.2)), d = 22 + 30 * u; circ(-d, 0, 26, "#8fccff"); circ(d, 0, 26, "#ffb070"); if (u < .25) for (let k = 0; k < 6; k++) put({ r: k * TAU / 6 }, () => rect(-3, -64, 6, 22, "#ffe060", 3)); }
  if (i === 3) { const g = 12 * (1 + Math.sin(t * 1.8)); path("M-62 -6H-22L0 24L22 -6H62V58H-62Z", "#8a5ad0"); put({ y: -g }, () => poly([[-20, -22], [20, -22], [0, 10]], "#ffe060")); circ(0, -36 - g, 20, "#ffe060"); }
  if (i === 4) mid("n", 0, 34, 118, col); });
// the room with five doors. o: { from: [time of each door], inn, inT, out, outT (which door is used and when; lists are allowed), hub, hubT, lab: { 0: "text under a door" } }
const DOORS = [["mass", "m ÷ M", "#ffb070"], ["solution", "c × V", "#8fd0ff"], ["gas", "V ÷ 24.8", "#cfe0e6"], ["current", "It ÷ F", "#ffe060"], ["energy", "E ÷ ΔH", "#ff9f8a"]];
const room = (t, o = {}) => { const { from, inT = 1e9, outT = 1e9, hub = "moles", hubT = -9, lab = {} } = o, ins = [].concat(o.inn ?? []), outs = [].concat(o.out ?? []);
  pop(t, hubT, 0, 270, () => { glow(0, 0, 230, "rgba(255,194,26,.35)"); circ(0, 0, 112, GOLD); mid(hub, 0, 18, fitZ(hub, 60, 196), INK); });
  DOORS.forEach(([a, b, col], i) => { const x = -700 + i * 350, f = from ? from[i] : -9, a1 = ins.includes(i) ? seg(t, inT, .6) : 0, a2 = outs.includes(i) ? seg(t, outT, .6) : 0, k = Math.max(a1, a2), used = ins.includes(i) || outs.includes(i) || from;
    pop(t, f, x, -120, () => { c.globalAlpha *= used || k ? 1 : .45; if (k) glow(0, 0, 300, "rgba(255,230,150,.4)", k); rect(-124, -180, 248, 320, "#0b141b", 12); rect(-112, -168, 224, 308, k ? "#fff3c8" : "#16242e", 6); poly([[-112, -168], [-112 + 224 * (1 - .68 * k), -168 + 26 * k], [-112 + 224 * (1 - .68 * k), 140 - 26 * k], [-112, 140]], col); circ(-112 + 192 * (1 - .68 * k), -10, 11, "#3a2a10"); mid(a, 0, -206, 58, col); mid(lab[i] || b, 0, 198, fitZ(lab[i] || b, 54, 330), "#fff"); });
    const go = (T, d) => { const u = E.io(seg(t, T, .8)); if (u <= 0) return; const p = [x * .86, 108], q = [Math.sign(x) * 120 || 0, x ? 240 : 150], [A, B] = d ? [p, q] : [q, p], e = [lerp(A[0], B[0], u), lerp(A[1], B[1], u)], an = Math.atan2(B[1] - A[1], B[0] - A[0]); stroke([A, e], GOLD, 14); put({ x: e[0], y: e[1], r: an }, () => poly([[26, 0], [-14, -24], [-14, 24]], GOLD)); };
    if (ins.includes(i)) go(inT + .3, 1); if (outs.includes(i)) go(outT + .2, 0); }); };
// question pages: line k is the question, line k + 1 the answer. [question, answer, art?, options?]
const ask = (n0, L) => L.map(([q, a, art, o = {}], i) => { const k = n0 + 2 * i; return qPage(String(k), k, q, (t, D) => { if (art) art(t, D); else if (t < D(String(k + 1))) mid("?", 0, 130, 380 * (1 + .04 * Math.sin(t * 3)), "rgba(255,255,255,.16)"); }, String(k + 1), a, { y: art ? 320 : 60, z: art ? 96 : 120, ...o }); });
// quick fire: a sentence with its last piece missing, then the piece. Lines n0, n0 + 2, ...
const fire = (n0, L, col = GOLD) => L.map(([q, a, art], i) => { const k = n0 + 2 * i; return { at: String(k), wide: 1, wait: k, wx: 960, wy: 800, a: (t, D) => { for (let j = 0; j < L.length; j++) circ((j - (L.length - 1) / 2) * 62, -440, j === i ? 19 : 12, j < i ? GREEN : j === i ? col : "rgba(255,255,255,.25)"); if (art) art(t, D); mid(q, 0, art ? 60 : -60, fitZ(q, 104, 1700), "#fff", { t, from: D(String(k)) }); mid(a, 0, art ? 260 : 190, fitZ(a, 150, 1700), col, { t, from: D(String(k + 1)) - .1 }); } }; });
// a check list with ticks: [[text, cue], ...]
const ticks = (t, D, L, o = {}) => L.forEach(([s, q, col], i) => { const f = D(q), y = (o.y ?? -220) + i * (o.g ?? 120), x = o.x ?? -560, p = seg(t, f + .2, .35); if (t < f) return; rect(x, y - 52, 66, 66, "rgba(255,255,255,.14)", 14); if (p > 0) stroke([[x + 14, y - 20], [x + 28, y - 4], [x + 28 + 30 * p, y - 4 - 44 * p]], GREEN, 11); text(s, x + 100, y, { size: fitZ(s, o.s ?? 74, 790 - x), fill: col || "#fff", t, from: f }); });
// a bar that grows: value label on top
const barA = (t, x, y, w, h, col, lab, top, from) => { const u = E.out(seg(t, from, 1)); if (u <= 0) return; rect(x - w / 2, y - h * u, w, h * u, col, 14); mid(lab, x, y + 66, 58, "#fff"); mid(top, x, y - h * u - 24, 64, GOLD); };
const ring = (x, y, r, col, w = 12) => { c.beginPath(); c.arc(x, y, r, 0, TAU); c.lineWidth = w; c.strokeStyle = col; c.stroke(); };
// one arrow bent along part of a circle
const arcA = (x, y, r, a0, a1, col, w = 16, u = 1) => { const e = lerp(a0, a1, u), d = a1 > a0 ? 1 : -1; if (u <= 0) return; c.beginPath(); c.arc(x, y, r, a0, e, d < 0); c.lineWidth = w; c.lineCap = "round"; c.strokeStyle = col; c.stroke(); put({ x: x + Math.cos(e) * r, y: y + Math.sin(e) * r, r: e + d * Math.PI / 2 }, () => poly([[w * 2, 0], [-w * .6, -w * 1.5], [-w * .6, w * 1.5]], col)); };
const partCard = (n, name, L) => ({ at: "0", wide: 1, a: (t, D, f) => { pop(t, f + .1, 0, -230, () => { glow(0, 0, 420, "rgba(255,194,26,.25)"); mid("part " + n, 0, 0, 96, "#fff"); }); mid(name, 0, -40, 170, GOLD, { t, from: f + .5 }); L.forEach((i, k) => pop(t, f + 1 + k * .25, (k - (L.length - 1) / 2) * 260, 190, () => { idea(i, 0, 0, .85, t); mid(IDEA[i][0], 0, 158, 54, IDEA[i][1]); })); } });
