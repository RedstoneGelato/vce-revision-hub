import json,glob,sys
T=json.load(open("timings.json")); end=float(sys.argv[1]) if len(sys.argv)>1 else T["duration"]
s=open("film.html.tpl").read()
for k,v in {"DURATION":f"{end:.3f}","TIMINGS":json.dumps(T,ensure_ascii=False),"SCENES":"".join(f'<script src="{f}"></script>\n' for f in ["assets/art.js", *sorted(glob.glob("assets/scenes*.js"))])}.items(): s=s.replace("{{"+k+"}}",v)
open("index.html","w").write(s)
