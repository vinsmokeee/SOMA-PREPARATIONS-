-- B.Ed. BCSE 2012 and 2011: questions already in the bank that were asked again (recorded as appearances, not loaded twice).
begin;
insert into public.question_appearances (question_id, year, note)
select q.id, x.yr, 'Also asked in BCSE ' || x.yr || ' ' || x.note
from (values
('me-bed-2', '%Young minds are likely to lose the sense of values%', 2012, 'B.Ed. English for Dzongkha Graduates 2012, Section A essay 2 (same theme)'),
('me-bed-2', '%Which sentence uses the word ''superfluous'' correctly%', 2012, 'B.Ed. English for Dzongkha Graduates 2012, Section C Q3 (iv)'),
('me-bed-2', '%What are the challenges and opportunities of being a teacher in Bhutan?%', 2011, 'B.Ed. English for Dzongkha Graduates 2011, Section B essay 1'),
('me-bed-3', '%Classical conditioning, learning by pairing a neutral stimulus%', 2012, 'B.Ed. Teacher Aptitude Test 2012 Section IV Q78 (Pavlov)'),
('me-bed-3', '%The State shall provide free education to all children of school going age%', 2012, 'B.Ed. Teacher Aptitude Test 2012 Section IV Q87 (Article 9)'),
('me-bed-3', '%Which word does NOT belong with the others?%', 2011, 'B.Ed. Teacher Aptitude Test 2011 Section I Q15'),
('me-bed-3', '%Choose the most essential element of the word ''Knowledge''%', 2011, 'B.Ed. Teacher Aptitude Test 2011 Section I Q17 (word closest to KNOWLEDGE)'),
('me-bed-3', '%An informal gathering occurs when a group of people gets together%', 2011, 'B.Ed. Teacher Aptitude Test 2011 Section I Q22'),
('me-bed-3', '%Who propounded the philosophy of education known as Naturalism%', 2011, 'B.Ed. Teacher Aptitude Test 2011 Section IV Q5'),
('me-bed-3', '%The idea of ''learning by doing'' in education is most closely linked%', 2011, 'B.Ed. Teacher Aptitude Test 2011 Section IV Q20 (Dewey)'),
('me-bed-1', '%སློབ་དཔོན་གྱི་ལཱ་གཡོག་འདི་ ལེགས་ཤོམ་ཅིག་ཨིན་པའི་ བདེན་ཁུངས་གཟང་སྟེ་%', 2011, 'B.Ed. Dzongkha for Dzongkha Graduates 2011 Q1 essay ka'),
('me-bed-1', '%སློབ་ཕྲུག་ ལྕོགས་གྲུབ་ཅན་ བཟོ་ཐབས་ལུ་ སློབ་དཔོན་ཚུ་གིས་ དྲག་པོའི་ལག་ཐོག་གི་ ཉེས་ཁྲིམས་%', 2012, 'B.Ed. Dzongkha for Dzongkha Graduates 2012 Q1 essay kha'),
('me-bed-1', '%འབྱུང་ཁུངས་དངོས་ལུ་འཇུག་པའི་དཔེར་བརྗོད་༢ བྲིས།%', 2012, 'B.Ed. Dzongkha for General Graduates 2012 Q2 (ga) 2'),
('me-bed-1', '%སྔོན་འཇུག་དང་རྗེས་འཇུག་ཟེར་སླབ་དགོ་པའི་དོན་དག%', 2012, 'B.Ed. Dzongkha for General Graduates 2012 Q2 (ga) 5'),
('me-bed-1', '%སྔོན་འཇུག་དང་རྗེས་འཇུག་ཟེར་སླབ་དགོ་པའི་དོན་དག%', 2011, 'B.Ed. Dzongkha for General Graduates 2011 Q2 (ka) 2'),
('me-bed-1', '%བསྒྲུབས་ ཟེར་བའི་ ཚིག་འབྲུ་ནང་ སྔོན་འཇུག%', 2011, 'B.Ed. Dzongkha for General Graduates 2011 Q2 (ka) 4'),
('me-bed-1', '%ཡང་འཇུག་ ས་འདི་ རྗེས་འཇུག་ ག་ཅིའི་མཐའ་མར་འཐོབ་སྨོ%', 2011, 'B.Ed. Dzongkha for General Graduates 2011 Q2 (kha) 5')
) as x(paper, pat, yr, note)
join public.questions q on q.stem like x.pat and q.status <> 'archived'
  and q.paper_id = (select id from public.exam_papers where code = x.paper)
on conflict do nothing returning question_id, year;
commit;
