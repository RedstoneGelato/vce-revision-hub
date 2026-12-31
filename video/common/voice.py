"""Chatterbox narration: script.txt -> assets/voice.wav, assets/captions.vtt, timings.json.
Run in a lesson folder: python ../common/voice.py [number of scenes]. Each spoken line is cached in voice-cache/, so only edited lines are spoken again."""
import hashlib, json, os, re, sys, numpy as np, soundfile as sf, torch
GAP, SCENE_GAP, LEAD, SEED = 0.3, 0.45, 0.6, 7
EXPRESS = 0.5  # 0.25 is flat; above about 0.6, or with exclamation marks in the script, it over-acts
REF, LIMIT = os.path.join(os.path.dirname(os.path.abspath(__file__)), "voice-ref.wav"), int(sys.argv[1]) if len(sys.argv) > 1 else 99
model = None
def speak(text, seed=SEED):
    global model
    key = hashlib.sha1(f"{text}|{seed}|{EXPRESS}".encode()).hexdigest()[:16]; f = f"voice-cache/{key}.wav"
    if not os.path.exists(f):
        if model is None:
            from chatterbox.tts import ChatterboxTTS
            model = ChatterboxTTS.from_pretrained(device="cpu")
        torch.manual_seed(seed); os.makedirs("voice-cache", exist_ok=True)
        w = model.generate(text, audio_prompt_path=REF, exaggeration=EXPRESS, cfg_weight=0.45)
        sf.write(f, w[0].numpy(), model.sr); print(text[:60], round(w.shape[1]/model.sr, 1), "s", flush=True)
    return sf.read(f, dtype="float32")
RETAKE = json.load(open("retakes.json")) if os.path.exists("retakes.json") else {}  # {"start of a line": another seed}
ts = lambda t: f"{int(t//3600):02}:{int(t//60)%60:02}:{t%60:06.3f}"
audio, scenes, lines, cues, t, sr = [], [], [], [], 0.0, 24000
def silence(s):
    global t
    audio.append(np.zeros(round(s*sr), np.float32)); t += round(s*sr)/sr
def sentences(text, a, t):
    """Each sentence's place in the text and its start/end, found from the longest quiet run near where the full stop should fall."""
    win = sr//100; quiet = np.abs(a[:len(a)//win*win]).reshape(-1, win).max(1) < 0.02
    runs, s = [], None
    for i, q in enumerate([*quiet, False]):
        if q and s is None: s = i
        elif not q and s is not None: runs.append((s, i)); s = None
    ends = [m.end() for m in re.finditer(r"[.?!] ", text)]
    # best in-order choice of one pause per full stop: long, close to its share of the text, and leaving at least 0.04 s a character
    best = {-1: (0, [])}
    for x in ends:
        fit = lambda r: abs((r[0]+r[1])/2 - x/len(text)*len(quiet)) - 4*(r[1]-r[0])
        best = {i: min(((c + fit(r) + (500 if r[0] - (p[-1][1] if p else 0) < 4*(x - (ends[len(p)-1] if p else 0)) else 0), p + [r])
                        for k_, (c, p) in best.items() if k_ < i), key=lambda q: q[0])
                for i, r in enumerate(runs) if r[0] > 15 and any(k_ < i for k_ in best)}
    out, at, start = [], 0, 0.0
    for e_, (s, e) in zip(ends, min(best.values(), key=lambda q: q[0])[1]):
        out.append({"at": at, "len": e_-at, "start": round(t+start, 3), "end": round(t+s/100, 3)}); at, start = e_, e/100
    return out + [{"at": at, "len": len(text)-at, "start": round(t+start, 3), "end": round(t+len(a)/sr, 3)}]
silence(LEAD); os.makedirs("assets", exist_ok=True)
for row in open("script.txt", encoding="utf8"):
    row = row.strip()
    if not row or row.startswith("# "): continue
    if row.startswith("## "):
        if len(scenes) == LIMIT: break
        if scenes: silence(SCENE_GAP)
        scenes.append({"id": row[3:], "start": 0 if not scenes else round(t - 0.35, 3), "line": len(lines)}); continue
    m = re.search(r"\s*\(([\d.]+)\)$", row); pause = float(m[1]) if m else 0
    row = row[:m.start()] if m else row
    say = re.sub(r"\{([^|]*)\|[^}]*\}", r"\1", row); show = re.sub(r"\{[^|]*\|([^}]*)\}", r"\1", row)
    a, sr = speak(say, next((v for p, v in RETAKE.items() if say.startswith(p)), SEED))
    on = np.flatnonzero(np.abs(a) > 0.01); a = a[max(0, on[0]-600):on[-1]+2400].astype(np.float32)
    d = len(a)/sr; lines.append({"text": say, "start": round(t, 3), "end": round(t+d, 3), "sentences": sentences(say, a, t)})
    # captions: one per sentence or group of short ones, long ones in even parts of up to about 80 characters
    shown = re.split(r"(?<=[.?!]) ", show); assert len(shown) == len(lines[-1]["sentences"]), show
    groups = []
    for text, s in zip(shown, lines[-1]["sentences"]):  # short neighbours share a caption
        if groups and len(groups[-1][0]) + len(text) < 75 and min(len(groups[-1][0]), len(text)) < 32: groups[-1] = (groups[-1][0] + " " + text, {**groups[-1][1], "end": s["end"]})
        else: groups.append((text, s))
    for text, s in groups:
        k_ = -(-len(text)//80); parts, words = [""], text.split()
        for w in words:
            if len(parts) < k_ and len(parts[-1]) + len(w)/2 > len(text)/k_: parts.append("")
            parts[-1] = f"{parts[-1]} {w}".strip()
        u, step = s["start"], (s["end"]-s["start"])/sum(map(len, parts))
        for p in parts: cues.append((u, u+step*len(p), p)); u += step*len(p)
    audio.append(a); t += d; silence(GAP + pause)
for a, b in zip(scenes, scenes[1:]): a["end"] = b["start"]
scenes[-1]["end"] = round(t, 3)
w = np.concatenate(audio); w *= 0.89/np.abs(w).max()
sf.write("assets/voice.wav", w, sr)
open("assets/captions.vtt", "w", encoding="utf8").write("WEBVTT\n\n" + "\n".join(f"{ts(a)} --> {ts(b)}\n{p}\n" for a, b, p in cues))
json.dump({"duration": round(t, 3), "scenes": scenes, "lines": lines}, open("timings.json", "w"), indent=1)
print(f"{t:.1f}s"); [print(s["id"], s["start"], s["end"]) for s in scenes]
