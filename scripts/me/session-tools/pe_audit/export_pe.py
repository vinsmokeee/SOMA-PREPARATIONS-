import json, subprocess, sys, time
A="https://api.supabase.com/v1/projects/ihmyqurrogrodtodxfef/database/query"
def q(sql):
    for t in range(5):
        r=subprocess.run(["curl","-sS","-X","POST",A,"-H","Authorization: Bearer proxy-injected","-H","Content-Type: application/json","--data",json.dumps({"query":sql})],capture_output=True,text=True).stdout
        try:
            d=json.loads(r)
            if isinstance(d,list): return d
        except Exception: pass
        time.sleep(3)
    raise SystemExit("fail: "+r[:300])
base="""select q.id, q.question_type::text t, q.status::text st, q.origin::text o, coalesce(p.code,'pe') paper,
 coalesce(sg.code,'') grp, coalesce(sp.code,'') spec, coalesce(c.code,'') cat, coalesce(su.slug,'') subj,
 q.stem, q.explanation, q.model_answer, q.key_points, q.marks, q.word_limit, q.passage_group, q.passage_position,
 q.image_url, q.source_year, q.content_hash, q.ai_review, q.parent_question_id, q.variation_type, q.alternative_answers,
 (select json_agg(json_build_object('l',o.label,'b',o.body,'c',o.is_correct,'p',o.position) order by o.position) from public.question_options o where o.question_id=q.id) opts
from public.questions q left join public.exam_papers p on p.id=q.paper_id
left join public.subject_groups sg on sg.id=q.subject_group_id
left join public.specialisations sp on sp.id=q.specialisation_id
left join public.subjects su on su.id=q.subject_id left join public.exam_categories c on c.id=q.category_id
where q.stage='PE' and q.status not in ('archived','rejected') and q.id > '%s' order by q.id limit 1200"""
last='00000000-0000-0000-0000-000000000000'; n=0
with open('bank.jsonl','w') as f:
    while True:
        rows=q(base%last)
        if not rows: break
        for r in rows: f.write(json.dumps(r,ensure_ascii=False)+'\n')
        n+=len(rows); last=rows[-1]['id']; print(n,flush=True)
