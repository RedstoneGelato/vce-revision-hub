// Run in a lesson folder: lists cues whose words are not in the script, and highlights whose target is never named.
import fs from "fs";
const T = JSON.parse(fs.readFileSync("timings.json")), art = fs.readFileSync("common/art.js", "utf8"), src = fs.readdirSync("assets").filter(f => /^scenes.*js$/.test(f)).map(f => fs.readFileSync("assets/" + f, "utf8")).join("\n"); let bad = 0;
const chk = (id, c) => { const [, n, w = ""] = c.match(/^(\d+):?(.*)$/), s = T.scenes.find(x => x.id === id), l = s && T.lines[s.line + +n]; if (!l || !l.text.includes(w)) { bad++; console.log(id, c, "|", l?.text); } };
for (const [, k, id] of src.matchAll(/([A-Z]\w*) = (?:q|\(q[^)]*\)) => at\("(\w+)", q\)/g)) for (const m of src.matchAll(new RegExp(`(?<![\\w.])${k}\\("(\\d[^"]*)"`, "g"))) chk(id, m[1]);
for (const [, id, c, name] of src.matchAll(/say\("(\w+)", "([^"]*)", "([^"]*)"/g)) { chk(id, c); if ((src + art).split(`"${name}"`).length < 3 && !/\d$|^[a-z][A-Z]$/.test(name)) console.log("never drawn?", name); }
console.log("bad", bad);
