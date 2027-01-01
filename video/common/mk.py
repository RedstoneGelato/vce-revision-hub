"""Run in a lesson folder, after voice.py: timings.json + assets/scenes*.js -> index.html. The film's title is the first line of script.txt."""
import json, glob, os, shutil, sys
T = json.load(open("timings.json")); end = float(sys.argv[1]) if len(sys.argv) > 1 else T["duration"]
s = open(os.path.join(os.path.dirname(__file__), "film.html.tpl")).read()
if os.path.islink("common"): os.unlink("common")
def whole(a, b): shutil.copyfile(a, f"{b}.{os.getpid()}"); os.replace(f"{b}.{os.getpid()}", b)  # two previews may run at once: never leave half a file
shutil.copytree(os.path.join(os.path.dirname(os.path.abspath(__file__)), "assets"), "common", dirs_exist_ok=True, copy_function=whole)  # a copy: the renderer does not follow links
scenes = sorted(glob.glob("assets/scenes*.js"))
scripts = ["common/art.js", *(["common/chem.js"] if any("chem.js" in open(f).readline() for f in scenes) else []), *scenes]  # a film asks for chem.js in the first line of a scene file
for k, v in {"TITLE": open("script.txt").readline()[2:].strip(), "DURATION": f"{end:.3f}", "TIMINGS": json.dumps(T, ensure_ascii=False), "SCENES": "".join(f'<script src="{f}"></script>\n' for f in scripts)}.items(): s = s.replace("{{" + k + "}}", v)
open(f"index.html.{os.getpid()}", "w").write(s); os.replace(f"index.html.{os.getpid()}", "index.html")
