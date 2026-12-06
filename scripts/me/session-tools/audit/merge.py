import json,glob,collections,sys
# chunk ids
chunk_ids=[]
for f in sorted(glob.glob('chunks/c*.jsonl')):
    if f.endswith('c058.jsonl'): pass
    for l in open(f):
        l=l.strip()
        if l: chunk_ids.append(json.loads(l)['id'])
allids=set(chunk_ids)
ver={}
bad=0
for f in sorted(glob.glob('out/c*.jsonl')):
    for l in open(f):
        l=l.strip()
        if not l: continue
        try: r=json.loads(l)
        except Exception: bad+=1; continue
        i=r.get('id')
        if i in allids: r['_src']=f; ver[i]=r   # last wins
# overrides (prefix ids)
pref=collections.defaultdict(list)
for i in allids: pref[i[:8]].append(i)
for l in open('overrides.jsonl'):
    l=l.strip()
    if not l: continue
    o=json.loads(l); o['id']=o.get('id') or o['id_prefix']; o['of']=o.get('of') or o.get('of_prefix'); ids=pref.get(o['id'][:8],[])
    for i in ids:
        r=ver.setdefault(i,{'id':i})
        r['v']=o['v']
        if o.get('of'): r['of']=(pref.get(o['of'][:8]) or [o['of']])[0]
        r.setdefault('note',''); r['note']+=' [override %s]'%o.get('src','')
missing=allids-set(ver)
c=collections.Counter(r.get('v') for r in ver.values())
print('chunk ids',len(allids),'verdicts',len(ver),'missing',len(missing),'badlines',bad)
print(dict(c))
json.dump(ver,open('merged.json','w'),ensure_ascii=False)
json.dump(sorted(missing),open('missing.json','w'))
