-- Dzongkha category BCSE 2011, 2010: questions already in the bank that were asked again (recorded as appearances, not loaded twice).
begin;
insert into public.question_appearances (question_id, year, note)
select q.id, x.yr, 'Also asked in BCSE ' || x.yr || ' ' || x.note
from (values
('me-dzongkha-3', '%དལ་འབྱོར་འདི་ནི་རྙེད་པར་ཤིན་ཏུ་དཀའ། །སྐྱེས་བུའི་དོན་སྒྲུབ%', 2011, 'Dzongkha category Paper III 2011 Q1 (ka)'),
('me-dzongkha-3', '%སྦྱིན་པའི་ཕར་ཕྱིན་དང་ བཟོད་པའི་ཕར་ཕྱིན་གཉིས་ ཡིད་ཀྱི་སྟེང་དུ%', 2011, 'Dzongkha category Paper III 2011 Q1 (kha)'),
('me-dzongkha-3', '%བསྙེན་གནས་སམ་གསོ་སྦྱོང་ཡན་ལག་བརྒྱད་ནི། བཤེས་སྤྲིངས་རྩ་བར%', 2011, 'Dzongkha category Paper III 2011 Q2 (ka)'),
('me-dzongkha-3', '%དང་པོ་མཐའ་བཞི་སྐྱེ་བ་འགོག་པའི་དམ་བཅའ་བཞི་གང་དང་གང་ཡིན%', 2011, 'Dzongkha category Paper III 2011 Q4 (ga)'),
('me-dzongkha-3', '%དཔེ་རྒྱན་དང་གཟུགས་རྒྱན་གཉིས་ཀྱི་ཁྱད་པར་གསལ་པོར་བཀོད་ནས%', 2010, 'Dzongkha category Paper III 2010 Q3 (ka)'),
('me-dzongkha-3', '%བརྗོད་བྱ་དོན་གྱི་དབུ་མ་དང་ རྗོད་བྱེད་ཚིག་གི་དབུ་མ་ཞེས་གཉིས%', 2010, 'Dzongkha category Paper III 2010 Q4 (ka)'),
('me-dzongkha-3', '%ས་བཅུའི་རྐང་གྲངས་མ་ནོར་བར་རེ་རེ་བཞིན་དུ་བཀོད་དེ%', 2010, 'Dzongkha category Paper III 2010 Q4 (kha)'),
('me-dzongkha-3', '%དབུ་མ་འཇུག་པ་ནས་བསྟན་པའི་མཐའ་བཞི་ལས་སྐྱེ་བར་འདོད་མཁན%', 2010, 'Dzongkha category Paper III 2010 Q4 (ga)'),
('me-dzongkha-1', '%འབྲུག་གི་ལྷན་སྡེ་རྣམ་གསུམ་འདི་་་%', 2011, 'Dzongkha category Paper I 2011 Q5(a)1'),
('me-dzongkha-1', '%ད་ལྟོའི་ སྐྱབས་རྗེ་ རྗེ་མཁན་པོ་ ཁྲི་རབས་ ...%', 2011, 'Dzongkha category Paper I 2011 Q5(b)11'),
('me-dzongkha-1', '%འབྲུག་གི་ ལོ་ལྔའི་འཆར་གཞི་ དང་པ་ སྤྱི་ལོ་ ག་དེམ་ཅིག་ནང་%', 2011, 'Dzongkha category Paper I 2011 Q5(b)12'),
('me-dzongkha-1', '%སློབ་དཔོན་གྱི་ཉིནམ་ རྩིས་སྲུང་ཞུ་བའི་ཉིནམ་ལུ་ ཁྱོད་རའི་སློབ་དཔོན་གྱིས་%', 2010, 'Dzongkha category Paper I 2010 Q2(b)'),
('me-dzongkha-1', '%མི་དབང་མངའ་བདག་རིན་པོ་ཆེ་ དཔལ་འཇིགས་མེད་གེ་སར་རྣམ་རྒྱལ་དབང་ཕྱུག་མཆོག་ སྤྱི་ལོ་ག་དེམ་ཅིག་ལུ་ དགུང་ལོ་%', 2010, 'Dzongkha category Paper I 2010 Q5(a)1'),
('me-dzongkha-1', '%རྩ་ཁྲིམས་ཅན་གྱི་གོ་གནས་འཆང་མི་མེན་མི་འདི་%', 2010, 'Dzongkha category Paper I 2010 Q5(a)3'),
('me-dzongkha-1', '%འབྲུག་གི་དམངས་གཙོའི་གཞུང་ལུགས་འདི་ལུ་ ག་ཅི་ཞུཝ་སྨོ?%', 2010, 'Dzongkha category Paper I 2010 Q5(a)5'),
('me-dzongkha-1', '%འབྲུག་རྒྱལ་ཁབ་ནང་ ཆོས་སྲིད་གཉིས་ཀྱི་གཞུང་ འགོ་བཙུགསཔ་ད་ སྡེ་སྲིད་དང་%', 2010, 'Dzongkha category Paper I 2010 Q5(b)3')
) as x(paper, pat, yr, note)
join public.questions q on q.stem like x.pat and q.status <> 'archived'
  and q.paper_id = (select id from public.exam_papers where code = x.paper)
on conflict do nothing returning question_id, year;
commit;
