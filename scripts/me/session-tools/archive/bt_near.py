import json,re,difflib,sys
S=sys.argv[1]
live=[x['s'] for x in json.load(open(S+'/spstems.json')) if x['spec']=='biotechnology']
d=json.load(open(S+'/t3_2015a/json/Biotech.json'))
def toks(s): return set(re.findall(r'[a-z0-9]{3,}',s.lower()))
items=[('MCQ %d'%m['n'], m['stem']+' '+' '.join(m['opts'])) for m in d['mcq']]
txt=open(S+'/t3_2015a/txt/Biotech.txt').read()
p2=txt[txt.index('PART II'):]
for chunk in re.split(r'\n\s*(?=\d\.\s|[a-f]\.\s{2,})',p2):
    if len(chunk)>60: items.append(('W',chunk))
for name,s in items:
    t=toks(s); best=[]
    for L in live:
        lt=toks(L)
        if not t: continue
        sc=len(t&lt)/len(t)
        r=difflib.SequenceMatcher(None,s.lower()[:200],L.lower()[:200]).ratio()
        best.append((max(sc,r),sc,r,L))
    best.sort(reverse=True)
    b=best[0]
    print(f'{name} {b[1]:.2f} {b[2]:.2f} | {s[:70]!r}\n      -> {b[3][:120]!r}')
