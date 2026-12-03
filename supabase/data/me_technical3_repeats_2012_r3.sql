-- BCSE 2012 Technical Paper III round 3: questions that repeat ones already in the bank, recorded as 2012 appearances (not loaded twice). Veterinary Case I (FMD) spreads over 7 live case parts; Radiology chest PA view is live twice (2022, 2024).
begin;
insert into public.question_appearances (question_id, year, note)
select q.id, 2012, 'Also asked in BCSE 2012 Technical Paper III: ' || x.note
from (values
('nursing', 'A 5-year-old boy has been admitted to the paediatric ward for abdominal surgery.%', 'Nursing MCQ 23'),
('nursing', 'During the course of patient care, the nurse is expected to use effective%a) What is therapeutic communication?%', 'Nursing short answer 2'),
('physiotherapy', 'The motion that occurs between the joint surfaces, as well as the distensibility%', 'Physiotherapy MCQ 22'),
('statistics', 'The GDP of a country can be estimated by which of the following method%', 'Statistics MCQ 11'),
('statistics', 'For a right skewed distribution, what is the relationship between the mean%', 'Statistics MCQ 20'),
('statistics', 'In how many ways may 3 books be placed next to each other on a shelf%', 'Statistics short answer 2'),
('statistics', 'If a random variable X is normally distributed with a mean of 118 and a standard%', 'Statistics short answer 4'),
('veterinary-science', 'When was avian influenza - H5N1 first reported in Bhutan%', 'Veterinary Science MCQ 4'),
('veterinary-science', 'World rabies day is observed on%', 'Veterinary Science MCQ 6'),
('veterinary-science', 'It is important to pasteurize milk because it may carry which of the following%', 'Veterinary Science MCQ 8'),
('veterinary-science', 'Migratory water fowls are implicated for the long-distance transmission%', 'Veterinary Science MCQ 10'),
('veterinary-science', 'Over the years, prevention and control of zoonotic diseases are increasingly%', 'Veterinary Science MCQ 11'),
('veterinary-science', 'A calf has a skin disease with multiple circular patches%', 'Veterinary Science MCQ 21'),
('veterinary-science', 'A bacterial infection in horse characterized by swelling of submandibular lymph%', 'Veterinary Science MCQ 23'),
('veterinary-science', 'A high producing cow with the history of recent calving is reported to be in recumbent%', 'Veterinary Science MCQ 25'),
('veterinary-science', 'The apex body for animal health related matters in Bhutan is%', 'Veterinary Science MCQ 26'),
('veterinary-science', 'Rabies endemic areas in Bhutan are%', 'Veterinary Science MCQ 27'),
('veterinary-science', 'Drug of choice in the treatment of mange in dog is%', 'Veterinary Science MCQ 29'),
('veterinary-science', 'Fenbendazole is available as 25% w/w powder and is used @ 5mg per kg body weight%', 'Veterinary Science short answer 3a'),
('veterinary-science', 'Question 3: Foot and mouth disease (serotypes%1. Comment on the types of serotypes%', 'Veterinary Science Case I Q(a)'),
('veterinary-science', 'Question 2: Foot and mouth disease (clinical%2. Describe in detail the types of samples%', 'Veterinary Science Case I Q(b)'),
('veterinary-science', 'Question 1: Foot and mouth disease in Bhutan%1. What are the common modes of transmission%', 'Veterinary Science Case I Q(c)'),
('veterinary-science', 'Question 3: Foot and mouth disease (serotypes%2. Of all cloven-hoofed species in Bhutan%', 'Veterinary Science Case I Q(c)'),
('veterinary-science', 'Question 1: Foot and mouth disease in Bhutan%2. What control measures would you institute%', 'Veterinary Science Case I Q(d)'),
('veterinary-science', 'Question 4: Foot and mouth disease (vaccination%2. As per research by NCAH Serbithang%', 'Veterinary Science Case I Q(d)'),
('veterinary-science', 'Question 3: Foot and mouth disease (serotypes%4. Compare and contrast the control measures%', 'Veterinary Science Case I Q(d)'),
('veterinary-science', 'You were informed that a dog suspected to be rabid has bitten%a) What sample would you collect%', 'Veterinary Science Case II Q(a)'),
('radiology', 'The nucleus of an atom consists of%', 'Radiology MCQ 1'),
('radiology', 'Which of the following will help reduce exposure to the patient? I. High KV,low mAs%', 'Radiology MCQ 5'),
('radiology', 'The suture that separates the parietal bones is called as%', 'Radiology MCQ 16'),
('radiology', 'The frequencies of ultrasound used in medical imaging are in the range of%', 'Radiology MCQ 28'),
('radiology', 'CASE II%A 65-year-old lady%5. Write a short note on hazards of radiation%', 'Radiology short answer 1'),
('radiology', 'What is radiography? Draw a labelled diagram of an X-ray tube with a rotating anode%', 'Radiology short answer 4'),
('radiology', 'Case 1%You are the Radio-technologist%functions of the X-ray tube shield%', 'Radiology short answer 4'),
('radiology', 'Case I%You are a Radio-Technologist on duty.%imaging technique%Chest X-Ray PA view%', 'Radiology Case 1 Q(i)'),
('radiology', 'CASE I%A 55-years-old lady%how you will take the chest X-ray PA%', 'Radiology Case 1 Q(i)')
) as x(spec, pat, note)
join public.specialisations sp on sp.code = x.spec
join public.questions q on q.specialisation_id = sp.id and q.stem like x.pat and q.status <> 'archived'
  and q.paper_id = (select id from public.exam_papers where code = 'me-technical-3')
on conflict do nothing returning question_id, year;
commit;
