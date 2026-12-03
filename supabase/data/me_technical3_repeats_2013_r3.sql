-- BCSE 2013 Technical Paper III round 3: questions that repeat ones already in the bank, recorded as 2013 appearances (not loaded twice).
begin;
insert into public.question_appearances (question_id, year, note)
select q.id, 2013, 'Also asked in BCSE 2013 Technical Paper III: ' || x.note
from (values
('veterinary-science', 'Which of the following is not a serotype of FMD virus?%', 'Veterinary Science MCQ 1'),
('veterinary-science', 'For diagnosis of rabies in a cow, brain sample should be preserved in%', 'Veterinary Science MCQ 4'),
('veterinary-science', 'The causative agent of hydatidious is:%', 'Veterinary Science MCQ 9'),
('veterinary-science', 'Red Blood Cells are nucleated in:%', 'Veterinary Science MCQ 11'),
('veterinary-science', 'Traumatic reticulopericarditis (TRP) in cattle involves which of the following organs?%', 'Veterinary Science MCQ 26'),
('veterinary-science', 'Drug of choice in the treatment of mange in dog is:%', 'Veterinary Science MCQ 29'),
('veterinary-science', 'You were informed that a dog suspected to be rabid%a) What sample would you collect%', 'Veterinary Science short answer 4'),
('veterinary-science', 'Question 3: Foot and mouth disease (serotypes%1. Comment on the types of serotypes%', 'Veterinary Science Case I Q1'),
('veterinary-science', 'Question 4: Foot and mouth disease (vaccination%1. Recommend a vaccination schedule%', 'Veterinary Science Case I Q3'),
('veterinary-science', 'Question 2: Foot and mouth disease (clinical%2. Describe in detail the types of samples%', 'Veterinary Science Case I Q5'),
('veterinary-science', 'Question 3: Caesarean section in a cow (procedure)%', 'Veterinary Science Case II Q4'),
('veterinary-science', 'Question 4: Caesarean section in a cow (indications%', 'Veterinary Science Case II Q5'),
('public-health', 'The numerator for calculating crude birth rate includes%', 'Public Health MCQ 7'),
('public-health', 'The number of new occurrences of the disease in a population, over a period of time%', 'Public Health MCQ 9'),
('public-health', 'Which of the following statements regarding infant mortality rate is correct%', 'Public Health MCQ 10'),
('statistics', 'A deck of playing cards is thoroughly shuffled and a card is drawn from the deck%', 'Statistics MCQ 10'),
('statistics', 'According to the empirical rule, approximately what percentage of normally%', 'Statistics MCQ 15'),
('drungtsho', 'BCSE 2015, དྲི་བ་ 6 - Read the question%', 'Traditional Medicine MCQ 3'),
('drungtsho', 'BCSE 2015, དྲི་བ་ 14 - Read the question%', 'Traditional Medicine MCQ 7'),
('drungtsho', 'BCSE 2015, དྲི་བ་ 29 - Read the question%', 'Traditional Medicine MCQ 19'),
('drungtsho', 'BCSE 2015, དྲི་བ་ 18 - Read the question%', 'Traditional Medicine MCQ 21'),
('drungtsho', 'BCSE 2015, དྲི་བ་ 27 - Read the question%', 'Traditional Medicine MCQ 22'),
('drungtsho', 'BCSE 2015, དྲི་བ་ 24 - Read the question%', 'Traditional Medicine MCQ 27'),
('drungtsho', 'BCSE 2015, དྲི་བ་ 25 - Read the question%', 'Traditional Medicine MCQ 28'),
('drungtsho', 'BCSE 2015, དྲི་བ་ 26 - Read the question%', 'Traditional Medicine MCQ 30'),
('drungtsho', 'BCSE 2015, short answer question 2 (Section A%', 'Traditional Medicine short answer 3')

) as x(spec, pat, note)
join public.specialisations sp on sp.code = x.spec
join public.questions q on q.specialisation_id = sp.id and q.stem like x.pat and q.status <> 'archived'
  and q.paper_id = (select id from public.exam_papers where code = 'me-technical-3')
on conflict do nothing returning question_id, year;
commit;
