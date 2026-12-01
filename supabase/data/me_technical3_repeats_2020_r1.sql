-- BCSE 2020 Technical Paper III round 1: questions that repeat ones already in the bank, recorded as 2020 appearances (not loaded twice).
begin;
insert into public.question_appearances (question_id, year, note)
select q.id, 2020, 'Also asked in BCSE 2020 Technical Paper III: ' || x.note
from (values
('animal-science', 'Intermediate host of Fasciola parasite is%', 'Animal Science MCQ 8'),
('animal-science', 'Final host of Taenia solium:%', 'Animal Science MCQ 9'),
('animal-science', 'Intermediate host of Taenia saginata (beef tapeworm) is%', 'Animal Science MCQ 10'),
('animal-science', 'When should the chicken receive Marek’s vaccine?%', 'Animal Science MCQ 11'),
('animal-science', 'Best crop for making silage in sub-tropical area is%', 'Animal Science MCQ 12'),
('animal-science', 'A typical example of transboundary animal disease:%', 'Animal Science MCQ 13'),
('animal-science', 'Correct order of compound stomach (anterior to posterior):%', 'Animal Science MCQ 17'),
('animal-science', 'What is the temperature and time for regular HTST pasteurization of milk?%', 'Animal Science MCQ 21'),
('animal-science', 'Which one of the following poultry vaccinations is not practised in Bhutan?%', 'Animal Science MCQ 24'),
('animal-science', 'In animal husbandry, FCR is the efficiency measurement with which the bodies of livestock %', 'Animal Science MCQ 26'),
('architecture', 'The Modulor, a scale of proportions based on the human body and the golden ratio, was deve%', 'Architecture MCQ 11'),
('biomedical-engineering', 'What does X stand for in the word ‘X-ray’?%', 'Biomedical Engineering MCQ 1'),
('biomedical-engineering', 'The method based on the absorption of radiation of a substance is known as%', 'Biomedical Engineering MCQ 23'),
('biomedical-engineering', 'CASE I%1. Explain your role as a biomedical engineer in the hospital in detail%', 'Biomedical Engineering Case I Q5'),
('chemistry', 'Aqua regia, which dissolves gold and platinum, is a mixture of%', 'Chemistry MCQ 2'),
('chemistry', 'An anhydride of Ba(OH)₂ is%', 'Chemistry MCQ 18'),
('chemistry', 'Which one of the following spectroscopic techniques is a light scattering technique?%', 'Chemistry MCQ 19'),
('chemistry', 'Of the following colligative properties, which is most practical for determining the exten%', 'Chemistry MCQ 25'),
('clinical-counselling', 'Section B, question 3. A 28-year-old man presents to you%d) Explain transference and countertransference%', 'Clinical Counselling Case II Q4'),
('clinical-counselling', 'Part II 3. a) What is a defense mechanism?%', 'Clinical Counselling Case II Q2'),
('dental-surgery', 'An effective medicine in treating Oral Fungal infection is%', 'Dental Surgery MCQ 5'),
('dental-surgery', 'Trigeminal neuralgia is characterized by%', 'Dental Surgery MCQ 6'),
('dental-surgery', 'The duct of the submandibular salivary gland is%', 'Dental Surgery MCQ 7'),
('dental-surgery', 'Denture stomatitis is seen in:%', 'Dental Surgery MCQ 8'),
('dental-surgery', 'In patients with acute infections, the associated lymph nodes are%', 'Dental Surgery MCQ 10'),
('dental-surgery', 'The most common benign tumor of dental origin in the mandible is%', 'Dental Surgery MCQ 11'),
('dental-surgery', 'Oozing of pus from the duct of a salivary gland is a sign of%', 'Dental Surgery MCQ 12'),
('dental-surgery', 'A fluctuant swelling on the inner buccal mucosa that is yellowish in color%', 'Dental Surgery MCQ 13'),
('dental-surgery', 'Non carious wedge shaped tooth tissue loss along the buccal surface(s) of a tooth/teeth%', 'Dental Surgery MCQ 15'),
('dental-surgery', 'Severe form of allergic reaction (Steven Johnson Syndrome (SJS)) to a drug (most common)%', 'Dental Surgery MCQ 17'),
('dental-surgery', 'Which of the following dental cement component accelerates the formation of reparative%', 'Dental Surgery MCQ 18'),
('dental-surgery', '1 cartridge of 2% lignocaine that we generally use contains%', 'Dental Surgery MCQ 21'),
('dental-surgery', 'If a patient walks into your chamber with an avulsed tooth in his hands%', 'Dental Surgery MCQ 23'),
('dental-surgery', 'Medicine frequently used to manage cancer pain is%', 'Dental Surgery MCQ 26'),
('dental-surgery', 'Which of the following bacteria is most commonly associated with dental caries%', 'Dental Surgery MCQ 28'),
('dental-surgery', 'A 5 year old boy has minute white specks on the buccal mucosa opposite to first molars.%', 'Dental Surgery MCQ 29'),
('dental-surgery', 'A patient with persistent oozing from an infected mandibular first molar presents%', 'Dental Surgery short answer 2'),
('dental-surgery', 'Answer the following on dental caries.%a) What do you understand by "dental decay"%', 'Dental Surgery short answer 3'),
('dental-surgery', 'Answer the following on dental caries.%b) State the etiologies of dental caries%', 'Dental Surgery short answer 3'),
('dental-surgery', 'Answer the following on dental caries.%c) Explain the sequelae of untreated dental caries%', 'Dental Surgery short answer 3'),
('dental-surgery', 'a) What is fluoride? (1 mark)%', 'Dental Surgery short answer 4'),
('dental-surgery', 'b) Does it have any role in caries prevention? (2 marks)%', 'Dental Surgery short answer 4'),
('dental-surgery', 'c) What are the sources of fluoride in Bhutan? (2 marks)%', 'Dental Surgery short answer 4'),
('dental-surgery', 'CASE I%A 70-year-old man comes to your clinic with blistering mouth and skin lesions%', 'Dental Surgery Case II'),
('electronics-communication-engineering', 'In a communication system, noise is most likely to affect the signal during which%', 'Electronics and Communication Engineering MCQ 23'),
('electronics-communication-engineering', 'The 2''s complement of the binary number 0101 is%', 'Electronics and Communication Engineering MCQ 25'),
('environmental-science', 'Water pollution can be identified by testing its%', 'Environmental Science MCQ 15'),
('environmental-science', 'Basel Convention is related to:%', 'Environmental Science MCQ 19'),
('forestry', 'The development of roots on a stem while it is still attached to the parent plant%', 'Forestry MCQ 2'),
('forestry', 'The treatment of seedlings in the nursery by slowly exposing to the adverse%', 'Forestry MCQ 3'),
('forestry', 'Any disease that results in rapid decay or death of young succulent seedlings%', 'Forestry MCQ 4'),
('forestry', 'During the National Forest Inventory exercise, one of the parameters measured is%', 'Forestry MCQ 7'),
('forestry', 'Evolutionary mechanism that leads to adaptation is;%', 'Forestry MCQ 30')
) as x(spec, pat, note)
join public.specialisations sp on sp.code = x.spec
join public.questions q on q.specialisation_id = sp.id and q.stem like x.pat and q.status <> 'archived'
  and q.paper_id = (select id from public.exam_papers where code = 'me-technical-3')
on conflict do nothing returning question_id, year;
commit;
