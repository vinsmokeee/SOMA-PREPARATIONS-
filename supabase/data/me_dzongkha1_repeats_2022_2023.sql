-- BCSE 2022 and 2023 Dzongkha category Paper I (sent by the founder, 29 Nov 2026): three questions repeat questions
-- already loaded from later papers. They are recorded as appearances instead of being loaded twice
-- (founder rule: repeats are tracked, not loaded twice).
insert into public.question_appearances (question_id, year, note)
select q.id, 2022, 'Also asked in BCSE 2022 Dzongkha category Paper I, Q5(a) 4'
from public.questions q
where q.stem like 'རྡོ་སྐྱོང་ལ་ལུ་ ག་ནི་བ་ར་ཆེཝ་དང་མཛེས་ཆ་ལྡནམ་སྦེ་ཡོད་པའི་ རྗེས་དྲན་མཆོད་རྟེན་%'
  and q.paper_id = (select id from public.exam_papers where code = 'me-dzongkha-1') and q.status <> 'archived'
on conflict do nothing
returning question_id, year;
insert into public.question_appearances (question_id, year, note)
select q.id, 2022, 'Also asked in BCSE 2022 Dzongkha category Paper I, Q5(a) 10 (Article 19, interim government)'
from public.questions q
where q.stem like 'གཞུང་སྐྱོང་ལོ་ལྔའི་གནས་ཡུན་རྫོགས་ཏེ་ རྒྱལ་ཡོངས་ཚོགས་འདུ་ར་གྲོལ་སོང་%'
  and q.paper_id = (select id from public.exam_papers where code = 'me-dzongkha-1') and q.status <> 'archived'
on conflict do nothing
returning question_id, year;
insert into public.question_appearances (question_id, year, note)
select q.id, 2023, 'Also asked in BCSE 2023 Dzongkha category Paper I, Q5(b) 10 (meaning of the dorje and bell)'
from public.questions q
where q.stem like 'ཆོས་ཕྱོགས་ཀྱི་ལས་རིམ་ཚུ་ནང་ ལག་ལེན་འཐབ་སྲོལ་ཡོད་པའི་ མཆོད་ཆས་རྡོ་རྗེ་དང་དྲིལ་བུ་%'
  and q.paper_id = (select id from public.exam_papers where code = 'me-dzongkha-1') and q.status <> 'archived'
on conflict do nothing
returning question_id, year;
