-- BCSE 2016 Technical Paper III round 1: questions that repeat ones already in the bank, recorded as 2016 appearances (not loaded twice).
begin;
insert into public.question_appearances (question_id, year, note)
select q.id, 2016, 'Also asked in BCSE 2016 Technical Paper III: ' || x.note
from (values
('architecture', 'Building services is one of the integral component of building design and MEP%', 'Architecture MCQ 3'),
('architecture', 'The ratio of Reinforced Cement Concrete 1:2:4 means%', 'Architecture MCQ 16'),
('architecture', 'One decimal of land is equal to%', 'Architecture MCQ 20'),
('architecture', 'In painting a surface, the first coat applied is:%', 'Architecture MCQ 27'),
('chemistry', 'The molarity of “concentrated” HCl purchased for laboratory use is 12.1 M. How many%', 'Chemistry short answer 3'),
('geology', 'A fault in which the hanging wall moves up relative to the footwall at a lo%', 'Geology MCQ 4'),
('geology', 'Tungsten is mainly obtained from which minerals?%', 'Geology MCQ 6'),
('geology', 'What is the texture called when large-sized crystals are embedded in fine g%', 'Geology MCQ 17'),
('geology', 'In a geological map, horizontal beds have contacts that%', 'Geology MCQ 20'),
('geology', 'The most destructive wave during earthquake is?%', 'Geology MCQ 22'),
('geology', 'Which of the following rocks is the main raw material for production of fer%', 'Geology MCQ 24'),
('geology', 'The point on the Earth''s surface directly above the origin of an earthquake%', 'Geology MCQ 28'),
('geology', 'Explain regional to deposit scale of geological mapping in terms of its pur%', 'Geology short answer 1'),
('geology', 'CASE II%Bhutan, much like the rest of the Indian subcontinent, was influenc%', 'Geology Case I'),
('horticulture', 'There are different plant hormones which either promote or retard plant gro%', 'Horticulture MCQ 10'),
('horticulture', 'The national flower of Bhutan is the%', 'Horticulture MCQ 20'),
('horticulture', 'TSS content is one of the most important maturity indices in horticultural %', 'Horticulture MCQ 28'),
('horticulture', 'Describe the different types of orchard layouts with a simple sketch. (5 ma%', 'Horticulture short answer 4'),
('electrical-engineering-2025', 'If the fault current is 2000 A, the relay setting is 50% and CT ratio is 400 : 5, then plug%', 'Electrical Engineering MCQ 15'),
('environmental-science', 'Which of the following is a biodegradable waste?%', 'Environmental Science MCQ 11'),
('environmental-science', 'The pollution which does not cause persistent harm to life supporting system is%', 'Environmental Science MCQ 18'),
('environmental-science', 'In Bhutan, the Environmental Impact Assessment was formally institutionalized in%', 'Environmental Science MCQ 19'),
('environmental-science', 'A scientist states that the sewerage outlet project must be ecologically sustainable.%', 'Environmental Science MCQ 30'),
('agriculture', 'De-hulled rice grain is called%', 'Agriculture MCQ 2'),
('agriculture', 'Golden Rice is rich in%', 'Agriculture MCQ 7'),
('agriculture', 'Soils with cation exchange capacity in the range of 5-15 meq.100g-1%', 'Agriculture MCQ 19'),
('agriculture', 'Which of the following is not an essential micronutrient for plant growth%', 'Agriculture MCQ 23'),
('agriculture', 'When we say maize belongs to Poaceae, we are referring to its%', 'Agriculture MCQ 24'),
('agriculture', 'Suppose a tariff is put on the import of Indian rice, the demand curve%', 'Agriculture MCQ 30'),
('animal-science', 'What is the temperature and time for regular HTST pasteurization of milk%', 'Animal Science MCQ 1'),
('animal-science', 'The method of crossing two different breeds that have complementary traits%', 'Animal Science MCQ 3'),
('animal-science', 'Which of the following criteria are used for evaluation of semen%', 'Animal Science MCQ 9'),
('animal-science', 'Exotic bee species popularly reared in Bhutan%', 'Animal Science MCQ 22'),
('animal-science', 'The most appropriate sample for laboratory confirmation of rabies is%', 'Animal Science short answer 4c'),
('dental-surgery', 'The x- ray of choice to detect the proximal caries of the anterior teeth%', 'Dentistry MCQ 7')

) as x(spec, pat, note)
join public.specialisations sp on sp.code = x.spec
join public.questions q on q.specialisation_id = sp.id and q.stem like x.pat and q.status <> 'archived'
  and q.paper_id = (select id from public.exam_papers where code = 'me-technical-3')
on conflict do nothing returning question_id, year;
commit;
