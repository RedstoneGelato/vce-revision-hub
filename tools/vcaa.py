# Refresh official VCAA material: python3 -I tools/vcaa.py
# Writes content/vcaa.json (study design links, key knowledge, exam and report links) and merges
# VCAA glossary wording into content/glossary.json. Exams and study designs are linked, not copied.
import html, io, json, re, time, urllib.error, urllib.request, zipfile, datetime
from concurrent.futures import ThreadPoolExecutor

ROOT = __file__.rsplit("/tools/", 1)[0]
SITE = "https://www.vcaa.vic.edu.au"
EXAMS = SITE + "/assessment/vce/examination-specifications-past-examinations-and-examination-reports/"
SDS = SITE + "/curriculum/vce-curriculum/vce-study-designs/"
SUBJ = {  # key: (exam page, study design page, unit headings in the study design, glossary source)
    "chem": ("chemistry", "chemistry/chemistry", {"12": ["Unit 1:", "Unit 2:"], "34": ["Unit 3:", "Unit 4:"]}, "Terms used in this study"),
    "eng": ("english-language", "english-language/english-language", {"12": ["Unit 1:", "Unit 2:"], "34": ["Unit 3:", "Unit 4:"]}, "Linguistic terms and theories used in this study"),
    "acc": ("accounting", "accounting/accounting", {"12": ["Unit 1:", "Unit 2:"], "34": ["Unit 3:", "Unit 4:"]}, "Characteristics of the study"),
    "meth": ("mathematical-methods", "mathematical-methods/vce-mathematical-methods",
             {}, None),  # maths study design formulas are embedded objects that do not survive as text, so its dot points are linked, not shown
    "gen": ("general-mathematics", "general-mathematics/vce-general-mathematics",
            {}, None),
}
COMMAND_TERMS = SITE + "/sites/default/files/Documents/exams/GlossaryofCommandTerms_0.docx"
OLDEST = 2017  # exams from previous study designs older than this are left out

def get(url, tries=5):
    req = urllib.request.Request(url, headers={"User-Agent": "Mozilla/5.0 (study-site link refresher)"})
    try:
        with urllib.request.urlopen(req, timeout=60) as r: return r.read()
    except urllib.error.HTTPError as e:  # the site's firewall answers bursts with 403: wait and retry
        if e.code != 403 or tries <= 1: raise
        time.sleep(20); return get(url, tries - 1)

def fix(href):  # VCAA pages mix relative, CMS-host and broken "https://sites/..." links; all files live under /sites/default/files/
    i = href.find("sites/default/files/")
    return SITE + "/" + href[i:] if i >= 0 else (SITE + href if href.startswith("/") else href)

def tokens(page):  # ("a", label, href) | ("h", heading, "") | ("t", text, "") in page order
    s = re.sub(r"<(script|style)[^>]*>.*?</\1>", " ", page, flags=re.S)
    s = s[s.find("<main"):] if "<main" in s else s
    out, clean = [], lambda x: re.sub(r"\s+", " ", html.unescape(re.sub(r"<[^>]+>", " ", x))).strip()
    for m in re.finditer(r'<a\b[^>]*href="([^"]+)"[^>]*>(.*?)</a>|<(h[1-6]|button)\b[^>]*>(.*?)</\3>|>([^<>]+)<', s, flags=re.S):
        if m.group(1): out.append(("a", clean(m.group(2)), html.unescape(m.group(1))))
        elif m.group(3): out.append(("h", clean(m.group(4)), ""))
        elif clean(m.group(5)) and "{" not in m.group(5): out.append(("t", clean(m.group(5)), ""))
    return [t for t in out if t[1] or t[0] == "a"]

def label(t): return re.sub(r"\s*\((PDF|DOCX|DOC)[^)]*\)\s*$", "", t).strip()

def exams(page):
    specs, years, mode, year = [], {}, "spec", None
    for k, t, h in tokens(page):
        if k != "a" and "relating to the current" in t: mode = "cur"
        elif k != "a" and "relating to previous" in t: mode = "old"
        elif k != "a" and re.fullmatch(r"(19|20)\d\d", t): year = int(t)
        elif k == "a" and "sites/default/files/" in h and not re.search(r"transcript|answer sheet", t, re.I):
            t = label(t)
            if mode == "spec": specs.append({"t": t, "u": fix(h)}); continue
            y = int(m.group(1)) if (m := re.match(r"((?:19|20)\d\d)", t)) else year
            if y and (mode == "cur" or y >= OLDEST):
                years.setdefault((y, mode == "cur"), []).append({"t": t, "u": fix(h)})
    return specs, [{"y": y, "cur": cur, "items": it} for (y, cur), it in sorted(years.items(), key=lambda x: (-x[0][0], not x[0][1]))]

def paras(docx):  # [(style, text)] with Word and equation text in document order
    x = zipfile.ZipFile(io.BytesIO(docx)).read("word/document.xml").decode("utf8")
    out = []
    for p in re.findall(r"<w:p[ >].*?</w:p>", x, flags=re.S):
        st = re.search(r'<w:pStyle w:val="([^"]+)"', p)
        t = html.unescape("".join(re.findall(r"<(?:w|m):t(?:\s[^>]*)?>([^<]*)</(?:w|m):t>", p))).strip()
        if t: out.append((st.group(1) if st else "", re.sub(r"\s+", " ", t)))
    return out

lvl = lambda st: int(m.group(1)) if (m := re.match(r"VCAAHeading(\d)", st)) else 0

def units(ps, heads):  # [{t: area of study, o: outcome, kk: [[group, [dot points]]]}]
    res, inside, aos, grp, skip, want_title, unit = [], False, None, None, False, False, ""
    for st, t in ps:
        L = lvl(st)
        if L == 1: inside = any(t.startswith(h) for h in heads); aos = None; unit = t.split(":")[0]; continue
        if not inside: continue
        if L == 2:
            aos = None
            if t.startswith("Area of Study"):
                aos = {"t": (unit + " · " if len(heads) > 1 else "") + t, "o": "", "kk": []}; res.append(aos); want_title = True; grp, skip = None, False
            continue
        if aos is None: continue
        if L == 3 and want_title: aos["t"] += ": " + t; want_title = False; continue
        if L and t.startswith("Outcome"): continue
        if L:
            skip = "skill" in t.lower() or "context" in t.lower()
            grp = None if skip else ["" if t == "Key knowledge" else t, []]
            if grp: aos["kk"].append(grp)
            continue
        if t.startswith("On completion") and not aos["o"]: aos["o"] = t; continue
        if grp and not skip and "bullet" in st.lower(): grp[1].append(("– " if "level2" in st.lower() else "") + t)
    for a in res: a["kk"] = [g for g in a["kk"] if g[1]]
    return res

def glossary(ps, start, key):
    i = next(k for k, (st, t) in enumerate(ps) if lvl(st) and t.strip() == start)
    stop, out = lvl(ps[i][0]), []
    for st, t in ps[i + 1:]:
        if lvl(st) and lvl(st) <= stop: break
        if key == "chem":
            m = re.match(r"([A-Z][A-Za-z ’'-]{2,40}): (.{20,})", t)
            if m and not m.group(1).startswith("Goal"): out.append([m.group(1), m.group(2)])
            elif out and "level2" in st.lower(): out[-1][1] += ("; " if out[-1][1].endswith(":") is False else " ") + t
        elif lvl(st) >= (4 if key == "acc" else 3): out.append([re.sub(r"^The ", "", t).strip(), ""])
        elif out and not lvl(st): out[-1][1] = (out[-1][1] + " " + t).strip()
    # skip guidance that points at a table or runs to pages: it is not a definition
    return [[t[0].upper() + t[1:], d] for t, d in out if d and len(d) < 1200 and "following table" not in d]

def command_terms(ps):
    rows, it = [], iter([t for st, t in ps if "tablecondensed" in st and "heading" not in st.lower()])
    for t in it: rows.append([t[0].upper() + t[1:], next(it)])
    return rows

def main():
    today = datetime.date.today().isoformat()
    out, gl_new = {"fetched": today, "commandTerms": SITE + "/assessment/vce/glossary-command-terms", "subjects": {}}, []
    for key, (ex, sd, heads, glo) in SUBJ.items():
        specs, years = exams(get(EXAMS + ex).decode("utf8"))
        sdp = get(SDS + sd).decode("utf8")
        doc = next((t, fix(h)) for k, t, h in tokens(sdp) if k == "a" and h.endswith(".docx") and "Study Design" in t)
        ps = paras(get(doc[1]))
        period = next((ps[k + 1][1] for k, (st, t) in enumerate(ps) if lvl(st) and t == "Accreditation period"), "")
        out["subjects"][key] = {"sd": {"t": label(doc[0]), "u": doc[1], "page": SDS + sd, "period": period}, "examPage": EXAMS + ex,
                                "specs": specs, "exams": years, "units": {u: units(ps, h) for u, h in heads.items()}}
        if glo: gl_new += [{"t": t, "d": d, "s": key, "src": f"{label(doc[0])}, “{glo}”"} for t, d in glossary(ps, glo, key)]
        print(key, len(specs), "spec links;", sum(len(y["items"]) for y in years), "exam links;", {u: len(a) for u, a in out["subjects"][key]["units"].items()}, "areas of study")
    gl_new += [{"t": t, "d": d, "s": "cmd", "src": "VCAA Glossary of command terms"} for t, d in command_terms(paras(get(COMMAND_TERMS)))]

    links = [l["u"] for s in out["subjects"].values() for l in [s["sd"]] + s["specs"] + [i for y in s["exams"] for i in y["items"]]]
    def ok(u):  # only a 404/410 counts as broken: the site's firewall answers bursts of requests with 403
        for n in range(3):
            try: return urllib.request.urlopen(urllib.request.Request(u, method="HEAD", headers={"User-Agent": "Mozilla/5.0"}), timeout=60).status == 200
            except urllib.error.HTTPError as e:
                if e.code in (404, 410): return False
            except Exception: pass
            time.sleep(2 + 3 * n)
        return True
    with ThreadPoolExecutor(3) as pool: bad = [u for u, good in zip(links, pool.map(ok, links)) if not good]
    print(len(links), "links checked;", len(bad), "broken", bad[:5])
    for s in out["subjects"].values():  # drop links that do not resolve
        s["specs"] = [l for l in s["specs"] if l["u"] not in bad]
        for y in s["exams"]: y["items"] = [l for l in y["items"] if l["u"] not in bad]
        s["exams"] = [y for y in s["exams"] if y["items"]]
    with open(ROOT + "/content/vcaa.json", "w") as f: json.dump(out, f, ensure_ascii=False, indent=1); f.write("\n")

    # Official wording replaces our study-note wording for the same term; new terms are added.
    norm = lambda t: re.sub(r"s$", "", re.sub(r"ies$", "y", re.sub(r"\s*\(.*\)|^the |’|'", "", t.lower()).strip()))
    path = ROOT + "/content/glossary.json"; g = json.load(open(path)); idx = {(e["s"], norm(e["t"])): e for e in g}
    added = replaced = 0
    for e in gl_new:
        old = idx.get((e["s"], norm(e["t"])))
        if old: replaced += old.get("src") != e["src"]; old.update(d=e["d"], src=e["src"])
        else: g.append(e); idx[(e["s"], norm(e["t"]))] = e; added += 1
    with open(path, "w") as f: json.dump(g, f, ensure_ascii=False, indent=1); f.write("\n")
    print(f"glossary: {replaced} entries now use VCAA wording, {added} VCAA terms added, {len(g)} total")

if __name__ == "__main__": main()
