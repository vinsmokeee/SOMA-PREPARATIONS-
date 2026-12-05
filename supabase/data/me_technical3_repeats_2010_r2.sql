-- BCSE 2010 Technical Paper III round 2: questions that repeat ones already in the bank, recorded as 2010 appearances (not loaded twice). Survey Engineering MCQs 1, 5, 9, 15, 18 repeat GIS bank items and are recorded on those.
begin;
insert into public.question_appearances (question_id, year, note)
select q.id, 2010, 'Also asked in BCSE 2010 Technical Paper III: ' || x.note
from (values
('food-science', 'Deficiency which results in a condition known as Beriberi which was suspected%', 'Food Science MCQ 15'),
('food-science', 'Peptide bonds are formed%', 'Food Science MCQ 24'),
('food-science', 'Which of the following is an example of a climacteric fruit?%', 'Food Science MCQ 27'),
('food-science', 'Define amylose and amylopectin. What is the difference between amylose%', 'Food Science short answer 1'),
('food-science', 'a) Define blanching.%', 'Food Science short answer 2'),
('forestry', 'In which of the following places was the first forestry school of Bhutan%', 'Forestry MCQ 10'),
('forestry', 'The silvicultural system presently being applied in mixed conifer forests%', 'Forestry MCQ 17'),
('forestry', 'The deciduous conifer of Bhutan is:%', 'Forestry MCQ 22'),
('forestry', 'The basic instrument used in measuring tree height during the forest%', 'Forestry MCQ 25'),
('forestry', 'The equivalent of 1 hectare is:%', 'Forestry MCQ 26'),
('forestry', 'What is forest thinning and why is it important in forest management?%', 'Forestry short answer 1'),
('forestry', 'The selection system was the old silvicultural system applied in the conifer%', 'Forestry Case II Q2'),
('horticulture', 'TSS content is one of the most important maturity indices in horticultural%', 'Horticulture MCQ 1'),
('horticulture', 'Apple scab is caused by?%', 'Horticulture MCQ 8'),
('horticulture', 'Ripening transforms a physically mature but inedible plant organ%', 'Horticulture MCQ 21'),
('horticulture', 'Stratification is a technique by which:%', 'Horticulture MCQ 30'),
('horticulture', 'Case I: Citrus and HLB in Bhutan%2. What are the typical symptoms produced by HLB?%', 'Horticulture short answer 1'),
('medical-laboratory-technology', 'The renal threshold of glucose is%', 'Lab Technology MCQ 3'),
('medical-laboratory-technology', 'Haematoxylin%', 'Lab Technology MCQ 11'),
('medical-laboratory-technology', 'The organism that can cause rheumatic fever and/or glomerulonephritis is%', 'Lab Technology MCQ 20'),
('medical-laboratory-technology', 'Define and describe the principle of the Ziehl-Neelsen (ZN) staining%', 'Lab Technology short answer 3'),
('statistics', 'Which of the following is not a property of a binomial experiment?%', 'Statistics MCQ 3'),
('statistics', 'If we change the confidence level from 97 percent to 96 percent when constructing a%', 'Statistics MCQ 23'),
('survey-engineering', 'In surveying, trilateration refers to measuring%', 'Survey Engineering MCQ 13'),
('survey-engineering', 'What is ''parallax'' refers to in photogrammetry?%', 'Survey Engineering MCQ 16'),
('survey-engineering', 'Generally, what is the minimum number of satellites required for GPS or GNSS%', 'Survey Engineering MCQ 25'),
('gis', 'The DRUKREF 03, the National Geodetic Reference Datum in Bhutan is equivalent to%', 'Survey Engineering MCQ 1'),
('gis', 'Geo-referencing refers to%', 'Survey Engineering MCQ 5'),
('gis', 'A data model describes the%', 'Survey Engineering MCQ 9'),
('gis', 'Which one of the following is not a type of image resolution?%', 'Survey Engineering MCQ 15'),
('gis', 'Which one of the following is not a high-resolution satellite imagery?%', 'Survey Engineering MCQ 18'),
('mbbs-medicine', 'All of the following are true in severe infection of umbilicus in the newborn EXCEPT%', 'MBBS MCQ 7'),
('mbbs-medicine', 'Scabies is%', 'MBBS MCQ 30'),
('mbbs-medicine', 'What do you understand by "universal precautions", and describe how you would%', 'MBBS short answer 2'),
('law', 'Private international law, also known as % of laws, aims to resolve disputes%', 'Law MCQ 2'),
('law', 'Which of the following country is a permanent member of the Security Council of the%', 'Law MCQ 8'),
('law', 'Compare and contrast the jurisdiction of the International Criminal Court and the%', 'Law MCQ 12'),
('law', 'Explain what is meant by reprisal under international law%', 'Law MCQ 16'),
('law', 'The Universal Periodic Report [UPR], the periodicity of the review for the first%', 'Law MCQ 33'),
('law', 'The legal maxim Pacta sunt servanda means%', 'Law MCQ 37'),
('law', 'International humanitarian law is also known as%', 'Law MCQ 38'),
('law', 'The Convention on the Elimination of All Forms of Discrimination Against Women (1979)%', 'Law MCQ 42'),
('law', 'Under the Convention on the Rights of the Child, a child is%', 'Law MCQ 43'),
('law', 'What are the two Optional Protocols to the Convention on the Rights of the Child%', 'Law MCQ 44'),
('law', 'The Convention on International Trade in Endangered Species deals with wild Fauna%', 'Law MCQ 48'),
('law', 'In refugee law, the principle of Non-Refoulement means%', 'Law MCQ 50'),
('law', 'The Judges of the International Court of Justice (ICJ) who are elected by the United%', 'Law short answer 3'),
('drungtsho', 'BCSE 2013, དྲི་བ་ 25 - Read the question and its options in the picture%', 'Traditional Medicine MCQ 23')
) as x(spec, pat, note)
join public.specialisations sp on sp.code = x.spec
join public.questions q on q.specialisation_id = sp.id and q.stem like x.pat and q.status <> 'archived'
  and q.paper_id = (select id from public.exam_papers where code = 'me-technical-3')
on conflict do nothing returning question_id, year;
commit;
