"""film.tpl + timings.json -> index.html (what HyperFrames renders). Run after voice.py or any edit to film.tpl."""
import json, math, re
T = json.load(open("timings.json")); src = open("film.tpl", encoding="utf8").read()
COL = {"C": ("#2b3533", 30), "H": ("#ffffff", 23), "O": ("#c8402b", 28)}

def polar(cx, cy, r, deg): return cx + r*math.cos(math.radians(deg)), cy + r*math.sin(math.radians(deg))
# Each molecule: atoms [(element, x, y)] and bonds [(i, j, order)]
def glucose(cx, cy):
    A, B = [], []
    def add(e, x, y, to=None):
        A.append((e, x, y))
        if to is not None: B.append((to, len(A)-1, 1))
        return len(A)-1
    ring = [add(e, *polar(cx, cy, 100, a)) for e, a in zip("OCCCCC", range(-30, 330, 60))]
    B += [(ring[i], ring[(i+1) % 6], 1) for i in range(6)]
    for k in range(1, 6):
        a = -30 + 60*k
        add("H", *polar(cx, cy, 163, a+22), ring[k])
        if k < 5:
            o = add("O", *polar(cx, cy, 185, a-10), ring[k]); add("H", *polar(cx, cy, 238, a-14), o)
        else:
            c = add("C", *polar(cx, cy, 190, a-8), ring[k])
            o = add("O", A[c][1]+82, A[c][2]-22, c); add("H", A[o][1]+48, A[o][2]+22, o)
            add("H", A[c][1]-34, A[c][2]-46, c); add("H", A[c][1]+16, A[c][2]-56, c)
    return A, B
def ethanol(x, y):
    A = [("C", x, y), ("C", x+92, y), ("O", x+176, y-30), ("H", x+226, y-2),
         ("H", x-54, y), ("H", x, y-56), ("H", x, y+56), ("H", x+92, y-56), ("H", x+92, y+56)]
    return A, [(0,1,1),(1,2,1),(2,3,1),(0,4,1),(0,5,1),(0,6,1),(1,7,1),(1,8,1)]
def co2(x, y): return [("O", x-76, y), ("C", x, y), ("O", x+76, y)], [(0,1,2),(1,2,2)]
def o2(x, y): return [("O", x-40, y), ("O", x+40, y)], [(0,1,2)]
def water(x, y): return [("O", x, y), ("H", x-50, y+36), ("H", x+50, y+36)], [(0,1,1),(0,2,1)]
def methane(x, y): return [("C", x, y), ("H", x-68, y), ("H", x+68, y), ("H", x, y-68), ("H", x, y+68)], [(0,i,1) for i in range(1,5)]
def octane(x, y):
    """C8H18, one of the molecules in petrol."""
    A = [("C", x+84*i, y) for i in range(8)]; B = [(i, i+1, 1) for i in range(7)]
    for i in range(8):
        for d in (-58, 58): A.append(("H", x+84*i, y+d)); B.append((i, len(A)-1, 1))
    for i, d in ((0, -58), (7, 58)): A.append(("H", x+84*i+d, y)); B.append((i, len(A)-1, 1))
    return A, B
def bonds(A, B):
    out = []
    for i, j, n in B:
        (_, x1, y1), (_, x2, y2) = A[i], A[j]; L = math.hypot(x2-x1, y2-y1); px, py = -(y2-y1)/L*7, (x2-x1)/L*7
        for s in ([0] if n == 1 else [-1, 1]):
            out.append(f'<line x1="{x1+s*px:.1f}" y1="{y1+s*py:.1f}" x2="{x2+s*px:.1f}" y2="{y2+s*py:.1f}"/>')
    return f'<g stroke="#7b8784" stroke-width="7">{"".join(out)}</g>'
def balls(A, extra=lambda i: ""):
    out = []
    for i, (e, x, y) in enumerate(A):
        f, r = COL[e]
        out.append(f'<g data-el="{e}"{extra(i)}><circle cx="{x:.1f}" cy="{y:.1f}" r="{r}" fill="{f}" stroke="#7b8784" stroke-width="{3 if e=="H" else 0}"/>'
                   f'<text x="{x:.1f}" y="{y+10:.1f}" text-anchor="middle" font-size="28" font-weight="600" fill="{"#17211f" if e=="H" else "#fff"}">{e}</text></g>')
    return "".join(out)
def join(mols):
    A, B = [], []
    for a, b in mols: n = len(A); A += a; B += [(i+n, j+n, o) for i, j, o in b]
    return A, B
def reaction(left, right, cue):
    """Left side drawn twice: one copy stays, the other's atoms fly to the products. cue(i) = when product atom i sets off."""
    (LA, LB), (RA, RB) = join(left), join(right)
    count = lambda A: sorted(a[0] for a in A)
    assert count(LA) == count(RA), "not balanced"
    pool = {e: [i for i, a in enumerate(RA) if a[0] == e] for e in "CHO"}
    def move(i):
        e, x, y = LA[i]; j = pool[e].pop(0); return f' class="atom" data-go="{cue(j)}" data-dx="{RA[j][1]-x:.1f}" data-dy="{RA[j][2]-y:.1f}"'
    return bonds(LA, LB) + balls(LA), balls(LA, move), RA, RB
GS, GF, PA, PB = reaction([glucose(430, 440)], [ethanol(1010, 310), ethanol(1010, 580), co2(1580, 310), co2(1580, 580)], lambda j: "7:splits")
MS, MF, WA, WB = reaction([methane(330, 460), o2(640, 360), o2(640, 560)], [co2(1300, 330), water(1180, 600), water(1430, 600)], lambda j: "7:The carbon" if j < 3 else "7:And the hydrogens")
# 100 molecules in the vessel, 15 of them ethanol, scattered evenly (7 and 100 are coprime)
eth = [(i*7+3) % 100 for i in range(15)]; wat = {41, 66}; dots, n = [], 0
for i in range(100):
    x, y = 262 + (i % 10)*50, 402 + (i//10)*50; go = ""
    if i in eth or i in wat: go = f' class="rise" data-dx="{1352+(n%6)*58-x}" data-dy="{610+(n//6)*58-y}"'; n += 1
    c = f'<circle{go} cx="{x}" cy="{y}" r="17" fill="#a9cbe2"/>' if i not in eth else f'<g{go} data-cy="{y}"><circle cx="{x}" cy="{y}" r="17" fill="#a9cbe2"/><circle class="turn" data-n="{eth.index(i)}" cx="{x}" cy="{y}" r="17" fill="#0f7a6c"/></g>'
    dots.append(c.replace('<circle class="rise"', f'<circle data-cy="{y}" class="rise"'))
parts = {"GLUCOSE": GS, "GFLY": GF, "PBONDS": bonds(PA, PB), "METHANE": MS, "MFLY": MF, "CBONDS": bonds(WA, WB[:2]), "WBONDS": bonds(WA, WB[2:]),
         "DOTS": "".join(dots), "TIMINGS": json.dumps(T, ensure_ascii=False), "DURATION": str(T["duration"])}
for s in T["scenes"]: src = src.replace(f'data-scene="{s["id"]}"', f'data-start="{s["start"]}" data-duration="{s["end"]-s["start"]:.3f}"')
for k, v in parts.items(): src = src.replace("{{"+k+"}}", v)
def mol(m):  # {{mol ethanol x y scale}}
    A, B = globals()[m[1]](0, 0); return f'<g transform="translate({m[2]} {m[3]}) scale({m[4]})">{bonds(A, B)}{balls(A)}</g>'
src = re.sub(r"\{\{mol (\w+) (\S+) (\S+) (\S+)\}\}", mol, src)
src = re.sub(r"_(\d+)_", r'<tspan class="sub">\1</tspan>', src); src = re.sub(r"\^([^^<]+)\^", r'<tspan class="sup">\1</tspan>', src)
assert "{{" not in src and "data-scene=" not in src
open("index.html", "w", encoding="utf8").write(src); print("index.html", len(src))
