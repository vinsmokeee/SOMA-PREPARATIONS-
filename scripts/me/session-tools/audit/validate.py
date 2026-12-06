import json,glob,os
tot=0;bad=[]
for f in sorted(glob.glob('chunks/c*.jsonl')):
    n=os.path.basename(f); o='out/'+n
    if not os.path.exists(o): continue
    ids=[json.loads(l)['id'] for l in open(f)]
    got=[]
    for l in open(o):
        l=l.strip()
        if not l: continue
        try: got.append(json.loads(l))
        except Exception as e: bad.append((n,'badjson',l[:80]))
    gi=[g.get('id') for g in got]
    miss=set(ids)-set(gi); extra=set(gi)-set(ids)
    if miss or extra or len(gi)!=len(set(gi)): bad.append((n,len(ids),len(gi),len(miss),len(extra),len(gi)-len(set(gi))))
    tot+=len(set(gi)&set(ids))
print('covered',tot); [print(b) for b in bad]
