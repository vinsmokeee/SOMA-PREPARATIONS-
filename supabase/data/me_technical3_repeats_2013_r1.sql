-- BCSE 2013 Technical Paper III round 1: questions that repeat ones already in the bank, recorded as 2013 appearances (not loaded twice). Dental short answer 4 covers 2 parts of the 2015 short answer.
begin;
insert into public.question_appearances (question_id, year, note)
select q.id, 2013, 'Also asked in BCSE 2013 Technical Paper III: ' || x.note
from (values
('architecture', 'Which Architect said, “form ever follows functions”?%', 'Architecture MCQ 4'),
('architecture', 'Guggenheim Museum in Bilbao is designed by%', 'Architecture MCQ 5'),
('architecture', 'Sabine equation is related to which of the following?%', 'Architecture MCQ 28'),
('architecture', 'The property of concrete measured by the slump test is%', 'Architecture MCQ 29'),
('biomedical-engineering', 'Which equipment is used to heal many kind of cancers?%', 'Biomedical Engineering MCQ 20'),
('agriculture', 'UG-99 is a serious disease of the%', 'Agriculture MCQ 6'),
('agriculture', 'All the essential nutrients required by plants are taken up in%', 'Agriculture MCQ 8'),
('agriculture', 'Chilli peppers are native to which continent:%', 'Agriculture MCQ 21'),
('animal-science', 'Name the gas exploited by Biogas project in Bhutan to be used in household cooking%', 'Animal Science MCQ 9'),
('animal-science', 'In Bhutan, horse breeding with Haflinger breed was discontinued from late 1990s%', 'Animal Science MCQ 18'),
('animal-science', 'Gid in young yaks is caused by the intermediate stage of parasite%', 'Animal Science MCQ 20'),
('animal-science', 'Milk fever in recently calved high yielding cow is caused by%', 'Animal Science MCQ 25'),
('electronics-communication-engineering', 'What transmission medium is best suited for high-capacity and minimal interference%', 'Electronics and Communication Engineering MCQ 2'),
('electronics-communication-engineering', 'The range of frequencies of significant amplitude centered around a resonant frequen%', 'Electronics and Communication Engineering MCQ 4'),
('electronics-communication-engineering', 'Which of the following diodes is operated in reverse bias mode%', 'Electronics and Communication Engineering MCQ 20'),
('electronics-communication-engineering', 'An Atom’s atomic number is determined by the number of%', 'Electronics and Communication Engineering MCQ 25'),
('electronics-communication-engineering', 'The battery symbol is (symbols a to d are shown in the figure)%', 'Electronics and Communication Engineering MCQ 27'),
('electronics-communication-engineering', 'Answer both parts.%a) What are the advantages and disadvantages of negative feedback%', 'Electronics and Communication Engineering short answer 3'),
('electronics-communication-engineering', 'What is meant by TDMA? How does it work?%', 'Electronics and Communication Engineering short answer 4'),
('civil-engineering', 'In rolled steel beams, shear force is mostly resisted by%', 'Civil Engineering MCQ 14'),
('dental-surgery', '1 cartridge of 2% lignocaine that we generally use contains%', 'Dental Surgery MCQ 11'),
('dental-surgery', 'Answer the following on dental radiography.%', 'Dental Surgery short answer 4')

) as x(spec, pat, note)
join public.specialisations sp on sp.code = x.spec
join public.questions q on q.specialisation_id = sp.id and q.stem like x.pat and q.status <> 'archived'
  and q.paper_id = (select id from public.exam_papers where code = 'me-technical-3')
on conflict do nothing returning question_id, year;
commit;
