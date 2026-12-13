select json_agg(r order by r.paper, r.unit, r.sort_order) from (
select p.code paper, coalesce(s.name,g.name,'common') unit, b.sort_order, b.question_type, b.question_count need, b.marks_each,
 count(distinct public.me_group_key(q)) filter (where q.status='published' and q.marks=b.marks_each) pub_match,
 count(distinct public.me_group_key(q)) filter (where q.status in ('published','awaiting_review','verified') and q.marks=b.marks_each) all_match
from public.paper_blueprint_sections b join public.exam_papers p on p.id=b.paper_id
left join public.specialisations s on s.id=b.specialisation_id left join public.subject_groups g on g.id=b.subject_group_id
left join public.questions q on q.paper_id=b.paper_id and q.stage='ME' and q.question_type=b.question_type and q.origin<>'current_affairs'
 and (b.specialisation_id is null or q.specialisation_id=b.specialisation_id) and (b.subject_group_id is null or q.subject_group_id=b.subject_group_id)
group by 1,2,3,4,5,6) r where r.question_type<>'mcq' and r.all_match < r.need * 10;
