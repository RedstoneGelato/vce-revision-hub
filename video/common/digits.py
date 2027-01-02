"""Do the numbers match? digits(text) turns every number in a line, spoken or written, into one string of digits, so "nought point two" and "0.2" both give 02.
Run in a lesson folder after voice.py (same WHISPER and MODEL settings as hear.py): hears every line that has a number in it and lists those where the digits differ."""
import re
U = {w: i for i, w in enumerate("zero one two three four five six seven eight nine ten eleven twelve thirteen fourteen fifteen sixteen seventeen eighteen nineteen".split())} | {"nought": 0, "naught": 0}
TENS = {w: 10 * i for i, w in enumerate("twenty thirty forty fifty sixty seventy eighty ninety".split(), 2)}; BIG = {"thousand": 1000, "million": 10 ** 6, "billion": 10 ** 9}
def digits(s):
    s = re.sub(r"(?<=[A-Za-z])0(?=\d)|(?<=[A-Za-z]\d)0(?=\d)", "o", s)  # N204 is N two O four
    s = re.sub(r"(?<=\d),(?=\d{3})", "", s.lower()); s = re.sub(r"(?<![\d])\.(?=\d)", "0.", s); s = re.sub(r"[₀-₉]", lambda m: str(ord(m[0]) - 0x2080), s)
    W = re.findall(r"\d+(?:\.\d+)?|[a-z]+", s); out, i = "", 0
    while i < len(W):
        w = W[i]
        if w[0].isdigit():
            if i + 1 < len(W) and W[i + 1] in BIG: w = str(round(float(w) * BIG[W[i + 1]])); i += 1
            out += w.replace(".", ""); i += 1; continue
        if w == "a" and i + 1 < len(W) and W[i + 1] in ("hundred", *BIG): w = "one"
        if w not in U and w not in TENS: i += 1; continue
        total = part = 0; last = None
        while i < len(W):  # one whole number in words
            w = "one" if W[i] == "a" and last is None else W[i]
            if w in TENS and last in (None, "hundred", "big", "and"): part += TENS[w]; last = "tens"
            elif w in U and (last in (None, "hundred", "big", "and") or last == "tens" and 0 < U[w] < 10): part += U[w]; last = "unit"
            elif w == "hundred" and last in ("unit", "tens"): part *= 100; last = "hundred"
            elif w in BIG and last in ("unit", "tens", "hundred"): total += part * BIG[w]; part = 0; last = "big"
            elif w == "and" and last in ("hundred", "big") and i + 1 < len(W) and (W[i + 1] in U or W[i + 1] in TENS): last = "and"
            else: break
            i += 1
        out += str(total + part)
        if i + 1 < len(W) and W[i] == "point" and (W[i + 1] in U or W[i + 1].isdigit()):
            i += 1
            while i < len(W) and (W[i] in U or W[i].isdigit()): out += str(U.get(W[i], W[i])); i += 1
    return out
if __name__ == "__main__":
    for a, b in [("nought point nought eight times two", "0.08 x 2"), ("ninety-six thousand, five hundred", "96,500"), ("fifteen hundred and sixty", "1560"), ("two thousand, eight hundred and seventy-seven", "2877"), ("C O two at seventeen fifteen", "CO2 at 1715"), ("a hundred and fourteen", "114"), ("one point three six", "1.36"), ("twenty-five, and ten", "25 and 10"), ("two, and three", "2 and 3"), ("one N two O four", "1N204"), ("zero's less than two", "0 is less than 2")]: assert digits(a) == digits(b), (a, digits(a), digits(b))
    import json, os, subprocess, sys, tempfile
    from pick import listen
    L = [l for l in json.load(open("timings.json"))["lines"] if digits(l["text"]).strip("1")]
    with tempfile.TemporaryDirectory() as tmp:
        F = []
        for i, l in enumerate(L): F.append(f"{tmp}/{i}.wav"); subprocess.run(["ffmpeg", "-v", "error", "-y", "-ss", str(max(0, l["start"] - .15)), "-t", str(l["end"] - l["start"] + .3), "-i", "assets/voice.wav", "-af", "adelay=500,apad=pad_dur=1", "-ar", "16000", "-ac", "1", F[-1]], check=True)
        n = 0
        for l, h in zip(L, listen(F)):
            if digits(l["text"]) != digits(h): n += 1; print(f"{digits(l['text'])} -> {digits(h)}\n   WANT {l['text']}\n   HEARD {h.strip()}")
    print(len(L), "lines with numbers,", n, "differ")
