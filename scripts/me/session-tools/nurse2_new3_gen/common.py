import random
def fmt(x):
    if isinstance(x, float):
        if abs(x-round(x))<1e-9: return str(int(round(x)))
        return ("%.2f"%x).rstrip("0").rstrip(".")
    return str(x)
def mk(rng, stem, correct, wrongs, exp):
    c = fmt(correct); w = []
    for x in wrongs:
        x = fmt(x)
        if x != c and x not in w: w.append(x)
    assert len(w) >= 3, (stem, c, wrongs)
    opts = w[:3] + [c]
    rng.shuffle(opts)
    return (stem, opts, "abcd"[opts.index(c)], exp)
def near(rng, v, step, n=3, lo=0, integer=True):
    """plausible wrong values around v"""
    cands = []
    for d in (1,-1,2,-2,3,-3,4,-4,5):
        x = v + d*step
        if x >= lo and x != v: cands.append(x)
    rng.shuffle(cands)
    return cands[:n+2]
