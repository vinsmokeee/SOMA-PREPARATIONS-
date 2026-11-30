-- BCSE 2021 Technical Paper III round 1: questions that repeat ones already in the bank, recorded as 2021 appearances (not loaded twice).
begin;
insert into public.question_appearances (question_id, year, note)
select q.id, 2021, 'Also asked in BCSE 2021 Technical Paper III: ' || x.note
from (values
('aeronautical-engineering', 'A specific measured distance from the datum or some other point identified%', 'Aeronautical Engineering MCQ 10'),
('agriculture-engineering', '%is the power delivered by the engine at the end of the crankshaft?%', 'Agricultural Engineering MCQ 10'),
('agriculture-engineering', 'The critical design criteria for feasibility of farm machines in steep%', 'Agricultural Engineering MCQ 13'),
('agriculture-engineering', 'b) The engine of a tractor is tested for its power. What is the commonly%', 'Agricultural Engineering MCQ 15'),
('agriculture-engineering', 'What is the recommended temperature of cooling tankers while transporting%', 'Agricultural Engineering MCQ 24'),
('agriculture-engineering', 'Pasteurization may be defined as heating every particle of milk at least%', 'Agricultural Engineering MCQ 27'),
('agriculture-engineering', 'Explain the following agriculture terms:%c) Transplanter (1 mark)%', 'Agricultural Engineering short answer 2c'),
('agriculture-engineering', 'Explain the following agriculture terms:%b) Combine harvester (1 mark)%', 'Agricultural Engineering short answer 2e'),
('agriculture-engineering', '%Question 4: What are the factors affecting grain storage? What could%', 'Agricultural Engineering Case I Q4'),
('agriculture', 'The initial uptake of water by seed is called%', 'Agriculture MCQ 13'),
('clinical-counselling', 'Section B, question 3. 37-year-old male%c) What are the principles of motivational interview%', 'Clinical Counselling Case II Q3'),
('dental-surgery', 'Compomer restorative materials are%', 'Dental Surgery MCQ 2'),
('dental-surgery', 'The x- ray of choice for detection of sialolith in the submandibular%', 'Dental Surgery MCQ 3'),
('dental-surgery', 'If DMFT stands for decayed, missing, filled tooth, what does%', 'Dental Surgery MCQ 4'),
('dental-surgery', 'One of the following drug is NOT the choice of drug for the management of anaphylaxis%', 'Dental Surgery MCQ 6'),
('dental-surgery', 'Medicine prescribed to a patient allergic to penicillin for dental infection is%', 'Dental Surgery MCQ 7'),
('dental-surgery', 'Which of the following drug is SAFE to give during pregnancy%', 'Dental Surgery MCQ 12'),
('dental-surgery', 'The salivary duct of the Parotid gland is%', 'Dental Surgery MCQ 13'),
('dental-surgery', 'The most common cyst of dental origin in the oral cavity is%', 'Dental Surgery MCQ 15'),
('dental-surgery', 'Clinically the earliest evidence of caries is%', 'Dental Surgery MCQ 21'),
('dental-surgery', 'The thinnest epithelium of the oral cavity is found on the%', 'Dental Surgery MCQ 27'),
('dental-surgery', 'What do you understand by "morsicatio buccarum"? State the aetiologies%', 'Dental Surgery short answer 1'),
('dental-surgery', 'c) Explain the sequelae of untreated morsicatio buccarum. (2 marks)%', 'Dental Surgery short answer 1'),
('dental-surgery', 'a) What is removable orthodontics? (2 marks)%', 'Dental Surgery short answer 4'),
('dental-surgery', 'b) Can it be practiced at our settings, if so how? (1 mark)%', 'Dental Surgery short answer 4'),
('dental-surgery', 'c) What are the basic requirements? (1 mark)%', 'Dental Surgery short answer 4'),
('dental-surgery', 'd) Name some removable orthodontic appliances. (1 mark)%', 'Dental Surgery short answer 4'),
('dental-surgery', 'CASE I%A 70-year-old man comes to your clinic with following mouth (lip) conditions%', 'Dental Surgery Case I'),
('dental-surgery', 'CASE II%A 25-year-old woman, a corporate employee visits your clinic with a severe toothache%', 'Dental Surgery Case II'),
('electrical-engineering-2025', 'Length of the cable is doubled, its capacitance C will be%', 'Electrical Engineering MCQ 20'),
('environmental-science', 'Measure of biodiversity of an area is%', 'Environmental Science MCQ 14'),
('environmental-science', 'Which of the following are major environmental issues involved in mining?%', 'Environmental Science MCQ 23'),
('environmental-science', 'CASE I%What is the difference between Environmental Impact Assessment and Strategic Environmental Assessment?%', 'Environmental Science Case I Q3')
) as x(spec, pat, note)
join public.specialisations sp on sp.code = x.spec
join public.questions q on q.specialisation_id = sp.id and q.stem like x.pat and q.status <> 'archived'
  and q.paper_id = (select id from public.exam_papers where code = 'me-technical-3')
on conflict do nothing returning question_id, year;
commit;
