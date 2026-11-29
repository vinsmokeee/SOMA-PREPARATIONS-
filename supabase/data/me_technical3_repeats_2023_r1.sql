-- BCSE 2023 Technical Paper III, first round (sent by the founder, 29 Nov 2026): questions that repeat 2024/2025 questions
-- already loaded are recorded as appearances instead of being loaded twice.
insert into public.question_appearances (question_id, year, note)
select q.id, 2023, 'Also asked in BCSE 2023 Technical Paper III: ' || x.note
from (values ('electronics-communication-engineering', 'What is the primary purpose of a diode in electronic circuits?%', 'ECE MCQ 10'),
            ('agriculture', 'The enzyme secreted by the embryo of seeds which induces the germination process is%', 'Agriculture MCQ 20'),
            ('agriculture', 'Aflatoxin contamination in stored maize is a major issue.%', 'Agriculture MCQ 30'),
            ('animal-science', 'Discuss the concept of biosecurity in livestock farming. Provide three key biosecurity measures%', 'Animal Science short answer 3'),
            ('architecture', 'One feet = %', 'Architecture MCQ 15'),
            ('architecture', 'In painting a surface, the first coat applied is:%', 'Architecture MCQ 30'),
            ('electrical-engineering-2025', 'The field winding of an alternator is:%', 'Electrical MCQ 15')
     ) as x(spec, pat, note)
join public.specialisations sp on sp.code = x.spec
join public.questions q on q.specialisation_id = sp.id and q.stem like x.pat and q.status <> 'archived'
  and q.paper_id = (select id from public.exam_papers where code = 'me-technical-3')
on conflict do nothing
returning question_id, year;
