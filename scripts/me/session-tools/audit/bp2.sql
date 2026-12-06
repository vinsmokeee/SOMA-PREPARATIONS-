select p.code paper, coalesce(sg.code,'') grp, coalesce(sp.code,'') spec, s.question_type::text t, s.marks_each,
 count(q.id) filter (where q.marks=s.marks_each) same, count(q.id) filter (where q.marks<>s.marks_each) diff,
 string_agg(distinct q.marks::text,',') filter (where q.marks<>s.marks_each) other_marks
from paper_blueprint_sections s join exam_papers p on p.id=s.paper_id left join subject_groups sg on sg.id=s.subject_group_id left join specialisations sp on sp.id=s.specialisation_id
left join questions q on q.paper_id=s.paper_id and q.question_type=s.question_type and q.subject_group_id is not distinct from s.subject_group_id and q.specialisation_id is not distinct from s.specialisation_id and q.status not in ('archived','rejected') and q.passage_position is null
group by 1,2,3,4,5 having count(q.id) filter (where q.marks<>s.marks_each)>0 order by 1,2,3,4;
