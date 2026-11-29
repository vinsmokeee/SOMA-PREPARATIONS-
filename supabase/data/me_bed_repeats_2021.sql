-- BCSE 2021 B.Ed. Dzongkha for General Graduates (sent by the founder, 29 Nov 2026): two MCQs repeat 2023 MCQs already
-- loaded. They are recorded as appearances instead of being loaded twice.
insert into public.question_appearances (question_id, year, note)
select q.id, 2021, 'Also asked in BCSE 2021 B.Ed. Dzongkha for General Graduates, Q2 (kha) 1'
from public.questions q
where q.stem like 'བྱ་ལས་དང་ཁྱད་ཆོས་ལ་སོགས་པའི་ དོན་གྱི་ཁྱད་པར་ག་ནི་ཡང་མ་སྟོན་པར་ མིང་གི་ཐ་སྙད་ཙམ་ཅིག་སྟོན་མི་འདི།%'
  and q.paper_id = (select id from public.exam_papers where code = 'me-bed-1') and q.status <> 'archived'
on conflict do nothing
returning question_id, year;
insert into public.question_appearances (question_id, year, note)
select q.id, 2021, 'Also asked in BCSE 2021 B.Ed. Dzongkha for General Graduates, Q2 (kha) 3 (མ་ མི་ མེན་ - negative particles)'
from public.questions q
where q.stem like 'འོག་གི་གདམ་ཁ་ནང་ལས་ དགག་སྒྲའི་ཕྲད་ ཨིན་མི་འདི།%'
  and q.paper_id = (select id from public.exam_papers where code = 'me-bed-1') and q.status <> 'archived'
on conflict do nothing
returning question_id, year;
