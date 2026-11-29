-- BCSE 2020 and 2021 Dzongkha category Paper I (sent by the founder, 29 Nov 2026): three questions repeat questions already
-- loaded from later papers. They are recorded as appearances instead of being loaded twice.
insert into public.question_appearances (question_id, year, note)
select q.id, 2021, 'Also asked in BCSE 2021 Dzongkha category Paper I, Q5(a) 3 (2003 operation against militants)'
from public.questions q
where q.stem like 'དྲིན་ཅན་མི་དབང་འབྲུག་རྒྱལ་བཞི་པ་མཆོག་གིས་ ཁོ་རའི་སྐུ་སྲོག་གི་ཉེན་ཁ་%'
  and q.paper_id = (select id from public.exam_papers where code = 'me-dzongkha-1') and q.status <> 'archived'
on conflict do nothing
returning question_id, year;
insert into public.question_appearances (question_id, year, note)
select q.id, 2021, 'Also asked in BCSE 2021 Dzongkha category Paper I, Q5(a) 7 (rabjung and century)'
from public.questions q
where q.stem like 'ལོ་ག་དེམ་རེ་ལངམ་ད་ རབ་བྱུང་དང་དུས་རབས་%'
  and q.paper_id = (select id from public.exam_papers where code = 'me-dzongkha-1') and q.status <> 'archived'
on conflict do nothing
returning question_id, year;
insert into public.question_appearances (question_id, year, note)
select q.id, 2020, 'Also asked in BCSE 2020 Dzongkha category Paper I, Q5(b) 10 (number of UN member states)'
from public.questions q
where q.stem like 'འཛམ་གླིང་སྤྱི་ཚོགས་ (UN) ནང་ལུ་ ད་ལྟོ་འཐུས་མི་རྒྱལ་ཁབ་གྱངས་ཁ་%'
  and q.paper_id = (select id from public.exam_papers where code = 'me-dzongkha-1') and q.status <> 'archived'
on conflict do nothing
returning question_id, year;
