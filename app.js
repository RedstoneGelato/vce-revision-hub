import { firebaseConfig, tutorUids, reportUrl } from "./config.js";
import { figure, mindmap } from "./figs.js";
import { variant, parse, check } from "./numeric.js";

/* ---------- subjects ---------- */
const SUBJECTS = [
  { key: "chem", name: "Chemistry", cls: "c-chem" },
  { key: "eng", name: "English Language", cls: "c-eng" },
  { key: "acc", name: "Accounting", cls: "c-acc" },
  { key: "meth", name: "Mathematical Methods", cls: "c-meth" },
  { key: "gen", name: "General Mathematics", cls: "c-gen" },
];
const UNITS = [{ key: "12", name: "Units 1 & 2" }, { key: "34", name: "Units 3 & 4" }];
const UNIT_KEYS = SUBJECTS.flatMap((s) => UNITS.map((u) => s.key + u.key));
const content = {}; // uk -> parsed content file
const QS = {};      // qid -> {uk, topic, q}
let vcaa = null;     // content/vcaa.json: official study design dot points and exam links (built by tools/vcaa.py)
let glossary = [];  // [{t: term, d: definition, s: subject key, src?: VCAA document the wording is quoted from}]

/* ---------- small helpers ---------- */
const app = document.getElementById("app");
const show = (...nodes) => app.replaceChildren(...nodes.flat().filter(Boolean));

/* ---------- maths: render \( inline \) and \[ display \] LaTeX with KaTeX whenever the page changes ---------- */
// $ is not a delimiter, so dollar amounts in Accounting stay plain text.
const MATH_OPTS = { delimiters: [{ left: "\\[", right: "\\]", display: true }, { left: "\\(", right: "\\)", display: false }], throwOnError: false };
let mathFrame = 0;
const mathObserver = new MutationObserver(() => { if (!mathFrame) mathFrame = requestAnimationFrame(typeset); });
function typeset() {
  mathFrame = 0;
  mathObserver.disconnect();
  glossify(); // before typesetting, so maths inside definitions is rendered too
  if (window.renderMathInElement) window.renderMathInElement(app, MATH_OPTS); // CDN blocked: the raw LaTeX stays readable
  mathObserver.observe(app, { childList: true, subtree: true });
}
// The first mention of each glossary term in a lesson becomes a button that shows its definition.
function glossify() {
  const m = location.hash.match(/^#t-([a-z]+)\d\d-/), roots = m ? [...app.querySelectorAll(".learn:not([data-gl])")] : [];
  if (!roots.length) return;
  const terms = glossary.filter((g) => g.s === m[1]).sort((a, b) => b.t.length - a.t.length).map((g) => ({ ...g,
    re: new RegExp(`(^|[^\\p{L}])(${g.t.replace(/\s*\(.*\)$/, "").replace(/[.*+?^${}()|[\]\\]/g, "\\$&")}(?:s|es)?)(?![\\p{L}])`, "iu") }));
  const used = new Set();
  for (const root of roots) {
    root.dataset.gl = "1";
    // skip maths (its delimiters must stay intact for KaTeX), figures, headings and controls
    const walk = document.createTreeWalker(root, NodeFilter.SHOW_TEXT, { acceptNode: (n) =>
      n.parentElement.closest(".katex, svg, a, button, h1, h2, h3, summary, .fig, .gl-def, .toc, .mindmap") || /\\[([]/.test(n.data) ? NodeFilter.FILTER_REJECT : NodeFilter.FILTER_ACCEPT });
    const nodes = []; while (walk.nextNode()) nodes.push(walk.currentNode);
    for (let node of nodes) for (const g of terms) {
      const hit = !used.has(g.t) && node.data.match(g.re); if (!hit) continue;
      used.add(g.t);
      const word = node.splitText(hit.index + hit[1].length), rest = word.splitText(hit[2].length);
      const def = el("span", { class: "gl-def", hidden: true }, el("b", {}, g.t + ": "), g.d);
      const btn = el("button", { class: "gl", "aria-expanded": "false", title: "Show definition", onclick: () => { def.hidden = !def.hidden; btn.setAttribute("aria-expanded", String(!def.hidden)); } }, word.data);
      word.replaceWith(btn, def); node = rest; // shortcut: only text after a matched term is scanned for further terms; fine for first-mention highlighting
    }
  }
}
mathObserver.observe(app, { childList: true, subtree: true });
function el(tag, attrs = {}, ...kids) {
  const n = document.createElement(tag);
  for (const [k, v] of Object.entries(attrs || {})) {
    if (v == null || v === false) continue;
    if (k === "class") n.className = v;
    else if (k.startsWith("on")) n.addEventListener(k.slice(2), v);
    else if (k === "style") n.setAttribute("style", v);
    else n.setAttribute(k, v === true ? "" : v);
  }
  for (const c of kids.flat()) if (c != null && c !== false) n.append(c.nodeType ? c : String(c));
  return n;
}
const subjOf = (uk) => SUBJECTS.find((s) => uk.startsWith(s.key));
const unitName = (uk) => UNITS.find((u) => uk.endsWith(u.key)).name;
const ukLabel = (uk) => `${subjOf(uk).name} ${unitName(uk).replace("Units ", "")}`;
const today = () => { const d = new Date(); return Math.floor((d - d.getTimezoneOffset() * 6e4) / 864e5); };
const isoDay = (n) => new Date(n * 864e5).toISOString().slice(0, 10);
const shuffle = (a) => { for (let i = a.length - 1; i > 0; i--) { const j = Math.floor(Math.random() * (i + 1)); [a[i], a[j]] = [a[j], a[i]]; } return a; };
function toast(msg) {
  const t = el("div", { class: "toast", role: "status" }, msg);
  document.body.append(t); setTimeout(() => t.remove(), 2200);
}

/* ---------- progress state ---------- */
const LS = "vcehub.v1";
const IV = [0, 1, 2, 4, 7, 15, 30]; // days until next review for each box
const fresh = () => ({ v: 1, cards: {}, errors: {}, log: {}, updated: 0 });
function loadLocal() { try { const s = JSON.parse(localStorage.getItem(LS)); return s && s.v === 1 ? s : null; } catch { return null; } }
let state = loadLocal() || fresh();
let saveTimer = null;
function save() {
  state.updated = Date.now();
  try { localStorage.setItem(LS, JSON.stringify(state)); } catch { /* storage blocked: keep in memory */ }
  if (cloud && user) { clearTimeout(saveTimer); saveTimer = setTimeout(pushCloud, 1500); }
  updateBadge();
}
function grade(qid, ok) {
  const c = state.cards[qid] || { b: 0, r: 0, w: 0 };
  if (ok) { c.b = Math.min(c.b + 1, IV.length - 1); c.r++; c.due = today() + IV[c.b]; }
  else {
    c.b = 0; c.w++; c.due = today() + 1;
    const id = "e" + qid; const prev = state.errors[id];
    state.errors[id] = { qid, t: Date.now(), note: prev?.note || "", done: false, n: (prev?.n || 0) + 1 };
  }
  c.t = Date.now();
  state.cards[qid] = c;
  const day = isoDay(today());
  state.log[day] = (state.log[day] || 0) + 1;
  save();
}
function merge(a, b) {
  const out = fresh();
  for (const src of [a, b]) {
    for (const [k, v] of Object.entries(src.cards || {})) if (!out.cards[k] || (v.t || 0) > (out.cards[k].t || 0)) out.cards[k] = v;
    for (const [k, v] of Object.entries(src.errors || {})) if (!out.errors[k] || (v.t || 0) > (out.errors[k].t || 0)) out.errors[k] = v;
    for (const [k, v] of Object.entries(src.log || {})) out.log[k] = Math.max(out.log[k] || 0, v);
  }
  // learned: +time = marked learned, -time = unmarked; the most recent change wins
  out.learned = { ...a.learned };
  for (const [k, v] of Object.entries(b.learned || {})) if (Math.abs(v) > Math.abs(out.learned[k] || 0)) out.learned[k] = v;
  out.last = ((b.updated || 0) > (a.updated || 0) ? b.last || a.last : a.last || b.last) || "";
  out.updated = Math.max(a.updated || 0, b.updated || 0);
  return out;
}
const dueList = () => Object.entries(state.cards).filter(([qid, c]) => QS[qid] && c.due <= today()).map(([qid]) => qid);
const openErrors = () => Object.entries(state.errors).filter(([, e]) => !e.done && QS[e.qid]);
function unitStats(uk) {
  const ids = Object.keys(QS).filter((q) => QS[q].uk === uk);
  let seen = 0, mastered = 0, r = 0, w = 0, due = 0;
  for (const id of ids) {
    const c = state.cards[id]; if (!c) continue;
    seen++; r += c.r; w += c.w; if (c.b >= 3) mastered++; if (c.due <= today()) due++;
  }
  return { total: ids.length, seen, mastered, due, acc: r + w ? Math.round((100 * r) / (r + w)) : null };
}
function summary() {
  const s = {};
  for (const uk of UNIT_KEYS) if (content[uk]) s[uk] = unitStats(uk);
  s.openErrors = openErrors().length;
  s.lastActive = Object.keys(state.log).sort().pop() || null;
  return s;
}

/* ---------- cloud sync (optional) ---------- */
let cloud = null, user = null;
async function pushCloud() {
  if (!cloud || !user) return;
  try { await cloud.save(user.uid, state, user, summary()); setSync("Saved to your account"); }
  catch (e) { setSync("Could not save to your account. Progress is still saved on this device."); console.error(e); }
}
let syncMsg = "";
function setSync(m) { syncMsg = m; const n = document.getElementById("sync-msg"); if (n) n.textContent = m; }
async function startCloud() {
  if (!firebaseConfig) return renderAccount();
  try {
    const { initSync } = await import("./sync.js");
    cloud = await initSync(firebaseConfig, async (u) => {
      user = u;
      if (u) {
        try {
          const remote = await cloud.load(u.uid);
          if (remote) state = merge(state, remote);
          try { localStorage.setItem(LS, JSON.stringify(state)); } catch {}
          await pushCloud();
        } catch (e) { setSync("Signed in, but your saved progress could not be loaded."); console.error(e); }
      }
      renderAccount(); route();
    });
  } catch (e) { console.error(e); cloud = null; }
  renderAccount();
}
const isTutor = () => !!(user && tutorUids.includes(user.uid));
function renderAccount() {
  const box = document.getElementById("account"); box.replaceChildren();
  document.getElementById("tutor-link").hidden = !isTutor();
  if (!firebaseConfig || !cloud) {
    box.append(el("span", { class: "muted small" }, "Progress saved on this device"));
  } else if (user) {
    if (user.photo) box.append(el("img", { src: user.photo, alt: "" }));
    box.append(el("span", {}, user.name), el("button", { class: "btn small", onclick: () => cloud.signOut() }, "Sign out"));
  } else {
    box.append(el("button", { class: "btn small primary", onclick: async () => {
      try { await cloud.signIn(); } catch (e) { toast("Sign-in was cancelled or blocked. Allow pop-ups and try again."); }
    } }, "Sign in with GitHub"));
  }
}

/* ---------- content loading ---------- */
async function loadContent() {
  await Promise.all(UNIT_KEYS.map(async (uk) => {
    try {
      const r = await fetch(`content/${uk}.json`, { cache: "no-cache" });
      if (!r.ok) return;
      const data = await r.json();
      content[uk] = data;
      // Full lessons live in content/course/<uk>.json (topic ids start "c-"); the original lessons are the Revision tab.
      const cr = await fetch(`content/course/${uk}.json`, { cache: "no-cache" }).catch(() => null);
      if (cr?.ok) data.course = await cr.json();
      for (const a of [...data.aos, ...(data.course?.aos || [])]) for (const t of a.topics) t.qs.forEach((q, i) => { QS[`${uk}.${t.id}.${i}`] = { uk, topic: t, q }; });
    } catch (e) { console.error("Content file failed:", uk, e); }
  }).concat(fetch("content/glossary.json", { cache: "no-cache" }).then((r) => r.json()).then((g) => { glossary = g; }).catch((e) => console.error("Glossary failed:", e)),
    fetch("content/vcaa.json", { cache: "no-cache" }).then((r) => r.json()).then((v) => { vcaa = v; }).catch((e) => console.error("VCAA resources failed:", e))));
}
const lessons = (uk) => content[uk].aos.flatMap((a) => a.topics); // revision topics in teaching order
const course = (uk) => content[uk]?.course?.aos.flatMap((a) => a.topics) || []; // full lessons
const isFull = (tid) => tid.startsWith("c-");
const listFor = (uk, tid) => (isFull(tid) ? course(uk) : lessons(uk));
const isLearned = (uk, tid) => (state.learned?.[`${uk}.${tid}`] || 0) > 0;
const topicQids = (uk, t) => t.qs.map((_, i) => `${uk}.${t.id}.${i}`);

/* ---------- quiz engine ---------- */
// shortcut: GitHub issue params only; a Google Form or mailto: link needs its own parameter names.
const reportLink = (what, detail) => el("a", { class: "report small", target: "_blank", rel: "noopener",
  href: `${reportUrl}?title=${encodeURIComponent("Problem: " + what)}&body=${encodeURIComponent(`Page: ${location.href}\n${detail}\n\nWhat is wrong:\n`)}` }, "Report a problem");
// Worked solution revealed one step at a time, so a student can stop as soon as they see the way forward.
function stepsFor(q) {
  if (!q.s?.length) return null;
  const list = el("ol", { class: "steps" }); let k = 0;
  const btn = el("button", { class: "btn small", onclick: () => {
    list.append(el("li", {}, q.s[k++]));
    if (k < q.s.length) btn.textContent = `Next step (${k + 1} of ${q.s.length})`; else btn.remove();
  } }, `Show worked solution (step 1 of ${q.s.length})`);
  return el("div", { class: "solution" }, list, btn);
}
function runQuiz(qids, title, back, onDone) {
  if (!qids.length) { show(el("div", { class: "panel" }, el("p", {}, "No questions to show."), back && el("a", { class: "btn", href: back }, "Back"))); return; }
  let i = 0, right = 0; const missed = [];
  const box = el("section", { class: "quiz", "aria-live": "polite" });
  show(el("div", { class: "crumbs" }, back ? el("a", { href: back }, "← Back") : null), el("h1", {}, title), box);
  function showQ() {
    const qid = qids[i], { uk, topic, q } = QS[qid], s = subjOf(uk);
    box.className = "quiz " + s.cls;
    const bar = el("div", { class: "progress-line" }, el("i", { style: `width:${(100 * i) / qids.length}%` }));
    const head = el("div", { class: "qhead" }, el("span", {}, el("span", { class: "qtag" }, ukLabel(uk)), " · ", topic.title), el("span", {}, `${i + 1} of ${qids.length}`));
    const r = q.t === "n" ? variant(q) : null; // typed answer: fresh numbers each attempt
    const qtext = el("p", { class: "qtext" }, r ? r.q : q.q);
    const area = el("div", { class: "opts" });
    const after = el("div", { class: "row" });
    const next = () => { i++; i < qids.length ? showQ() : done(); };
    const nextBtn = el("button", { class: "btn primary", onclick: next }, i + 1 < qids.length ? "Next question" : "See results");
    if (r) {
      const input = el("input", { type: "text", inputmode: "decimal", class: "num", "aria-label": "Your answer", autocomplete: "off" });
      const submit = el("button", { class: "btn primary", onclick: () => {
        const x = parse(input.value);
        if (Number.isNaN(x)) { toast("Type a number, for example 12.5"); return input.focus(); }
        const ok = check(x, r.ans, r.dp), shown = r.ans.toLocaleString("en-AU", { minimumFractionDigits: r.dp, maximumFractionDigits: r.dp }) + (r.unit ? " " + r.unit : "");
        input.disabled = true; submit.remove(); ok ? right++ : missed.push(qid); grade(qid, ok);
        const fb = el("div", { class: "feedback " + (ok ? "ok" : "no") }, el("b", {}, ok ? `Correct: ${shown}.` : `Not quite. The answer is ${shown}.`), r.e);
        area.after(fb); fb.after(stepsFor(r) || "");
        after.append(nextBtn, reportLink(topic.title, `Question ${qid}: ${r.q}`)); nextBtn.focus();
      } }, "Check");
      input.addEventListener("keydown", (ev) => { if (ev.key === "Enter") submit.click(); });
      area.append(el("label", { class: "numrow" }, input, r.unit ? el("span", {}, r.unit) : null),
        el("p", { class: "muted small" }, `Type a number${r.dp ? `, to ${r.dp} decimal place${r.dp > 1 ? "s" : ""}` : ", rounded to a whole number"}. The numbers change on every attempt.`));
      after.append(submit); setTimeout(() => input.focus());
    } else if (q.t === "m") {
      const order = shuffle([...q.o.keys()]); // options shuffled each time so the answer letter can't be memorised
      const correctPos = order.indexOf(q.a);
      order.forEach((k, pos) => area.append(el("button", { class: "opt", onclick: (ev) => {
        const ok = k === q.a;
        [...area.children].forEach((b, j) => { b.disabled = true; if (j === correctPos) b.classList.add("right"); });
        if (!ok) { ev.currentTarget.classList.add("wrong"); missed.push(qid); } else right++;
        grade(qid, ok);
        const fb = el("div", { class: "feedback " + (ok ? "ok" : "no") }, el("b", {}, ok ? "Correct." : `Not quite. The answer is ${"ABCDEF"[correctPos]}: ${q.o[q.a]}`), q.e || "");
        area.after(fb); fb.after(stepsFor(q) || "");
        after.append(nextBtn, reportLink(topic.title, `Question ${qid}: ${q.q}`)); nextBtn.focus();
      } }, el("span", { class: "k" }, "ABCDEF"[pos]), el("span", {}, q.o[k]))));
    } else {
      const reveal = el("button", { class: "btn primary", onclick: () => {
        reveal.remove();
        area.append(el("div", { class: "answer" }, el("b", {}, "Answer: "), q.a, q.e ? "\n\n" + q.e : ""), stepsFor(q));
        const rate = (ok) => () => { ok ? right++ : missed.push(qid); grade(qid, ok); next(); };
        after.append(el("span", { class: "muted small" }, "Did you get it?"),
          el("button", { class: "btn", onclick: rate(false) }, "Not yet"),
          el("button", { class: "btn primary", onclick: rate(true) }, "Got it"), reportLink(topic.title, `Question ${qid}: ${q.q}`));
        after.querySelector(".btn.primary").focus();
      } }, "Show answer");
      area.append(el("p", { class: "muted small" }, "Answer in your head or on paper first."));
      after.append(reveal);
    }
    box.replaceChildren(bar, head, qtext, area, after);
  }
  function done() {
    const pct = Math.round((100 * right) / qids.length);
    box.className = "quiz";
    box.replaceChildren(
      el("h2", {}, `${right} of ${qids.length} correct (${pct}%)`),
      onDone ? onDone(missed) : null,
      el("p", { class: "muted" }, missed.length ? `${missed.length} question${missed.length > 1 ? "s" : ""} went to your error log and will come back in review tomorrow.` : "Clean sweep. These questions will come back later so they stick."),
      el("div", { class: "row" },
        missed.length ? el("button", { class: "btn primary", onclick: () => runQuiz(shuffle([...missed]), "Retry missed questions", back) }, "Retry the ones I missed") : null,
        el("a", { class: "btn", href: "#errors" }, "Open error log"),
        back ? el("a", { class: "btn", href: back }, "Back") : el("a", { class: "btn", href: "#home" }, "Home")));
  }
  showQ();
}

/* ---------- views ---------- */
const pbar = (tried, mastered, total) => el("span", { class: "bar", "aria-hidden": "true" },
  el("i", { class: "tried", style: `width:${total ? (100 * tried) / total : 0}%` }), el("i", { style: `width:${total ? (100 * mastered) / total : 0}%` }));
function viewHome() {
  const due = dueList().length, errs = openErrors().length;
  const week = Object.entries(state.log).filter(([d]) => d >= isoDay(today() - 6)).reduce((a, [, n]) => a + n, 0);
  const mastered = Object.values(state.cards).filter((c) => c.b >= 3).length;
  // resume at the last lesson opened, or the next unlearned one after it
  const lm = (state.last || "").match(/^t-(\w+?\d\d)-(.+)$/), ll = lm && content[lm[1]] ? listFor(lm[1], lm[2]) : [], li = ll.findIndex((t) => t.id === lm?.[2]);
  const rt = li < 0 ? null : ll.slice(li).find((t) => !isLearned(lm[1], t.id)) || ll[li], resume = rt && { uk: lm[1], t: rt };
  // What to do next: due reviews, the lesson in progress, and the topics with the most open errors
  const weak = Object.values(openErrors().reduce((acc, [, e]) => { const { uk, topic } = QS[e.qid]; (acc[uk + topic.id] ||= { uk, topic, qids: [] }).qids.push(e.qid); return acc; }, {}))
    .sort((a, b) => b.qids.length - a.qids.length).slice(0, 3);
  const todo = [
    due && [`Review ${due} question${due > 1 ? "s" : ""} due today`, "Five to ten minutes. It is the fastest way to remember more.", el("a", { class: "btn small primary", href: "#review" }, "Start review")],
    resume && [`Continue: ${resume.t.title}`, ukLabel(resume.uk), el("a", { class: "btn small", href: `#t-${resume.uk}-${resume.t.id}` }, "Continue lesson")],
    ...weak.map((w) => [`Weak spot: ${w.topic.title}`, `${ukLabel(w.uk)} · ${w.qids.length} missed question${w.qids.length > 1 ? "s" : ""}`,
      el("span", { class: "row" }, el("a", { class: "btn small", href: `#t-${w.uk}-${w.topic.id}` }, "Re-read"), el("button", { class: "btn small", onclick: () => runQuiz(shuffle([...w.qids]), `Weak spot: ${w.topic.title}`, "#home") }, "Retry these"))]),
  ].filter(Boolean);
  const next = el("section", { class: "panel" }, el("h2", {}, "What to do next"), todo.length
    ? el("ol", { class: "todo" }, todo.map(([h, sub, act]) => el("li", {}, el("div", {}, el("b", {}, h), el("br"), el("span", { class: "muted small" }, sub)), act)))
    : el("p", {}, "Choose a subject below, open a unit, and press “Where should I start?” to find your first lesson."));
  const grid = el("div", { class: "grid" }, SUBJECTS.map((s) => el("article", { class: "subj " + s.cls },
    el("h2", {}, s.name),
    el("div", { class: "units" }, UNITS.map((u) => {
      const uk = s.key + u.key; if (!content[uk]) return el("p", { class: "muted small" }, `${u.name}: content not loaded`);
      const st = unitStats(uk);
      return el("a", { class: "unit", href: `#u-${uk}` },
        el("span", {}, el("strong", {}, u.name), el("br"), el("span", { class: "muted small" }, `${st.seen}/${st.total} tried · ${st.mastered} mastered${st.due ? ` · ${st.due} due` : ""}`)),
        pbar(st.seen, st.mastered, st.total));
    })))));
  show(
    el("section", { class: "hello" },
      el("div", {}, el("h1", {}, "What are we studying today?"), el("p", { class: "muted" }, "Free lessons and practice for VCE. Work through a unit lesson by lesson, then test yourself. Anything you miss comes back in Review until it sticks.")),
      el("div", { class: "stats" },
        el("div", { class: "stat" }, el("b", {}, due), el("span", {}, "Due today")),
        el("div", { class: "stat" }, el("b", {}, week), el("span", {}, "Answered this week")),
        el("div", { class: "stat" }, el("b", {}, Object.keys(state.cards).length), el("span", {}, "Questions tried")),
        el("div", { class: "stat" }, el("b", {}, mastered), el("span", {}, "Mastered")),
        el("div", { class: "stat" }, el("b", {}, errs), el("span", {}, "Open errors")))),
    next,
    grid,
    el("div", { class: "notice" }, "How to use this: 1. Read a topic’s key points and explain them out loud. 2. Practise its questions without notes. 3. Do Review every day (5–10 minutes). 4. Before an exam, use Mixed quiz across topics and redo your error log."));
}
// Two tabs per unit: Full lessons (content/course, a complete course) and Revision (the original, shorter lessons).
function viewUnit(uk, tab) {
  const c = content[uk]; if (!c) return notFound();
  const rev = tab === "rev" || (!tab && !c.course), src = rev ? c : c.course, here = `#u-${uk}${rev ? "-rev" : "-full"}`;
  const s = subjOf(uk), st = unitStats(uk), ls = rev ? lessons(uk) : course(uk), nextUp = ls.find((t) => !isLearned(uk, t.id)), nLearned = ls.filter((t) => isLearned(uk, t.id)).length;
  const all = ls.flatMap((t) => topicQids(uk, t));
  const tabs = el("nav", { class: "tabs", "aria-label": "Lesson type" },
    el("a", { href: `#u-${uk}-full`, "aria-current": rev ? null : "page" }, "Full lessons"), el("a", { href: `#u-${uk}-rev`, "aria-current": rev ? "page" : null }, "Revision"));
  if (!src) return show(el("div", { class: "crumbs" }, el("a", { href: "#home" }, "Subjects"), " / ", s.name), el("h1", {}, `${s.name} ${unitName(uk)}`), tabs,
    el("section", { class: "panel" }, el("p", {}, "Full lessons for this unit are being written. They teach the whole course step by step, one or two study design dot points at a time, with worked examples and practice."),
      el("p", {}, "Full lessons are ready for: ", UNIT_KEYS.filter((k) => content[k]?.course).map((k, i) => [i ? ", " : "", el("a", { href: `#u-${k}-full` }, ukLabel(k))]), ". Until then, use the ", el("a", { href: `#u-${uk}-rev` }, "Revision lessons"), ".")),
    vcaaPanel(s.key, uk.slice(-2)));
  show(
    el("div", { class: "crumbs" }, el("a", { href: "#home" }, "Subjects"), " / ", s.name),
    el("section", { class: "hello " + s.cls },
      el("div", {}, el("h1", {}, `${s.name} ${unitName(uk)}`), el("p", { class: "muted" }, `${rev ? "Revision" : "Full lessons"}: ${nLearned}/${ls.length} learned · ${all.length} questions · unit total ${st.seen} tried, ${st.mastered} mastered${st.acc != null ? ` · ${st.acc}% correct so far` : ""}`)),
      el("div", { class: "row" },
        nextUp ? el("a", { class: "btn primary", href: `#t-${uk}-${nextUp.id}` }, `${nLearned ? "Continue" : "Start"}: ${nextUp.title}`) : null,
        el("button", { class: "btn" + (nextUp ? "" : " primary"), onclick: () => runQuiz(shuffle([...all]).slice(0, 20), `${s.name} ${unitName(uk)}: mixed 20`, here) }, "Quiz 20 from these lessons"),
        el("button", { class: "btn", onclick: () => placement(uk, ls, here) }, "Where should I start?"))),
    tabs,
    el("p", { class: "muted" }, rev ? "Revision lessons summarise each topic: use them to revise, or once you have learned the content." : "Full lessons teach the whole course in order, a few study design dot points at a time. Work through them from the start, or use “Where should I start?”."),
    vcaaPanel(s.key, uk.slice(-2)),
    ...src.aos.map((a) => el("section", { class: "aos " + s.cls }, el("h3", {}, a.name),
      el("div", { class: "topics" }, a.topics.map((t) => {
        const ids = topicQids(uk, t), n = ids.filter((q) => state.cards[q]).length, m = ids.filter((q) => state.cards[q]?.b >= 3).length, d = ids.filter((q) => state.cards[q] && state.cards[q].due <= today()).length;
        return el("a", { class: "topic", href: `#t-${uk}-${t.id}` }, el("span", { class: "muted small" }, `Lesson ${ls.indexOf(t) + 1}${isLearned(uk, t.id) ? " · Learned ✓" : ""}`), el("h3", {}, t.title),
          el("div", { class: "meta" }, el("span", {}, `${n}/${ids.length} tried · ${m} mastered${d ? ` · ${d} due` : ""}`), pbar(n, m, ids.length)));
      })))));
}
// Official VCAA material: study design key knowledge (quoted) and links to exams and reports on the VCAA site.
const ext = (l) => el("a", { href: l.u, target: "_blank", rel: "noopener" }, l.t);
function vcaaPanel(key, unit) {
  const v = vcaa?.subjects[key]; if (!v) return null;
  const aos = unit ? v.units[unit] || [] : [];
  return el("section", { class: "panel vcaa" },
    el("h2", {}, unit ? "Official VCAA material" : SUBJECTS.find((s) => s.key === key).name),
    el("p", {}, ext({ t: v.sd.t, u: v.sd.u }), v.sd.period ? ` (accredited ${v.sd.period.replace(/\.$/, "")})` : "", " · ", ext({ t: "support materials", u: v.sd.page })),
    aos.length ? el("details", {}, el("summary", {}, `What the study design says you need to know (${aos.length} areas of study)`),
      el("p", { class: "muted small" }, "Key knowledge quoted from the study design. Check each dot point against the lessons below."),
      aos.map((a) => el("div", { class: "kk" }, el("h3", {}, a.t), a.o ? el("p", { class: "muted" }, a.o) : null,
        a.kk.flatMap(([g, pts]) => [g ? el("h4", {}, g) : null, el("ul", {}, pts.map((p) => el("li", { class: p.startsWith("– ") ? "sub" : null }, p.replace(/^– /, ""))))]))))
      : unit ? el("p", { class: "muted small" }, "This unit’s content list uses formulas that only display properly in the study design itself, so open the study design above to see it.") : null,
    !unit || unit === "34" ? el("details", { open: !unit }, el("summary", {}, `Past exams, assessment guides and examiners’ reports (${v.exams.length} years)`),
      el("p", { class: "muted small" }, "Links open on the VCAA website. Do a past exam under exam conditions, then mark it with the assessment guide or report: the reports explain what examiners rewarded and common mistakes. Exams from a previous study design may include content that is no longer examined."),
      el("ul", {}, v.specs.map((l) => el("li", {}, ext(l)))),
      v.exams.map((y) => el("div", { class: "exam-year" }, el("h4", {}, `${y.y}${y.cur ? "" : " · previous study design"}`), el("ul", {}, y.items.map((l) => el("li", {}, ext(l))))))) : null);
}
function viewResources() {
  show(el("h1", {}, "VCAA resources"),
    el("p", { class: "muted" }, "Official study designs, exam specifications, data books, formula sheets, past exams and examiners’ reports, linked from the VCAA website",
      vcaa ? ` (links checked ${vcaa.fetched}).` : ".", " Also see the ", ext({ t: "VCAA glossary of command terms", u: vcaa?.commandTerms || "https://www.vcaa.vic.edu.au/assessment/vce/glossary-command-terms" }),
      ": what “explain”, “analyse”, “evaluate” and the rest ask you to do. They are in the ", el("a", { href: "#glossary" }, "Glossary"), " too."),
    vcaa ? SUBJECTS.map((s) => el("div", { class: s.cls }, vcaaPanel(s.key))) : el("p", {}, "Resources could not be loaded. Try refreshing."));
}
// One question from each lesson, in teaching order; the first lesson missed is where to start.
const upTo = (n) => (n === 1 ? "lesson 1" : `lessons 1–${n}`);
function placement(uk, ls = lessons(uk), back = `#u-${uk}`) {
  const pick = ls.map((t) => { const ids = topicQids(uk, t); return ids[Math.floor(Math.random() * ids.length)]; });
  runQuiz(pick, `${ukLabel(uk)}: where should I start?`, back, (missed) => {
    const wrong = ls.filter((_, k) => missed.includes(pick[k])), first = ls.indexOf(wrong[0]);
    const markTo = (n) => el("button", { class: "btn", onclick: (ev) => { ls.slice(0, n).forEach((t) => { (state.learned ||= {})[`${uk}.${t.id}`] = Date.now(); }); save(); ev.currentTarget.replaceWith(el("span", { class: "muted small" }, "Marked as learned.")); } },
      n === ls.length ? "Mark every lesson as learned" : `Mark ${upTo(n)} as learned`);
    if (!wrong.length) return el("div", { class: "panel" }, el("p", {}, "You answered a question from every lesson correctly. Use “Quiz 20 from this unit” and Review to keep it fresh, and dip into any lesson you feel less sure about."), el("div", { class: "row" }, markTo(ls.length)));
    return el("div", { class: "panel" },
      el("p", {}, el("b", {}, `Start at Lesson ${first + 1}: ${wrong[0].title}.`), first ? ` You got the question${first > 1 ? "s" : ""} from ${upTo(first)} right, so you can skim ${first > 1 ? "those" : "it"}.` : " It is the first lesson, so start at the beginning."),
      wrong.length > 1 ? el("p", { class: "muted small" }, "Also missed: " + wrong.slice(1).map((t) => `Lesson ${ls.indexOf(t) + 1} (${t.title})`).join(", ") + ".") : null,
      el("p", { class: "muted small" }, "This is one question per lesson, so treat it as a guide, not a verdict."),
      el("div", { class: "row" }, el("a", { class: "btn primary", href: `#t-${uk}-${wrong[0].id}` }, `Go to Lesson ${first + 1}`), first ? markTo(first) : null));
  });
}
function viewTopic(uk, tid) {
  const c = content[uk]; const all = c ? listFor(uk, tid) : [], i = all.findIndex((x) => x.id === tid), t = all[i]; if (!t) return notFound();
  const s = subjOf(uk), ids = topicQids(uk, t), here = `t-${uk}-${tid}`, learned = isLearned(uk, tid);
  if (state.last !== here) { state.last = here; save(); }
  const heads = (t.notes || []).map((n) => el("h3", { tabindex: "-1" }, n.h));
  const link = (x, label) => x ? el("a", { class: "btn", href: `#t-${uk}-${x.id}` }, label + x.title) : null;
  show(
    el("div", { class: "crumbs" }, el("a", { href: "#home" }, "Subjects"), " / ", el("a", { href: `#u-${uk}-${isFull(tid) ? "full" : "rev"}` }, `${s.name} ${unitName(uk)}${isFull(tid) ? "" : " (revision)"}`), " / ", t.title),
    el("div", {}, el("p", { class: "muted small" }, `Lesson ${i + 1} of ${all.length}${learned ? " · Learned ✓" : ""}`), el("h1", {}, t.title)),
    el("section", { class: "learn " + s.cls }, el("h2", {}, "Key points"), el("ul", {}, t.points.map((p) => el("li", {}, p))),
      t.explain ? el("p", { class: "explain" }, el("b", {}, "Explain it back: "), t.explain) : null),
    t.map ? el("section", { class: "learn " + s.cls }, el("h2", {}, "Mind map"), mindmap(t.title, t.map)) : null,
    t.notes ? el("section", { class: "learn notes " + s.cls }, el("h2", {}, "Lesson"),
      heads.length > 3 ? el("nav", { class: "toc", "aria-label": "In this lesson" }, heads.map((h) => el("button", { class: "btn small", onclick: () => { h.scrollIntoView({ behavior: "smooth", block: "start" }); h.focus({ preventScroll: true }); } }, h.textContent))) : null,
      t.notes.flatMap((n, k) => [heads[k], ...n.p.map((p) => el("p", {}, p)), ...(n.fig || []).map(figure),
        ...(n.check || []).map(([q, a]) => el("details", { class: "selfcheck" }, el("summary", {}, el("b", {}, "Check yourself: "), q), el("p", {}, a)))])) : null,
    el("div", { class: "row" },
      el("button", { class: "btn primary", onclick: () => runQuiz(shuffle([...ids]), t.title, `#${here}`) }, `Practise ${ids.length} questions`),
      el("button", { class: "btn", "aria-pressed": String(learned), onclick: () => { (state.learned ||= {})[`${uk}.${tid}`] = learned ? -Date.now() : Date.now(); save(); route(); } }, learned ? "Learned ✓ (undo)" : "Mark as learned")),
    el("div", { class: "row" }, link(all[i - 1], "← "), link(all[i + 1], "Next lesson: "), el("a", { class: "btn", href: `#u-${uk}-${isFull(tid) ? "full" : "rev"}` }, "All lessons")),
    el("p", { class: "muted small" }, "Spotted a mistake in this lesson? ", reportLink(t.title, `Lesson: ${ukLabel(uk)}, ${t.title}`)));
}
function viewGlossary() {
  const q = el("input", { type: "search", id: "gl-q", placeholder: "Search terms", "aria-label": "Search terms" });
  const subj = el("select", { id: "gl-s", "aria-label": "Subject" }, el("option", { value: "" }, "All subjects"), SUBJECTS.map((s) => el("option", { value: s.key }, s.name)), el("option", { value: "cmd" }, "Command terms (all subjects)"));
  const list = el("dl", { class: "glossary" });
  const draw = () => {
    const needle = q.value.trim().toLowerCase();
    const hits = glossary.filter((g) => (!subj.value || g.s === subj.value) && (g.t + " " + g.d).toLowerCase().includes(needle)).sort((a, b) => a.t.localeCompare(b.t));
    list.replaceChildren(...(hits.length ? hits.flatMap((g) => { const s = SUBJECTS.find((x) => x.key === g.s) || { name: "Command term", cls: "" }; return [
      el("dt", { class: s.cls }, g.t, " ", el("span", { class: "qtag" }, s.name)),
      el("dd", {}, g.d, el("span", { class: "muted small" }, g.src ? ` VCAA wording: ${g.src}.` : " Study-note wording."))]; }) : [el("p", { class: "muted" }, "No terms match.")]));
  };
  q.addEventListener("input", draw); subj.addEventListener("change", draw);
  show(el("h1", {}, "Glossary"),
    el("p", { class: "muted" }, "Each entry says where its wording comes from. “VCAA wording” is quoted from the named VCAA document. “Study-note wording” is our own summary: check it against your study design before quoting it in a SAC or exam."),
    el("div", { class: "row" }, q, subj), list);
  draw();
}
function viewReview() {
  const due = shuffle(dueList());
  if (!due.length) {
    const seen = Object.keys(state.cards).length;
    show(el("h1", {}, "Review"), el("div", { class: "panel" },
      el("p", {}, seen ? "Nothing is due today. Nice work." : "Nothing to review yet. Practise a topic first; questions come back here on a schedule."),
      el("p", { class: "muted small" }, "Questions you get right come back after 1, 2, 4, 7, 15 then 30 days. Questions you miss come back tomorrow."),
      el("div", { class: "row" }, el("a", { class: "btn primary", href: "#mix" }, "Do a mixed quiz"), el("a", { class: "btn", href: "#home" }, "Pick a topic"))));
    return;
  }
  runQuiz(due.slice(0, 30), `Review: ${Math.min(due.length, 30)} due question${due.length > 1 ? "s" : ""}`, "#home");
}
function viewMix() {
  const loaded = UNIT_KEYS.filter((uk) => content[uk]);
  const boxes = el("div", { class: "check" }, loaded.map((uk) => el("label", {}, el("input", { type: "checkbox", value: uk, id: "mix-" + uk }), ukLabel(uk))));
  const num = el("select", { id: "mix-n" }, [10, 20, 30, 50].map((n) => el("option", { value: n, selected: n === 20 }, `${n} questions`)));
  const only = el("input", { type: "checkbox", id: "mix-missed" });
  const go = () => {
    const pick = [...boxes.querySelectorAll("input:checked")].map((b) => b.value);
    if (!pick.length) return toast("Tick at least one subject.");
    let ids = Object.keys(QS).filter((q) => pick.includes(QS[q].uk));
    if (only.checked) ids = ids.filter((q) => state.cards[q]?.w > 0);
    if (!ids.length) return toast("No questions match. Untick “only ones I’ve missed”.");
    runQuiz(shuffle(ids).slice(0, +num.value), "Mixed quiz", "#mix");
  };
  show(el("h1", {}, "Mixed quiz"),
    el("p", { class: "muted" }, "Mixing topics makes you choose the method yourself, just like the exam."),
    el("div", { class: "panel" }, el("h3", {}, "Subjects"), boxes,
      el("div", { class: "row" }, num, el("label", { class: "row small" }, only, "Only questions I’ve missed before")),
      el("div", { class: "row" }, el("button", { class: "btn primary", onclick: go }, "Start"))));
}
function viewErrors() {
  const showDone = location.hash === "#errors-all";
  const list = Object.entries(state.errors).filter(([, e]) => QS[e.qid] && (showDone || !e.done)).sort((a, b) => b[1].t - a[1].t);
  const items = list.map(([id, e]) => {
    const { uk, topic, q } = QS[e.qid], s = subjOf(uk);
    const note = el("textarea", { id: "note-" + id, placeholder: "Why did I get this wrong? What will I do differently?", "aria-label": "Note" });
    note.value = e.note || "";
    let t; note.addEventListener("input", () => { clearTimeout(t); t = setTimeout(() => { state.errors[id].note = note.value; save(); }, 600); });
    const r = q.t === "n" ? variant(q) : null; // typed questions are shown with one set of numbers
    const ans = r ? `${r.ans.toLocaleString("en-AU", { minimumFractionDigits: r.dp, maximumFractionDigits: r.dp })} ${r.unit} (the numbers change when you redo it)` : q.t === "m" ? q.o[q.a] : q.a;
    return el("article", { class: "panel err " + s.cls },
      el("div", { class: "qhead" }, el("span", {}, el("span", { class: "qtag" }, ukLabel(uk)), " · ", topic.title), el("span", {}, `Missed ${e.n}×${e.done ? " · fixed" : ""}`)),
      el("p", { class: "qtext" }, r ? r.q : q.q),
      el("details", {}, el("summary", {}, "Show answer"), el("p", { class: "answer" }, ans + ((r ? r.e : q.e) ? "\n\n" + (r ? r.e : q.e) : ""))),
      note,
      el("div", { class: "row" },
        el("button", { class: "btn small primary", onclick: () => runQuiz([e.qid], "Redo one question", "#errors") }, "Redo it"),
        el("button", { class: "btn small", onclick: () => { state.errors[id].done = !e.done; save(); viewErrors(); } }, e.done ? "Reopen" : "Mark fixed")));
  });
  show(el("h1", {}, "Error log"),
    el("p", { class: "muted" }, "Every question you miss lands here. Write why you missed it, redo it, then mark it fixed. Before exams, redo the whole list."),
    el("div", { class: "row" }, el("a", { class: "btn small", href: showDone ? "#errors" : "#errors-all" }, showDone ? "Hide fixed" : "Show fixed too"),
      list.length ? el("button", { class: "btn small primary", onclick: () => runQuiz(shuffle(list.map(([, e]) => e.qid)), "Redo error log", "#errors") }, `Redo all ${list.length}`) : null),
    ...(items.length ? items : [el("div", { class: "panel" }, el("p", {}, "No open errors. Questions you get wrong will appear here."))]));
}
function viewProgress() {
  const rows = UNIT_KEYS.filter((uk) => content[uk]).map((uk) => {
    const st = unitStats(uk);
    return el("tr", {}, el("td", {}, ukLabel(uk)), el("td", {}, st.total), el("td", {}, st.seen), el("td", {}, st.mastered), el("td", {}, st.acc == null ? "–" : st.acc + "%"), el("td", {}, st.due));
  });
  const days = [...Array(14)].map((_, k) => today() - 13 + k);
  const max = Math.max(1, ...days.map((d) => state.log[isoDay(d)] || 0));
  const code = el("textarea", { id: "import-code", placeholder: "Paste a progress code here", "aria-label": "Progress code" });
  show(el("h1", {}, "Progress"),
    el("section", { class: "panel" }, el("h3", {}, "By subject"),
      el("div", { class: "tablewrap" }, el("table", {}, el("thead", {}, el("tr", {}, ["Subject", "Questions", "Tried", "Mastered", "Correct", "Due"].map((h) => el("th", {}, h)))), el("tbody", {}, rows))),
      el("p", { class: "muted small" }, "Mastered means answered correctly at least 3 times in a row on schedule.")),
    el("section", { class: "panel" }, el("h3", {}, "Questions answered, last 14 days"),
      el("div", { class: "chart", role: "img", "aria-label": "Daily questions answered" }, days.map((d) => { const n = state.log[isoDay(d)] || 0; return el("div", { style: `height:${(100 * n) / max}%`, title: `${isoDay(d)}: ${n}` }); })),
      el("div", { class: "chart-labels" }, days.map((d) => el("span", {}, new Date(d * 864e5).getUTCDate())))),
    el("section", { class: "panel" }, el("h3", {}, "Account and backup"),
      el("p", { id: "sync-msg", class: "muted" }, user ? (syncMsg || "Signed in. Progress saves to your GitHub account.") : firebaseConfig ? "Not signed in. Progress is saved on this device only. Sign in with GitHub to keep it across devices." : "Progress is saved in this browser. Use a progress code to move it or send it to your tutor."),
      user ? el("p", { class: "small" }, "Your account ID: ", el("code", {}, user.uid)) : null,
      el("div", { class: "row" },
        el("button", { class: "btn small", onclick: async () => {
          const s = btoa(unescape(encodeURIComponent(JSON.stringify(state))));
          try { await navigator.clipboard.writeText(s); toast("Progress code copied"); } catch { code.value = s; code.select(); toast("Copy the code from the box"); }
        } }, "Copy progress code")),
      code,
      el("div", { class: "row" }, el("button", { class: "btn small", onclick: () => {
        try { const s = JSON.parse(decodeURIComponent(escape(atob(code.value.trim())))); if (s.v !== 1) throw 0; state = merge(state, s); save(); toast("Progress merged"); viewProgress(); }
        catch { toast("That code didn’t work. Copy it again in full."); }
      } }, "Merge a progress code"))));
}
async function viewTutor() {
  if (!isTutor()) return notFound();
  show(el("h1", {}, "Tutor view"), el("p", { class: "muted" }, "Loading students…"));
  let users = [];
  try { users = await cloud.listAll(); } catch (e) { app.append(el("p", {}, "Could not load students. Check firestore.rules includes your account ID.")); return; }
  show(el("h1", {}, "Tutor view"), el("p", { class: "muted" }, `${users.length} account${users.length === 1 ? "" : "s"} with saved progress.`),
    ...users.map((u) => {
      const s = u.summary || {};
      return el("section", { class: "panel" }, el("h3", {}, u.name || u.uid),
        el("p", { class: "muted small" }, `Last active ${s.lastActive || "never"} · ${s.openErrors ?? 0} open errors`),
        el("div", { class: "tablewrap" }, el("table", {}, el("thead", {}, el("tr", {}, ["Subject", "Tried", "Mastered", "Correct", "Due"].map((h) => el("th", {}, h)))),
          el("tbody", {}, UNIT_KEYS.filter((uk) => s[uk]).map((uk) => el("tr", {}, el("td", {}, ukLabel(uk)), el("td", {}, `${s[uk].seen}/${s[uk].total}`), el("td", {}, s[uk].mastered), el("td", {}, s[uk].acc == null ? "–" : s[uk].acc + "%"), el("td", {}, s[uk].due)))))));
    }));
}
function notFound() { show(el("h1", {}, "Page not found"), el("a", { class: "btn", href: "#home" }, "Go to subjects")); }

/* ---------- router ---------- */
function updateBadge() { const n = dueList().length, b = document.getElementById("due-badge"); b.hidden = !n; b.textContent = n; }
function route() {
  const h = (location.hash || "#home").slice(1);
  const navKey = h.startsWith("errors") ? "errors" : (h.startsWith("u-") || h.startsWith("t-")) ? "home" : h;
  document.querySelectorAll("[data-nav]").forEach((a) => a.classList.toggle("on", a.dataset.nav === navKey));
  let m;
  if (h === "home") viewHome();
  else if ((m = h.match(/^u-(\w+?\d\d)(?:-(full|rev))?$/))) viewUnit(m[1], m[2]);
  else if ((m = h.match(/^t-(\w+?\d\d)-(.+)$/))) viewTopic(m[1], m[2]);
  else if (h === "review") viewReview();
  else if (h === "mix") viewMix();
  else if (h === "errors" || h === "errors-all") viewErrors();
  else if (h === "glossary") viewGlossary();
  else if (h === "resources") viewResources();
  else if (h === "explore") show(el("h1", {}, "Graph explorer"), el("p", { class: "muted" }, "Pick a function, then move the sliders to see what each number in y = a·f(n(x − h)) + k does to its graph."), el("section", { class: "learn c-meth" }, figure({ t: "explore" })));
  else if (h === "progress") viewProgress();
  else if (h === "tutor") viewTutor();
  else notFound();
  updateBadge();
  window.scrollTo(0, 0);
}
window.addEventListener("hashchange", route);
// A link to the page you are already on fires no hashchange (e.g. Back after a quiz), so re-render by hand.
document.addEventListener("click", (e) => { const a = e.target.closest?.("a[href^='#']"); if (a && a.getAttribute("href") === (location.hash || "#home")) route(); });
window.addEventListener("storage", (e) => { if (e.key === LS) { state = loadLocal() || state; updateBadge(); } });

await loadContent();
route();
startCloud();
