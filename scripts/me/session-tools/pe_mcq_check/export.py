import json, subprocess, time, os, collections
def sql(s):
    for i in range(5):
        p=subprocess.run(['python3','/tmp/run.py',s],capture_output=True,text=True)
        try: r=json.loads(p.stdout)
        except ValueError: r=None
        if isinstance(r,list): return r
        time.sleep(3*(i+1))
    raise SystemExit(p.stdout[:500]+p.stderr[:500])
rows=[]; last='00000000-0000-0000-0000-000000000000'
while True:
    got=sql("select q.id, q.status::text status, q.origin::text origin, s.name section, q.source_year, q.stem, q.explanation, q.flag_note, q.flagged, q.image_url, q.passage_group, q.passage_position, "
      "(select json_build_object('title',c.title,'date',c.event_date,'summary',c.summary) from ca_items c where c.id=q.ca_item_id) story, "
      "(select json_agg(json_build_object('label',o.label,'body',o.body,'correct',o.is_correct) order by o.position) from question_options o where o.question_id=q.id) opts "
      "from questions q left join subjects s on s.id=q.subject_id where q.stage::text='PE' and q.question_type='mcq' and q.status not in ('rejected','archived') and q.id>'%s' order by q.id limit 400" % last)
    rows+=got
    if len(got)<400: break
    last=got[-1]['id']
pub='/home/user/SOMA-PREPARATIONS-/public'
for r in rows:
    if r['image_url']:
        r['image']=pub+r['image_url'] if r['image_url'].startswith('/') else r['image_url']
        if r['image'].startswith('/') and not os.path.exists(r['image']): print('missing image',r['id'],r['image'])
    del r['image_url']
json.dump(rows,open('all.json','w'),ensure_ascii=False)
size={'Data Interpretation':40,'Dzongkha':50}
n=0; idx=[]
for sec in ['English','Aptitude','Data Interpretation','Dzongkha','Current affairs (practice)']:
    part=[r for r in rows if r['section']==sec]
    part.sort(key=lambda r:(r.get('passage_group') or '', r.get('passage_position') or 0, r.get('image') or '', r['id']))
    k=size.get(sec,60); a=n+1; i=0
    while i<len(part):
        j=min(i+k,len(part))
        while j<len(part) and part[j]['passage_group'] and part[j]['passage_group']==part[j-1]['passage_group']: j+=1
        n+=1; json.dump(part[i:j],open('in/p%03d.json'%n,'w'),ensure_ascii=False,indent=0); i=j
    print(sec,len(part),'p%03d-p%03d'%(a,n))
print(len(rows), collections.Counter(r['section'] for r in rows))
