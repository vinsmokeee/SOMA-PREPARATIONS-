"""Read every PE question live and compare with what the check meant to save. Writes changes.csv (before/after)."""
import json, glob, csv, subprocess, collections, re
from concurrent.futures import ThreadPoolExecutor
R={x['id']:x for x in json.load(open('all.json'))}; V={v['id']:v for f in glob.glob('out/*.json') for v in json.load(open(f))}
ids=sorted(R); ch=[ids[i:i+500] for i in range(0,len(ids),500)]
def get(c):
    s="select q.id,q.stem,q.explanation,q.flagged,q.status::text st,q.ai_review->'mcq_check'->>'checked' ck,(select json_agg(json_build_object('l',o.label,'b',o.body,'c',o.is_correct) order by o.position) from question_options o where o.question_id=q.id) o from questions q where q.id in ("+','.join("'%s'"%i for i in c)+")"
    for _ in range(4):
        p=subprocess.run(['python3','/tmp/run.py',s],capture_output=True,text=True)
        try: return json.loads(p.stdout)
        except Exception: import time; time.sleep(5)
    raise SystemExit(p.stdout[:300]+p.stderr[-300:])
with ThreadPoolExecutor(3) as e: L={x['id']:x for c in e.map(get,ch) for x in c}
bad=collections.Counter(); W=[]
for i,x in R.items():
    l,v=L.get(i),V[i]; 
    if not l: bad['missing']+=1; continue
    key=v.get('new_key') or next(o['label'] for o in x['opts'] if o['correct']); no={o['label']:o['body'] for o in (v.get('new_options') or [])}
    exp={o['label']:no.get(o['label'],o['body']) for o in x['opts']}
    t={'one key':sum(o['c'] for o in l['o'])==1,'key':[o['l'] for o in l['o'] if o['c']]==[key],'options':{o['l']:o['b'].strip() for o in l['o']}=={k:b.strip() for k,b in exp.items()},
       'distinct':len({o['b'].strip() for o in l['o']})==len(l['o']),'stem':l['stem']==(v.get('new_stem') or x['stem']),'expl':(l['explanation'] or '')==(v.get('new_explanation') or x['explanation'] or ''),
       'flag':l['flagged']==(v['verdict']=='flag'),'status':l['st']==x['status'],'stamp':v['verdict']=='ok' or l['ck']=='2026-12-22','notes':'batch notes' not in (l['explanation'] or '')}
    for k,ok in t.items():
        if not ok: bad[k]+=1; print(k,i,v['verdict'],x['flagged'],l['flagged'])
    if v['verdict']!='ok':
        f=lambda os:' | '.join(f"{a}: {b}" for a,b in os)
        W.append([i,x['section'],x['origin'],v['verdict'],next(o['label'] for o in x['opts'] if o['correct']),key,x['stem'] if v.get('new_stem') else '',v.get('new_stem') or '',f((o['label'],o['body']) for o in x['opts']) if no else '',f(exp.items()) if no else '',(x['explanation'] or '') if v.get('new_explanation') else '',v.get('new_explanation') or '',v.get('note') or ''])
with open('changes.csv','w',newline='') as f:
    w=csv.writer(f); w.writerow('id section origin verdict old_key new_key old_stem new_stem old_options new_options old_explanation new_explanation note'.split()); w.writerows(sorted(W,key=lambda r:(r[1],r[3],r[0])))
print(len(L),'read; problems',dict(bad),'; rows',len(W),'; flagged live',sum(l['flagged'] for l in L.values()),collections.Counter(l['st'] for l in L.values()), '; two-option',sum(len(l['o'])==2 for l in L.values()))
