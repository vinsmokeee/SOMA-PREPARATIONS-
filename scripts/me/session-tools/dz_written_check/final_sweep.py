"""Final sweep over every live question with Dzongkha script (plus the same staff notes in other stems). Usage: final_sweep.py [--save]
Without --save it only writes /tmp/dzw/sweep_preview.txt. Exact old text must still match; status and marks never change."""
import json,re,difflib,subprocess,sys,csv,os,collections
q=lambda s:'$dz$'+s+'$dz$' if s is not None else 'null'
def run(s):
    r=json.loads(subprocess.run(['curl','-s','https://api.supabase.com/v1/projects/ihmyqurrogrodtodxfef/database/query','-H','Authorization: Bearer x','-H','Content-Type: application/json','-d','@-'],input=json.dumps({'query':s}),capture_output=True,text=True,check=True).stdout); assert isinstance(r,list),r; return r
L=json.load(open('/tmp/dzw/live.json')); have={r['id'] for r in L}
extra=run("select id,status::text,question_type::text qt,marks,flagged,flag_note,stem,model_answer,explanation,key_points,alternative_answers from questions where status in ('published','awaiting_review','draft') and (stem like '%latest RCSC layout%' or stem like '%(New question)%' or stem like '%(Layout: the 2012%')")
L+=[dict(r,o=[]) for r in extra if r['id'] not in have]
T='\u0F40-\u0FBC'; NB=f'(?<![{T}])'
STEM=[(r'^\(New question\)\s*',''),(r'\s*\(New question\)',''),(r'^\(New\)\s*',''),(r'\s*\(New\)',''),
 (r'\(Marks: (\d+) - set to the latest RCSC layout[^)]*\)',r'(Marks: \1)'),
 (r"\(Layout: the 2012 paper's.*?Set to the latest RCSC layout as two sets of 10 questions - questions 1-10 are Case I, questions 11-20 are Case II; answer all 10 of the set you choose\.\)",'(Questions 1-10 are Case I, questions 11-20 are Case II; answer all 10 of the set you choose.)')]
EXP=[(r"\s*\(Claude: check\)|\s*\(Claude's answer: check\)|\s*Claude's answer: check\.",''),(r"\s*\(Claude's answer: a Drungtsho must check it\.\)",''),(r"Claude's best guess - to be confirmed by a Drungtsho\.",'Answer to be confirmed by a Drungtsho.')]
ANS=[(r'(?m)^(\s*)(?:མགོ་བཙུགས|ནང་འཇུག|ངོ་སྤྲོད|ནང་སྙིང་)།(?=\s|$)',r'\1འགོ་བཙུགས།'),(r'མགོ་བཙུགས།','འགོ་བཙུགས།'),(r'(?m)^(གནད་དོན་གཙོ་བོ།) \(key points\)',r'\1')]
ALL=[(NB+r'ལ་ལོ་(?=\s*(?:ཅིག|གི))','ལ་ལུ་'),('ལོ་བསར','ལོ་བསྟར'),('ཉིན་བསར','ཉིན་བསྟར'),('ད་རིས་ནངས','ད་རེས་ནངས'),('མགུ་ཏོག','མགུ་ཏོ'),(r'ཁོ་ར་(\s*)མེན་པར',r'ཁོ་ན་\1མེན་པར'),('འཇོན་ཐངས','འཇོན་ཐང'),(r'ལས་བླངས(?=་\s*ཀྱི|་\s*ནང)','ཁས་བླངས'),('མ་བརྗོདཔར','མ་བརྗོད་པར'),('ཕྱི་འགྱངས','ཕར་འགྱང'),('ཆུ་ལོག(?![\u0F71-\u0F7E])','ཆུ་རུད')]
ONE={'923935c7':[('ངོ་རྐྱང','ངོ་རྟགས')],'d9a06460':[('ངོ་རྐྱང','ངོ་རྟགས')],'e52ea534':[('ངོ་རྐྱང','ངོ་རྟགས')],'5acffb50':[('ཁ་ཙམ་ཅིག','ལ་ལུ་ཅིག')],'f10866c9':[('བོན་པོ','བློན་པོ')],
 '5883f22a':[('ང་རྒྱལ༔','ང་རྒྱལ།')],'c1528864':[('ཁྱོད་ ག་ཏེ་ འགྱོ་ནི་སྨོ','ཁྱོད་ ག་ཏེ་ འགྱོ་ནི་སྨོ')],'1e27359c':[('མགོ་བཙུགས་ གཞུང་','འགོ་བཙུགས་ གཞུང་')],
 '54187135':[('ཟོལ་ཟོབ་ཀྱི་གནས་ཚུལ','རྫུན་མའི་གནས་ཚུལ')],'7266f83a':[('ཟོལ་ཟོབ་ཀྱི་','མགུ་སྐོར་གྱི་'),('ཟོལ་ཟོབ','མགུ་སྐོར')],'bbeaf4b0':[('ཟོལ་ཟོབ','མགུ་སྐོར')],
 **{i:[('ཉེས་འགེལ','ཁྲིམས་འགལ')] for i in ('659c4017','7b7c7c54','e6be39c0')}}
def ap(t,rules):
    for a,b in rules: t=re.sub(a,b,t)
    return t
out=[];opts=[];prev=collections.defaultdict(list)
for r in L:
    one=ONE.get(r['id'][:8],[]); n={}
    st=ap(r['stem'],STEM+ALL+one)
    if st!=r['stem']: n['stem']=st
    for f in ('model_answer','explanation','alternative_answers'):
        if r[f] and isinstance(r[f],str):
            t=ap(r[f],(ANS if f=='model_answer' else EXP if f=='explanation' else [])+ALL+one)
            if t!=r[f]: n[f]=t
    if r['key_points']:
        k=[{**x,'point':ap(x['point'],ANS+ALL+one)} for x in r['key_points']]
        if k!=r['key_points']: n['key_points']=k
    for o in r['o'] or []:
        t=ap(o['b'],ALL+one)
        if t!=o['b']:
            opts.append((r['id'],o['id'],o['b'],t)); assert t not in [x['b'] for x in r['o']]
            prev['opt'].append(f"{r['id'][:8]} {o['b']} => {t}")
    if n:
        out.append((r,n))
        for f,v in n.items():
            a=json.dumps(r[f],ensure_ascii=False) if f=='key_points' else r[f]; b=json.dumps(v,ensure_ascii=False) if f=='key_points' else v
            import difflib
            for op,i,j,k,l in difflib.SequenceMatcher(None,a,b,autojunk=False).get_opcodes() if len(a)<9000 else []:
                if op!='equal': prev[f].append(f"{r['id'][:8]} {r['status'][:3]} …{a[max(0,i-18):i]}[{a[i:j]}→{b[k:l]}]{a[j:j+18]}".replace('\n','⏎'))
if __name__=='__main__':
    open('/tmp/dzw/sweep_preview.txt','w').write('\n'.join(f'== {f}\n'+'\n'.join(v) for f,v in prev.items()))
    print(len(out),'questions',len(opts),'options',{f:len(v) for f,v in prev.items()},collections.Counter(r['status'] for r,_ in out))
    if '--save' in sys.argv:
        und='/tmp/dzw/undo_sweep_2026-12-23b.json'; assert not os.path.exists(und)
        json.dump({'q':[r for r,_ in out],'o':opts},open(und,'w'),ensure_ascii=False)
        log=csv.writer(open('/home/user/SOMA-PREPARATIONS-/scripts/me/session-tools/dz_written_check/changes_2026-12-23.csv','a')); done=0;left=[];B=[];sz=0
        def flush():
            global B,sz,done
            if B:
                got={x['id'] for x in run('with '+', '.join(f'u{i} as ({s})' for i,(_,s) in enumerate(B))+' '+' union all '.join(f'select id from u{i}' for i in range(len(B))))}
                for i,_ in B:
                    if i in got: done+=1
                    else: left.append(i)
            B=[];sz=0
        for r,n in out:
            s=[f"{f}="+(q(json.dumps(v,ensure_ascii=False))+'::jsonb' if f=='key_points' else q(v)) for f,v in n.items()]
            s.append("ai_review=coalesce(ai_review,'{}'::jsonb)||jsonb_build_object('dz_sweep','2026-12-23 spelling and staff-note clean-up'), updated_at=now()")
            w=' and '.join(f"{f}="+(q(json.dumps(r[f],ensure_ascii=False))+'::jsonb' if f=='key_points' else q(r[f])) for f in n)
            sql=f"update public.questions set {', '.join(s)} where id='{r['id']}' and {w} returning id"
            if sz+len(sql.encode())>90000: flush()
            B.append((r['id'],sql)); sz+=len(sql.encode()); log.writerow([r['id'],'sweep','change','high','clean-up: '+', '.join(n),'dictionary / staff note',''])
        flush()
        for i in range(0,len(opts),40):
            for _,oid,a,b in opts[i:i+40]:
                g=run(f"update public.question_options set body={q(b)} where id='{oid}' and body={q(a)} returning id")
                if not g: left.append(oid)
        print('saved',done,'not saved',left)
