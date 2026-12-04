-- Dzongkha category BCSE 2019, 2018, 2016: questions already in the bank that were asked again (recorded as appearances, not loaded twice).
begin;
insert into public.question_appearances (question_id, year, note)
select q.id, x.yr, 'Also asked in BCSE ' || x.yr || ' ' || x.note
from (values
('me-dzongkha-2', '%Which country hosted the FIFA World Cup in November-December 2022%', 2018, 'Dzongkha category Paper II 2018 current affairs Q7'),
('me-dzongkha-3', '%ཆོས་དཔེ་དང་དངོས་དཔེའི་ཁྱད་པར་གསལ་པོར་བརྗོད་ནས%', 2019, 'Dzongkha category Paper III 2019 Q3 (ga)'),
('me-dzongkha-3', '%གཟུགས་ཅན་རྒྱན་གྱི་མཚན་ཉིད་དང་དབྱེ་བ་རེ་རེ་བཞིན་གསལ་པོར%', 2019, 'Dzongkha category Paper III 2019 Q3 (nga)'),
('me-dzongkha-3', '%བསྐོར་བའི་རྒྱན་གྱི་མཚན་ཉིད་དུ། རྩ་བར། གསལ་བྱེད་ཀྱི་ནི%', 2019, 'Dzongkha category Paper III 2019 Q3 (ca)'),
('me-dzongkha-3', '%དོན་རྒྱན་སོ་ལྔ་པའི་རྐང་གྲངས་བཀོད་ནས་དེ་རྣམས་ཐུན་མོང་བའི%', 2018, 'Dzongkha category Paper III 2018 Q3 (ka)'),
('me-dzongkha-3', '%རང་བཞིན་བརྗོད་པའི་རྒྱན་དུ། རྩ་བར། དགའ་མ་ཡི་ནི་རེག་པས%', 2018, 'Dzongkha category Paper III 2018 Q3 (kha)'),
('me-dzongkha-3', '%བསྐོར་བའི་རྒྱན་གྱི་མཚན་ཉིད་དུ། རྩ་བར། གསལ་བྱེད་ཀྱི་ནི%', 2018, 'Dzongkha category Paper III 2018 Q3 (nga)'),
('me-dzongkha-1', '%འབྲུག་གི་ གངས་རི་ མཐོ་ཤོས་ཀྱི་ མིང་ ག་ཅི་ཨིན་ན་དང་%', 2019, 'Dzongkha category Paper I 2019 Q5(a)3'),
('me-dzongkha-1', '%སྲོག་རྫོང་ སྤུངས་ཐང་བདེ་བ་ཆེན་པོའི་ཕོ་བྲང་འདི་ སྤྱི་ལོ་%', 2019, 'Dzongkha category Paper I 2019 Q5(a)4'),
('me-dzongkha-1', '%མི་དབང་མངའ་བདག་རིན་པོ་ཆེ་ དཔལ་འཇིགས་མེད་གེ་སར་རྣམ་རྒྱལ་དབང་ཕྱུག་མཆོག་ སྤྱི་ལོ་ག་དེམ་ཅིག་ལུ་%', 2019, 'Dzongkha category Paper I 2019 Q5(a)5'),
('me-dzongkha-1', '%རྒྱལ་ཡོངས་ བདེ་སྲུང་ (ད་སུང) གི་ ལས་རིམ་ འདི་ སྤྱི་ལོ་%', 2019, 'Dzongkha category Paper I 2019 Q5(a)6'),
('me-dzongkha-1', '%སཱར་ཅཱར་ལིས་བྷེལ་ཟེར་མི་འདི་ འབྲུག་རྒྱལ་ཁབ་ནང་བྱོན་ཞིནམ་ལས་%', 2019, 'Dzongkha category Paper I 2019 Q5(a)8'),
('me-dzongkha-1', 'འབྲུག་གི་ལྷན་སྡེ་རྣམ་གསུམ་འདི་་་%', 2019, 'Dzongkha category Paper I 2019 Q5(a)10'),
('me-dzongkha-1', '%ཆུ་ཁ་ ཆུ་གློག་ གི་ གློག་ཤུགས་ མེ་ག་ཝཱཊ་ ག་དེམ་ཅིག་ཨིན་ན%', 2019, 'Dzongkha category Paper I 2019 Q5(b)1'),
('me-dzongkha-1', '%"རྫོང་ཁ་འདི་ འབྲུག་གི་རྒྱལ་ཡོངས་སྐད་ཡིག་ཨིན་" ཟེར་མི་འདི་%', 2019, 'Dzongkha category Paper I 2019 Q5(b)10'),
('me-dzongkha-1', '%གློག་མེ་དང་ལྟ་བཤལ་མ་བརྩིས་བར་ གཞན་ནང་འཁོད ཐོན་ཁུངས་འབོར་ཆེ་ཏོག་ཏོ་སྦེ་བཟོ་ནི་དང་%', 2018, 'Dzongkha category Paper I 2018 Q1 essay (ka)'),
('me-dzongkha-1', '%འབྲུག་གི་ ལོ་ལྔའི་འཆར་གཞི་ དང་པ་ སྤྱི་ལོ་ ག་དེམ་ཅིག་ནང་%', 2018, 'Dzongkha category Paper I 2018 Q5(a)2'),
('me-dzongkha-1', '%རྒྱལ་སྲས་ འཇིགས་མེད་རྣམ་རྒྱལ་དབང་ཕྱུག་མཆོག་ སྤྱི་ལོ་ ག་དེམ་ཅིག་གི་%', 2018, 'Dzongkha category Paper I 2018 Q5(a)3'),
('me-dzongkha-1', '%མི་དབང་འབྲུག་རྒྱལ་གསུམ་པ་མཆོག་གིས་ རྒྱལ་ཡོངས་ཚོགས་འདུ་ (ཚོགས་འདུ) སྤྱི་ལོ་%', 2018, 'Dzongkha category Paper I 2018 Q5(a)4'),
('me-dzongkha-1', '%འབྲུག་གི་སྤྱི་ཚོགས་འདི་ལུ་ ཁག་ཆེ་བའི་གཙུག་སྡེ་གསུམ་ཡོད་མི་ཚུ་%', 2018, 'Dzongkha category Paper I 2018 Q5(a)8'),
('me-dzongkha-1', '%སྤྱི་ལོ་ ༡༦༢༩ ལུ་ བཞེངས་གནང་མི་ འབྲུག་གི་ རྫོང་དང་པ་ འདི་%', 2018, 'Dzongkha category Paper I 2018 Q5(a)10'),
('me-dzongkha-1', 'འབྲུག་རྒྱལ་ཁབ་ཀྱི་ས་ཆའི་རྒྱ་ཁྱོན་འདི་་་%', 2018, 'Dzongkha category Paper I 2018 Q5(b)6'),
('me-dzongkha-1', '%ལྷོ་ཨེ་ཤི་ཡ་ལུང་ཕྱོགས་མཐུན་འབྲེལ་ཚོགས་པ་(SAARC)ནང་ ད་ལྟོ་འཐུས་མི་རྒྱལ་ཁབ་%', 2016, 'Dzongkha category Paper I 2016 Q5(a)4'),
('me-dzongkha-1', '%འབྲུག་གི་ རྒྱལ་ཡོངས་ཚོགས་འདུ་ནང་ འཐུས་མི་ ག་དེམ་ཅིག་ཡོད%', 2016, 'Dzongkha category Paper I 2016 Q5(a)5'),
('me-dzongkha-1', '%འབྲུག་གི་ ས་ཁོངས་ཡོངས་བསྡོམས་ནང་ལས་ ནམ་ར་ཨིན་རུང་ ནགས་ཚལ་%', 2016, 'Dzongkha category Paper I 2016 Q5(a)6'),
('me-dzongkha-1', '%འབྲུག་གི་རྩ་ཁྲིམས་ཆེན་མོའི་ཉིནམ་ནམ་བརྩི་སྲུང་ཞུཝ་སྨོ?%', 2016, 'Dzongkha category Paper I 2016 Q5(b)4')
) as x(paper, pat, yr, note)
join public.questions q on q.stem like x.pat and q.status <> 'archived'
  and q.paper_id = (select id from public.exam_papers where code = x.paper)
on conflict do nothing returning question_id, year;
commit;
