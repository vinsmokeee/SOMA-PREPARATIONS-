select json_build_object('picks',(select count(*) from public.publish_first_picks),
 'flagged',(select count(*) from public.publish_first_picks p join public.questions q on q.id=p.question_id where q.flagged),
 'by_status',(select json_object_agg(status,n) from (select q.status,count(*) n from public.publish_first_picks p join public.questions q on q.id=p.question_id group by 1) x),
 'papers',(select json_object_agg(code,n) from (select e.code,count(*) n from public.publish_first_picks p join public.exam_papers e on e.id=p.paper_id group by 1) y));
