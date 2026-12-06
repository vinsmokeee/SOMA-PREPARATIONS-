import json,sys
A='/tmp/audit/'
bank={json.loads(l)['id']:json.loads(l) for l in open(A+'bank.jsonl')}
fx=json.load(open(A+'fix_all.json'))
dry=sys.argv[1]=='dry'; bs=int(sys.argv[2]) if len(sys.argv)>2 else 150
def lit(s):
    assert '$T$' not in s and '$AUD$' not in s
    return '$T$'+s+'$T$'
stmts=[]
for k,x in enumerate(fx):
    i=x['id']; f=x['f']; tag=f"{k}:{f}"
    if f in('stem','explanation','model_answer'):
        s=f"update questions set {f}=replace({f},{lit(x['old'])},{lit(x['new'])}) where id='{i}' and position({lit(x['old'])} in {f})>0"
        bump=False
    elif f.startswith('option_'):
        s=f"update question_options set body=replace(body,{lit(x['old'])},{lit(x['new'])}) where question_id='{i}' and label='{f[7:]}' and position({lit(x['old'])} in body)>0"
        bump=True
    elif f=='key':
        cur=[o['l'] for o in bank[i]['opts'] if o['c']]
        assert len(cur)==1
        s=(f"update question_options set is_correct=(label='{x['new']}') where question_id='{i}' "
           f"and exists(select 1 from question_options z where z.question_id='{i}' and z.label='{cur[0]}' and z.is_correct) "
           f"and is_correct is distinct from (label='{x['new']}')")
        bump=True
    elif f=='key_points':
        old=json.dumps(bank[i]['key_points'],ensure_ascii=False)
        s=f"update questions set key_points={lit(json.dumps(x['new'],ensure_ascii=False))}::jsonb where id='{i}' and key_points={lit(old)}::jsonb"
        bump=True
    else: raise Exception(f)
    stmts.append((tag,i,s,bump))
batches=[stmts[j:j+bs] for j in range(0,len(stmts),bs)]
for b,batch in enumerate(batches):
    L=["create temp table if not exists r(tag text, id uuid, n int, err text);","truncate r;","do $AUD$ declare rc int; begin"]
    for tag,i,s,bump in batch:
        L.append(f" begin {s}; get diagnostics rc=row_count;")
        if bump: L.append(f"  if rc>0 then update questions set version=version+1 where id='{i}'; end if;")
        L.append(f"  insert into r values('{tag}','{i}',rc,null); exception when others then insert into r values('{tag}','{i}',-1,sqlerrm); end;")
    if dry: L.append(" raise exception 'DRYRUN %', (select json_build_object('n',count(*),'ok',count(*) filter (where n>=1),'zero',json_agg(tag) filter (where n=0),'err',json_agg(tag||' '||err) filter (where n<0)) from r);")
    L.append("end $AUD$;")
    if not dry: L.append("select json_build_object('n',count(*),'ok',count(*) filter (where n>=1),'zero',json_agg(tag) filter (where n=0),'err',json_agg(tag||' '||err) filter (where n<0)) from r;")
    open(A+f'apply/{"dry" if dry else "run"}_{b:02d}.sql','w').write('\n'.join(L))
print(len(stmts),len(batches))
