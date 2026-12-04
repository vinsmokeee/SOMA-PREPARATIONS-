-- General Papers I-III BCSE 2013, 2012, 2011: questions already in the bank that were asked again (recorded as appearances, not loaded twice).
begin;
insert into public.question_appearances (question_id, year, note)
select q.id, x.yr, 'Also asked in BCSE ' || x.yr || ' ' || x.note
from (values
('me-general-3', 'a) In Bhutanese history, Phajo Drukgom Zhigpo is deeply revered%', 2013, 'General Paper III 2013 Part A Q1 a)'),
('me-general-3', 'a) He is the most well-known and influential person produced by Bhutan in its entire history%', 2013, 'General Paper III 2013 Part A Q1 b)'),
('me-general-3', 'b) Zhabdrung Ngawang Namgyel is revered as a great religious and political leader who created%', 2013, 'General Paper III 2013 Part A Q2 a)'),
('me-general-3', 'b) At the age of fifty-eight, Zhabdrung Rinpoche (1594-1651) decided to retire%', 2013, 'General Paper III 2013 Part A Q2 c)'),
('me-general-3', 'a) The prestige that Gongsa Ugyen Wangchuck earned abroad%', 2013, 'General Paper III 2013 Part A Q3 b)'),
('me-general-3', 'Scholars consider Bhutan%s democracy to be unique and term it%', 2013, 'General Paper III 2013 Part A Q4'),
('me-general-3', 'b) His Majesty the Fourth King Jigme Singye Wangchuck%s reign from 1972 to 2006%', 2013, 'General Paper III 2013 Part A Q5 a)'),
('me-general-3', 'a) "Druk Gyalpo Jigme Khesar Namgyel Wangchuck is revered as the People%s King%', 2013, 'General Paper III 2013 Part A Q5 b)'),
('me-general-3', 'a) While we flaunt Bhutan%s demographic dividend, we face a huge youth unemployment%', 2013, 'General Paper III 2013 Part B Q1 a)'),
('me-general-3', 'The overarching goal of the 11th Five Year Plan is to achieve%b) In your opinion, what circumstances%', 2013, 'General Paper III 2013 Part B Q4 a)'),
('me-general-3', 'Prime Minister Tshering Tobgay recently issued an executive order%', 2013, 'General Paper III 2013 Part B Q5 a)'),
('me-general-3', 'According to the Public Debt Situation Report for the quarter ending 30 June 2024%b) Considering%', 2013, 'General Paper III 2013 Part B Q7 a)'),
('me-general-3', 'The Public Debt Policy 2016 states that the non-hydropower loan should be capped%', 2013, 'General Paper III 2013 Part B Q7 b)'),
('me-general-3', 'b) Zhabdrung Ngawang Namgyel is revered as a great religious and political leader who created%', 2012, 'General Paper III 2012 Part A Q1 a)'),
('me-general-3', 'a) "The Constitution of the Kingdom of Bhutan was introduced by His Majesty the Fourth%', 2012, 'General Paper III 2012 Part A Q4 a)'),
('me-general-3', 'Scholars consider Bhutan%s democracy to be unique and term it%', 2012, 'General Paper III 2012 Part A Q4 b)'),
('me-general-3', 'b) The role of mass media is extremely crucial for the strengthening of the democratic%', 2012, 'General Paper III 2012 Part A Q5 a)'),
('me-general-3', 'Since 1961, Bhutan%s development has been progressive, with commendable%', 2012, 'General Paper III 2012 Part B Q1 a)'),
('me-general-3', 'During the fourth SAARC ministers%b) Unchecked rural-urban migration%', 2012, 'General Paper III 2012 Part B Q2 b)'),
('me-general-3', 'Although the situation of Indian Rupee (INR) reserve has significantly improved%a) What, in your opinion%', 2012, 'General Paper III 2012 Part B Q3 a)'),
('me-general-3', '%declining fertility rate, which has decreased from 6.6 births per woman%a) Critically examine%', 2012, 'General Paper III 2012 Part B Q6 a)'),
('me-general-3', 'According to the National Statistics Bureau, the population of Bhutan will continue%c) What policies%', 2012, 'General Paper III 2012 Part B Q6 b)'),
('me-general-3', 'a) He is the most well-known and influential person produced by Bhutan in its entire history%', 2011, 'General Paper III 2011 Part A Q1 1'),
('me-general-3', 'b) Zhabdrung Ngawang Namgyel is revered as a great religious and political leader who created%', 2011, 'General Paper III 2011 Part A Q1 2'),
('me-general-3', 'a) His Majesty, King Jigme Dorji Wangchuk, (1952-1972) ascended the throne in 1952%', 2011, 'General Paper III 2011 Part A Q2 1'),
('me-general-3', 'b) His Majesty the Fourth King Jigme Singye Wangchuck%s reign from 1972 to 2006%', 2011, 'General Paper III 2011 Part A Q2 2'),
('me-general-3', 'b) Article 2 (The Institution of Monarchy), clause 1 of the Constitution%', 2011, 'General Paper III 2011 Part A Q3 3'),
('me-general-3', 'b) Clause 1 of the Article 22 of the constitution of Bhutan states%', 2011, 'General Paper III 2011 Part A Q5 1'),
('me-general-3', 'c) In your opinion, how is Local Government important for the success of democracy%', 2011, 'General Paper III 2011 Part A Q5 2'),
('me-general-3', 'c) His Majesty the King Jigme Singye Wangchuck in his thirty-four years%What is Gross National Happiness (GNH)? Please explain%', 2011, 'General Paper III 2011 Part B Q1 1-2'),
('me-general-3', 'Globally, the most popular yardstick for development is Gross Domestic Product%', 2011, 'General Paper III 2011 Part B Q1 3'),
('me-general-3', 'Guided by the philosophy of GNH, Bhutan has progressed well%', 2011, 'General Paper III 2011 Part B Q2'),
('me-general-3', 'According to RMA%s Report as cited by Kuensel in its 30th August issue%', 2011, 'General Paper III 2011 Part B Q5 2'),
('me-general-3', '%The country%s working-age (15 years and above) population is 537,728%a) Discuss reasons for high unemployment%', 2011, 'General Paper III 2011 Part B Q6 1'),
('me-general-3', 'Youth unemployment has always been one of the pressing social issues in the country%', 2011, 'General Paper III 2011 Part B Q6 2'),
('me-general-3', 'Since 1961, Bhutan%s development has been progressive, with commendable%', 2011, 'General Paper III 2011 Part B Q7'),
('me-general-2', 'The 2020 Summer Olympic and Paralympic Games, held in 2021, were hosted by:', 2013, 'General Paper II 2013 Section D Q1'),
('me-general-2', 'The Constitution of the Kingdom of Bhutan was adopted in:', 2013, 'General Paper II 2013 Section D Q9'),
('me-general-2', 'The participation of women in politics is still negligible in Bhutan.%', 2012, 'General Paper II 2012 Section B Q1'),
('me-general-2', 'The International Day of Democracy is observed on:', 2012, 'General Paper II 2012 Section D Q5'),
('me-general-2', 'Who is Ngawang Pem?', 2012, 'General Paper II 2012 Section D Q10'),
('me-general-2', 'The Civil Service Act of Bhutan was enacted by Parliament in the year:', 2011, 'General Paper II 2011 Section D Q1')
) as x(paper, pat, yr, note)
join public.questions q on q.stem like x.pat and q.status <> 'archived'
  and q.paper_id = (select id from public.exam_papers where code = x.paper)
on conflict do nothing returning question_id, year;
commit;
