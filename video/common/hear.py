"""Run in a lesson folder after voice.py: transcribes assets/voice.wav line by line and lists lines whose words differ from the script.
Needs whisper.cpp: WHISPER=/path/to/whisper-cli, MODEL=/path/to/ggml-small.en.bin. Spelling differences are normal; look for wrong words."""
import json, os, re, subprocess, sys, tempfile, difflib, soundfile as sf, numpy as np
from pick import listen
from digits import digits
T = json.load(open("timings.json"))["lines"]; w, sr = sf.read("assets/voice.wav", dtype="float32"); only = sys.argv[1:]
NUM = dict(zip("zero one two three four five six seven eight nine ten eleven twelve".split(), range(13)))
n = lambda s: [str(NUM.get(x, x)) for x in re.sub(r"[^a-z0-9 ]", "", re.sub(r"[-–—]", " ", s.lower())).split()]
def hear(L, groups):
    H = [""] * len(L)
    with tempfile.TemporaryDirectory() as tmp:  # one run of the model per group; short clips can use a smaller window
        for lo, hi, ctx in groups:
            I = [i for i, l in enumerate(L) if lo <= l["end"] - l["start"] < hi]; files = []
            for i in I:
                l = L[i]; a = w[int(max(0, l["start"] - .15) * sr):int((l["end"] + .15) * sr)]; a = np.concatenate([np.zeros(sr // 2, np.float32), a, np.zeros(sr, np.float32)]); f = f"{tmp}/{i}.wav"; files.append(f)
                subprocess.run(["ffmpeg", "-v", "error", "-y", "-f", "f32le", "-ar", str(sr), "-ac", "1", "-i", "-", "-ar", "16000", f], input=a.tobytes(), check=True)
            if lo >= 28:
                for i, h in zip(I, listen(files) if files else []): H[i] = h
                continue
            if files: subprocess.run([os.environ["WHISPER"], "-m", os.environ["MODEL"], "-t", "4", "-ac", str(ctx), "-nt", "-np", "-otxt", *files], capture_output=True)
            for i, f in zip(I, files): H[i] = open(f + ".txt").read().strip().replace("\n", " ")
    return H
SAME = [("k c", "kc"), ("p h", "ph"), ("any more", "anymore"), ("sulfur", "sulphur"), ("litres", "liters"), ("litre", "liter"), ("s l c", "slc"), ("i p a", "ipa"), ("metres", "meters")]  # spellings, not mistakes
def diff(l, h):
    A, B = n(l["text"]), n(h); d = [(" ".join(A[i:j]), " ".join(B[k:m])) for op, i, j, k, m in difflib.SequenceMatcher(None, A, B, autojunk=False).get_opcodes() if op != "equal"]
    return [(f"digits {digits(l['text'])}", digits(h))] * (digits(l["text"]) != digits(h)) + [x for x in d if not re.search(r"\d", x[1]) and x not in SAME]
L = [l for l in T if not only or any(l["text"].startswith(o) for o in only)]
C, R = "voice-cache/heard2.json", json.load(open("retakes.json")) if os.path.exists("retakes.json") else {}  # verdicts on takes already heard, so a retake only costs its own line
seen = json.load(open(C)) if os.path.exists(C) and not only else {}; key = lambda l: f'{next((v for k, v in R.items() if l["text"].startswith(k)), "")}|{l["text"]}'
for l in L:
    if seen.get(key(l)): print(seen[key(l)])
A = L = [l for l in L if key(l) not in seen]
H = hear(L, [(0, 8, 512), (8, 18, 1024), (18, 28, 1500), (28, 99, 1500)]); L = [l for l, h in zip(L, H) if only or diff(l, h)]
for l, h in zip(L, hear(L, [(0, 28, 1500), (28, 99, 1500)])):  # the small window mishears some lines, so hear the doubtful ones again in full
    d = diff(l, h)
    if d or only: seen[key(l)] = f"{l['text'][:60]} | " + "; ".join(f"{a or '-'} → {b or '-'}" for a, b in d); print(seen[key(l)], *(["|", h] if only else []))
if not only: json.dump({key(l): "" for l in A} | seen, open(C, "w"))
