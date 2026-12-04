-- BCSE 2011 Technical Paper III round 1: questions that repeat ones already in the bank, recorded as 2011 appearances (not loaded twice). Dentistry Case I covers the 8 rows of the live case; Architecture short answer 34 covers 2 parts.
begin;
insert into public.question_appearances (question_id, year, note)
select q.id, 2011, 'Also asked in BCSE 2011 Technical Paper III: ' || x.note
from (values
('environmental-science', 'Minamata disease is caused by poisoning with%', 'Environmental Science MCQ 20'),
('food-science', 'Which from the following is a primary additive used in whole egg mayonnaise%', 'Food Science MCQ 6'),
('food-science', 'Which of the following is the correct pairing of essential fatty acids%', 'Food Science MCQ 21'),
('food-science', '________________ is an alternative name for baking soda%', 'Food Science MCQ 16'),
('food-science', 'Answer the following on modified atmosphere packaging.%a) What is modified atmosphere packaging (MAP)?%', 'Food Science short answer b a)'),
('dental-surgery', 'The first antibody synthesized by the human fetus is%', 'Dentistry MCQ 7'),
('dental-surgery', 'The salivary duct of the Parotid gland is%', 'Dentistry MCQ 9'),
('dental-surgery', 'The most common cyst of dental origin in the oral cavity is%', 'Dentistry MCQ 22'),
('dental-surgery', 'CASE I%A young adult male of 21 years of age comes to the Dental clinic%', 'Dentistry Case I'),
('agriculture', 'International research institute CIMMYT primarily coordinates research on%', 'Agriculture MCQ 19'),
('agriculture', 'CASE I%Rice is a major staple%1. Define the following: (i) Food security%', 'Agriculture Case II Q1'),
('architecture', 'Which architectural style is characterized by pointed arches, ribbed vaults%', 'Architecture MCQ 2'),
('architecture', 'The pointed arch, ribbed vault, and flying buttress are key features of%', 'Architecture MCQ 2'),
('architecture', 'New forms and revolution in Roman architecture was made possible mainly%', 'Architecture MCQ 5'),
('architecture', 'The Louvre Museum pyramid (pictured) in Paris, France was designed by%', 'Architecture MCQ 7'),
('architecture', 'Cement concrete is a mixture of%', 'Architecture MCQ 17'),
('architecture', 'HYSD bars marked ''Fe 500'' have a characteristic yield strength%', 'Architecture MCQ 19'),
('architecture', 'The unit of illuminance is the%', 'Architecture MCQ 28'),
('architecture', 'Answer the following on building rules and creativity.%', 'Architecture short answer 34'),
('civil-engineering', 'It is more often preferable that a beam section be designed as%', 'Civil Engineering MCQ 2'),
('civil-engineering', 'Poisson''s ratio is the ratio of%', 'Civil Engineering MCQ 12'),
('civil-engineering', 'In a cantilever of length L carrying a load whose intensity varies uniformly%', 'Civil Engineering MCQ 15'),
('civil-engineering', 'The number of members (n) and number of joints (j) in a perfect frame%', 'Civil Engineering MCQ 17'),
('civil-engineering', 'Which is the correct sequence of treatment in a typical water treatment plant%', 'Civil Engineering MCQ 20'),
('civil-engineering', 'It is proposed to widen a 30 km stretch of a single-lane road to two lanes%', 'Civil Engineering Case II Q3')
) as x(spec, pat, note)
join public.specialisations sp on sp.code = x.spec
join public.questions q on q.specialisation_id = sp.id and q.stem like x.pat and q.status <> 'archived'
  and q.paper_id = (select id from public.exam_papers where code = 'me-technical-3')
on conflict do nothing returning question_id, year;
commit;
