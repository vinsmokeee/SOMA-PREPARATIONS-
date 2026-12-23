"""Save reviewed batches live. Usage: load.py [--skip id8,id8] p07 ... Only text, marking guide, flag and a record change; status, marks and
students' work never. A question changed by someone since the export is left alone and reported. Undo copy: /tmp/dzw/undo_*.json (full old text)."""
import json,subprocess,sys,os,csv
a=sys.argv[1:]; skip=set()
if a[0]=='--skip': skip=set(a[1].split(',')); a=a[2:]
DAY='2026-12-23'; q=lambda s:'$dz$'+s+'$dz$'
def run(s):
    r=json.loads(subprocess.run(['python3','/tmp/run.py',s],capture_output=True,text=True,check=True).stdout); assert isinstance(r,list),r; return r
A={r['id']:r for w in ('published','waiting') if os.path.exists(f'/tmp/dzw/all_{w}.json') for r in json.load(open(f'/tmp/dzw/all_{w}.json'))}
log=csv.writer(open(os.path.join(os.path.dirname(os.path.abspath(__file__)),f'changes_{DAY}.csv'),'a')); done=0; left=[]
for n in a:
    todo=[o for o in json.load(open(f'/tmp/dzw/out/{n}.json')) if o['verdict']!='ok' and o['id'][:8] not in skip]
    N=max(1,min(12,int(40000/max(1,max((len(json.dumps(o,ensure_ascii=False).encode())+2*len((A[o['id']]['stem']+(A[o['id']]['model_answer'] or '')).encode())) for o in todo) if todo else 1))))
    for i in range(0,len(todo),N):
        st=[]
        for o in todo[i:i+N]:
            r=A[o['id']]; s=[]
            if o.get('new_answer'): s.append('model_answer='+q(o['new_answer'].strip()))
            if o.get('new_stem'): s.append('stem='+q(o['new_stem']))
            if o.get('new_key_points'): s.append('key_points='+q(json.dumps([{'point':k['point'],'marks':k['marks']} for k in o['new_key_points']],ensure_ascii=False))+'::jsonb')
            fn=o.get('flag_note') or (o['why'] if o['verdict']=='flag' else None)
            if fn: s.append('flagged=true, flag_note='+q(f'Dzongkha answer check {DAY}: '+fn))
            elif o['verdict']=='change' and r['flagged'] and 'flag can be cleared' in o['why'].lower(): s.append('flagged=false, flag_note=null')
            if not s: continue
            s.append("ai_review=coalesce(ai_review,'{}'::jsonb)||jsonb_build_object('dz_written_check',"+q(json.dumps({'date':DAY,'batch':n,'why':o['why'],'source':o.get('source') or '','confidence':o['confidence']},ensure_ascii=False))+'::jsonb), updated_at=now()')
            st.append(f"update public.questions set {', '.join(s)} where id='{o['id']}' and stem={q(r['stem'])} and model_answer is not distinct from "+(q(r['model_answer']) if r['model_answer'] is not None else 'null')+' returning id')
        if not st: continue
        got={x['id'] for x in run('with '+', '.join(f'u{k} as ({x})' for k,x in enumerate(st))+' '+' union all '.join(f'select id from u{k}' for k in range(len(st))))}
        for o in todo[i:i+N]:
            if o['id'] in got: done+=1; log.writerow([o['id'],n,o['verdict'],o['confidence'],o['why'],o.get('source') or '',o.get('flag_note') or ''])
            else: left.append(o['id'])
print('saved',done,'not saved',left)
