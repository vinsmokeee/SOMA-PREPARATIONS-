-- ME: how many questions are still needed so every paper and subject has TARGET fresh mocks (founder, 5 Dec 2026: 10 per paper; was 15).
-- A fresh mock repeats no question the student has seen. One mock needs, per question type, the pattern's question_count
-- (paper_blueprint_sections) in distinct question groups (me_group_key: a case study or multi-part question = 1 group).
-- 'have' counts every question that is not rejected/archived (drafts will be published); change the status filter to
-- ('published') to see what students can use today. Run: bash scripts/me/session-tools/q.sh scripts/me/session-tools/mock_gap.sql
with t as (select 10 target),
need as (
  select b.paper_id, b.specialisation_id spec, b.subject_group_id grp, b.question_type, sum(b.question_count)::int need
  from public.paper_blueprint_sections b group by 1,2,3,4),
avail as (
  select q.paper_id, q.specialisation_id spec, q.subject_group_id grp, q.question_type, count(distinct public.me_group_key(q))::int have
  from public.questions q where q.status not in ('rejected', 'archived') and q.stage = 'ME' and q.paper_id is not null group by 1,2,3,4)
select p.code paper, coalesce(sp.name, sg.name, '(whole paper)') unit, n.question_type::text type, n.need per_mock,
       coalesce(a.have, 0) have, (select target from t) * n.need needed_for_target,
       greatest((select target from t) * n.need - coalesce(a.have, 0), 0) missing,
       coalesce(a.have, 0) / nullif(n.need, 0) fresh_mocks
from need n
left join avail a on a.paper_id = n.paper_id and a.spec is not distinct from n.spec and a.grp is not distinct from n.grp and a.question_type = n.question_type
join public.exam_papers p on p.id = n.paper_id
left join public.specialisations sp on sp.id = n.spec left join public.subject_groups sg on sg.id = n.grp
order by 1, 2, 3;
