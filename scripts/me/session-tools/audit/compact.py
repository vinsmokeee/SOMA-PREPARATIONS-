import json,collections,re
rows=[json.loads(l) for l in open('bank.jsonl')]
rows=[r for r in rows if r['o']!='current_affairs']  # CA is not ME syllabus bank
def L(o): return 'ABCDEFGH'[o['p']-1] if isinstance(o.get('p'),int) and o['p']>0 else o.get('l')
out=[]
seen_pass={}
for r in rows:
    d={'id':r['id'],'t':r['t'],'o':r['o'][:4],'st':r['st'][:4],'u':'/'.join(x for x in (r['paper'],r['grp'],r['spec'],r['cat']) if x),'y':r['source_year'],'m':r['marks']}
    s=r['stem'] or ''
    d['s']=s
    if r['image_url']: d['img']=1
    if r['opts']:
        d['op']=[( '*' if o['c'] else '')+(o['b'] or '') for o in sorted(r['opts'],key=lambda o:o.get('p') or 0)]
    if r['explanation']: d['x']=r['explanation']
    if r['model_answer']: d['ma']=r['model_answer']
    if r['key_points']: d['kp']=r['key_points']
    if r['alternative_answers']: d['alt']=r['alternative_answers']
    out.append(d)
# dedupe repeated passage text: replace long common prefix shared within passage_group
grp=collections.defaultdict(list)
for r,d in zip(rows,out):
    if r['passage_group']: grp[r['passage_group']].append(d)
for g,L2 in grp.items():
    if len(L2)<2: continue
    import os
    pre=os.path.commonprefix([x['s'] for x in L2])
    if len(pre)>200:
        L2[0]['shared']=pre
        for x in L2:
            x['s']=x['s'][len(pre):]; x['g']=g[:8]
        for x in L2[1:]: x['s']='[shared text as in group '+g[:8]+'] '+x['s']
json.dump(out,open('compact.json','w'),ensure_ascii=False)
tot=sum(len(json.dumps(d,ensure_ascii=False)) for d in out); print(len(out),tot/1e6)
c=collections.Counter(); 
for d in out: c[(d['o'],d['u'].split('/')[0])]+=len(json.dumps(d,ensure_ascii=False))
for k,v in c.most_common(): print(k,round(v/1e6,2))
