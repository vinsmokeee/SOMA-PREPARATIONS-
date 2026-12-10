import random
from collections import Counter
src=open('new_pe_batch32.py').read().replace('\n_balance()\n','\n').replace('\ncheck_batch32()\n','\n')
ns={}; exec(src,ns); Q0=ns['Q']; BATCH=ns['BATCH']
def pos(k,x):
    rng=random.Random(f"{BATCH}-{k}-{x['stem'][:40]}"); o=list(x['opts']); r=o[x['ans']]; rng.shuffle(o); return o.index(r)
def dev(order):
    c=Counter(pos(k,Q0[i]) for k,i in enumerate(order)); return max(abs(c[j]-25) for j in range(4)),dict(sorted(c.items()))
base=list(range(100)); print(dev(base))
res=[]
# single move: take standalone question i (aptitude 25-49 or DI 50-74) and move it to the end of its section
for i in list(range(25,50))+list(range(50,75)):
    sec_end=49 if i<50 else 74
    o=base[:]; o.remove(i); o.insert(sec_end,i)
    res.append((dev(o)[0],i,dev(o)[1]))
res.sort(); print(res[:8])
secs=[(0,25),(25,50),(50,75),(75,100)]
best=(99,None,None)
# moves allowed: standalone questions (not in passage/loop blocks): English 5-14, apt 25-49, DI 50-74, Dz 85,86,95-99
allowed=list(range(5,15))+list(range(25,75))+[85,86,95,96,97,98,99]
for i in allowed:
    a,b=[s for s in secs if s[0]<=i<s[1]][0]
    for j in range(a,b):
        o=base[:]; o.remove(i); o.insert(j,i)
        d=dev(o)
        if d[0]<best[0]: best=(d[0],(i,j),d[1])
print(best)
regions=[range(5,15),range(25,50),range(50,75),range(95,100)]
def moves(o):
    for r in regions:
        for i in r:
            for j in r:
                if i!=j:
                    p=o[:]; x=p.pop(i); p.insert(j,x); yield (i,j),p
best=(99,)
for m1,o1 in moves(base):
    d1=dev(o1)[0]
    if d1>10: continue
    for m2,o2 in moves(o1):
        d=dev(o2)
        if d[0]<best[0]: best=(d[0],m1,m2,d[1],o2)
        if d[0]<=3: break
    if best[0]<=3: break
print(best[:4]); print(best[4])
