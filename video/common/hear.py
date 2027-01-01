"""Run in a lesson folder after voice.py: transcribes assets/voice.wav line by line and lists lines whose words differ from the script.
Needs whisper.cpp: WHISPER=/path/to/whisper-cli, MODEL=/path/to/ggml-small.en.bin. Spelling differences are normal; look for wrong words."""
import json, os, re, subprocess, sys, tempfile, difflib, soundfile as sf, numpy as np
T = json.load(open("timings.json"))["lines"]; w, sr = sf.read("assets/voice.wav", dtype="float32"); only = sys.argv[1:]
NUM = dict(zip("zero one two three four five six seven eight nine ten eleven twelve".split(), range(13)))
n = lambda s: [str(NUM.get(x, x)) for x in re.sub(r"[^a-z0-9 ]", "", re.sub(r"[-–—]", " ", s.lower())).split()]
L = [l for l in T if not only or any(l["text"].startswith(o) for o in only)]; H = [""] * len(L)
with tempfile.TemporaryDirectory() as tmp:  # one run of the model for each group of similar length: short clips need a smaller window, which is several times faster
    for lo, hi, ctx in [(0, 8, 512), (8, 18, 1024), (18, 28, 1500)]:
        I = [i for i, l in enumerate(L) if lo <= l["end"] - l["start"] < hi]; files = []
        for i in I:
            l = L[i]; a = w[int(max(0, l["start"] - .15) * sr):int((l["end"] + .15) * sr)]; a = np.concatenate([np.zeros(sr // 2, np.float32), a, np.zeros(sr, np.float32)]); f = f"{tmp}/{i}.wav"; files.append(f)
            subprocess.run(["ffmpeg", "-v", "error", "-y", "-f", "f32le", "-ar", str(sr), "-ac", "1", "-i", "-", "-ar", "16000", f], input=a.tobytes(), check=True)
        if files: subprocess.run([os.environ["WHISPER"], "-m", os.environ["MODEL"], "-t", "4", "-ac", str(ctx), "-nt", "-np", "-otxt", *files], capture_output=True)
        for i, f in zip(I, files): H[i] = open(f + ".txt").read().strip().replace("\n", " ")
for l, h in zip(L, H):
    A, B = n(l["text"]), n(h); d = [(" ".join(A[i:j]), " ".join(B[k:m])) for op, i, j, k, m in difflib.SequenceMatcher(None, A, B, autojunk=False).get_opcodes() if op != "equal"]
    d = [x for x in d if not re.search(r"\d", x[1])]
    if only: print("HEARD", h)
    if d: print(l["text"][:60], "|", "; ".join(f"{a or '-'} → {b or '-'}" for a, b in d))
