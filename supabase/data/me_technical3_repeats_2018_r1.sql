-- BCSE 2018 Technical Paper III round 1: questions that repeat ones already in the bank, recorded as 2018 appearances (not loaded twice). Dentistry Case I and II = the whole 2025 cases (every question of each case).
begin;
insert into public.question_appearances (question_id, year, note)
select q.id, 2018, 'Also asked in BCSE 2018 Technical Paper III: ' || x.note
from (values
('forestry', 'The Ramsar Convention on Wetlands of International Importance was%', 'Forestry MCQ 12'),
('forestry', 'Environmental Impact Assessment (EIA) is one of the fundamental processes%', 'Forestry MCQ 14'),
('forestry', 'A type of relationship where one of the organisms benefits greatly%', 'Forestry MCQ 16'),
('forestry', 'The protected area constituted of 51.44% of the total land area of Bhutan%', 'Forestry MCQ 19'),
('forestry', 'Which of the following is the scientific method for measuring the amount of water%', 'Forestry MCQ 23'),
('forestry', 'Department of Forest and Park Services implemented REDD+ readiness project%', 'Forestry MCQ 27'),
('geology', 'Which of the following structures is the youngest?%', 'Geology MCQ 10'),
('geology', 'Marble is formed by the metamorphism of%', 'Geology MCQ 23'),
('geology', 'What are the geological hazard implications associated with the geo-tectonic%', 'Geology short answer 2'),
('geology', 'CASE II%Bhutan, much like the rest of the Indian subcontinent, was influenced by%', 'Geology Case II'),
('dental-surgery', 'If a patient walks into your chamber with an avulsed tooth in his hands%', 'Dentistry MCQ 2'),
('dental-surgery', 'At what intrauterine age does tooth start to develop normally?%', 'Dentistry MCQ 3'),
('dental-surgery', 'Development of body of mandible involves which one of the following?%', 'Dentistry MCQ 4'),
('dental-surgery', 'An effective medicine in treating Oral Fungal infection is%', 'Dentistry MCQ 6'),
('dental-surgery', 'Which of the following bacteria is most commonly associated with dental caries?%', 'Dentistry MCQ 7'),
('dental-surgery', 'A 5 year old boy has minute white specks on the buccal mucosa opposite to first molars%', 'Dentistry MCQ 8'),
('dental-surgery', 'The main cause of persistent apical periodontitis after root canal treatment is%', 'Dentistry MCQ 11'),
('dental-surgery', 'One of the following is given to pregnant mothers to prevent neural tube defects%', 'Dentistry MCQ 12'),
('dental-surgery', 'Trigeminal neuralgia is characterized by%', 'Dentistry MCQ 13'),
('dental-surgery', 'The duct of the submandibular salivary gland is:%', 'Dentistry MCQ 15'),
('dental-surgery', 'Denture stomatitis is seen in:%', 'Dentistry MCQ 16'),
('dental-surgery', 'In cancer patients, the associated lymph nodes are%', 'Dentistry MCQ 18'),
('dental-surgery', 'Local anaesthetics block nerve conduction by%', 'Dentistry MCQ 20'),
('dental-surgery', 'The most common cyst of dental origin in the oral cavity is%', 'Dentistry MCQ 21'),
('dental-surgery', 'Oozing of pus from the duct of a salivary gland is a sign of%', 'Dentistry MCQ 22'),
('dental-surgery', 'Chronic cheek biting in a patient with the habit of nail biting is also termed as%', 'Dentistry MCQ 24'),
('dental-surgery', 'Non carious wedge shaped tooth tissue loss along the buccal surface%', 'Dentistry MCQ 25'),
('dental-surgery', 'The most commonly accepted theory of the mechanisms of dentinal sensitivity is%', 'Dentistry MCQ 26'),
('dental-surgery', 'If AIDS stands for%then, DMFT stands for%', 'Dentistry MCQ 27'),
('dental-surgery', 'More severe form of allergic reaction to a drug involving oral mucosa and skin%', 'Dentistry MCQ 30'),
('dental-surgery', 'Answer the following on dental caries.%a) What do you understand by "dental decay"?%', 'Dentistry short answer 1'),
('dental-surgery', 'a) What is tooth avulsion? (2 marks)%', 'Dentistry short answer 2'),
('dental-surgery', 'a) What is fluoride? (1 mark)%', 'Dentistry short answer 4'),
('dental-surgery', 'CASE I%A 70-year-old man comes to your clinic with blistering mouth and skin lesions%', 'Dentistry Case I'),
('dental-surgery', 'CASE II%A young woman came to your clinic for a wisdom tooth extraction%', 'Dentistry Case II'),
('electrical-engineering-2025', 'Answer both parts.%b) If we slightly increase the rotor resistance of an induction motor%', 'Electrical MCQ 5'),
('electrical-engineering-2025', 'Answer both parts.%a) A 3-phase, 75 hp, 440 V induction motor has a full-load efficiency%', 'Electrical MCQ 6'),
('electrical-engineering-2025', 'The power-factor of series resonant circuit is%', 'Electrical MCQ 10'),
('electrical-engineering-2025', 'Thin laminations are used in a machine in order to reduce%', 'Electrical MCQ 11'),
('electrical-engineering-2025', 'In AC waveform, the relationship between frequency and time period is%', 'Electrical MCQ 13'),
('electrical-engineering-2025', 'Power transformers are generally designed to have maximum efficiency at%', 'Electrical MCQ 29'),
('electrical-engineering-2025', 'When the excitation is increased (over-excitation), the synchronous generator operates at%', 'Electrical MCQ 30'),
('electrical-engineering-2025', 'A 3-phase, 300 rpm synchronous motor%What is the apparent power%', 'Electrical short answer 2 b)'),
('electrical-engineering-2025', 'A 3-phase, 300 rpm synchronous motor%What would be the reactive power absorbed%', 'Electrical short answer 2 d)'),
('electrical-engineering-2025', 'A 3-phase, 300 rpm synchronous motor%The number of poles on the rotor is%', 'Electrical short answer 2 e)'),
('environmental-science', 'Which of the following is NOT a greenhouse gas?%', 'Environmental Science MCQ 5'),
('environmental-science', 'A type of plastic that is biodegradable has been in the news. The ingredient that makes it biodegrad%', 'Environmental Science MCQ 7'),
('environmental-science', 'The word atom is from a Greek word meaning%', 'Environmental Science MCQ 9'),
('environmental-science', 'Ozone in the upper atmosphere is produced from%', 'Environmental Science MCQ 11'),
('food-science', 'Most spoilage bacteria cannot grow below a water activity (aw) of about%', 'Food Technology MCQ 25'),
('food-science', 'The principle behind the application of several treatments to prevent bacterial growth is%', 'Food Technology MCQ 28')

) as x(spec, pat, note)
join public.specialisations sp on sp.code = x.spec
join public.questions q on q.specialisation_id = sp.id and q.stem like x.pat and q.status <> 'archived'
  and q.paper_id = (select id from public.exam_papers where code = 'me-technical-3')
on conflict do nothing returning question_id, year;
commit;
