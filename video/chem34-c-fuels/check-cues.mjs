// lists cues whose words are not in the script, and highlights whose target is never drawn
import fs from "fs"; const T=JSON.parse(fs.readFileSync("timings.json")),ids={P:"pool",F:"fuel",O:"fossil",R:"renewable",B3:"three",M:"ferment",ML:"moles",D:"distil",N:"energy",CB:"carbon",X:"tradeoffs",Q:"answer",Z:"recap"};let bad=0;
for(const f of fs.readdirSync("assets").filter(f=>/^scenes/.test(f))){const s=fs.readFileSync("assets/"+f,"utf8");const chk=(id,c)=>{const i=c.indexOf(":"),n=+(i<0?c:c.slice(0,i)),w=i<0?"":c.slice(i+1),l=T.lines[T.scenes.find(x=>x.id===id).line+n];if(!l||!l.text.includes(w)){bad++;console.log(f,id,c,"|",l?.text)}};
for(const[k,id]of Object.entries(ids))for(const m of s.matchAll(new RegExp(`(?<![\\w.])${k}\\("(\\d[^"]*)"`,"g")))chk(id,m[1]);for(const m of s.matchAll(/say\("(\w+)", "([^"]*)", "([^"]*)"/g)){chk(m[1],m[2])}}
console.log("bad",bad)
