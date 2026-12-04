-- General Papers I-III BCSE 2018, 2016, 2015: questions already in the bank that were asked again (recorded as appearances, not loaded twice).
begin;
insert into public.question_appearances (question_id, year, note)
select q.id, x.yr, 'Also asked in BCSE ' || x.yr || ' ' || x.note
from (values
('me-general-3', 'b) Article 2 (The Institution of Monarchy), clause 1 of the Constitution%', 2018, 'General Paper III 2018 Part A Q1 b)'),
('me-general-3', 'Hydropower is the mainstay of Bhutan''s economy and has been driving growth%', 2018, 'General Paper III 2018 Part B Q1 b)'),
('me-general-3', 'Since 1961, Bhutan''s development has been progressive, with commendable%', 2018, 'General Paper III 2018 Part B Q6'),
('me-general-3', 'According to the National Statistics Bureau, the population of Bhutan will continue%a) What are the possible causes%', 2018, 'General Paper III 2018 Part B Q7'),
('me-general-3', 'a) Father Cacella wrote: "He was the King and at the same time the Chief Lama", combining%', 2016, 'General Paper III 2016 Part A Q2 b)'),
('me-general-3', 'Globally, the most popular yardstick for development is Gross Domestic Product%', 2016, 'General Paper III 2016 Part B Q1 b)'),
('me-general-3', 'Small and Medium Enterprises (SMEs) have a huge potential%', 2016, 'General Paper III 2016 Part B Q3'),
('me-general-3', 'a) Father Cacella wrote: "He was the King and at the same time the Chief Lama", combining%', 2015, 'General Paper III 2015 Part A Q1 a)'),
('me-general-3', 'a) He is known as the ''Divine Madman'' or the ''Maverick Saint''%', 2015, 'General Paper III 2015 Part A Q1 b)'),
('me-general-3', 'a) He is the most well-known and influential person produced by Bhutan in its entire history%', 2015, 'General Paper III 2015 Part A Q2 a)'),
('me-general-3', 'Lama Jangchub Tsondru, root teacher of Jigme Namgyel, foretold%', 2015, 'General Paper III 2015 Part A Q2 b)'),
('me-general-3', 'His Majesty the King always mentions about the need to maintain a sacred bond%', 2015, 'General Paper III 2015 Part A Q3 a)'),
('me-general-3', 'Although our Constitution provides a legal framework to foster the growth%', 2015, 'General Paper III 2015 Part A Q3 b)'),
('me-general-3', 'b) His Majesty the King pronounced the mandates of successive governments%', 2015, 'General Paper III 2015 Part A Q4 a)'),
('me-general-3', 'a) Despite its importance in making Bhutan''s democracy ever vibrant%', 2015, 'General Paper III 2015 Part A Q4 b)'),
('me-general-3', 'b) His Majesty the Fourth King Jigme Singye Wangchuck''s reign from 1972 to 2006%', 2015, 'General Paper III 2015 Part A Q5'),
('me-general-3', 'Since 1961, Bhutan''s development has been progressive, with commendable%', 2015, 'General Paper III 2015 Part B Q3'),
('me-general-3', '%The country''s working-age (15 years and above) population is 537,728%a) Discuss reasons for high unemployment%', 2015, 'General Paper III 2015 Part B Q4'),
('me-general-3', 'Hydropower is the mainstay of Bhutan''s economy and has been driving growth%', 2015, 'General Paper III 2015 Part B Q7 a)'),
('me-general-1', '%ཕ་ཇོ་འབྲུག་སྒོམ་ཞིག་པོ་ འབྲུག་ར་ལུང་ལས་ ལྷོ་མོན་གྱི་གཡུས་འདི་ན་%', 2015, 'General Paper 1 2015 Q5 comprehension (same passage as 2018 Q3 précis)')
) as x(paper, pat, yr, note)
join public.questions q on q.stem like x.pat and q.status <> 'archived'
  and q.paper_id = (select id from public.exam_papers where code = x.paper)
on conflict do nothing returning question_id, year;
commit;
