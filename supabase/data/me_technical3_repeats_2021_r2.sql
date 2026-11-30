-- BCSE 2021 Technical Paper III round 2: questions that repeat ones already in the bank, recorded as 2021 appearances (not loaded twice).
begin;
insert into public.question_appearances (question_id, year, note)
select q.id, 2021, 'Also asked in BCSE 2021 Technical Paper III: ' || x.note
from (values
('forestry', 'The impact of a person or community on the environment, expressed as the amount of land%', 'Forestry MCQ 13'),
('forestry', 'The region of the Earth where life can be found, including soil, water, and air%', 'Forestry MCQ 15'),
('forestry', 'During the National Forest Inventory exercise, one of the parameters measured is diameter%', 'Forestry MCQ 24'),
('forestry', 'Dey-sho (Traditional paper) is known for its durability and raw materials are locally%', 'Forestry MCQ 26'),
('forestry', 'The evergreen broad-leaved forest constitutes a major forest type of Bhutan. Among the%', 'Forestry MCQ 27'),
('forestry', 'Fir, hemlock, spruce, larch and Junipers are found at the higher altitudes of the Bhutan%', 'Forestry MCQ 29'),
('gis', 'The best approach for storing a large quantity of GIS dataset that need to be%', 'GIS MCQ 2'),
('gis', 'The map projection used in DRUKREF03 grid is%', 'GIS MCQ 8'),
('gis', 'Which of the following represents the correct set of coordinate classification in GIS?%', 'GIS MCQ 9'),
('gis', 'The process of using known values of a point to estimate the value of unknown points%', 'GIS MCQ 21'),
('gis', 'Resampling of a raster image:%', 'GIS MCQ 22'),
('gis', 'Which of the following method is used to align an unreferenced dataset with one%', 'GIS MCQ 28'),
('horticulture', 'CASE II%1. Write in details the concept of Entrepreneurship, characteristics%', 'Horticulture Case II Q4'),
('ict', 'Which of the following typically tracks every online activity a victim engages in%', 'ICT MCQ 28'),
('law', 'The Judges of the International Court of Justice (ICJ) who are elected by the United%', 'Law MCQ 6'),
('law', 'The theory of “monism” specifies international and national law as:%', 'Law MCQ 18'),
('law', 'Which of the following best explains Jus ad bellum and Jus in bello?%', 'Law MCQ 27'),
('mbbs-medicine', 'The first-line drug for anaphylaxis in an adult is%', 'MBBS MCQ 5'),
('mbbs-medicine', 'Atypical pneumonia is caused by%', 'MBBS MCQ 10'),
('mbbs-medicine', 'Primary hypothyroidism is diagnosed by%', 'MBBS MCQ 12'),
('mbbs-medicine', 'Patients with Parkinson disease present with%', 'MBBS MCQ 14'),
('mbbs-medicine', 'In Bhutan, birth dose of hepatitis B vaccine is given%', 'MBBS MCQ 15'),
('mbbs-medicine', 'Maternal Mortality ratio is defined as the%', 'MBBS Case I Q5'),
('mbbs-medicine', 'Case I: Hypertension in pregnancy%b) How is the condition diagnosed?%', 'MBBS Case I Q11'),
('mbbs-medicine', 'Case I: Hypertension in pregnancy%d) When the condition is accompanied by seizures%', 'MBBS Case I Q13'),
('mbbs-medicine', 'Case II: Presumptive tuberculosis%ii. List the types of extrapulmonary TB.%', 'MBBS Case II Q4'),
('mbbs-medicine', 'Case II: Presumptive tuberculosis%iii. Classify TB based on the history%', 'MBBS Case II Q5'),
('mbbs-medicine', 'Case II: Presumptive tuberculosis%iv. Define the treatment outcomes%', 'MBBS Case II Q6'),
('mbbs-medicine', 'Case II: Presumptive tuberculosis%vii. What are the advantages of FDC%', 'MBBS Case II Q8'),
('mbbs-medicine', 'Case II: Persistent cough and poor weight gain%7. Describe the treatment regimen%', 'MBBS Case II Q9'),
('mechanical-engineering', 'Addition of __________ improves machinability of steel%', 'Mechanical Engineering MCQ 4'),
('mechanical-engineering', 'Two non-parallel, intersecting shafts are connected by:%', 'Mechanical Engineering MCQ 28')
) as x(spec, pat, note)
join public.specialisations sp on sp.code = x.spec
join public.questions q on q.specialisation_id = sp.id and q.stem like x.pat and q.status <> 'archived'
  and q.paper_id = (select id from public.exam_papers where code = 'me-technical-3')
on conflict do nothing returning question_id, year;
commit;
