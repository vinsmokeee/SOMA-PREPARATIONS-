with b as (
 select p.code paper, coalesce(sg.code,'') grp, coalesce(sp.code,'') spec, s.question_type::text t, s.question_count n, s.marks_each me, s.answer_any aa, s.source, s.paper_id, s.subject_group_id, s.specialisation_id
 from paper_blueprint_sections s join exam_papers p on p.id=s.paper_id left join subject_groups sg on sg.id=s.subject_group_id left join specialisations sp on sp.id=s.specialisation_id)
select paper,grp,spec, sum(coalesce(aa,n)*me) total, string_agg(t||':'||n||'x'||me||coalesce('(any '||aa||')',''),' ; ' order by t) layout, max(source) src
from b group by 1,2,3 order by 1,2,3;
