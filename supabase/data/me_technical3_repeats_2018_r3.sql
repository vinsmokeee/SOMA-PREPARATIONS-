-- BCSE 2018 Technical Paper III round 3: questions that repeat ones already in the bank, recorded as 2018 appearances (not loaded twice).
begin;
insert into public.question_appearances (question_id, year, note)
select q.id, 2018, 'Also asked in BCSE 2018 Technical Paper III: ' || x.note
from (values
('urban-planning', 'The first known town planner, ______, introduced the principles of straight%', 'Urban Planning MCQ 18'),
('urban-planning', 'Which one of the following planning model emphasizes that the role of the planner%', 'Urban Planning MCQ 21'),
('urban-planning', 'The formula to calculate FAR is:%', 'Urban Planning MCQ 25'),
('urban-planning', 'The percentage of urban population of Bhutan in 2017 was:%', 'Urban Planning MCQ 28'),
('urban-planning', 'List down five principles of New Urbanism.%', 'Urban Planning Case II Q1'),
('radiology', 'Concerning radiation protection to staff and patients%', 'Radiology MCQ 3'),
('radiology', 'An example of stochastic effect of ionizing radiation is%', 'Radiology MCQ 5'),
('radiology', 'Which of the following is an ionizing radiation?%', 'Radiology MCQ 8'),
('radiology', 'The typical range of kVp used in mammography is%', 'Radiology MCQ 11'),
('radiology', 'The device that converts Alternating current to Direct current is%', 'Radiology MCQ 14'),
('radiology', 'Barium follow through study is performed to assess%', 'Radiology MCQ 16'),
('radiology', 'In digital subtraction angiography%', 'Radiology MCQ 17'),
('radiology', 'In Magnetic Resonance Imaging ( MRI) Patient%s anatomy is best given in%', 'Radiology MCQ 21'),
('radiology', 'The CT number is%', 'Radiology MCQ 23'),
('radiology', 'The frequencies of ultrasound used in medical imaging are in the range of%', 'Radiology MCQ 26'),
('radiology', 'During ultrasonography, the structure that does not produce any echoes%', 'Radiology MCQ 27'),
('radiology', 'CASE II%A 25-year-old male was admitted%5. Give an account of CT urography%', 'Radiology short answer 2'),
('radiology', 'Ultrasound.%b) What are the artefacts of USG?%', 'Radiology short answer 4 (part b)'),
('radiology', 'CASE I%A young man of 25 years%2. (i) What do you understand by FAST?%', 'Radiology Case I Q2 (FAST)'),
('radiology', 'Ultrasound.%a) Briefly describe the ultrasound transducer.%', 'Radiology Case I Q2 (transducer)'),
('radiology', 'CASE I%A young man of 25 years%3. Describe the contrast CT protocol for abdomen%', 'Radiology Case I Q4 (CT protocol)'),
('radiology', 'CASE II%An Indian labourer%(ii) What are the contraindications of contrast in CT?%', 'Radiology Case I Q4 (contraindications)'),
('radiology', 'CASE I%A young man of 25 years%4. (i) What are the common artifacts in MRI?%', 'Radiology Case I Q5 and Case II Q2'),
('radiology', 'CASE II%A 65-year-old lady%1. (i) What is your provisional diagnosis?%', 'Radiology Case II Q1'),
('radiology', 'CASE II%A 65-year-old lady%(ii) Write briefly on MR Angiography.%', 'Radiology Case II Q3'),
('radiology', 'CASE II%A 65-year-old lady%3. Compare and contrast the CT & MRI of brain%', 'Radiology Case II Q4'),
('radiology', 'CASE I%A 55-years-old lady%3. Describe the MRI stroke protocol at your center.%', 'Radiology Case II Q5'),
('physiotherapy', 'On assessment of a patient who has had a stroke, you notice that the patient demonstrates%', 'Physiotherapy MCQ 4'),
('physiotherapy', 'A physiotherapist is planning a treatment program for a patient who is recently diagnosed%', 'Physiotherapy MCQ 7'),
('physiotherapy', 'Healing of injuries occurs in three phases: inflammation phase, proliferation phase%', 'Physiotherapy MCQ 11'),
('physiotherapy', 'The following are the physiological responses to cold therapy during the first 15 to 20%', 'Physiotherapy MCQ 14'),
('physiotherapy', 'A female patient reveals that there are times when her hands usually fall asleep%', 'Physiotherapy MCQ 18'),
('physiotherapy', 'A physiotherapist is treating an elderly patient after a prolonged admission in an acute care%', 'Physiotherapy MCQ 20'),
('physiotherapy', 'Compared to an individual who lives a sedentary lifestyle, a physically-fit person usually%', 'Physiotherapy MCQ 22'),
('physiotherapy', 'Which of the following drugs is prescribed as a first line therapy for trigeminal neuralgia%', 'Physiotherapy MCQ 26'),
('physiotherapy', 'CASE II%Kinley Tshering%Describe corticospinal tract with a diagram%', 'Physiotherapy Case I Q9'),
('physiotherapy', 'Write a short note on cardiac rehabilitation.%b) Describe the phases of cardiac%', 'Physiotherapy Case II Q15'),
('drungtsho', 'ལྷེན་སྣའི་འོག་ལུ་ན་གཟུག་གླང་ཐབས་སུ་ཤུགས་%', 'Traditional Medicine MCQ 5'),
('drungtsho', 'མི་འདི་མིག་གིས་བལྟ་བའི་སྐབས་ ལུས་དབྱིབས་%', 'Traditional Medicine MCQ 6'),
('drungtsho', 'སྟོན་ཟླ་གསུམ་འདི་ ཟླཝ་ ༧ ༨ ༩ ཨིན་པ་ཅིན་ %', 'Traditional Medicine MCQ 7'),
('drungtsho', 'ནད་གཞི་གསང་རྟགས་ ༼ཅཀ༠༣༽གྱི་ནད་ལུ་སྨན་བཅོ%', 'Traditional Medicine MCQ 8'),
('drungtsho', 'ཆུ་གི་མདོག་དམར་སེར་དྲི་དུགས་ཆེ་བའི་གུ་རླངས་པ་ཡང་ཆེ%', 'Traditional Medicine MCQ 9'),
('drungtsho', 'བད་རླུང་ལྡན་པའི་ནདཔ་ཅིག་ སྨན་བཅོས་འབད་བར%', 'Traditional Medicine MCQ 11'),
('drungtsho', 'ཡ་མ་ཡ་སྲིན་གྱི་ནདཔ་ཅིག་ལུ་སྨན་བྱིན་ཏེ་ ས%', 'Traditional Medicine MCQ 13'),
('drungtsho', 'ནང་སྨན་ལྟེ་བ་ནང་ལུ་ དྲེག་ནད་ངོས་འཛིན་འབད%', 'Traditional Medicine MCQ 14'),
('drungtsho', 'སྨན་གཡའ་ཀྱི་%ལྗིད་ཚད་འབད་བ་ཅིན་%', 'Traditional Medicine MCQ 15'),
('drungtsho', 'ལྷ་པ་བསུབས་ཏེ་ སྣ་ཆུ་ཡང་ལས་ཡང་འཛག་ནི་དང་%', 'Traditional Medicine MCQ 17'),
('drungtsho', 'ནད་རྟགས་ལུ་ ན་ཟུག་གི་ཚོར་བ་མེད་པར་གཟུགས་%', 'Traditional Medicine MCQ 18'),
('drungtsho', 'ནད་རྟགས་ནང་ལུ་ མགུ་ཏོག་ན་ནི་དང་། བརྗེད་ང%', 'Traditional Medicine MCQ 20'),
('drungtsho', 'གློ་དང་དོན་ཧིང་ཁོད་སྟོད་ཚུ་ན་ནི་དང་ ལྕེ་%', 'Traditional Medicine MCQ 21'),
('drungtsho', 'ནདཔ་གཅིག་གིས་སླབ་པའི་ནད་རྟགས་ནང་ལུ་ ཕོཝ་%', 'Traditional Medicine MCQ 23'),
('drungtsho', 'སྤྱི་ལོ་ ༢༠༡༨ སྤྱི་ཟླ་ ༡༠ པའི་སྤྱི་ཚེས་ %', 'Traditional Medicine MCQ 24'),
('drungtsho', 'ནདཔ་གཅིག་སྨན་ཡིག་རྙིངམ་%སྨན་ཐང་ཆེན་%', 'Traditional Medicine MCQ 25'),
('drungtsho', 'ནད་རྟགས་ནང་ལུ་རུ་ཏོ་ལྷང་ལྷང་ན་ནི་དང་། ཚི%', 'Traditional Medicine MCQ 26'),
('drungtsho', 'གཟུགས་ཀྱི་པགས་ཀོ་གི་མདོག་གཞན་ལུ་གྱུར་ཏེ་%', 'Traditional Medicine MCQ 27'),
('drungtsho', 'ནད་རྟགས་ནང་ལུ་ གཟུགས་གཡའ་སྟེ་པགས་ཀོ་གི་བ%', 'Traditional Medicine MCQ 29'),
('drungtsho', 'གཞུང་ལས་གསུངས་པའི་འདུས་སོ་གསུམ་རེ་རེ་བཞི%', 'Traditional Medicine short answer 4')

) as x(spec, pat, note)
join public.specialisations sp on sp.code = x.spec
join public.questions q on q.specialisation_id = sp.id and q.stem like x.pat and q.status <> 'archived'
  and q.paper_id = (select id from public.exam_papers where code = 'me-technical-3')
on conflict do nothing returning question_id, year;
commit;
