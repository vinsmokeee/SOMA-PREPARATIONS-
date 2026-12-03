-- BCSE 2012 Technical Paper III round 1: questions that repeat ones already in the bank, recorded as 2012 appearances (not loaded twice). ECE Case I covers the 3 questions of the live cable-network case.
begin;
insert into public.question_appearances (question_id, year, note)
select q.id, 2012, 'Also asked in BCSE 2012 Technical Paper III: ' || x.note
from (values
('animal-science', 'The standard pasture seed mixture for the temperate regions of Bhutan consists of:%', 'Animal Science MCQ 9'),
('animal-science', 'Typical feature of symptoms of bracken fern poisoning in cattle is%', 'Animal Science MCQ 12'),
('animal-science', 'Average length of estrus cycle in a cow:%', 'Animal Science MCQ 13'),
('animal-science', 'What is the main ingredient in universal antidote for ingested poison%', 'Animal Science MCQ 14'),
('animal-science', 'Which one of the following fish species is not reared in the National Centre for Aquacult%', 'Animal Science MCQ 17'),
('animal-science', 'Intermediate host of Fasciola parasite is%', 'Animal Science MCQ 20'),
('animal-science', 'When should the chicken receive Marek%s vaccine%', 'Animal Science MCQ 23'),
('animal-science', 'A typical example of transboundary animal disease:%', 'Animal Science MCQ 30'),
('environmental-science', 'Reasons that the population size of an exotic species often grows rapidly%', 'Environmental Science MCQ 24'),
('architecture', 'Which architectural style is characterized by pointed arches, ribbed vaults, and flying%', 'Architecture MCQ 1'),
('architecture', 'In the context of structural materials, what does the term "ductility" refer to?%', 'Architecture MCQ 14'),
('architecture', 'The main structural function of Zhu in traditional Bhutanese architecture is%', 'Architecture MCQ 23'),
('architecture', 'In Bhutan, mason is traditionally referred to as%', 'Architecture MCQ 28'),
('civil-engineering', 'Poisson''s ratio is the ratio of:%', 'Civil Engineering MCQ 16'),
('civil-engineering', 'When the staff is held on a B.M of RL 1000.000, the staff reading was 2.000 m.%', 'Civil Engineering MCQ 26'),
('electrical-engineering-2025', 'CASE I%Kingdom of Bhutan is blessed%7. What is the Generator Capability Curve%', 'Electrical Engineering Case I QA(c)'),
('electrical-engineering-2025', 'CASE 2%Your house requires 4 fluorescent lights%List six important electrical components%', 'Electrical Engineering Case II QA(i)'),
('electrical-engineering-2025', 'CASE 2%Your house requires 4 fluorescent lights%What kinds of electrical protection devices%', 'Electrical Engineering Case II QA(iii)'),
('electrical-engineering-2025', 'CASE 2%Your house requires 4 fluorescent lights%What is earthing? Why is it important%', 'Electrical Engineering Case II QA(v)'),
('electronics-communication-engineering', 'An Atom’s atomic number is determined by the number of%', 'Electronics and Communication Engineering MCQ 2'),
('electronics-communication-engineering', 'A voltage will influence current only if the circuit is%', 'Electronics and Communication Engineering MCQ 3'),
('electronics-communication-engineering', 'Primary batteries, unlike secondary batteries, may be%', 'Electronics and Communication Engineering MCQ 5'),
('electronics-communication-engineering', 'What is a repeater? (5 marks)%', 'Electronics and Communication Engineering short answer 3'),
('electronics-communication-engineering', 'Define feedback. Explain the different types of feedback used in communication%', 'Electronics and Communication Engineering short answer 4'),
('electronics-communication-engineering', 'CASE I%You are hired as a consultant by a Cable Operator to design a cable distribution%', 'Electronics and Communication Engineering Case I')

) as x(spec, pat, note)
join public.specialisations sp on sp.code = x.spec
join public.questions q on q.specialisation_id = sp.id and q.stem like x.pat and q.status <> 'archived'
  and q.paper_id = (select id from public.exam_papers where code = 'me-technical-3')
on conflict do nothing returning question_id, year;
commit;
