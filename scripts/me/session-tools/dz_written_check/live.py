import json,subprocess
def run(s):
    r=json.loads(subprocess.run(['python3','/tmp/run.py',s],capture_output=True,text=True,check=True).stdout); assert isinstance(r,list),r; return r
ids=[r['id'] for r in run(r"select id from questions where status::text<>'archived' and (stem ~ '[\u0F00-\u0FFF]' or coalesce(model_answer,'') ~ '[\u0F00-\u0FFF]' or coalesce(explanation,'') ~ '[\u0F00-\u0FFF]') order by id")]
print(len(ids)); out=[]
for i in range(0,len(ids),150):
    l=','.join("'%s'"%x for x in ids[i:i+150])
    out+=run(f"select q.id,q.status::text,q.question_type::text qt,q.marks,q.flagged,q.flag_note,q.stem,q.model_answer,q.explanation,q.key_points,q.passage_group,q.alternative_answers,q.source_year,(select json_agg(json_build_object('id',o.id,'b',o.body,'c',o.is_correct) order by o.position) from question_options o where o.question_id=q.id) o from questions q where q.id in ({l})")
json.dump(out,open('/tmp/dzw/live.json','w'),ensure_ascii=False)
import collections; print(len(out),collections.Counter((r['status'],r['qt']) for r in out))
