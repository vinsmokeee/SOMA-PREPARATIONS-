-- BCSE 2015 Technical Paper III round 1: questions that repeat ones already in the bank, recorded as 2015 appearances (not loaded twice).
begin;
insert into public.question_appearances (question_id, year, note)
select q.id, 2015, 'Also asked in BCSE 2015 Technical Paper III: ' || x.note
from (values
('environmental-science', 'Which of the following levels of organization is arranged in the correct sequence%', 'Environment Science MCQ 1'),
('environmental-science', 'Red data book contains data of%', 'Environment Science MCQ 10'),
('environmental-science', 'Oxygen which is released during the process of photosynthesis comes from%', 'Environment Science MCQ 19'),
('environmental-science', 'Which one of the following is the environmental Mitigation hierarchy?%', 'Environment Science MCQ 29'),
('environmental-science', 'Strategic Environmental Assessment can be understood as a%', 'Environment Science MCQ 30'),
('biotechnology', 'Restriction enzymes are discovered by%', 'Biotechnology MCQ 30'),
('architecture', 'In painting a surface, the first coat applied is:%', 'Architecture MCQ 23'),
('architecture', 'Concrete is reinforced to improve%', 'Architecture MCQ 26'),
('biomedical-engineering', 'Case II: COVID-19 isolation ward with ICU%3. Draw a complete block diagram of ventilator%', 'Biomedical Engineering Case I Q4'),
('biomedical-engineering', 'CASE II%3. What is medical equipment life cycle? Explain in detail%', 'Biomedical Engineering Case II Q2(ii)'),
('biomedical-engineering', 'Case II: COVID-19 isolation ward with ICU%4. What is medical equipment inventory?%', 'Biomedical Engineering Case II Q2(iii)'),
('agriculture', 'Golden rice, although a GMO crop, has earned much fame for its ability%', 'Agriculture MCQ 5'),
('agriculture', 'The bulk density (dry mass per unit volume) of typical agricultural soils%', 'Agriculture MCQ 10'),
('agriculture', 'Nitrate-nitrogen can be lost from soil to the atmosphere by conversion%', 'Agriculture MCQ 17'),
('agriculture', 'The interference exerted by a plant onto its neighbors by way of releasing%', 'Agriculture MCQ 20'),
('agriculture', 'If a farmer wants to apply 100 kg nitrogen, how much urea should be use%', 'Agriculture MCQ 29'),
('animal-science', 'Name the gas exploited by Biogas project in Bhutan to be used in household%', 'Animal Science MCQ 8'),
('animal-science', 'Commonly used microorganism for fermenting milk into yogurt is%', 'Animal Science MCQ 12'),
('animal-science', 'An adult cow behaves like a bull: shows enhanced sexual behaviour, mounts%', 'Animal Science MCQ 19'),
('electronics-communication-engineering', 'An Atom’s atomic number is determined by the number of%', 'Electronics and Communication Engineering MCQ 1'),
('electronics-communication-engineering', 'The battery symbol is (symbols a to d are shown in the figure)%', 'Electronics and Communication Engineering MCQ 3'),
('electronics-communication-engineering', 'Primary batteries, unlike secondary batteries, may be%', 'Electronics and Communication Engineering MCQ 5'),
('electronics-communication-engineering', 'What type of switch is this?%', 'Electronics and Communication Engineering MCQ 6'),
('electronics-communication-engineering', 'The circuit shown in the figure represents _________ gate.%', 'Electronics and Communication Engineering MCQ 10'),
('civil-engineering', 'CASE I%Mongar%Determine the required area of footing and check%', 'Civil Engineering Case 1 Qc'),
('dental-surgery', 'The most commonly accepted theory of the mechanisms of dentinal sensitivity is%', 'Dental Surgery MCQ 12'),
('dental-surgery', 'If AIDS stands for “ acquired immune deficiency syndrome” then, DMFT stands for%', 'Dental Surgery MCQ 13'),
('dental-surgery', 'What do you understand by the term "Pericoronitis"? Can it be managed in the dental OPD%', 'Dental Surgery short answer 2')

) as x(spec, pat, note)
join public.specialisations sp on sp.code = x.spec
join public.questions q on q.specialisation_id = sp.id and q.stem like x.pat and q.status <> 'archived'
  and q.paper_id = (select id from public.exam_papers where code = 'me-technical-3')
on conflict do nothing returning question_id, year;
commit;
