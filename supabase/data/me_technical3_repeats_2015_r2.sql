-- BCSE 2015 Technical Paper III round 2: questions that repeat ones already in the bank, recorded as 2015 appearances (not loaded twice).
begin;
insert into public.question_appearances (question_id, year, note)
select q.id, 2015, 'Also asked in BCSE 2015 Technical Paper III: ' || x.note
from (values
('medical-laboratory-technology', 'Explain the difference between DNA and RNA in terms of location, structure and function%', 'Medical Lab Technology short answer 3'),
('forestry', 'Which of the following ecosystems would you expect to have the highest productivity?%', 'Forestry MCQ 1'),
('forestry', 'Which one of the following timber species is exotic to Bhutan but widely preferred%', 'Forestry MCQ 5'),
('forestry', 'When forested habitats are fragmented, why does their quality decline?%', 'Forestry MCQ 8'),
('forestry', 'The Ramsar Convention on Wetlands of International Importance was signed in 1971%Bhutan declared 3 RAMSAR%', 'Forestry MCQ 11'),
('forestry', 'Evolutionary mechanism that leads to adaptation is;%', 'Forestry MCQ 30'),
('forestry', 'Bhutan%s total land area under forest cover stands at 71%more trees mean less water%', 'Forestry Case II Q3'),
('geology', 'According to the principle of uniformitarianism,%', 'Geology MCQ 2'),
('geology', 'The coal in Bhutan is found in which formation?%', 'Geology MCQ 29'),
('geology', 'Briefly discuss the tectono-stratigraphy of Bhutan with examples of common rocks%', 'Geology short answer 1'),
('law', 'What is the declaratory theory of recognition%', 'Law MCQ 20'),
('law', 'While capital punishment or death penalty is not explicitly prohibited%', 'Law MCQ 25'),
('law', 'The International Criminal Court is established by%', 'Law MCQ 26'),
('mechanical-engineering', 'Efficiency of self-locking or overhauling screw is%', 'Mechanical Engineering MCQ 22'),
('mechanical-engineering', 'Centrifugal force acting on the rim causes%', 'Mechanical Engineering MCQ 23'),
('mechanical-engineering', 'If a shaft revolves at 120rpm, its angular velocity is%', 'Mechanical Engineering MCQ 30')

) as x(spec, pat, note)
join public.specialisations sp on sp.code = x.spec
join public.questions q on q.specialisation_id = sp.id and q.stem like x.pat and q.status <> 'archived'
  and q.paper_id = (select id from public.exam_papers where code = 'me-technical-3')
on conflict do nothing returning question_id, year;
commit;
