-- BCSE 2021 Technical Paper III round 4 (Urban Planning, Veterinary Science): questions that repeat ones already in the bank, recorded as 2021 appearances (not loaded twice).
begin;
insert into public.question_appearances (question_id, year, note)
select q.id, 2021, 'Also asked in BCSE 2021 Technical Paper III: ' || x.note
from (values
('urban-planning', 'Which of the following is the Planning Model/Theory advocated by Charles E. Lindblom?%', 'Urban Planning MCQ 5'),
('urban-planning', 'Gentrification is a process of urban development in which:%', 'Urban Planning MCQ 8'),
('urban-planning', '''Ville Radieuse'' (Radiant City), with tall towers set in open green space, was proposed by%', 'Urban Planning MCQ 10'),
('urban-planning', 'As per the Bhutan Building Regulation 2018, the maximum allowable floor in rural areas is:%', 'Urban Planning MCQ 22'),
('urban-planning', 'Under the Spatial Planning Framework, the tiers of spatial plans in Bhutan as per hierarchy are%', 'Urban Planning MCQ 30'),
('veterinary-science', 'Gid is a parasitic infection in yak.%a) Name the parasite%', 'Veterinary Science MCQ 13'),
('veterinary-science', 'World rabies day is observed on___________________%', 'Veterinary Science MCQ 18'),
('veterinary-science', 'Which is the causative agent for Glanders in horse?%', 'Veterinary Science MCQ 20'),
('veterinary-science', 'Which is the gold standard test for laboratory diagnosis of rabies?%', 'Veterinary Science MCQ 23'),
('veterinary-science', 'Drug of choice in the treatment of mange in dog is:%', 'Veterinary Science MCQ 24'),
('veterinary-science', 'According to Livestock Rules and Regulations 2017, animal diseases required%', 'Veterinary Science MCQ 25'),
('veterinary-science', 'An epidemic affecting a large geographical area or often on a global scale is called%', 'Veterinary Science MCQ 26'),
('veterinary-science', 'Which one of the following is the most effective anthelmintic for treatment of Fasciol%', 'Veterinary Science MCQ 27'),
('veterinary-science', 'Triclabendazole is the drug of choice for:%', 'Veterinary Science MCQ 27'),
('veterinary-science', 'Paracetamol toxicity is common in which one of the following animal species?%', 'Veterinary Science MCQ 29'),
('veterinary-science', 'Which is the antineoplastic drug of choice in treating early stage of canine%', 'Veterinary Science MCQ 30'),
('veterinary-science', 'A horse is presented to you with mucopurulent discharge from the nose%', 'Veterinary Science short answer 3')
) as x(spec, pat, note)
join public.specialisations sp on sp.code = x.spec
join public.questions q on q.specialisation_id = sp.id and q.stem like x.pat and q.status <> 'archived'
  and q.paper_id = (select id from public.exam_papers where code = 'me-technical-3')
on conflict do nothing returning question_id, year;
commit;
