"""Export Dzongkha-script WRITTEN questions (not multiple choice) for checking. Usage: export.py published|waiting
Writes /tmp/dzw/all_<which>.json (the undo copy) and batches /tmp/dzw/in/<p|w>NN.json, sized by text so each is a fair share."""
import json, subprocess, sys
which=sys.argv[1]; st="='published'" if which=='published' else "in ('awaiting_review','draft','ai_generated')"
def sql(s):
    p=subprocess.run(['python3','/tmp/run.py',s],capture_output=True,text=True); r=json.loads(p.stdout); assert isinstance(r,list), r; return r
rows=[]
for off in range(0,5000,150):
    got=sql("select q.id,q.status::text status,q.question_type::text type,q.marks,q.word_limit,s.name subj,coalesce(p.code,'') paper,q.source_year,q.origin::text origin,q.stem,q.model_answer,q.alternative_answers,q.key_points,q.flagged,q.flag_note,q.passage_group,q.passage_position,q.image_url is not null has_figure from questions q left join subjects s on s.id=q.subject_id left join exam_papers p on p.id=q.paper_id where q.question_type<>'mcq' and q.status "+st+" and (q.stem ~ '[\u0F40-\u0FBC]' or q.model_answer ~ '[\u0F40-\u0FBC]') order by q.id limit 150 offset %d"%off)
    rows+=got
    if len(got)<150: break
json.dump(rows,open(f'/tmp/dzw/all_{which}.json','w'),ensure_ascii=False)
rows.sort(key=lambda r:(r['subj'] or '',r['paper'],r['type'],float(r['marks'] or 0),r['passage_group'] or '',r['stem'][:80]))
import os
def shorten(b):
    """A passage shared by several questions is shown once in a batch: later ones say same_start_as + the rest of the stem."""
    o=[]
    for r in b:
        r=dict(r)
        for p in o:
            if 'stem' not in p: continue
            k=len(os.path.commonprefix([p['stem'],r['stem']]))
            if k>=250:
                k=max(r['stem'].rfind('\n',0,k)+1,0) or k
                r['same_start_as']=p['id']; r['same_start_chars']=k; r['stem_rest']=r.pop('stem')[k:]; break
        o.append(r)
    return o
# questions with the same opening stay next to each other
rows.sort(key=lambda r:(r['subj'] or '',r['paper'],r['stem'][:250] if len(r['stem'])>700 else '',r['type'],float(r['marks'] or 0),r['stem'][:80]))
cap=int(sys.argv[2]) if len(sys.argv)>2 else 45000
b=[];n=0
def out():
    global b,n
    if b: n+=1; json.dump(shorten(b),open('/tmp/dzw/in/%s%02d.json'%(which[0],n),'w'),ensure_ascii=False,indent=0)
    b=[]
for r in rows:
    if b and (len(json.dumps(shorten(b+[r]),ensure_ascii=False))>cap or len(b)>=45): out()
    b.append(r)
out(); print(len(rows),'questions',n,'batches')
