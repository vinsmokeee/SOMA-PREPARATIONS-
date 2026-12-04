-- BCSE 2011 Technical Paper III round 2: questions that repeat ones already in the bank, recorded as 2011 appearances (not loaded twice).
begin;
insert into public.question_appearances (question_id, year, note)
select q.id, 2011, 'Also asked in BCSE 2011 Technical Paper III: ' || x.note
from (values
('nursing', 'What is nursing process? Briefly explain each of the five components of nursing process.%', 'Nursing short answer 1'),
('microbiology', 'Which of the following does NOT describe one of Koch%s Postulates%', 'Microbiology MCQ 1'),
('microbiology', 'The important class of chemicals that limit radical pH changes in the body%', 'Microbiology MCQ 2'),
('microbiology', 'Chromosomes are%', 'Microbiology MCQ 3'),
('microbiology', 'Which statement about ATP (adenosine triphosphate) is correct?%', 'Microbiology MCQ 4'),
('microbiology', 'Microorganisms are involved in%', 'Microbiology MCQ 5'),
('microbiology', 'Viruses which infect bacteria is called-%', 'Microbiology MCQ 8'),
('microbiology', 'AIDS can best be classed as%', 'Microbiology MCQ 11'),
('microbiology', 'A DNA molecule does NOT contain the following%', 'Microbiology MCQ 12'),
('microbiology', 'The oxygen in the air is lethal to%', 'Microbiology MCQ 15'),
('microbiology', 'Which of these descriptions is NOT a characteristic of AGAR?%', 'Microbiology MCQ 23'),
('microbiology', 'Which of the following is NOT a reason for using microorganisms to study metabolism?%', 'Microbiology MCQ 26'),
('microbiology', 'The most common source(s) of SALMONELLOSIS infections is/are%', 'Microbiology MCQ 27'),
('microbiology', 'Skin has some characteristics that make it a good nonspecific defense mechanism%', 'Microbiology short answer 4'),
('microbiology', 'Case II%Doctors in India aren%t surprised that the Super Bug probably originated%', 'Microbiology Case II Q1-Q3'),
('nutrition-dietetics', 'An index used to measure stunting or chronic malnutrition%', 'Nutrition MCQ 8'),
('nutrition-dietetics', 'According to WHO, complementary foods should be introduced, while breastfeeding%', 'Nutrition MCQ 9'),
('nutrition-dietetics', 'The recommended daily salt intake for adults as per WHO guidelines is:%', 'Nutrition MCQ 15'),
('nutrition-dietetics', 'B12 deficiency can result in:%', 'Nutrition MCQ 18'),
('nutrition-dietetics', 'Which of the following is an example of a water-soluble vitamin?%', 'Nutrition MCQ 24'),
('nutrition-dietetics', 'Part II, question 3. What are the different ways to assess the nutritional status?%', 'Nutrition short answer 3'),
('nutrition-dietetics', 'Part II, question 2. Differentiate between enteral and parenteral feeding.%', 'Nutrition short answer 4'),
('law', 'At least within the UN system, an important role of the codification and progressive%', 'Law MCQ 2'),
('law', 'The World Trade Organization (WTO) which is the world trade body deals with%', 'Law MCQ 3'),
('law', 'Which of the following country is a permanent member of the Security Council%', 'Law MCQ 7'),
('law', 'The International Court of Justice is located at:%', 'Law MCQ 13'),
('law', 'The Committee on the Elimination of Discrimination against Women is the body of independent%', 'Law MCQ 31'),
('law', 'The Convention on International Trade in Endangered Species deals with wild Fauna and Flora%', 'Law MCQ 34'),
('law', 'The Seat of the European Court of Human Rights is located at:%', 'Law MCQ 42'),
('law', 'The judgments delivered by the International Court of Justice in disputes between the States%', 'Law MCQ 44'),
('law', 'The International Criminal Court has jurisdiction over:%', 'Law MCQ 47'),
('mbbs-medicine', 'The safe antibiotic in pregnancy is%', 'MBBS / Medicine MCQ 14'),
('mbbs-medicine', 'Cerebral malaria is caused by%', 'MBBS / Medicine MCQ 20'),
('mbbs-medicine', 'The most common bacterial infection in pregnancy is%', 'MBBS / Medicine MCQ 25'),
('mechanical-engineering', 'In case of a multiple disc clutch, if n1 is the number of discs on the driving shaft%', 'Mechanical Engineering MCQ 27'),
('horticulture', 'The major export markets for apple and citrus are%', 'Horticulture MCQ 4'),
('horticulture', 'Example of macronutrient in plants:%', 'Horticulture MCQ 15'),
('horticulture', 'Aeroponic is a technology of growing plants without soil but with the use of%', 'Horticulture MCQ 27'),
('horticulture', 'Chlorosis is defined as%', 'Horticulture MCQ 28'),
('horticulture', 'Case II: Organic agriculture in Bhutan%1. Write in detail the differences%', 'Horticulture short answer 4'),
('ict', '____________ represents a particular instance of a class in object-oriented%', 'IT 3 Years MCQ 12'),
('ict', 'The following are all relational database management solutions EXCEPT:%', 'IT 3 Years MCQ 18'),
('ict', 'What command is used in order to find the number of hops between the routers?%', 'IT 3 Years MCQ 26'),
('ict', 'Case I: Micro credit/ loan database%5. What do you mean by a referential integrity%', 'IT 3 Years Case I Q4'),
('ict', 'Part II, question 2. Transmission Control Protocol (TCP) is said to be a connection%', 'IT 3 Years Case II Q5'),
('medical-laboratory-technology', 'Following are serious complications related to post Streptococcal infections%', 'Lab Technology MCQ 4'),
('medical-laboratory-technology', 'The recent pandemic of influenza or swine origin flu is caused by the following%', 'Lab Technology MCQ 8'),
('medical-laboratory-technology', 'The sexual life cycle of the malaria parasites occurs in%', 'Lab Technology MCQ 12'),
('medical-laboratory-technology', 'The usual infective stage of malaria to man is the%', 'Lab Technology MCQ 13'),
('medical-laboratory-technology', 'The CORRECT statement of the Lambert-Beer%', 'Lab Technology MCQ 30'),
('medical-laboratory-technology', 'Explain the principle, procedure and clinical significance of the indirect Coombs%', 'Lab Technology short answer 3'),
('medical-laboratory-technology', 'Describe application, principle, procedure and interpretation of the direct Coomb%', 'Lab Technology short answer 3')
) as x(spec, pat, note)
join public.specialisations sp on sp.code = x.spec
join public.questions q on q.specialisation_id = sp.id and q.stem like x.pat and q.status <> 'archived'
  and q.paper_id = (select id from public.exam_papers where code = 'me-technical-3')
on conflict do nothing returning question_id, year;
commit;
