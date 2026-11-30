-- BCSE 2022 Technical Paper III, first round (sent by the founder, 30 Nov 2026): questions that repeat questions
-- already loaded (2023-2025) are recorded as appearances instead of being loaded twice.
insert into public.question_appearances (question_id, year, note)
select q.id, 2022, 'Also asked in BCSE 2022 Technical Paper III: ' || x.note
from (values
            ('environmental-science', 'Which of the two gases are used to disinfect water in sewage treatment%', 'Environmental Science MCQ 18'),
            ('environmental-science', 'Compared to terrestrial environment, aquatic environments are more stable in%', 'Environmental Science MCQ 20'),
            ('environmental-science', 'Which of the following are major environmental issues involved in mining%', 'Environmental Science MCQ 24'),
            ('environmental-science', 'Which of the following is an example of a one-way ecological cycle%', 'Environmental Science MCQ 26'),
            ('animal-science', 'The average gestation period for a pig is%', 'Animal Science MCQ 6'),
            ('animal-science', 'Intermediate host of Fasciola parasite is%', 'Animal Science MCQ 9'),
            ('animal-science', 'When should the chicken receive Marek’s vaccine%', 'Animal Science MCQ 10'),
            ('animal-science', 'Which hormone is responsible for milk ejection during breastfeeding%', 'Animal Science MCQ 13'),
            ('animal-science', 'The drug of choice for Fascioliosis is:%', 'Animal Science MCQ 29'),
            ('animal-science', 'In the operation of a model livestock farm, giving equal consideration%Describe running a broiler farm%', 'Animal Science Case I Q3'),
            ('animal-science', 'In the operation of a model livestock farm, giving equal consideration%a) Where would be your potential market for chicken%', 'Animal Science Case I Q4'),
            ('food-science', 'Storage of food materials at reduced atmospheric pressure is called%', 'Food Science MCQ 7'),
            ('food-science', '%List down 4 key factors that you need to consider whilst selecting the packaging material%', 'Food Science short answer 2 (= 2023 Case II Q2)'),
            ('biomedical-engineering', 'In the medical equipment where the electrode paste or gel is used to%', 'Biomedical Engineering MCQ 10'),
            ('biomedical-engineering', 'From an equipment point of view the respiration system in the human body is%', 'Biomedical Engineering MCQ 11'),
            ('biomedical-engineering', 'Draw the block diagram of a dialysis machine and explain its mechanism briefly.%', 'Biomedical Engineering Case I Q2 (= 2023 short answer 4)'),
            ('dental-surgery', 'A 5 year old boy has minute white specks on the buccal mucosa opposite to first molars.%', 'Dental Surgery MCQ 4'),
            ('dental-surgery', 'Trigeminal neuralgia is characterized by%', 'Dental Surgery MCQ 8'),
            ('dental-surgery', 'Denture stomatitis is seen in:%', 'Dental Surgery MCQ 11'),
            ('dental-surgery', 'Non carious wedge shaped tooth tissue loss along the buccal surface(s) of a tooth/teeth%', 'Dental Surgery MCQ 17'),
            ('dental-surgery', 'Which of the following dental cement component accelerates the formation of reparative%', 'Dental Surgery MCQ 24'),
            ('dental-surgery', 'Which of the following drug is SAFE to give during pregnancy:%', 'Dental Surgery MCQ 30'),
            ('dental-surgery', 'a) What is removable orthodontics? (2 marks)%', 'Dental Surgery short answer 2'),
            ('dental-surgery', 'b) Can it be practiced at our settings, if so how? (1 mark)%', 'Dental Surgery short answer 2'),
            ('dental-surgery', 'c) What are the basic requirements? (1 mark)%', 'Dental Surgery short answer 2'),
            ('dental-surgery', 'd) Name some removable orthodontic appliances. (1 mark)%', 'Dental Surgery short answer 2'),
            ('dental-surgery', 'a) What is tooth avulsion? (2 marks)%', 'Dental Surgery short answer 4'),
            ('dental-surgery', 'b) Can it be managed in dental OPD, how do you manage it? (3 marks)%', 'Dental Surgery short answer 4'),
            ('dental-surgery', 'CASE I%A 70-year-old man comes to your clinic with blistering mouth and skin lesions%', 'Dental Surgery Case I (all parts)'),
            ('dental-surgery', 'CASE II%A 25-year-old woman, a corporate employee visits your clinic with a severe toothache%', 'Dental Surgery Case II (all parts)'),
            ('forestry', 'Fir, hemlock, spruce, larch and Junipers are found at the higher altitudes of the%', 'Forestry MCQ 8'),
            ('forestry', 'During the National Forest Inventory exercise, one of the parameters measured is%', 'Forestry MCQ 9'),
            ('forestry', 'Which of the following natural polymer is used in paper making?%', 'Forestry MCQ 12'),
            ('forestry', 'The establishment of vegetation in an open barren area through natural process%', 'Forestry MCQ 13'),
            ('forestry', 'The impact of a person or community on the environment, expressed as the amount%', 'Forestry MCQ 14'),
            ('forestry', 'An interaction in population ecology, whereby members of the same species compete%', 'Forestry MCQ 17'),
            ('forestry', 'A successional change, usually from an existing climax community, leading to a less%', 'Forestry MCQ 19'),
            ('forestry', 'Department of forest is prescribing a clear-fell silvicultural system in an experimental%', 'Forestry MCQ 27'),
            ('forestry', 'Waste management is a major problem in Bhutan. Why waste management is still a challenge?%', 'Forestry short answer 3'),
            ('chemistry', 'Which of the following is not a property or parameter of electromagnetic radiation?%', 'Chemistry MCQ 15')
     ) as x(spec, pat, note)
join public.specialisations sp on sp.code = x.spec
join public.questions q on q.specialisation_id = sp.id and q.stem like x.pat and q.status <> 'archived'
  and q.paper_id = (select id from public.exam_papers where code = 'me-technical-3')
on conflict do nothing
returning question_id, year;
