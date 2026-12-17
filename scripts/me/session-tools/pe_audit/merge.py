import json,glob,collections,os
B={json.loads(l)['id']:json.loads(l) for l in open('bank.jsonl')}
V={}
for f in sorted(glob.glob('out/*.jsonl')):
    for l in open(f):
        l=l.strip()
        if not l: continue
        try: d=json.loads(l)
        except Exception: print('BAD',f,l[:80]); continue
        d['chunk']=os.path.basename(f)[:-6]; V[d['id']]=d
c=collections.Counter(d['v'] for d in V.values()); print(len(V),c)
json.dump([d for d in V.values() if d['v']!='ok'],open('flags.json','w'),ensure_ascii=False,indent=0)
for d in V.values():
    if d['v'] in('error','potential','review'):
        r=B.get(d['id'],{}); print(d['v'][:4],d['chunk'],d['id'][:8],r.get('st','')[:4],r.get('o','')[:4],'|',d.get('c'),d.get('note','')[:150])
