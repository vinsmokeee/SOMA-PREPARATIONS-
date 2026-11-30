-- BCSE 2021 Technical Paper III round 3: questions that repeat ones already in the bank, recorded as 2021 appearances (not loaded twice).
begin;
insert into public.question_appearances (question_id, year, note)
select q.id, 2021, 'Also asked in BCSE 2021 Technical Paper III: ' || x.note
from (values
('mining', 'Strip mining is a method of%', 'Mining MCQ 17'),
('mining', 'Minimum metal percentage, at which mining is profitable, is known as%', 'Mining MCQ 18'),
('mining', 'The mining terminology, exploitation or winning is%', 'Mining MCQ 19'),
('mining', 'Grab sampling consists in%', 'Mining MCQ 20'),
('mining', 'The conversion factor of land area from hectare to acre is:%', 'Mining MCQ 22'),
('mining', 'List down and explain each of the properties of explosives.%', 'Mining short answer 1'),
('mining', 'CASE I%Mining Corporation%1. What are the processes you will go through to complete%', 'Mining Case I Q9'),
('nutrition-dietetics', 'Part II, question 1. Explain the following: a) Glycemic index (GI)%', 'Nutrition and Dietetics short answer 1a'),
('optometry', 'CASE II%(ix) What advice would you give to the parents to halt/slow the progression%', 'Optometry short answer 1'),
('optometry', 'Case I: Myopia in an 8-year-old girl%3. Briefly describe current evidence-based interventions to slow%', 'Optometry short answer 1'),
('optometry', 'CASE II%(iv) With the help of a diagram explain the working principle of a retinoscope%', 'Optometry Case I Q8'),
('optometry', 'Case I: Myopia in an 8-year-old girl%working principle of retinoscopy%', 'Optometry Case I Q8'),
('optometry', 'Case II: Sudden central vision loss in a 68-year-old%Include optical and non-optical devices%', 'Optometry Case II Q10'),
('physiotherapy', 'You are assessing a comatosed patient who is breathing independently in the%', 'Physiotherapy MCQ 8'),
('physiotherapy', 'Case I%A 57-year-old woman%2. What are the indications for a chest drain%', 'Physiotherapy Case I Q2'),
('physiotherapy', 'Case I%A 57-year-old woman%8. List a few precautions you would take while ambulating%', 'Physiotherapy Case I Q4'),
('physiotherapy', 'Case I%A 57-year-old woman%9. List the inferences that can be drawn from a contralateral%', 'Physiotherapy Case I Q14'),
('physiotherapy', 'Case I%A 57-year-old woman%3. Write a brief note on tactile fremitus.%', 'Physiotherapy Case I Q15'),
('physiotherapy', 'Case II%A 40-year-old female physician%10. What are the progressive stages of disc%', 'Physiotherapy Case II Q4'),
('physiotherapy', 'Case II%A 40-year-old female physician%14. This patient also has a positive diurnal SLR%', 'Physiotherapy Case II Q7'),
('physiotherapy', 'Case II%A 40-year-old female physician%17. How can you differentiate nerve root%', 'Physiotherapy Case II Q12'),
('physiotherapy', 'Case II%A 40-year-old female physician%19. Mention five differential diagnoses%', 'Physiotherapy Case II Q14'),
('physiotherapy', 'Case II%A 40-year-old female physician%20. Mention a single surgical indication%', 'Physiotherapy Case II Q15'),
('radiology', 'In which of the following conditions does the X-ray attenuation increases?%', 'Radiology MCQ 1'),
('radiology', 'The radiation dose limit for a radiation worker within one year is:%', 'Radiology MCQ 8'),
('radiology', 'The electromagnetic radiation with highest energy is%', 'Radiology MCQ 9'),
('radiology', 'Isotopes are atoms that%', 'Radiology MCQ 10'),
('radiology', 'An example of stochastic effect of ionizing radiation is%', 'Radiology MCQ 11'),
('radiology', 'The frequency of the transducer effects:%', 'Radiology MCQ 13'),
('radiology', 'The CT number is%', 'Radiology MCQ 16'),
('radiology', 'Patient dose for mammography is best measured as%', 'Radiology MCQ 24'),
('radiology', 'Which one of the following is the dimeric contrast media?%', 'Radiology MCQ 27'),
('radiology', 'CASE II%A 25-year-old male%5. Give an account of CT urography%', 'Radiology Case I Q4'),
('radiology', 'CASE I%A 55-years-old lady%1. (i) What is your provisional diagnosis?%', 'Radiology Case II Q1'),
('radiology', 'CASE I%A 55-years-old lady%3. Describe the MRI stroke protocol at your center%', 'Radiology Case II Q2'),
('radiology', 'CASE II%A 25-year-old male%6. Write short note on calcium scoring in coronary angiogram%', 'Radiology Case II Q3'),
('statistics', 'Which one of the following is NOT the summary of statistical measures?%', 'Statistics MCQ 6'),
('drungtsho', 'ལུས་ཀྱི་གཞོགས་གཅིག་བེམ་མམ་བེམ་པོ་ལྟར་ཚོར་བ་དང%', 'Traditional Medicine MCQ 4'),
('drungtsho', 'ནད་གཞི་གསང་རྟགས་ ༼ཅཀ༠༣༽གྱི་ནད་ལུ་སྨན་བཅོས་ཀྱི%', 'Traditional Medicine MCQ 8'),
('drungtsho', 'དོམ་མཁྲིས་བརྒྱད་པ་སྦྱར་བའི་མཁུར་བཀང་། ཡང་ན་ ག%', 'Traditional Medicine MCQ 9'),
('drungtsho', 'ནདཔ་གཅིག་ མགུ་ཏོ་གི་སྐྱ་འབུད་འགྱོ་དེ་ ཁྱོད་འབ%', 'Traditional Medicine MCQ 11'),
('drungtsho', 'ལྷ་པ་བསུབས་ཏེ་ སྣ་ཆུ་ཡང་ལས་ཡང་འཛག་ནི་དང་ དྲིམ%', 'Traditional Medicine MCQ 17'),
('drungtsho', 'ནདཔ་གཅིག་གིས་སླབ་པའི་ནད་རྟགས་ནང་ལུ་ ཕོཝ་སྦོ་ན%', 'Traditional Medicine MCQ 23'),
('drungtsho', 'སྤྱི་ལོ་ ༢༠༡༨ སྤྱི་ཟླ་ ༡༠ པའི་སྤྱི་ཚེས་ ༧ ལུ་%', 'Traditional Medicine MCQ 24'),
('drungtsho', 'ཐོག་མར་གློ་བར་ཁྲག་དང་ཆུ་སེར་རྒྱས་ནས་རྨ་འདོན་པ%', 'Traditional Medicine MCQ 30')
) as x(spec, pat, note)
join public.specialisations sp on sp.code = x.spec
join public.questions q on q.specialisation_id = sp.id and q.stem like x.pat and q.status <> 'archived'
  and q.paper_id = (select id from public.exam_papers where code = 'me-technical-3')
on conflict do nothing returning question_id, year;
commit;
