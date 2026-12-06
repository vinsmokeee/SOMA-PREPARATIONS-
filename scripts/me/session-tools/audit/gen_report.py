import json,csv,re,sys
from collections import Counter,defaultdict
A='/tmp/audit/'
bank={json.loads(l)['id']:json.loads(l) for l in open(A+'bank.jsonl')}
ver=json.load(open(A+'merged.json'))
fx=json.load(open(A+'fix_all.json'))
applied=set(json.load(open(A+'applied_ids.json'))) if len(sys.argv)>1 else set()
fxby=defaultdict(list)
for x in fx: fxby[x['id']].append(x)
ids=[i for i in ver if i in bank]
out=A+'report/'
# findings csv (everything that is not ok)
with open(out+'findings.csv','w',newline='') as f:
    w=csv.writer(f)
    w.writerow(['question_id','status','origin','paper','group','specialisation','category','type','verdict','issue_types','finding','evidence','duplicate_of','fix_prepared','fix_applied'])
    for i in sorted(ids,key=lambda i:(bank[i]['paper'],bank[i]['spec'] or '',ver[i]['v'],i)):
        v=ver[i]
        if v['v']=='ok' and not fxby.get(i): continue
        q=bank[i]
        nonmeta=[x for x in fxby.get(i,[]) if x['src']!='meta']
        w.writerow([i,q['st'],q['o'],q['paper'],q['grp'] or '',q['spec'] or '',q['cat'] or '',q['t'],v['v'],' '.join(v.get('c') or []),
            v.get('note','') if v['v']!='img' else 'Picture question: the figure could not be seen, so the answer was not checked',
            str(v.get('ev','') or ''),v.get('of','') or '',
            '; '.join(sorted({x['f'] for x in fxby.get(i,[])})), 'yes' if i in applied else ''])
st=Counter(ver[i]['v'] for i in ids)
pub=Counter(ver[i]['v'] for i in ids if bank[i]['st']=='published')
paper=defaultdict(Counter)
for i in ids: paper[bank[i]['paper']][ver[i]['v']]+=1
cat=defaultdict(Counter)
for i in ids:
    for k in ver[i].get('c') or []: cat[ver[i]['v']][k]+=1
json.dump({'total':len(ids),'verdicts':st,'published':pub,'papers':{p:dict(c) for p,c in paper.items()},'cats':{k:dict(c) for k,c in cat.items()},
  'origin':Counter(bank[i]['o'] for i in ids),'status':Counter(bank[i]['st'] for i in ids),
  'fix_ids':len(fxby),'fix_count':len(fx),'fix_src':Counter(x['src'].split()[0].split('(')[0] for x in fx),
  'err_fixed':sum(1 for i in ids if ver[i]['v']=='error' and any(x['src']!='meta' for x in fxby.get(i,[])))},open(out+'stats.json','w'),indent=1)
print(st, len(ids))
