-- General Papers I-III BCSE 2010: questions already in the bank that were asked again (recorded as appearances, not loaded twice).
begin;
insert into public.question_appearances (question_id, year, note)
select q.id, x.yr, 'Also asked in BCSE ' || x.yr || ' ' || x.note
from (values
('me-general-2', 'The participation of women in politics is still negligible in Bhutan.%', 2010, 'General Paper II 2010 Section B Q3'),
('me-general-2', '%Discuss the role of media as the fourth estate of democracy.', 2010, 'General Paper II 2010 Section C Q1'),
('me-general-2', 'A resolution on happiness tabled by Bhutan in July 2011 at the United Nations General Assembly%', 2010, 'General Paper II 2010 Section C Q4'),
('me-general-3', 'b) Clause 1 of the Article 22 of the constitution of Bhutan states%', 2010, 'General Paper III 2010 Part A Q1 a)'),
('me-general-3', '"Local Government is not the lowest Level of Government%a) In your opinion, why should the local government remain apolitical%', 2010, 'General Paper III 2010 Part A Q1 b)'),
('me-general-3', 'Scholars consider Bhutan%s democracy to be unique and term it%', 2010, 'General Paper III 2010 Part A Q2 b)'),
('me-general-3', 'Article 22, clause 1 of the Constitution of the Kingdom of Bhutan states%a) Narrate the key milestones%', 2010, 'General Paper III 2010 Part A Q2 b)'),
('me-general-3', 'Lama Jangchub Tsondru, root teacher of Jigme Namgyel, foretold%', 2010, 'General Paper III 2010 Part A Q3'),
('me-general-3', 'b) The role of mass media is extremely crucial for the strengthening of the democratic%', 2010, 'General Paper III 2010 Part A Q4 a)'),
('me-general-3', 'a) The role of modern media is extremely crucial for strengthening the democratic process%', 2010, 'General Paper III 2010 Part A Q4 b)'),
('me-general-3', 'a) Despite its importance in making Bhutan%s democracy ever vibrant%', 2010, 'General Paper III 2010 Part A Q4 b)'),
('me-general-3', 'Rapid rural-urban migration has led to the growth of towns%c) Suggest strategies%', 2010, 'General Paper III 2010 Part B Q7 a)'),
('me-general-3', 'During the fourth SAARC ministers%b) Unchecked rural-urban migration%', 2010, 'General Paper III 2010 Part B Q7 b)'),
('me-general-3', 'a) Explain what Foreign Direct Investment (FDI) is, and discuss the benefits%', 2010, 'General Paper III 2010 Part B Q9 a)'),
('me-general-3', 'b) The need for Foreign Direct Investment (FDI) was long recognized in Bhutan%', 2010, 'General Paper III 2010 Part B Q9 b)'),
('me-general-3', 'In pursuit of Bhutan%s %High Value, Low Volume% tourism policy, and to differentiate%', 2010, 'General Paper III 2010 Part B Q10 a)')
) as x(paper, pat, yr, note)
join public.questions q on q.stem like x.pat and q.status <> 'archived'
  and q.paper_id = (select id from public.exam_papers where code = x.paper)
on conflict do nothing returning question_id, year;
commit;
