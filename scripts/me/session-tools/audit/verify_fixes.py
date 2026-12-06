import json,collections
bank={}
for l in open('bank.jsonl'):
    q=json.loads(l); bank[q['id']]=q
ver=json.load(open('merged.json'))
ok=[];bad=[]
def field_text(q,f):
    if f in ('stem','explanation','model_answer'): return q.get(f) or ''
    if f=='key_points': return json.dumps(q.get('key_points'),ensure_ascii=False)
    if f.startswith('option_'):
        L=f[-1]
        for o in q.get('opts') or []:
            if (o.get('l') or '').upper()==L: return o.get('b') or ''
        return None
    if f=='key': return 'KEY'
    return None
for i,r in ver.items():
    for fx in r.get('fix') or []:
        q=bank.get(i)
        if not q: bad.append((i,fx.get('f'),'noq')); continue
        f=fx.get('f'); t=field_text(q,f)
        if f=='key': ok.append((i,fx)); continue
        if f=='key_points' and isinstance(fx.get('new'),list) and not fx.get('old'):
            def tot(kp): return round(sum(float(p.get('marks') or 0) for p in kp),2)
            if tot(fx['new'])==tot(q.get('key_points') or []): ok.append((i,fx))
            else: bad.append((i,f,'kp-marks-change %s->%s'%(tot(q.get('key_points') or []),tot(fx['new']))))
            continue
        if t is None: bad.append((i,f,'nofield')); continue
        old=fx.get('old') or ''
        if f=='key_points' and old not in t:
            # agents may give the whole key_points list as old
            try:
                if json.loads(old)==q.get('key_points'): ok.append((i,fx)); continue
            except Exception: pass
        if old and old in t: ok.append((i,fx))
        else: bad.append((i,f,'old-not-found'))
print('fixes ok',len(ok),'bad',len(bad))
print(collections.Counter(b[2] for b in bad))
print(collections.Counter(fx['f'] if not fx['f'].startswith('option') else 'option' for _,fx in ok))
json.dump(ok,open('fix_ok.json','w'),ensure_ascii=False); json.dump(bad,open('fix_bad.json','w'))
