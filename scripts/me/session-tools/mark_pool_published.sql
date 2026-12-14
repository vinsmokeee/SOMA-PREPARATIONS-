-- Layout rows where PUBLISHED questions of the exact marks are fewer than one mock needs (that paper shows 'not ready').
select json_agg(r) from (
with g as (
 select public.me_group_key(q) grp, q.paper_id, q.question_type qt, q.specialisation_id sp, q.subject_group_id sg, sum(q.marks) gm
 from public.questions q where q.stage='ME' and q.origin<>'current_affairs' and q.status='published'
 group by 1,2,3,4,5)
select p.code paper, coalesce(s.name,gr.name,'common') unit, b.sort_order so, b.question_type qt, b.question_count need, b.marks_each me,
 count(g.grp) filter (where g.gm=b.marks_each) exact, count(g.grp) any_marks
from public.paper_blueprint_sections b join public.exam_papers p on p.id=b.paper_id
left join public.specialisations s on s.id=b.specialisation_id left join public.subject_groups gr on gr.id=b.subject_group_id
left join g on g.paper_id=b.paper_id and g.qt=b.question_type and (b.specialisation_id is null or g.sp=b.specialisation_id) and (b.subject_group_id is null or g.sg=b.subject_group_id)
where true
group by 1,2,3,4,5,6) r where r.exact < r.need;
