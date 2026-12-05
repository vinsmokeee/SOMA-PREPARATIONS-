import random, math
R = random.Random(20261205)
def f(n):
    if isinstance(n, float):
        if abs(n-round(n)) < 1e-9: n = int(round(n))
        else: return ("%.2f" % n).rstrip("0").rstrip(".")
    return f"{n:,}" if isinstance(n, int) and abs(n) >= 10000 else str(n)
def mk(key, topic, stem, correct, wrongs, exp):
    opts = [str(correct)]
    for w in wrongs:
        w = str(w)
        if w not in opts: opts.append(w)
    assert len(opts) >= 4, (key, opts)
    opts = opts[:4]
    R.shuffle(opts)
    return dict(key=key, topic=topic, stem=stem, opts=opts, ans="ABCD"[opts.index(str(correct))], exp=exp)
