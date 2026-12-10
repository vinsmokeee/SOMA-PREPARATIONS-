import random, itertools
from collections import Counter
src=open('new_pe_batch32.py').read().replace('\n_balance()\n','\n').replace('\ncheck_batch32()\n','\n')
ns={}; exec(src,ns); Q0=ns['Q']; BATCH=ns['BATCH']
for k,x in enumerate(Q0):
    if k in (15,20,80,87,90): print(k,x['sec'],x['topic'])
G=[list(range(15,20)),list(range(20,25)),list(range(80,85)),list(range(87,90)),list(range(90,95))]
def pos(k,x):
    rng=random.Random(f"{BATCH}-{k}-{x['stem'][:40]}"); o=list(x['opts']); r=o[x['ans']]; rng.shuffle(o); return o.index(r)
R=random.Random(1); best=None
for t in range(20000):
    order=list(range(100)); perms=[]
    for g in G:
        p=g[:]; R.shuffle(p); perms.append(p)
        for a,b in zip(g,p): order[a]=b
    c=Counter(pos(k,Q0[order[k]]) for k in range(100)); dev=max(abs(c[i]-25) for i in range(4))
    if best is None or dev<best[0]: best=(dev,[[q-g[0] for q in p] for g,p in zip(G,perms)],dict(sorted(c.items())))
    if dev<=2: break
print(best)
