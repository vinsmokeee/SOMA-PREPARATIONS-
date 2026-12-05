-- BCSE 2011 Technical Paper III round 3 (last 7 papers): questions that repeat ones already in the bank, recorded as 2011 appearances (not loaded twice). Survey Engineering MCQs 8, 9, 14 repeat GIS bank items and are recorded on those.
begin;
insert into public.question_appearances (question_id, year, note)
select q.id, 2011, 'Also asked in BCSE 2011 Technical Paper III: ' || x.note
from (values
('statistics', 'In statistics, a parameter is%', 'Statistics MCQ 4'),
('statistics', 'In a single throw of a single die, find the probability of obtaining either a 2 or a 5%', 'Statistics MCQ 8'),
('statistics', 'If the covariance between two random variables X and Y is zero, then%', 'Statistics MCQ 20'),
('survey-engineering', 'Which ellipsoid is used for DrukRef03 datum?%', 'Survey Engineering MCQ 1'),
('survey-engineering', 'The unique identifier or primary key that is used to link cadastral data to Thram data%', 'Survey Engineering MCQ 21'),
('gis', 'Which of the following characteristic of a satellite imagery is most relevant for studying%', 'Survey Engineering MCQ 8'),
('gis', 'The mathematical process used for generation of contour maps using a set of spot heights%', 'Survey Engineering MCQ 9'),
('gis', 'Which of the following is true?%', 'Survey Engineering MCQ 14'),
('survey-engineering', 'CASE III%establishing a functional land registration system, known as the%', 'Survey Engineering Case II Q1'),
('veterinary-science', 'Which is the gold standard test for laboratory diagnosis of rabies?%', 'Veterinary Science MCQ 4'),
('veterinary-science', 'One of these diseases is globally eradicated?%', 'Veterinary Science MCQ 8'),
('veterinary-science', 'What would be the most appropriate treatment for organophosphorus toxicity in a calf?%', 'Veterinary Science MCQ 12'),
('veterinary-science', 'Which one of the following is the most effective anthelmintic for treatment of Fasciol%', 'Veterinary Science MCQ 17'),
('veterinary-science', 'Which is the antineoplastic drug of choice in treating early stage of canine%', 'Veterinary Science MCQ 20'),
('veterinary-science', 'Which is the causative agent for Glanders in horse?%', 'Veterinary Science MCQ 21'),
('veterinary-science', 'What is the primary metabolic disorder that causes milk fever in cattle?%', 'Veterinary Science MCQ 26'),
('veterinary-science', 'You receive a call from a farmer who owns a herd%d) What would be your recommend%', 'Veterinary Science short answer 4b'),
('veterinary-science', 'You receive a call from a farmer who owns a herd%c) What is your recommendation on disp%', 'Veterinary Science short answer 4c'),
('forestry', 'The evergreen broad-leaved forest constitutes a major forest type of Bhutan. Among the%', 'Forestry MCQ 11'),
('forestry', 'The forest regeneration assessment was carried out in 2 hectares under conifer forest%', 'Forestry MCQ 19'),
('forestry', 'Among the following different pines found in Bhutan, which pine is mainly used for the%', 'Forestry MCQ 28'),
('physiotherapy', 'Which of the following statements is FALSE regarding spondylolisthesis at L5-S1?%', 'Physiotherapy MCQ 3'),
('physiotherapy', 'The presence of increased amount of reduced Hb in blood causes:%', 'Physiotherapy MCQ 7'),
('physiotherapy', 'Usually dry, leathery and painless are the characteristic features of%', 'Physiotherapy MCQ 19'),
('physiotherapy', 'Dorsal subluxation of the lower end of the ulna due to the retarded growth%', 'Physiotherapy MCQ 26'),
('physiotherapy', 'Which of the following tendons are inflamed or involved in the De Quervain%', 'Physiotherapy MCQ 27'),
('optometry', 'Case II%Miss Eden, 32 years old accountant%9. Write a short note on Lasers in Ophthalmology%', 'Optometry short answer 4'),
('radiology', 'The binding energy of electrons%', 'Radiology MCQ 3'),
('radiology', 'Which of following statements is true about dosimetry?%', 'Radiology MCQ 7'),
('radiology', 'Concerning radiation protection to staff and patients%', 'Radiology MCQ 11'),
('radiology', 'The foramen of Monroe connects the%', 'Radiology MCQ 14'),
('radiology', 'Which artery is NOT part of the circle of Willis?%', 'Radiology MCQ 15'),
('radiology', 'All of the following are branches of the arch of Aorta EXCEPT%', 'Radiology MCQ 18'),
('radiology', 'Proton density is a Magnetic Resonance image contrast acquired by%', 'Radiology MCQ 19'),
('radiology', 'Regarding the imaging modalities of the chest, which of the following%', 'Radiology MCQ 21'),
('radiology', 'The frequencies of ultrasound used in medical imaging are in the range of%', 'Radiology MCQ 22'),
('radiology', 'Regarding the hysterosalpingography, the correct statement is%', 'Radiology MCQ 29'),
('radiology', 'Case 1%You are the Radio-technologist%2. Answer the following on X-ray interactions with matter%', 'Radiology short answer 1'),
('radiology', 'What is radiography? Draw a labelled diagram of an X-ray tube with a rotating anode%', 'Radiology short answer 2'),
('radiology', 'Compare and contrast ultrasonography, computed tomography and magnetic resonance%', 'Radiology short answer 3'),
('radiology', 'Radiation dosimetry and effects.%b) Describe the deterministic effects of radiation%', 'Radiology short answer 4'),
('radiology', 'Case I%You are a Radio-Technologist on duty.%Chest X-Ray PA view%', 'Radiology Case I Q5'),
('radiology', 'CASE I%A 55-years-old lady with a known case of hypertension%chest X-ray PA%', 'Radiology Case I Q5'),
('radiology', 'Case 1: Teaching radiographic positioning%(iv) X-ray right ankle mortise view%', 'Radiology Case I Q2'),
('radiology', 'Case 1: Teaching radiographic positioning%(iii) X-ray cervical spine lateral view%', 'Radiology Case I Q6'),
('radiology', 'Case 1: Teaching radiographic positioning%(vi) X-ray PNS (paranasal sinuses) AP view%', 'Radiology Case I (PNS)'),
('radiology', 'Case 1: Teaching radiographic positioning%(vii) X-ray left shoulder Y-view%', 'Radiology Case I Q7'),
('radiology', 'Case 1: Teaching radiographic positioning%(viii) X-ray right wrist AP view%', 'Radiology Case I Q8')
) as x(spec, pat, note)
join public.specialisations sp on sp.code = x.spec
join public.questions q on q.specialisation_id = sp.id and q.stem like x.pat and q.status <> 'archived'
  and q.paper_id = (select id from public.exam_papers where code = 'me-technical-3')
on conflict do nothing returning question_id, year;
commit;
