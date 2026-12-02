-- BCSE 2016 Technical Paper III round 3: questions that repeat ones already in the bank, recorded as 2016 appearances (not loaded twice). Traditional Medicine MCQ 12 tags both live copies of the same question.
begin;
insert into public.question_appearances (question_id, year, note)
select q.id, 2016, 'Also asked in BCSE 2016 Technical Paper III: ' || x.note
from (values
('urban-planning', 'The Thimphu Structure Plan 2004 was based on the principles of%', 'Urban Planning MCQ 2'),
('urban-planning', 'Which factor is mostly attributed to the growth of urban population in Bhutan?%', 'Urban Planning MCQ 5'),
('urban-planning', 'Most of the Local Area Plans in Bhutan are prepared using the _______ technique%', 'Urban Planning MCQ 6'),
('urban-planning', 'The founder of the Garden City Movement is:%', 'Urban Planning MCQ 9'),
('urban-planning', 'Clarence Perry is best known for the concept of the%', 'Urban Planning MCQ 14'),
('urban-planning', 'Answer the following on zoning and development control.%c) What is a Development Control Regulation%', 'Urban Planning short answer 2'),
('drungtsho', 'ཆུ་གི་མདོག་དམར་སེར་དྲི་དུགས་ཆེ་བའི་གུ་རླངས་པ་%', 'Traditional Medicine MCQ 12')

) as x(spec, pat, note)
join public.specialisations sp on sp.code = x.spec
join public.questions q on q.specialisation_id = sp.id and q.stem like x.pat and q.status <> 'archived'
  and q.paper_id = (select id from public.exam_papers where code = 'me-technical-3')
on conflict do nothing returning question_id, year;
commit;
