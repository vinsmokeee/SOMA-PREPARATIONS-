-- Technical Paper I BCSE 2011, 2010: questions already in the bank that were asked again (recorded as appearances, not loaded twice).
begin;
insert into public.question_appearances (question_id, year, note)
select q.id, x.yr, 'Also asked in BCSE ' || x.yr || ' ' || x.note
from (values
('me-technical-1', 'According to a UNICEF report (2001-2010), adolescents and youth in Bhutan%', 2010, 'Technical Paper I 2010 Topical Q1'),
('me-technical-1', 'Ever since Donald Trump became the president of America, he has been%', 2010, 'Technical Paper I 2010 Topical Q2'),
('me-technical-1', '%Circle of Karma%the first novel in English by a Bhutanese woman%', 2010, 'Technical Paper I 2010 MCQ 17'),
('me-technical-1', 'Lumbini, the birthplace of Gautama Buddha, is in', 2010, 'Technical Paper I 2010 MCQ 20'),
('me-technical-1', 'What is the other name of vitamin C', 2011, 'Technical Paper I 2011 MCQ 8')
) as x(paper, pat, yr, note)
join public.questions q on q.stem like x.pat and q.status <> 'archived'
  and q.paper_id = (select id from public.exam_papers where code = x.paper)
on conflict do nothing returning question_id, year;
commit;
