-- Questions-only papers (Microbiology 2020 + 2021, Biotechnology 2021) were loaded with case-group names without the
-- year, so the two Microbiology years shared one case group (found by the layout audit, 1 Dec 2026). Give each its year,
-- matching scripts/me/load_questions_only.py. Only the group label of these draft case questions changes.
begin;
update public.questions q set passage_group = replace(q.passage_group, '-microbio-case', '-microbio' || substring(q.ai_review->>'batch' from 'BCSE (\d{4})') || '-case')
where q.passage_group in ('me-technical-3-microbio-case1', 'me-technical-3-microbio-case2') and q.status = 'draft'
  and q.ai_review->>'batch' like 'ME Paper III (Technical, Microbiology): BCSE 202_ - questions only%';
update public.questions q set passage_group = replace(q.passage_group, '-biotech-case', '-biotech2021-case')
where q.passage_group in ('me-technical-3-biotech-case1', 'me-technical-3-biotech-case2') and q.status = 'draft'
  and q.ai_review->>'batch' like 'ME Paper III (Technical, Biotechnology): BCSE 2021 - questions only%';
commit;
select passage_group, count(*) from public.questions where passage_group ~ '^me-technical-3-(microbio|biotech)' group by 1 order by 1;
