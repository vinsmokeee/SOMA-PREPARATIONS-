-- BCSE 2024 Technical Paper III, Instrumentation and Control Engineering (sent by the founder, 29 Nov 2026): four questions
-- repeat 2025 questions already loaded. They are recorded as appearances instead of being loaded twice.
insert into public.question_appearances (question_id, year, note)
select q.id, 2024, 'Also asked in BCSE 2024 Technical Paper III (ICE): ' || x.note
from public.questions q
join (values ('The Ziegler–Nichols tuning method is used for:%', 'MCQ 7'),
             ('The term “span” in instrumentation refers to:%', 'MCQ 11'),
             ('The main purpose of a signal conditioner is to:%', 'MCQ 16 (keyed "all of the above" in 2024)'),
             ('Discuss the concept of feedback control and feedforward control in industrial processes.%', 'Part II Q4')) as x(pat, note)
  on q.stem like x.pat
where q.paper_id = (select id from public.exam_papers where code = 'me-technical-3')
  and q.specialisation_id = (select id from public.specialisations where code = 'instrumentation-control-engineering')
  and q.status <> 'archived'
on conflict do nothing
returning question_id, year;
