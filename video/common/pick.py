"""Run in a lesson folder after hear.py: for each line the transcription doubts, records other takes (seeds 5, 21, 33, then 47, 58, 71), keeps the one whose words match the script best and writes retakes.json.
Same WHISPER and MODEL settings as hear.py. Run voice.py and hear.py again afterwards."""
import difflib, json, os, re, subprocess, sys, tempfile
import speaker
from digits import differ
SAY = {"+": " plus ", "%": " percent ", "=": " equals ", "×": " times ", "÷": " over ", "°": " degrees ", "→": " ", "&": " and "}
SAME = [("isation", "ization"), ("ise", "ize"), ("ising", "izing"), ("our", "or"), ("practise", "practice"), ("litre", "liter"), ("metre", "meter"), ("grey", "gray"), ("millilitres", "ml"), ("mils", "ml"), ("anymore", "any more"), ("setup", "set up")]
DIGIT = dict(zip("zero one two three four five six seven eight nine ten eleven twelve".split(), range(13)))
NEG = set("not never no cant dont wont isnt doesnt didnt arent wasnt couldnt wouldnt havent hasnt without".split())
TWINS = [set(x.split()) for x in ("chlorine chloride", "bromine bromide", "iodine iodide", "fluorine fluoride", "sulfate sulfite sulfide", "nitrate nitrite nitride", "ammonia ammonium", "anode cathode", "oxidation reduction", "oxidised reduced", "oxidising reducing", "endothermic exothermic", "ester ether")]  # one letter away from a different chemical or the opposite idea
def norm(s):
    s = re.sub(r"[-−](?=\d)", " minus ", s.lower())
    for a, b in SAY.items(): s = s.replace(a, b)
    s = re.sub(r"\bnumber (?=(one|two|three|four|five|six|seven|eight|nine|ten)\b)", "", s)  # heard as "1."
    s = re.sub(r"(?<=[a-z])(?=\d)|(?<=\d)(?=[a-z])", " ", re.sub(r"[^a-z0-9 ]", "", re.sub(r"[-–—/]", " ", s)))
    return [str(DIGIT.get(x, x)) for x in re.sub(r"\b([b-hj-z]) (?=[b-z]\b)", r"\1", s).split()]  # N O is heard as NO, C R two as Cr2
def flat(s):
    s = s.replace(" ", "")
    for a, b in SAME: s = s.replace(a.replace(" ", ""), b.replace(" ", ""))
    return s
def score(text, heard):
    """0 when the words match; roughly the number of wrong letters otherwise. Numbers are compared digit by digit."""
    A, B, v = norm(text), norm(heard), 9 * bool(differ(text, heard))  # a wrong or repeated number
    for op, i, j, k, m in difflib.SequenceMatcher(None, A, B, autojunk=False).get_opcodes():
        a, b = " ".join(A[i:j]), " ".join(B[k:m])
        if op != "equal" and len(NEG & set(A[i:j])) != len(NEG & set(B[k:m])): v += 9  # a lost or added "not" turns the sentence round
        if op == "equal" or re.search(r"\d", b) or flat(a) == flat(b) or (not b and not set(A[i:j]) - {"plus", "minus", "equals", "over", "times", "percent"}): continue
        if any(t & set(a.split()) and (t - set(a.split())) & set(b.replace("sulph", "sulf").split()) for t in TWINS): v += 9
        r = difflib.SequenceMatcher(None, flat(a), flat(b)).ratio(); v += 0 if r > .84 else max(len(flat(a)), len(flat(b))) * (1 - r)
        if r < .7 and len(flat(b)) > 3 and set(B[k:m]) <= set(A): v += 8  # it said other words of the same line: "reduction is loss" for "reduction is gain", or a phrase twice
    return v
def halves(f):
    """Whisper hears 30 seconds at most, so a longer clip is cut at its quietest moment near the middle."""
    import numpy as np, soundfile as sf
    w, sr = sf.read(f, dtype="float32")
    if len(w) < 29 * sr: return [f]
    k = sr // 5; mid = range(len(w) * 2 // 5, len(w) * 3 // 5, sr // 50); c = min(mid, key=lambda i: float(np.abs(w[i - k:i + k]).sum())); pad = np.zeros(sr, np.float32); out = [f + ".a.wav", f + ".b.wav"]
    for o, x in zip(out, (w[:c], w[c:])): sf.write(o, np.concatenate([pad[:sr // 2], x, pad]), sr)
    return out
def listen(files):
    parts = [halves(f) for f in files]; subprocess.run([os.environ["WHISPER"], "-m", os.environ["MODEL"], "-t", "4", "-nt", "-np", "-otxt", *sum(parts, [])], capture_output=True)
    return [" ".join(open(p + ".txt").read().replace("\n", " ").strip() for p in P) for P in parts]
def rate(lines, seed, tmp):
    F = []
    for i, t in enumerate(lines): f = f"{tmp}/{seed}-{i}.wav"; F.append(f); subprocess.run(["ffmpeg", "-v", "error", "-y", "-i", speaker.cached(t, seed), "-af", "adelay=500,apad=pad_dur=1", "-ar", "16000", "-ac", "1", f], check=True)
    return [score(t, h) for t, h in zip(lines, listen(F))] if F else []
def record(jobs):
    jobs = [x for x in jobs if not os.path.exists(speaker.cached(*x))]
    if not jobs: return
    if speaker.model is None: speaker.THREADS = 1; speaker.load()
    for k in range(4):
        if os.fork() == 0: [speaker.speak(*x) for x in jobs[k::4]]; os._exit(0)
    while True:
        try: os.wait()
        except ChildProcessError: break
if __name__ == "__main__":
    R = speaker.retakes(); seen = json.load(open("voice-cache/heard2.json")); now = [speaker.spoken(r) for r in open("script.txt", encoding="utf8") if r.strip() and r[0] != "#"]
    doubt = [t for t in now if seen.get(f"{next((v for k, v in R.items() if t.startswith(k)), '')}|{t}")]
    with tempfile.TemporaryDirectory() as tmp:
        best = {t: (s, speaker.seed_for(t, R)) for t in doubt for s in rate([t], speaker.seed_for(t, R), tmp)}
        for seed in (5, 21, 33, 47, 58, 71):  # the last three only for lines that still sound clearly wrong
            L = [t for t in doubt if best[t][0] > (1 if seed < 40 else 4)]; record([(t, seed) for t in L])
            for t, s in zip(L, rate(L, seed, tmp)): best[t] = min(best[t], (s, seed), key=lambda x: x[0])
    for t, (s, seed) in best.items():
        if seed != speaker.seed_for(t, R): k = next((t[:n] for n in range(24, len(t) + 1) if sum(x.startswith(t[:n]) for x in now) == 1), t); R = {p: v for p, v in R.items() if not t.startswith(p)}; R[k] = seed; print("take", seed, k)
        if s > 1: print(f"still unsure ({s:.0f}): {t[:90]}")
    json.dump(R, open("retakes.json", "w"), indent=1)
