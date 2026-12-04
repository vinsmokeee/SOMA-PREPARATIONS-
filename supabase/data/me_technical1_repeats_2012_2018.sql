-- Technical Paper I BCSE 2018, 2016, 2015, 2014, 2013, 2012: questions already in the bank that were asked again (recorded as appearances, not loaded twice).
begin;
insert into public.question_appearances (question_id, year, note)
select q.id, x.yr, 'Also asked in BCSE ' || x.yr || ' ' || x.note
from (values
('me-technical-1', 'Which is the longest river in Asia?', 2016, 'Technical Paper I 2016 Section III Q15'),
('me-technical-1', '%Given the rising concerns surrounding youth unemployment in Bhutan%', 2015, 'Technical Paper I 2015 Section II Q2'),
('me-technical-1', 'The 2016 Summer Olympic Games were held in', 2013, 'Technical Paper I 2013 MCQ 19'),
('me-technical-1', 'Which continent has the highest number of countries?', 2013, 'Technical Paper I 2013 MCQ 5'),
('me-technical-1', 'Since 2008 Bhutan has emphasised that mothers should exclusively%', 2012, 'Technical Paper I 2012 Topical Q2'),
('me-technical-1', 'Who was the first Druk Desi (temporal ruler) appointed under%', 2012, 'Technical Paper I 2012 MCQ 17')
) as x(paper, pat, yr, note)
join public.questions q on q.stem like x.pat and q.status <> 'archived'
  and q.paper_id = (select id from public.exam_papers where code = x.paper)
on conflict do nothing returning question_id, year;
commit;
