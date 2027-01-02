"""The voice: Chatterbox with the accent of voice-ref.wav. Each spoken line is cached in <lesson>/voice-cache/, so only edited lines are spoken again.
Run as a program to record every line still missing from the lesson folders given: python common/speaker.py video/chem34-*/ ; WORKERS (4) of them run at once."""
import ctypes, gc, hashlib, json, os, re, sys, time
SEED, EXPRESS = 7, 0.5  # EXPRESS: 0.25 is flat; above about 0.6, or with exclamation marks in the script, it over-acts
REF = os.path.join(os.path.dirname(os.path.abspath(__file__)), "voice-ref.wav"); model, THREADS = None, 4
def load():
    """8-bit weights and bf16 in the sound stage: about twice as fast on a CPU, with the same voice match, pitch and words as the full model."""
    global model, torch
    import torch
    torch.set_num_threads(THREADS)
    from chatterbox.tts import ChatterboxTTS
    model = ChatterboxTTS.from_pretrained(device="cpu"); model.prepare_conditionals(REF, exaggeration=EXPRESS)
    model.t3.tfmr = torch.ao.quantization.quantize_dynamic(model.t3.tfmr, {torch.nn.Linear}, dtype=torch.qint8)
    est = model.s3gen.flow.decoder.estimator; full = est.forward
    def half(*a, **k):
        with torch.autocast("cpu", dtype=torch.bfloat16): return full(*a, **k).float()
    est.forward = half
    gc.collect(); ctypes.CDLL("libc.so.6").malloc_trim(0)  # hand back the full-size weights, or four recorders do not fit in 16 GB
def pieces(text, most=170):
    """A long line is spoken a few sentences at a time: past about 15 seconds the voice starts to repeat and drop phrases. The last three retakes (seeds over 40) go one sentence at a time: a sentence that fails in its paragraph often works alone."""
    if len(text) < 1.4 * most: return [text]
    out = [""]
    for q in re.split(r"(?<=[.?]) +", text):
        if out[-1] and (len(out[-1]) + len(q) > most or q.startswith("Part ")) and len(out[-1]) > 40: out.append("")
        out[-1] = (out[-1] + " " + q).strip()
    if len(out) > 1 and len(out[-1]) < 25: last = out.pop(); out[-1] += " " + last
    return out
def cached(text, seed, folder="."): return f"{folder}/voice-cache/" + hashlib.sha1(f"{text}|{seed}|{EXPRESS}".encode()).hexdigest()[:16] + ".wav"
def speak(text, seed=SEED, folder="."):  # the voice says "leeter" well, and "litre" sometimes as "lighter"
    import soundfile as sf
    f = cached(text, seed, folder)
    if not os.path.exists(f):
        if model is None: load()
        torch.manual_seed(seed); os.makedirs(os.path.dirname(f), exist_ok=True); a = time.time()
        w = torch.cat([x for p in pieces(text, 170 if seed < 40 else 0) for x in (model.generate(re.sub(r"\blitre(s?)\b", r"leeter\1", p), exaggeration=EXPRESS, cfg_weight=0.45), torch.zeros(1, int(.35 * model.sr)))][:-1], 1)
        sf.write(f + ".part", w[0].numpy(), model.sr, format="WAV"); os.replace(f + ".part", f); print(round(w.shape[1]/model.sr, 1), "s in", round(time.time()-a), text[:60], flush=True)
    return sf.read(f, dtype="float32")
def retakes(folder="."):  # retakes.json: {"start of a line": another seed}
    p = f"{folder}/retakes.json"; return json.load(open(p)) if os.path.exists(p) else {}
def seed_for(text, R): return next((v for p, v in R.items() if text.startswith(p)), SEED)
def spoken(row): return re.sub(r"\{([^|]*)\|[^}]*\}", r"\1", re.sub(r"\s*\([\d.]+\)$", "", row.strip()))
def missing(folders):
    """(line, seed, folder) for every line with no recording yet, in order"""
    out = []
    for folder in folders:
        R = retakes(folder)
        for row in open(f"{folder}/script.txt", encoding="utf8"):
            if row.strip() and row[0] != "#": t = spoken(row); out.append((t, seed_for(t, R), folder))
    return [x for x in out if not os.path.exists(cached(*x))]
if __name__ == "__main__":
    todo, n, THREADS = missing(sys.argv[1:]), int(os.environ.get("WORKERS", 4)), 1
    if todo:
        load()
        for k in range(n):  # the workers share one copy of the model; each takes every n-th line
            if os.fork() == 0:
                for x in todo[k::n]: speak(*x)
                os._exit(0)
        while True:
            try: os.wait()
            except ChildProcessError: break
