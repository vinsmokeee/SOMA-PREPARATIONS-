-- Dzongkha category BCSE 2015, 2013, 2012: questions already in the bank that were asked again (recorded as appearances, not loaded twice).
begin;
insert into public.question_appearances (question_id, year, note)
select q.id, x.yr, 'Also asked in BCSE ' || x.yr || ' ' || x.note
from (values
('me-dzongkha-3', '%སྲིད་པའི་སྡུག་བསྔལ་བརྒྱ་ཕྲག་གཞོམ་འདོད་ཅིང་། །སེམས་ཅན་མི་བདེ%', 2015, 'Dzongkha category Paper III 2015 Q1 (kha)'),
('me-dzongkha-3', '%མཐུན་པར་འགྱུར་བའི་ཡུལ་དུ་གནས་པ་དང་། །སྐྱེས་བུ་དམ་པ་ལ་ནི་བརྟེན་པ%', 2013, 'Dzongkha category Paper III 2013 Q2 (kha)'),
('me-dzongkha-3', '%བྱང་ཆུབ་སེམས་དེ་མདོར་བསྡུས་ན། །རྣམ་པ་གཉིས་སུ་ཤེས་བྱ་སྟེ%', 2012, 'Dzongkha category Paper III 2012 Q1 (kha)'),
('me-dzongkha-3', '%གང་ལ་ཕ་དང་མ་དག་མཆོད་པ་ཡི། །རིགས་དེ་ཚངས་བཅས%', 2012, 'Dzongkha category Paper III 2012 Q2 (kha)'),
('me-dzongkha-3', '%དང་པོ་སྙིང་རྗེ་རྣམ་པ་གསུམ་ངོས་ཟུངས? གཉིས་པ་སྙིང་རྗེ%', 2012, 'Dzongkha category Paper III 2012 Q4 (ka)'),
('me-dzongkha-3', '%ཤིང་རྟ་རྣམ་བདུན་གྱི་རིགས་པ་བདུན་དང་། དབུ་མའི་གཏན་ཚིགས%', 2012, 'Dzongkha category Paper III 2012 Q4 (ga)'),
('me-dzongkha-1', '%འབྲུག་གི་རྒྱལ་ཡོངས་སྐད་ཡིག་འདི་ ངོས་བཟུང་སྟེ་ སྐད་ཡིག་འདི་ སྔར་ལས་ད་ལྟོའི་བར་%', 2015, 'Dzongkha category Paper I 2015 Q1(ka)'),
('me-dzongkha-1', '%འབྲུག་གི་ རྒྱལ་ཡོངས་ཚོགས་སྡེ་ (National Council) ནང་ འཐུས་མི་ ག་དེམ་ཅིག་ཡོད%', 2015, 'Dzongkha category Paper I 2015 Q5(a)1'),
('me-dzongkha-1', '%འབྲུག་གི་ རྩ་ཁྲིམས་ཆེན་མོ་ ལྟར་ ཡོད་པའི་ རྩ་ཁྲིམས་ཅན་གྱི་ འདུས་ཚོགས་ བཞི་%', 2015, 'Dzongkha category Paper I 2015 Q5(a)3'),
('me-dzongkha-1', '%གཞུང་རྩ་བ་གསུམ་གྱི་མིང་རེ་རེ་བཞིན་བྲིས།%', 2015, 'Dzongkha category Paper I 2015 Q5(b)1'),
('me-dzongkha-1', '%འབྲུག་རྒྱལ་ཁབ་ནང་ རྫོང་ཁག་ ཁལ་གཅིག་ ཡོད་ས་ལས་ རྒེད་འོག་ ཡོངས་བསྡོམས་%', 2015, 'Dzongkha category Paper I 2015 Q5(b)2'),
('me-dzongkha-1', '%འབྲུག་གི་ ལྷན་རྒྱས་ གཞུང་ཚོགས་ (Cabinet) གི་ དབུ་འཁྲིད་ ག་སྨོ%', 2015, 'Dzongkha category Paper I 2015 Q5(b)3'),
('me-dzongkha-1', '%འབྲུག་གི་ རྒྱལ་ཡོངས་རི་དྭགས་འདི་ ག་ཅི་ཨིན་ན? (སྐུགས་ ༢)%', 2015, 'Dzongkha category Paper I 2015 Q5(b)8'),
('me-dzongkha-1', '%རྫོང་ཁ་གོང་འཕེལ་ལྷན་ཚོགས་ (Dzongkha Development Commission) སྤྱི་ལོ་%', 2013, 'Dzongkha category Paper I 2013 Q5(a)1'),
('me-dzongkha-1', '%འབྲུག་གི་ རྒྱལ་ཡོངས་ཚོགས་འདུ་ནང་ འཐུས་མི་ ག་དེམ་ཅིག་ཡོད%', 2013, 'Dzongkha category Paper I 2013 Q5(a)5'),
('me-dzongkha-1', '%འབྲུག་གི་ ལོ་ལྔའི་འཆར་གཞི་ དང་པ་ སྤྱི་ལོ་ ག་དེམ་ཅིག་ནང་%', 2013, 'Dzongkha category Paper I 2013 Q5(b)4'),
('me-dzongkha-1', '%ཞབས་དྲུང་ངག་དབང་རྣམ་རྒྱལ་མཆོག་གིས་ སྤྱི་ལོ་ ༡༦༢༩ ལུ་ བཞེངས་གནང་མི་%', 2013, 'Dzongkha category Paper I 2013 Q5(b)7'),
('me-dzongkha-1', '%སྤ་རོ་ སྟག་ཚང་ལྷ་ཁང་ (སྟག་ཚང་དཔལ་ཕུག) འདི་ སྤྱི་ལོ་%', 2013, 'Dzongkha category Paper I 2013 Q5(b)9'),
('me-dzongkha-1', '%ལོ་བསྟར་སློབ་དཔོན་གྱི་ཉིནམ་ དུས་ཚོད་ནམ་བརྩི་སྲུང་འབདཝ་སྨོ%', 2012, 'Dzongkha category Paper I 2012 Q5(a)3'),
('me-dzongkha-1', '%འབྲུག་རྒྱལ་ཁབ་ནང་ རྫོང་ཁག་ ཁལ་གཅིག་ ཡོད་ས་ལས་ རྒེད་འོག་ ཡོངས་བསྡོམས་%', 2012, 'Dzongkha category Paper I 2012 Q5(b)7'),
('me-dzongkha-1', 'འབྲུག་གི་ལྷན་སྡེ་རྣམ་གསུམ་འདི་་་%', 2015, 'Dzongkha category Paper I 2015 Q5(a)2')
) as x(paper, pat, yr, note)
join public.questions q on q.stem like x.pat and q.status <> 'archived'
  and q.paper_id = (select id from public.exam_papers where code = x.paper)
on conflict do nothing returning question_id, year;
commit;
