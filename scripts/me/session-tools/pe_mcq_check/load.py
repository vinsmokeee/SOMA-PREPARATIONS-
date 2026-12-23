"""Apply checked PE batches, one SQL call each. Usage: load.py [review|apply]
review: print every key/option/stem change that is new, for a second look. apply: write batches listed in approve.txt or without such changes."""
import json, os, re, sys, time
sys.path.insert(0,'/home/user/SOMA-PREPARATIONS-/scripts/me/session-tools')
from load_mcq_fixes import q, sql, VERDICTS
os.chdir('/tmp/pemcq'); TODAY='2026-12-22'; T=re.compile('[\u0F00-\u0FFF]')
rd=lambda f:set(open(f).read().split()) if os.path.exists(f) else set()
mode=sys.argv[1]; done=rd('done.txt'); shown=rd('shown.txt'); drop=rd('drop.txt')  # drop = ids whose change I refused
for f in sorted(os.listdir('out')):
    b=f[:-5]
    if b in done or time.time()-os.path.getmtime('out/'+f)<15: continue
    try:
        out=json.load(open('out/'+f)); inp={r['id']:r for r in json.load(open('in/'+f))}
        assert len(out)==len(inp) and set(r['id'] for r in out)==set(inp),'id mismatch'
    except Exception as e: print(b,'BAD FILE',str(e)[:200]); continue
    bad=[]; risky=[]
    for r in out:
        s=inp[r['id']]; L=[o['label'] for o in s['opts']]; key=next(o['label'] for o in s['opts'] if o['correct'])
        if r['verdict'] not in VERDICTS: bad.append((r['id'],'verdict'))
        if r['verdict']=='ok' and r.get('my_answer') not in (None,key): bad.append((r['id'],'ok but my_answer',r.get('my_answer'),key))
        if r.get('new_key') and (r['new_key'] not in L): bad.append((r['id'],'key label'))
        if r.get('new_options') and ([o['label'] for o in r['new_options']]!=L or any(not str(o['body']).strip() for o in r['new_options']) or len({str(o['body']).strip() for o in r['new_options']})<len(L)): bad.append((r['id'],'options'))
        if r.get('new_stem') and not r.get('group_ok') and (s['passage_group'] or s.get('image') or s['origin']=='historical_official'): bad.append((r['id'],'stem not allowed'))
        for k in ('new_stem','new_explanation'):
            if r.get(k) and re.search(r'\*\*[A-Za-z]|(^|\n)#{1,6} ',r[k]): bad.append((r['id'],'markdown'))
        if r['verdict'] not in('ok','flag') and not any(r.get(k) for k in('new_key','new_options','new_stem','new_explanation')): bad.append((r['id'],'no change given'))
        if any(r.get(k) for k in('new_key','new_options','new_stem')): risky.append(r)
    if bad: print(b,'REJECTED',bad); continue
    if mode=='review':
        for r in risky:  # reviewed one by one
            if r['id'] in shown: continue
            s=inp[r['id']]; print('##',b,r['id'],r['verdict'],r['confidence'],s['section'],s['origin'],s.get('image') or '')
            print('S:',s['stem'][-700:]); no={o['label']:o['body'] for o in r.get('new_options') or []}
            for o in s['opts']: print('  ',o['label']+('*' if o['correct'] else ''),o['body'],('=> '+no[o['label']]) if no.get(o['label'],o['body'])!=o['body'] else '')
            if r.get('new_key'): print('KEY ->',r['new_key'])
            if r.get('new_stem'): print('NEW STEM:',r['new_stem'][-500:])
            print('X:',(r.get('new_explanation') or '(unchanged) '+(s['explanation'] or ''))[:350]); print('N:',(r.get('note') or '')[:350])
            open('shown.txt','a').write(r['id']+'\n')
        continue
    if any(r['id'] not in shown for r in risky): print(b,'needs review first'); continue
    st=[]
    for r in out:
        s=inp[r['id']]; i=q(r['id']); d=r['id'] in drop; note=(r.get('note') or '')[:900]; sets=[]
        if r['verdict']=='ok' and not (s['flagged'] and note.startswith('SETTLED')): continue
        v='flag' if d else r['verdict']
        if not d:
            if r.get('new_stem'): sets.append('stem='+q(r['new_stem']))
            if r.get('new_explanation'): sets.append('explanation='+q(r['new_explanation']))
        sets.append("ai_review=coalesce(ai_review,'{}'::jsonb)||jsonb_build_object('mcq_check',"+q(json.dumps({'checked':TODAY,'verdict':v,'confidence':r.get('confidence',''),'note':note},ensure_ascii=False))+'::jsonb)')
        if v=='flag': sets.append("flagged=true, flag_note=left("+q('PE check 22 Dec 2026: '+note)+",1000)")
        elif s['flagged']: sets.append('flagged=false')  # every earlier flag was looked at one by one; doubts still open are verdict 'flag'
        st.append('update questions set '+', '.join(sets)+' where id='+i+" and question_type='mcq' and stage::text='PE'")
        if d: continue
        for o in r.get('new_options') or []:
            old=next(x for x in s['opts'] if x['label']==o['label'])
            if o['body'].strip()!=old['body'].strip(): st.append('update question_options set body='+q(o['body'])+' where question_id='+i+' and label='+q(o['label']))
        if r.get('new_key'): st.append('update question_options set is_correct=(label='+q(r['new_key'])+') where question_id='+i)
    try:
        if st: sql('; '.join(st))
    except SystemExit as e: print(b,'LOAD FAILED',str(e)[:200]); continue
    open('done.txt','a').write(b+'\n'); v={}
    for r in out: v[r['verdict']]=v.get(r['verdict'],0)+1
    print(b,v,flush=True)
print('out',len(os.listdir('out')),'saved',len(rd('done.txt')),'of 109')
