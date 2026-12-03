-- BCSE 2015 Technical Paper III round 3: questions that repeat ones already in the bank, recorded as 2015 appearances (not loaded twice). Statistics Case (research proposal) covers the 6 rows of the 2016 case; Urban Planning short answer 2 covers 2 rows; Traditional Medicine MCQ 10 tags both live copies.
begin;
insert into public.question_appearances (question_id, year, note)
select q.id, 2015, 'Also asked in BCSE 2015 Technical Paper III: ' || x.note
from (values
('statistics', 'Which of the following is not a method applied in collecting primary data?%', 'Statistics MCQ 1'),
('statistics', 'Which of the following is not a component of a time series?%', 'Statistics MCQ 12'),
('statistics', 'Which of the following is not a property of a good estimator?%', 'Statistics MCQ 15'),
('statistics', 'Explain Type I and Type II errors in testing of a hypothesis.%', 'Statistics short answer 4'),
('statistics', 'Case 1: Research proposal on alcohol abuse%', 'Statistics Case II (research proposal)'),
('urban-planning', 'Type of urban development that maximizes the amount of residential, business%', 'Urban Planning MCQ 15'),
('urban-planning', 'The City Beautiful Movement that flourished during 1890s and 1900s%', 'Urban Planning MCQ 18'),
('urban-planning', 'As per Kevin Lynch, which of the following five elements form the image of a%', 'Urban Planning MCQ 19'),
('urban-planning', '____________is an international movement to reform the design of built%', 'Urban Planning MCQ 20'),
('urban-planning', 'The Thimphu Structure Plan 2004 was based on the principles of%', 'Urban Planning MCQ 22'),
('urban-planning', '_________is a thoroughfare that is lined with buildings.%', 'Urban Planning MCQ 26'),
('urban-planning', '%Universal design% of buildings and public spaces means%', 'Urban Planning MCQ 28'),
('urban-planning', 'A deliberately planned, overall effort to change the urban environment by%', 'Urban Planning MCQ 30'),
('urban-planning', 'a) What is land pooling? (2 marks)%', 'Urban Planning short answer 1 a)'),
('urban-planning', 'b) What public facilities and amenities can be developed on the pooled land?%', 'Urban Planning short answer 1 b)'),
('urban-planning', 'Answer the following on zoning and precincts.%', 'Urban Planning short answer 2'),
('urban-planning', 'Describe the types of spatial plans in Bhutan.%', 'Urban Planning short answer 4'),
('radiology', 'The emulsion layer of a film consists of%', 'Radiology MCQ 2'),
('radiology', 'The thickness of the lead apron is%', 'Radiology MCQ 7'),
('radiology', 'The SI unit of absorbed dose is the%', 'Radiology MCQ 9'),
('radiology', 'Which of the following does not affect the quality of the primary X-ray beam?%', 'Radiology MCQ 10'),
('radiology', 'The tube current used for fluoroscopic mode is%', 'Radiology MCQ 16'),
('radiology', 'Inversion recovery pulse sequence in MRI begins with RF pulse of:%', 'Radiology MCQ 17'),
('radiology', 'Spatial resolution in CT is improved by%', 'Radiology MCQ 19'),
('radiology', 'Road mapping is a technique used in%', 'Radiology MCQ 24'),
('radiology', 'An example of stochastic effect of ionizing radiation is%', 'Radiology MCQ 26'),
('veterinary-science', 'Which of the following animals serve as a source of Trichinella spp. infection?%', 'Veterinary Science MCQ 3'),
('veterinary-science', 'The process of spreading malignant tumour cells across different organs and systems in the body is called%', 'Veterinary Science MCQ 5'),
('veterinary-science', 'In veterinary medicine, what does the term "pathognomonic" mean?%', 'Veterinary Science MCQ 7'),
('veterinary-science', 'For diagnosis of rabies in a cow, brain sample should be preserved in%', 'Veterinary Science MCQ 9'),
('veterinary-science', 'The field diagnostic test for mastitis that is based on the detection of leucocytosis in milk is termed as:%', 'Veterinary Science MCQ 25'),
('veterinary-science', 'Question 2: Foot and mouth disease (clinical signs and lab%Describe in detail the clinical signs and morbidity patterns%', 'Veterinary Science Case 2 (i)'),
('veterinary-science', 'Question 2: Foot and mouth disease (clinical signs and lab%types of samples that you would collect%', 'Veterinary Science Case 2 (ii)'),
('veterinary-science', 'Question 3: Foot and mouth disease (serotypes, transmission%types of serotypes of FMD virus prevalent globally%', 'Veterinary Science Case 2 (iii)'),
('veterinary-science', 'Question 3: Foot and mouth disease (serotypes, transmission%Of all cloven-hoofed species in Bhutan%', 'Veterinary Science Case 2 (iv)'),
('veterinary-science', 'Question 3: Foot and mouth disease (serotypes, transmission%Compare and contrast the control measures%', 'Veterinary Science Case 2 (vii)'),
('veterinary-science', 'Question 3: Foot and mouth disease (serotypes, transmission%possible factors that pose major challenges%', 'Veterinary Science Case 2 (viii)'),
('public-health', 'The hypothesis %Oral contraceptive pill use causes ovarian cancer%', 'Public Health MCQ 20'),
('drungtsho', 'ཆུ་གི་མདོག་དམར་སེར་དྲི་དུགས་ཆེ་བའི་གུ་རླངས་པ་%', 'Traditional Medicine MCQ 10')

) as x(spec, pat, note)
join public.specialisations sp on sp.code = x.spec
join public.questions q on q.specialisation_id = sp.id and q.stem like x.pat and q.status <> 'archived'
  and q.paper_id = (select id from public.exam_papers where code = 'me-technical-3')
on conflict do nothing returning question_id, year;
commit;
