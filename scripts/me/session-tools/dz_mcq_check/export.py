import json, subprocess, re
def sql(s):
    p=subprocess.run(['python3','/tmp/run.py',s],capture_output=True,text=True); r=json.loads(p.stdout); assert isinstance(r,list), r; return r
rows=[]
for off in range(0,3000,500):
    got=sql("select q.id, q.status::text status, q.marks, s.name subj, coalesce(p.code,'') paper, q.stem, q.explanation, q.flag_note, q.image_url is not null has_figure, q.passage_group, q.source_year, "
      "(select json_agg(json_build_object('label',o.label,'body',o.body,'correct',o.is_correct) order by o.position) from question_options o where o.question_id=q.id) opts "
      "from questions q left join subjects s on s.id=q.subject_id left join exam_papers p on p.id=q.paper_id "
      "where q.question_type='mcq' and q.stage::text='ME' and q.stem ~ '[\u0F00-\u0FFF]' and q.status not in ('rejected','archived') "
      "order by q.id limit 500 offset %d" % off)
    rows+=got
    if len(got)<500: break
json.dump(rows,open('/tmp/dzmcq/all.json','w'),ensure_ascii=False)
nokey=[r for r in rows if sum(1 for o in r['opts'] if o['correct'])!=1]
json.dump(nokey,open('/tmp/dzmcq/nokey.json','w'),ensure_ascii=False)
work=[r for r in rows if r not in nokey]
rank={'published':0,'awaiting_review':1}
work.sort(key=lambda r:(rank.get(r['status'],2), r['subj'] or '', r['paper'], r['passage_group'] or '', r['id']))
n=0
for st in (0,1,2):
    part=[r for r in work if rank.get(r['status'],2)==st]
    for i in range(0,len(part),40):
        n+=1; json.dump(part[i:i+40],open('/tmp/dzmcq/in/b%03d.json'%n,'w'),ensure_ascii=False,indent=0)
    print('status rank',st,len(part),'batches up to',n)
print('total',len(rows),'nokey',len(nokey))
