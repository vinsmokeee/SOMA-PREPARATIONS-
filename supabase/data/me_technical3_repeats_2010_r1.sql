-- BCSE 2010 Technical Paper III round 1: questions that repeat ones already in the bank, recorded as 2010 appearances (not loaded twice).
begin;
insert into public.question_appearances (question_id, year, note)
select q.id, 2010, 'Also asked in BCSE 2010 Technical Paper III: ' || x.note
from (values
('biomedical-engineering', 'EEG (Electroencephalogram) records the electrical activity of:%', 'Biomedical Engineering MCQ 1'),
('biomedical-engineering', 'Phototherapy involves exposure of the skin of the jaundiced baby to visible blue light%', 'Biomedical Engineering MCQ 10'),
('biomedical-engineering', 'Interferential machine would belong to which department in a hospital%', 'Biomedical Engineering MCQ 14'),
('biomedical-engineering', 'Which kind of amplifier is used in the ECG recording system?%', 'Biomedical Engineering MCQ 16'),
('biomedical-engineering', 'The instrument that carries out a continuous and simultaneous recording of the instantaneous%', 'Biomedical Engineering MCQ 17'),
('biomedical-engineering', '7812 is a three terminal regulator. What does the number 12 mean?%', 'Biomedical Engineering MCQ 19'),
('biomedical-engineering', '__________ is an instrument which isolates monochromatic radiation in a more efficient%', 'Biomedical Engineering MCQ 22'),
('biomedical-engineering', 'CASE 1%recruited a biomedical technician%Question 2: Define the following ventilator terms%', 'Biomedical Engineering short answer 4'),
('biomedical-engineering', 'CASE 1%organising a workshop training programme on ventilators%Question 1: Types of ventilator%', 'Biomedical Engineering short answer 4'),
('biomedical-engineering', 'Case II%setting up an x-ray unit at the hospital%Question 4. Draw a block diagram of an X-ray unit%', 'Biomedical Engineering Case 1 a)'),
('biomedical-engineering', 'CASE II%You are newly appointed at one of the hospitals%3. What is medical equipment life cycle?%', 'Biomedical Engineering Case 2 a)'),
('electrical-engineering-2025', 'Inside a hollow charged conducting sphere, the electric field%', 'Electrical Engineering MCQ 7'),
('electrical-engineering-2025', 'CASE 1%A ferro-alloy industry located in Pasakha%5. Explain why transformers are rated in kVA%', 'Electrical Engineering MCQ 13'),
('electrical-engineering-2025', 'The open circuit test is carried out in a transformer to find the%', 'Electrical Engineering MCQ 14'),
('electrical-engineering-2025', 'CASE I%The Kingdom of Bhutan is blessed%2. Discuss the merits and demerits of hydro-power plants%', 'Electrical Engineering Case II Q ii)'),
('electrical-engineering-2025', 'Case 1%A country endowed with abundant coal%schematic arrangement of a large ROR hydroelectric%', 'Electrical Engineering Case II Q ii)'),
('agriculture', 'The Headquarter of FAO (Food and Agriculture Organisation) is in:%', 'Agriculture MCQ 14'),
('architecture', 'The property of concrete measured by the slump test is%', 'Architecture MCQ 14'),
('architecture', 'The best orientation of the main living spaces in a building for passive solar energy gain%', 'Architecture MCQ 24'),
('civil-engineering', 'A combine footing is adopted when%', 'Civil Engineering MCQ 5'),
('civil-engineering', 'The target mean strength fcm for concrete mix design obtained from the characteristic stre%', 'Civil Engineering MCQ 24'),
('veterinary-science', 'Lodgement site of renal calculi:%', 'Veterinary Science MCQ 3'),
('veterinary-science', 'In veterinary medicine, what does the term "pathognomonic" mean?%', 'Veterinary Science MCQ 6'),
('veterinary-science', 'Giardiasis is the parasite of%', 'Veterinary Science MCQ 26'),
('veterinary-science', 'Question 1: A rabid cow at Samdrupjongkhar%3. Describe the modes of transmission of rabies%', 'Veterinary Science short answer 2 c'),
('veterinary-science', 'You receive a call from a farmer who owns a herd of 15 dairy cows%a) What is your tentative%', 'Veterinary Science short answer 4 a'),
('veterinary-science', 'You receive a call from a farmer who owns a herd of 15 dairy cows%b) Would you recommend post%', 'Veterinary Science short answer 4 c'),
('veterinary-science', 'Question 2: Dystocia in a Jersey heifer%1. What are the causes of dystocia in a cow?%', 'Veterinary Science Case I Qc'),
('veterinary-science', 'Question 3: Caesarean section in a cow (procedure)%', 'Veterinary Science Case I Qf'),
('dental-surgery', 'Which of the following dental cement component accelerates the formation of reparative dentin?%', 'Dentistry MCQ 18'),
('dental-surgery', 'Which of the following is not considered a host factor for dental caries?%', 'Dentistry MCQ 19'),
('dental-surgery', 'The primate spaces are related to the position of the diastema that are%', 'Dentistry MCQ 22'),
('dental-surgery', 'Which of the following is common in all forms of shock?%', 'Dentistry MCQ 24'),
('dental-surgery', 'Trigeminal neuralgia is characterized by%', 'Dentistry MCQ 26'),
('dental-surgery', 'Primary dentition period is%', 'Dentistry MCQ 30'),
('dental-surgery', 'Answer the following on caries prevention.%b) Explain the mechanism of action of fluoride%', 'Dentistry short answer 4'),
('biotechnology', 'Gene pairs on separate chromosome pairs assort independently at%', 'Biotechnology MCQ 7'),
('biotechnology', 'Phenotype of two heterozygote are intermediate purple colour flower cross with white%', 'Biotechnology MCQ 11'),
('biotechnology', 'Plasmids are important in biotechnology because they are%', 'Biotechnology MCQ 14'),
('biotechnology', 'Time between onset of infection process and reproduction of pathogen is called as%', 'Biotechnology MCQ 18'),
('biotechnology', 'Single Nucleotide Polymorphisms (SNPs) is a detection method based on the extending%', 'Biotechnology MCQ 21'),
('biotechnology', 'A unit of measure of recombination frequency%', 'Biotechnology MCQ 24'),
('biotechnology', 'The position of a gene whose variant alleles contribute to quantitative variation%', 'Biotechnology MCQ 30'),
('biotechnology', 'What are the basic steps of polymerase chain reaction (PCR)? Explain.%', 'Biotechnology short answer 2'),
('biotechnology', 'Case I%You are given wheat cultivar A with a resistance gene for stripe rust%', 'Biotechnology Case I Qc'),
('biotechnology', 'Case II%The Agriculturists wanted to know the possible benefits of "Terminator technology"%', 'Biotechnology Case I Qe')
) as x(spec, pat, note)
join public.specialisations sp on sp.code = x.spec
join public.questions q on q.specialisation_id = sp.id and q.stem like x.pat and q.status <> 'archived'
  and q.paper_id = (select id from public.exam_papers where code = 'me-technical-3')
on conflict do nothing returning question_id, year;
commit;
