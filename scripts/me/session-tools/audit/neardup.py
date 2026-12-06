import json, re, collections, hashlib, itertools
rows=[json.loads(l) for l in open('bank.jsonl')]
def text(r): return re.sub(r'\s+',' ',(r['stem'] or '').lower()+' || '+' | '.join(sorted((o['b'] or '').lower() for o in (r['opts'] or []))))
def stemtext(r):
    s=(r['stem'] or '').lower()
    s=re.sub(r'^(bcse \d{4}, )?(part ii, question \d+\.|section b, case \d+\.|question \d+:|case study \d+:?)\s*','',s)
    return re.sub(r'\s+',' ',s)
def sh(s,k=5): return {s[i:i+k] for i in range(max(1,len(s)-k+1))}
H=[int(hashlib.md5(str(i).encode()).hexdigest()[:8],16) for i in range(48)]
def mh(S): return [min((hash(x)^h)&0xffffffff for x in S) for h in H] if S else [0]*48
units=collections.defaultdict(list)
for r in rows: units[(r['paper'],r['grp'],r['spec'],r['cat'])].append(r)
pairs=[]
for u,L in units.items():
    sigs=[]; sets=[]
    for r in L:
        S=sh(stemtext(r)+' || '+' | '.join(sorted((o['b'] or '').lower() for o in (r['opts'] or [])))); sets.append(S); sigs.append(mh(S))
    buckets=collections.defaultdict(list)
    for i,sg in enumerate(sigs):
        for b in range(12): buckets[(b,tuple(sg[b*4:b*4+4]))].append(i)
    cand=set()
    for v in buckets.values():
        if 1<len(v)<60:
            for a,b in itertools.combinations(v,2): cand.add((a,b))
    for a,b in cand:
        A,B=sets[a],sets[b]; j=len(A&B)/len(A|B)
        if j>=0.80 and len(stemtext(L[a]))>25:
            ra,rb=L[a],L[b]
            # different passage positions of same group are expected to share the case text
            if ra['passage_group'] and ra['passage_group']==rb['passage_group']: continue
            pairs.append(dict(j=round(j,3),unit=u,a=ra['id'],b=rb['id'],oa=ra['o'],ob=rb['o'],ya=ra['source_year'],yb=rb['source_year'],ta=ra['t'],
                              sa=ra['stem'][:160],sb=rb['stem'][:160]))
json.dump(pairs,open('neardup.json','w'),ensure_ascii=False)
c=collections.Counter((p['oa'],p['ob']) for p in pairs); print(len(pairs)); print(c.most_common())
print(collections.Counter(round(p['j'],1) for p in pairs))
