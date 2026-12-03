-- BCSE 2018-2020 B.Ed. papers (sent by the founder, 3 Dec 2026): questions that repeat ones already loaded (newer year kept) are
-- recorded as appearances instead of being loaded twice. Load the 2018-2020 B.Ed. modules first.
begin;
insert into public.question_appearances (question_id, year, note)
select q.id, x.yr, 'Also asked in BCSE ' || x.yr || ' ' || x.note
from (values
('me-bed-2', '%Discuss how parents and teachers in Bhutan can collaborate%', 2019, 'B.Ed. English for General Graduates 2019, Section A essay 3'),
('me-bed-1', '%c) སྦྱོར་བྱ་ཡི་གེའི་རྣམ་གཞག་གི་ནང་དུ་ དོན་ཚན་%', 2018, 'B.Ed. Dzongkha for Dzongkha Graduates 2018, Q2 (ga) 1'),
('me-bed-1', '%ཡི་གུའི་སྦྱོར་བ་ ལྷབ་དགོ་པའི་དོན་དག་ག་ཅི་ཨིན་ན%', 2020, 'B.Ed. Dzongkha for General Graduates 2020, Q2 (ka) 5'),
('me-bed-1', '%རྣམ་དབྱེ་དང་པོ་ ངོ་བོ་ཙམ་སྟོན་པ་ཟེར་མི་འདི།%', 2019, 'B.Ed. Dzongkha for General Graduates 2019, Q2 (kha) 4'),
('me-bed-1', '%རྗེས་འཇུག་ (ག་ ན་) གཉིས་ཀྱི་མཐའ་མར་ ལྷག་བཅས%', 2019, 'B.Ed. Dzongkha for General Graduates 2019, Q2 (ka) 4'),
('me-bed-1', '%འབྲེལ་སྒྲའི་ཕྲད་ ཀྱི་ དང་ བྱེད་སྒྲའི་ཕྲད་ གྱིས་ ལག་ལེན%', 2019, 'B.Ed. Dzongkha for General Graduates 2019, Q2 (ga) 4'),
('me-bed-1', '%མི་ཚེ་ རང་མགོ་རང་འདྲོངས་ཀྱི་དོན་ལུ་ ཞི་གཡོག་ནང་འཛུལ%', 2018, 'B.Ed. Dzongkha for General Graduates 2018, Q1 essay 2'),
('me-bed-1', '%དངོས་པོ་བདག་སྒྲུབ་དང་ གཞན་སྒྲུབ་གཉིས་ལུ་ ཁྱད་པར%', 2018, 'B.Ed. Dzongkha for General Graduates 2018, Q2 (ka) 1'),
('me-bed-1', '%ད་ བ་ གཉིས་ཀྱི་མཐའ་མར་ཕྲད་ ཀྱིས་ བཙུགས་ཏེ་ བྱེད་པ་པོ%', 2018, 'B.Ed. Dzongkha for General Graduates 2018, Q2 (ga) 2'),
('me-bed-1', '%འདས་ལ་འཕུལ་དང་ཡང་འཇུག་ཡོད། །མ་འོངས་འཕུལ་ཡོད་ཡང་འཇུག་མེད%', 2018, 'B.Ed. Dzongkha for General Graduates 2018, Q2 (ka) 4')
) as x(paper, pat, yr, note)
join public.questions q on q.stem like x.pat and q.status <> 'archived'
  and q.paper_id = (select id from public.exam_papers where code = x.paper)
on conflict do nothing returning question_id, year;
commit;
