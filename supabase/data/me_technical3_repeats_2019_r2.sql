-- BCSE 2019 Technical Paper III round 2: questions that repeat ones already in the bank, recorded as 2019 appearances (not loaded twice).
begin;
insert into public.question_appearances (question_id, year, note)
select q.id, 2019, 'Also asked in BCSE 2019 Technical Paper III: ' || x.note
from (values
('environmental-science', 'Bhutan designated its first protected area in%', 'Environmental Science MCQ 2'),
('environmental-science', 'Which of the following is the most responsible for world water crisis%', 'Environmental Science MCQ 21'),
('environmental-science', 'Which of the following is an example of a one-way ecological cycle%', 'Environmental Science MCQ 26'),
('forestry', 'The interaction between individuals of the same species or different species at%', 'Forestry MCQ 1'),
('forestry', 'During the National Forest Inventory exercise, one of the parameters measured%', 'Forestry MCQ 5'),
('forestry', 'Forest fragmentation is a major issue in managing and conserving the forest%', 'Forestry MCQ 17'),
('forestry', 'Evolutionary mechanism that leads to adaptation is;%', 'Forestry MCQ 19'),
('forestry', 'Selecting good seeds is critical in raising seedlings in the nursery. Seeds%', 'Forestry MCQ 20'),
('forestry', 'The onset of Monsoon South Asia starts from West to East along the Himalayan%', 'Forestry MCQ 23'),
('forestry', 'The Department of Forest was the first Department established in Bhutan in the%', 'Forestry MCQ 25'),
('forestry', 'Department of Forest and Park Services implemented REDD+ readiness project.%', 'Forestry MCQ 28'),
('forestry', 'Green Bhutan Corporation Limited (GBCL) is the first state-owned enterprise%', 'Forestry MCQ 29'),
('forestry', 'What is forest thinning and why is it important in forest management?%', 'Forestry short answer 2'),
('gis', 'The line of latitudes and longitudes are very important because they are%', 'GIS MCQ 1'),
('gis', 'GIS deals with which kind of data?%', 'GIS MCQ 2'),
('gis', 'Which of the following statements is TRUE about the capabilities of GIS?%', 'GIS MCQ 3'),
('gis', 'By Spatial data, we mean the data that has______________.%', 'GIS MCQ 5'),
('gis', 'Geo-referencing refers to%', 'GIS MCQ 7'),
('gis', 'The map projection used in DRUKREF03 grid is%', 'GIS MCQ 11'),
('gis', 'The DRUKREF 03, the National Geodetic Reference Datum in Bhutan is equivalent%', 'GIS MCQ 12'),
('gis', 'TIN stands for%', 'GIS MCQ 15'),
('gis', 'Which one of the following define Contour interval (CI)?%', 'GIS MCQ 16'),
('gis', 'What does SDI stands for?%', 'GIS MCQ 21'),
('gis', 'Which of the following method is used to align an unreferenced dataset with one%', 'GIS MCQ 24'),
('gis', 'A small-scale map would show (choose the best response)%', 'GIS MCQ 26'),
('gis', 'The best approach for storing a large quantity of GIS dataset that need to be%', 'GIS MCQ 27'),
('gis', 'The process of using known values of a point to estimate the value of unknown%', 'GIS MCQ 30'),
('gis', 'What is the difference between raster and vector data structures? Explain how%', 'GIS short answer 2'),
('gis', 'CASE I%Land is a scarce resource in Bhutan. As a rugged country in the%', 'GIS Case I Q1'),
('geology', 'Exfoliation is a form of:%', 'Geology MCQ 16'),
('geology', 'The contacts of shallow dipping beds of sedimentary rocks if not faulted%', 'Geology MCQ 19'),
('geology', 'The coal in Bhutan is found in which formation?%', 'Geology MCQ 29'),
('geology', 'Briefly explain the concept of rock deformation and provide examples of different types%', 'Geology short answer 1'),
('geology', 'What are the geological hazard implications associated with the geo-tectonic and%', 'Geology short answer 4'),
('horticulture', 'Topiary is:%', 'Horticulture MCQ 7'),
('horticulture', 'Among numerous spices grown around the world, one spice is known as king of spice%', 'Horticulture MCQ 23'),
('horticulture', 'Enlist and describe in brief the factors responsible for unfruitfulness in fruit crops%', 'Horticulture short answer 4'),
('ict', 'The network protocol which is used to get MAC address of a node by providing IP address is%', 'ICT MCQ 5'),
('law', 'The Treaty (the Pact of Paris) signed on August 27, 1928 is also known as%', 'Law MCQ 11'),
('law', 'Under Article 97 of the UN Charter, the Secretary-General of the United Nations is appointed by%', 'Law MCQ 13'),
('mbbs-medicine', 'Neonatal jaundice is physiological if%', 'MBBS MCQ 2'),
('mbbs-medicine', 'Losartan belongs to%', 'MBBS MCQ 7'),
('mbbs-medicine', 'First line drugs for the treatment of Tuberculosis in Bhutan are%', 'MBBS MCQ 9'),
('mbbs-medicine', 'A 40-year-old man presented to the OPD with fever for 5 days%c) Mention the warning%', 'MBBS MCQ 13'),
('mbbs-medicine', 'What are the vitamin K dependent clotting factors?%', 'MBBS MCQ 14'),
('mbbs-medicine', 'In woman yield of gonococci is best from%', 'MBBS MCQ 17'),
('mbbs-medicine', 'Dinner fork deformity is seen in%', 'MBBS MCQ 25'),
('mbbs-medicine', 'Which one of the following vaccines are given at 14 weeks of age in Bhutan?%', 'MBBS MCQ 30'),
('mbbs-medicine', 'A 9-month-old child was brought for immunisation%a) Name the vaccines%', 'MBBS short answer 2'),
('mbbs-medicine', 'Case I: Hypertension in pregnancy%l) What is this condition called?%', 'MBBS Case II Q1'),
('mbbs-medicine', 'Case I: Hypertension in pregnancy%m) Mention three causes of the condition.%', 'MBBS Case II Q3'),
('mbbs-medicine', 'Case I: Hypertension in pregnancy%o) How will you manage the patient?%', 'MBBS Case II Q5'),
('mechanical-engineering', 'Admiralty gun metal is an alloy of%', 'Mechanical Engineering MCQ 3'),
('mechanical-engineering', 'Force required to punch a hole of diameter d in a metal plate of thickness t%', 'Mechanical Engineering MCQ 5'),
('mechanical-engineering', 'Two shafts A and B are made of the same material, and the diameter of shaft A is twice%', 'Mechanical Engineering MCQ 13'),
('mechanical-engineering', 'Gears 1 and 2 in the following figure (two bevel gears, shaft angle θs = 90°) are called%', 'Mechanical Engineering MCQ 30')

) as x(spec, pat, note)
join public.specialisations sp on sp.code = x.spec
join public.questions q on q.specialisation_id = sp.id and q.stem like x.pat and q.status <> 'archived'
  and q.paper_id = (select id from public.exam_papers where code = 'me-technical-3')
on conflict do nothing returning question_id, year;
commit;
