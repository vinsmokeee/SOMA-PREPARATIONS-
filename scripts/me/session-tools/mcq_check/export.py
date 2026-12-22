import json, subprocess, sys
rows=[]
step=1500
for off in range(0, 26000, step):
    sql = ("select q.id, q.status::text status, q.marks, s.name subj, coalesce(p.code,'') paper, q.stem, q.explanation, "
           "(select json_agg(json_build_object('label',o.label,'body',o.body,'correct',o.is_correct) order by o.position) "
           " from question_options o where o.question_id=q.id) opts "
           "from questions q left join subjects s on s.id=q.subject_id left join exam_papers p on p.id=q.paper_id "
           "where q.question_type='mcq' and q.stage::text='ME' and q.stem !~ '[\u0F00-\u0FFF]' "
           "order by q.id limit %d offset %d" % (step, off))
    p=subprocess.run(['python3','/tmp/run.py',sql],capture_output=True,text=True)
    if p.returncode: print('FAIL', off, p.stderr[-300:]); sys.exit(1)
    got=json.loads(p.stdout)
    rows.extend(got)
    print(off, len(got), flush=True)
    if not got: break
json.dump(rows, open('all.json','w'), ensure_ascii=False)
print('total', len(rows))
