-- BCSE 2022 B.Ed. papers (sent by the founder, 29 Nov 2026): three questions repeat questions already loaded. They are
-- recorded as appearances instead of being loaded twice.
insert into public.question_appearances (question_id, year, note)
select q.id, 2022, 'Also asked in BCSE 2022 B.Ed. English for Dzongkha Graduates, Section C Q II-1 ("the stories")'
from public.questions q
where q.stem like '%The convict is trying to ______ a story.%'
  and q.paper_id = (select id from public.exam_papers where code = 'me-bed-2') and q.status <> 'archived'
on conflict do nothing
returning question_id, year;
insert into public.question_appearances (question_id, year, note)
select q.id, 2022, 'Same theme asked in BCSE 2022 B.Ed. Dzongkha for General Graduates, Q1 essay 2 (ཆགས་སྡང་ཕྱོགས་རིས་ ... སློབ་དཔོན་ ... དུག་བཟུམ་སྦེ་སྤང་དགོ)'
from public.questions q
where q.stem like '%དཀར་ནག་བཙོང་ནི་དང་ ཉེ་རིང་ཕྱེ་ནིའི་བསམ་སྤྱོད་ཚུ་ དུག་བཟུམ་སྦེ་སྤང་དགོ%'
  and q.paper_id = (select id from public.exam_papers where code = 'me-bed-1') and q.status <> 'archived'
on conflict do nothing
returning question_id, year;
insert into public.question_appearances (question_id, year, note)
select q.id, 2022, 'Also asked in BCSE 2022 B.Ed. Dzongkha for General Graduates, Q2 (kha) 3'
from public.questions q
where q.stem like 'འོག་གི་གདམ་ཁ་ནང་ལས་ དགག་སྒྲའི་ཕྲད་ ཨིན་མི་འདི།%'
  and q.paper_id = (select id from public.exam_papers where code = 'me-bed-1') and q.status <> 'archived'
on conflict do nothing
returning question_id, year;
