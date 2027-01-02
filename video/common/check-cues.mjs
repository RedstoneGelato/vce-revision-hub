// Run in a lesson folder: checks that every script loads, then lists cues whose words are not in the script, and highlights whose target is never named.
import fs from "fs"; import vm from "vm";
const T = JSON.parse(fs.readFileSync("timings.json")), art = fs.readFileSync("common/art.js", "utf8"), src = fs.readdirSync("assets").filter(f => /^scenes.*js$/.test(f)).map(f => fs.readFileSync("assets/" + f, "utf8")).join("\n"); let bad = 0;
// load the scripts in one shared scope, as the page does, with a canvas that does nothing
const nul = new Proxy(function () {}, { get: (_, k) => k === Symbol.toPrimitive ? () => 1 : k === "width" ? 100 : nul, set: () => true, apply: () => nul, construct: () => nul });
const box = vm.createContext({ document: nul, Path2D: nul, console, T });
vm.runInContext("const clock = 0, tl = 0", box); // names the page uses itself
const chem = fs.readdirSync("assets").some(f => /^scenes.*js$/.test(f) && fs.readFileSync("assets/" + f, "utf8").split("\n")[0].includes("chem.js"));
for (const f of ["common/stage.js", "common/art.js", ...(chem ? ["common/chem.js"] : []), ...fs.readdirSync("assets").filter(f => /^scenes.*js$/.test(f)).sort().map(f => "assets/" + f)]) try { vm.runInContext(fs.readFileSync(f, "utf8"), box, { filename: f }); } catch (e) { bad++; console.log("does not load:", f, e.message); }
const chk = (id, c) => { const [, n, w = ""] = c.match(/^(\d+):?(.*)$/), s = T.scenes.find(x => x.id === id), l = s && T.lines[s.line + +n]; if (!l || !l.text.includes(w)) { bad++; console.log(id, c, "|", l?.text); } };
for (const [, k, id] of src.matchAll(/([A-Z]\w*) = (?:q|\(q[^)]*\)) => at\("(\w+)", q\)/g)) for (const m of src.matchAll(new RegExp(`(?<![\\w.])${k}\\(((?:[^"()]|"[^"]*")*)\\)`, "g"))) for (const [, c] of m[1].matchAll(/"(\d+(?::[^"]*)?)"/g)) chk(id, c); // every cue in the brackets, so a choice of two counts too
for (const [, id, c, name] of src.matchAll(/say\("(\w+)", "([^"]*)", "([^"]*)"/g)) { chk(id, c); if ((src + art).split(`"${name}"`).length < 3 && !/\d$|^[a-z][A-Z]$/.test(name)) console.log("never drawn?", name); }
// cues inside the drawings of deep("id", ...) chapters only run when they are drawn, so look them up in the text here
for (const b of src.split(/(?=\bdeep\("\w+")/).slice(1)) { const id = b.match(/^deep\("(\w+)"/)[1]; for (const m of b.split(/\n(?=[{\s]*(?:const|shot|opener)\b)/)[0].matchAll(/"(\d+:[^\s"][^"]*)"/g)) chk(id, m[1]); }
console.log("bad", bad);
