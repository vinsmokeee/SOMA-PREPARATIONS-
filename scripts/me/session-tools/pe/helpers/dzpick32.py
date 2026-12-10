import json,glob,sys
S=sys.argv[1]
live='\n'.join(r['s'] for r in json.load(open(S+'/pestems_all.json')))
files='\n'.join(open(f).read() for f in glob.glob('scripts/past-papers/*.py'))
corpus=live+files
d=json.load(open(S+'/dzref/relations.json'))
for k in sys.argv[2:]:
    seen=set();out=[]
    for a,b in d[k]:
        key=tuple(sorted((a,b)))
        if key in seen: continue
        seen.add(key)
        if a in corpus or b in corpus: continue
        if len(a)>12 or len(b)>12: continue
        out.append(f'{a}={b}')
    print(k,len(out)); print('  '.join(out))
