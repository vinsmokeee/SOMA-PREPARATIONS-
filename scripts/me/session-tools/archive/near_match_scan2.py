import sys, json, runpy, difflib, os
S=os.environ['S']; d=runpy.run_path(sys.argv[1]); thr=float(sys.argv[2])
live=[r['s'] for r in json.load(open(f"{S}/spstems.json")) if r['spec']==d['SPECIALISATION']]
for x in d['Q']:
    st=x['stem'].split('\n')[-1][:200].lower() if x['type']=='passage' else x['stem'][:200].lower()
    best=max(live,key=lambda r: difflib.SequenceMatcher(None,st,(r.split('\n')[-1] if r.startswith('Case') else r)[:200].lower()).ratio())
    rr=difflib.SequenceMatcher(None,st,(best.split('\n')[-1] if best.startswith('Case') else best)[:200].lower()).ratio()
    if rr>thr: print(round(rr,2),x['key'],'|',st[:80],'||',best[:100].replace('\n',' '))
