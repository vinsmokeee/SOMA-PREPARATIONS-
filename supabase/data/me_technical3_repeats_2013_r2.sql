-- BCSE 2013 Technical Paper III round 2: questions that repeat ones already in the bank, recorded as 2013 appearances (not loaded twice).
begin;
insert into public.question_appearances (question_id, year, note)
select q.id, 2013, 'Also asked in BCSE 2013 Technical Paper III: ' || x.note
from (values
('microbiology', 'Who postulates the “Germ theory of diseases”?%', 'Microbiology MCQ 27'),
('mbbs-medicine', 'Signs of placental separation after delivery include%', 'MBBS / Medicine MCQ 24'),
('mbbs-medicine', 'APGAR''s score includes all the following EXCEPT:%', 'MBBS / Medicine MCQ 30'),
('mechanical-engineering', 'Centrifugal force acting on the rim causes%on the flywheel arms.%', 'Mechanical Engineering MCQ 1'),
('mechanical-engineering', 'Kinematic viscosity is the%', 'Mechanical Engineering MCQ 2'),
('mechanical-engineering', 'If two shafts are made of same materials and diameter of one shaft is half of the other, power%', 'Mechanical Engineering MCQ 4'),
('mechanical-engineering', 'The productivity of a plant producing 200 parts per shift of 8 hours is 5/6%', 'Mechanical Engineering MCQ 6'),
('mechanical-engineering', 'The diagram shows the pressure vs flow capacity graph of a relief valve%', 'Mechanical Engineering MCQ 7'),
('mechanical-engineering', 'Stoichiometric ratio is%', 'Mechanical Engineering MCQ 10'),
('mechanical-engineering', 'The factor of safety for ductile materials is based on:%', 'Mechanical Engineering MCQ 12'),
('mechanical-engineering', 'A pipe carrying a fluid of density%narrows from 100 mm diameter at end A to 50 mm%', 'Mechanical Engineering MCQ 20'),
('mechanical-engineering', 'In compression-ignition engine%', 'Mechanical Engineering MCQ 23'),
('mechanical-engineering', '__________ are most commonly used for pneumatic control applications.%', 'Mechanical Engineering MCQ 28'),
('mechanical-engineering', 'The product of diametral pitch and circular pitch in spur gear is equal to:%', 'Mechanical Engineering MCQ 30'),
('medical-laboratory-technology', 'The body''s response to measles is example of%', 'Medical Laboratory Technology MCQ 4'),
('medical-laboratory-technology', 'Which of the following statements is considered a major incompatib%', 'Medical Laboratory Technology MCQ 7'),
('medical-laboratory-technology', 'You are given 10ml stock solution of 20mg/mL. What would be the%', 'Medical Laboratory Technology MCQ 25'),
('mining', 'In Bhutan, which one of the following machines is mostly used to excavate%', 'Mining MCQ 3'),
('mining', 'Which one of the following is softest mineral?%', 'Mining MCQ 9'),
('mining', 'The colour of the mineral in powder form is termed as%', 'Mining MCQ 10'),
('mining', 'There is a coal seam deposited in a hilly terrain and is having overburden%', 'Mining MCQ 12'),
('mining', 'Ultimate Pit slope is the angle made by the imaginary line joining the%', 'Mining MCQ 14'),
('mining', 'A dumper takes 10 minutes to travel from crusher point to working face%', 'Mining MCQ 23'),
('mining', 'Which of the following is not a drilling method to drill blast hole?%', 'Mining MCQ 27'),
('mining', 'Which of the following, by geological definition, is not a rock?%', 'Mining MCQ 29'),
('mining', 'What are some of the advantages of doing open cast mining?%', 'Mining short answer 4'),
('mining', 'CASE I%(SMCL)%1. What are the processes you will go through%', 'Mining Case I Q1'),
('mining', 'CASE I%(SMCL)%3. Assume a suitable place as dump yard%', 'Mining Case I Q3'),
('mining', 'CASE II%private mining company%3. What are various activity you need%', 'Mining Case II Q1'),
('mining', 'CASE II%cement plant at Gelephu%6. How will you plan for the restoration%', 'Mining Case II Q4'),
('mining', 'CASE II%cement plant at Gelephu%5. What is OHS and why is it important%', 'Mining Case II Q6'),
('law', 'The act by which a state, in compliance with a formal demand or request, surrenders%', 'Law MCQ 41'),
('law', 'The Convention on International Trade in Endangered Species deals with wild Fauna%', 'Law MCQ 25'),
('law', 'Which of the following best explains Jus ad bellum and Jus in bello?%', 'Law MCQ 36'),
('law', 'Case II%In this Digital Age%Describe in what circumstances can arbitral award be refused%', 'Law short answer 4'),
('nursing', 'A 56-year-old blind and deaf patient without an attendant has been admitted in your ward%', 'Nursing MCQ 25'),
('nursing', 'Case I: Newly diagnosed diabetes%1. Describe the following serum glucose tests%', 'Nursing Case I Q1'),
('nursing', 'Case I: Newly diagnosed diabetes%2. Explain what the haemoglobin A1c%', 'Nursing Case I Q2'),
('nursing', 'Case I: Newly diagnosed diabetes%3. How would you explain to Mr Dorji%', 'Nursing Case I Q3'),
('nursing', 'Case I: Newly diagnosed diabetes%4. Explain the difference between type 1 diabetes%', 'Nursing Case I Q4'),
('nursing', 'Case I: Newly diagnosed diabetes%5. What are the potential long-term complications%', 'Nursing Case I Q5'),
('nutrition-dietetics', 'A 34-year-old female has reported with a history of forgetfulness%', 'Nutrition and Dietetics MCQ 26'),
('nutrition-dietetics', 'Part II, question 2. Explain food records (food diary)%', 'Nutrition and Dietetics Case I Q2 (food records)'),
('nutrition-dietetics', 'Part II, question 3. Explain the food frequency questionnaire (FFQ)%', 'Nutrition and Dietetics Case I Q2 (FFQ)'),
('nutrition-dietetics', 'Part II, question 4. Explain the 24-hour dietary recall%', 'Nutrition and Dietetics Case I Q2 (24-hour recall)'),
('physiotherapy', 'Write a short note on above-knee amputation.%b) Pathomechanical factors%', 'Physiotherapy Case I Q4')

) as x(spec, pat, note)
join public.specialisations sp on sp.code = x.spec
join public.questions q on q.specialisation_id = sp.id and q.stem like x.pat and q.status <> 'archived'
  and q.paper_id = (select id from public.exam_papers where code = 'me-technical-3')
on conflict do nothing returning question_id, year;
commit;
