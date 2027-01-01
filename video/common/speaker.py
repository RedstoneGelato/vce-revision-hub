"""The voice: Chatterbox with the accent of voice-ref.wav. Each spoken line is cached in <lesson>/voice-cache/, so only edited lines are spoken again.
Run as a program to record every line still missing from the lesson folders given: python common/speaker.py video/chem34-*/ ; WORKERS (4) of them run at once."""
import ctypes, fcntl, gc, hashlib, json, os, re, sys, time, soundfile as sf, torch
SEED, EXPRESS = 7, 0.5  # EXPRESS: 0.25 is flat; above about 0.6, or with exclamation marks in the script, it over-acts
REF = os.path.join(os.path.dirname(os.path.abspath(__file__)), "voice-ref.wav"); model = None
def load():
    """8-bit weights and bf16 in the sound stage: about twice as fast on a CPU, with the same voice match, pitch and words as the full model."""
    global model
    with open("/tmp/chatterbox-load.lock", "w") as lock:  # one at a time: loading needs 4 GB
        fcntl.flock(lock, fcntl.LOCK_EX)
        from chatterbox.tts import ChatterboxTTS
        model = ChatterboxTTS.from_pretrained(device="cpu"); model.prepare_conditionals(REF, exaggeration=EXPRESS)
        model.t3.tfmr = torch.ao.quantization.quantize_dynamic(model.t3.tfmr, {torch.nn.Linear}, dtype=torch.qint8)
        est = model.s3gen.flow.decoder.estimator; full = est.forward
        def half(*a, **k):
            with torch.autocast("cpu", dtype=torch.bfloat16): return full(*a, **k).float()
        est.forward = half
        gc.collect(); ctypes.CDLL("libc.so.6").malloc_trim(0)  # hand back the full-size weights, or four recorders do not fit in 16 GB
def cached(text, seed, folder="."): return f"{folder}/voice-cache/" + hashlib.sha1(f"{text}|{seed}|{EXPRESS}".encode()).hexdigest()[:16] + ".wav"
def speak(text, seed=SEED, folder="."):
    f = cached(text, seed, folder)
    if not os.path.exists(f):
        if model is None: load()
        torch.manual_seed(seed); os.makedirs(os.path.dirname(f), exist_ok=True); a = time.time()
        w = model.generate(text, exaggeration=EXPRESS, cfg_weight=0.45)
        sf.write(f + ".part", w[0].numpy(), model.sr, format="WAV"); os.replace(f + ".part", f); print(round(w.shape[1]/model.sr, 1), "s in", round(time.time()-a), text[:60], flush=True)
    return sf.read(f, dtype="float32")
def retakes(folder="."):  # retakes.json: {"start of a line": another seed}
    p = f"{folder}/retakes.json"; return json.load(open(p)) if os.path.exists(p) else {}
def seed_for(text, R): return next((v for p, v in R.items() if text.startswith(p)), SEED)
def spoken(row): return re.sub(r"\{([^|]*)\|[^}]*\}", r"\1", re.sub(r"\s*\([\d.]+\)$", "", row.strip()))
if __name__ == "__main__":
    torch.set_num_threads(1); todo = []
    for folder in sys.argv[1:]:
        R = retakes(folder); os.makedirs(f"{folder}/voice-cache", exist_ok=True)
        for row in open(f"{folder}/script.txt", encoding="utf8"):
            if row.strip() and row[0] != "#": t = spoken(row); s = seed_for(t, R); todo.append((t, s, folder))
    todo = [x for x in todo if not os.path.exists(cached(*x))]
    if todo:
        load()
        for k in range(int(os.environ.get("WORKERS", 4))):  # the workers share one copy of the model; each takes every 4th line
            if os.fork() == 0:
                for x in todo[k::int(os.environ.get("WORKERS", 4))]: speak(*x)
                os._exit(0)
        while True:
            try: os.wait()
            except ChildProcessError: break
