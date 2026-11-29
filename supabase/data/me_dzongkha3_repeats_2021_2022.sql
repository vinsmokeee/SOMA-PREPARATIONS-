-- BCSE 2021 and 2022 Dzongkha category Paper III (sent by the founder, 29 Nov 2026): three questions repeat BCSE 2024
-- Paper III questions already loaded. They are recorded as appearances instead of being loaded twice.
insert into public.question_appearances (question_id, year, note)
select q.id, 2022, 'Also asked in BCSE 2022 Dzongkha category Paper III, Q1 (a)'
from public.questions q
where q.stem like '%དལ་འབྱོར་འདི་ནི་རྙེད་པར་ཤིན་ཏུ་དཀའ། །སྐྱེས་བུའི་དོན་སྒྲུབ་%རྒྱུའི་སྒོ་ནས་རྙེད་པར་དཀའ་ཚུལ%'
  and q.paper_id = (select id from public.exam_papers where code = 'me-dzongkha-3') and q.status <> 'archived'
on conflict do nothing
returning question_id, year;
insert into public.question_appearances (question_id, year, note)
select q.id, 2021, 'Also asked in BCSE 2021 Dzongkha category Paper III, Q1 (a) (two kinds of bodhicitta)'
from public.questions q
where q.stem like '%བྱང་ཆུབ་སེམས་དེ་མདོར་བསྡུས་ན།%སེམས་བསྐྱེད་ངོ་བོའི་སྒོ་ནས་དབྱེ་བ%'
  and q.paper_id = (select id from public.exam_papers where code = 'me-dzongkha-3') and q.status <> 'archived'
on conflict do nothing
returning question_id, year;
insert into public.question_appearances (question_id, year, note)
select q.id, 2021, 'Also asked in BCSE 2021 Dzongkha category Paper III, Q3 (a), word for word'
from public.questions q
where q.stem like '%སྙན་ངག་ལ་ལུས་དང་རྒྱན་གཉིས་ཡོད་པ་ལས། དང་པོ་ལུས་ཀྱི་མཚན་ཉིད་དང་དབྱེ་བ།%'
  and q.ai_review->'source'->>'year' = '2024'
  and q.paper_id = (select id from public.exam_papers where code = 'me-dzongkha-3') and q.status <> 'archived'
on conflict do nothing
returning question_id, year;
