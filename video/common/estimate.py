"""Run in a lesson folder: estimated timings.json from script.txt, so scenes can be previewed before the voice exists. voice.py replaces it."""
import re,json
t=.6;sc=[];ln=[]
for r in open('script.txt',encoding='utf8'):
    r=r.strip()
    if not r or r.startswith('# '): continue
    if r.startswith('## '):
        if sc: t+=.45
        sc.append({"id":r[3:],"start":0 if not sc else round(t-.35,3),"line":len(ln)}); continue
    m=re.search(r"\s*\(([\d.]+)\)$",r); p=float(m[1]) if m else 0; r=r[:m.start()] if m else r
    say=re.sub(r"\{([^|]*)\|[^}]*\}",r"\1",r); s0=t; ss=[]; at=0
    for e in [m.end() for m in re.finditer(r"[.?!] ",say)]+[len(say)]:
        d=(e-at)*.0605; ss.append({"at":at,"len":e-at,"start":round(t,3),"end":round(t+d-.2,3)}); t+=d; at=e
    ln.append({"text":say,"start":round(s0,3),"end":round(t-.2,3),"sentences":ss}); t+=.3+p
for a,b in zip(sc,sc[1:]): a["end"]=b["start"]
sc[-1]["end"]=round(t,3); json.dump({"duration":round(t,3),"scenes":sc,"lines":ln},open('timings.json','w')); print(t,[(s['id'],s['start']) for s in sc])
