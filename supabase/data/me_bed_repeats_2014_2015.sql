-- BCSE 2015 and 2014 B.Ed. papers (sent by the founder, 3 Dec 2026): questions that repeat ones already loaded are recorded as
-- appearances instead of being loaded twice. Load the 2014-2015 B.Ed. modules first.
begin;
insert into public.question_appearances (question_id, year, note)
select q.id, x.yr, 'Also asked in BCSE ' || x.yr || ' ' || x.note
from (values
('me-bed-2', '%I thought I would ______ for a cup of coffee%', 2015, 'B.Ed. English for Dzongkha Graduates 2015, Section C Q2 item 5'),
('me-bed-2', '%______ Pema Sedey today at the supermarket%', 2015, 'B.Ed. English for Dzongkha Graduates 2015, Section C Q2 item 4 (same sentence, "Amir")'),
('me-bed-1', '%མཚུངས་པ་གསལ་བྱེད་ཀྱི་སྒྲ་ཚུ་ལས་ ༤ བྲིས%', 2015, 'B.Ed. Dzongkha for General Graduates 2015, Q2 (ka) 3'),
('me-bed-1', '%རྒྱལ་ཁབ་ཀྱི་སྲུང་སྐྱོང་དང་ རང་དབང་གི་དོན་ལུ་ རང་ལུགས་འབྲུག་པའི་ངོ་རྟགས%', 2014, 'B.Ed. Dzongkha for General Graduates 2014, Q1 essay ka'),
('me-bed-1', '%འབྲུག་རྒྱལ་ཁབ་འདི་ ནཱ་ལས་ཕར་ ལོ་ངོ་ ༡༠ གྱི་ནང་འཁོད%', 2014, 'B.Ed. Dzongkha for General Graduates 2014, Q1 essay kha'),
('me-bed-1', '%སྦྱར་བྱ་ཡི་གུའི་རྣམ་གཞག་དང་ སྦྱོར་ཚུལ%', 2014, 'B.Ed. Dzongkha for General Graduates 2014, Q2 (ka) 2'),
('me-bed-1', '%དངོས་པོ་བདག་སྒྲུབ་དང་ གཞན་སྒྲུབ་གཉིས་ལུ་ ཁྱད་པར%', 2014, 'B.Ed. Dzongkha for General Graduates 2014, Q2 (ka) 4')
) as x(paper, pat, yr, note)
join public.questions q on q.stem like x.pat and q.status <> 'archived'
  and q.paper_id = (select id from public.exam_papers where code = x.paper)
on conflict do nothing returning question_id, year;
commit;
