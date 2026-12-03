-- ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2014, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language'), 'comprehension', 'Comprehension' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language'), 'essay-writing', 'Essay writing' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language'), 'language-and-grammar', 'Language and grammar' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language'), 'precis-writing', 'Precis writing' on conflict (subject_id, slug) do nothing;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'essay', 'Write an essay in about 800 words on the following topic. (Assessed on thought and content development 15, communicative competence and vocabulary 10, grammatical accuracy and variety 5.) (30 marks)

Violence against women and children is a topic of much discussion in many countries including Bhutan. What in your opinion is the situation of women and children in Bhutan? Is enough being done in this regard?', 'Outline (800-word essay):
Introduction - Violence against women and children - beating, sexual abuse, emotional cruelty, neglect - harms families and society. In Bhutan the situation is better than in many countries, but much remains to be done.
Situation - Bhutanese women and children enjoy legal equality and wide access to schooling and health care, and there is no dowry system. Yet domestic violence exists, often linked to alcohol; many victims stay silent because of shame, economic dependence or fear of breaking the family; child abuse and neglect, including in some boarding and broken homes, are reported in the media; some people still see wife-beating as a private matter.
What is being done - The Domestic Violence Prevention Act 2013 defines physical, sexual, emotional and economic abuse and lets courts issue protection orders; the Child Care and Protection Act protects children; the National Commission for Women and Children (NCWC) oversees these laws; police have women and child protection units; NGOs such as RENEW run shelters and counselling; schools have counsellors; awareness campaigns run on media.
Is it enough? - Not yet. Services are concentrated in towns; shelters and counsellors are few and underfunded; many cases are never reported; attitudes change slowly. More community awareness, training for local leaders, alcohol control, counselling in every school and economic support for victims are needed.
Conclusion - Bhutan has laws and institutions in place; real change will come when every citizen refuses to tolerate violence.', null, '[{"point": "Introduction: the issue (domestic, sexual, physical and emotional violence; child abuse) and a clear stand", "marks": 4}, {"point": "Situation in Bhutan: generally good status of women and children (no strong gender barriers in law, education access) but real problems - domestic violence, alcohol-related abuse, under-reporting, child abuse and neglect, attitudes that accept violence", "marks": 9}, {"point": "What is being done: laws (Domestic Violence Prevention Act 2013, Child Care and Protection Act), NCWC, police women and child protection units, NGOs such as RENEW, shelters, helplines, awareness", "marks": 8}, {"point": "Is it enough? gaps (reporting, rural reach, shelters, funding, attitudes) and suggestions (education, community/ school role, counselling, alcohol control)", "marks": 6}, {"point": "Conclusion", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'essay-writing'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 30,
    3240, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 B.Ed. Graduates Examination, Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'E1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'E1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Thought and content', 'Relevant, well-developed ideas with examples; answers the question.', 15.0, 1 from me_q where key = 'E1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Communicative competence and vocabulary', 'Clear organisation, coherence, apt and varied vocabulary.', 10.5, 2 from me_q where key = 'E1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Grammatical accuracy and variety', 'Accurate grammar, spelling, punctuation; varied sentences.', 4.5, 3 from me_q where key = 'E1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'essay', 'Write an essay in about 800 words on the following topic. (Assessed on thought and content development 15, communicative competence and vocabulary 10, grammatical accuracy and variety 5.) (30 marks)

What are the challenges and opportunities of being a teacher in Bhutan?', 'Outline (800-word essay):
Introduction - Teachers have built modern Bhutan: almost every leader was once taught by a Bhutanese or expatriate teacher. Being a teacher today brings real challenges but also great opportunities.
Challenges - Teachers carry heavy workloads: many periods, large classes, marking, reports and extra duties in clubs, games and boarding. Many are posted to remote schools far from family, with limited electricity, internet, housing and teaching materials. Curricula and assessment keep changing, needing constant learning. Teachers must deal with indiscipline, substance abuse, mobile phones and mental-health problems among students, and with high expectations from parents and society, often without enough support.
Opportunities - Teaching is a respected and secure profession that lets one serve the King, country and people directly. A Dzongkha teacher in particular helps keep our national language and culture alive. Teachers shape the values of young people in line with GNH. There are chances for professional development, in-service courses, scholarships for further study, promotion to leadership posts, and new teaching methods and ICT to explore.
Personal view - Challenges can be met with good planning, teamwork with colleagues, use of local materials, patience and a sense of service.
Conclusion - Despite its difficulties, teaching in Bhutan offers a rewarding life of service; the joy of seeing students grow outweighs the hardships.', null, '[{"point": "Introduction: the role and status of teachers in Bhutan (nation building, GNH values) and the balance of challenges and opportunities", "marks": 4}, {"point": "Challenges: heavy workload, large classes, remote postings with poor facilities, limited resources, changing curricula, student discipline and wellbeing issues, parental expectations", "marks": 10}, {"point": "Opportunities: respected profession serving the nation, shaping values and Dzongkha/ culture, professional development and further study, scholarships, career progression, job security, ICT and new methods", "marks": 10}, {"point": "Personal view/ how to overcome challenges", "marks": 3}, {"point": "Conclusion", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'essay-writing'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 30,
    3240, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 B.Ed. Graduates Examination, Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'E2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'E2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Thought and content', 'Relevant, well-developed ideas with examples; answers the question.', 15.0, 1 from me_q where key = 'E2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Communicative competence and vocabulary', 'Clear organisation, coherence, apt and varied vocabulary.', 10.5, 2 from me_q where key = 'E2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Grammatical accuracy and variety', 'Accurate grammar, spelling, punctuation; varied sentences.', 4.5, 3 from me_q where key = 'E2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'essay', 'Write an essay in about 800 words on the following topic. (Assessed on thought and content development 15, communicative competence and vocabulary 10, grammatical accuracy and variety 5.) (30 marks)

Substance abuse and problems associated with the young people in the country has been on the rise, what in your opinion are the main causes and what do you think should be done to mitigate them?', 'Outline (800-word essay):
Introduction - More young Bhutanese are abusing alcohol, tobacco, cannabis and pharmaceutical drugs. This leads to school dropout, crime, violence, accidents, ill-health and broken families, and wastes the energy of the nation''s future.
Causes - Peer pressure and curiosity draw many in; unemployment and idle time after school leave youth bored and frustrated; family problems - divorce, neglect, parents who drink - remove guidance; drugs are easily available through border towns, and cannabis grows wild; stress about exams and jobs and untreated mental-health problems push some to escape; alcohol is widely accepted at social and religious occasions.
Measures - Parents must spend time with children and set an example; schools should have counsellors, life-skills and drug education, and active clubs, games and scouts; government and private sector should create jobs, skills training and youth centres; the law - the Narcotic Drugs, Psychotropic Substances and Substance Abuse Act 2015, enforced with the Bhutan Narcotic Control Authority and police - should punish traffickers strictly while treating users as patients; treatment and rehabilitation centres and follow-up support help recovery; community and religious leaders and the media can spread awareness.
Personal view - Prevention through family, school and employment matters most; punishment alone does not work.
Conclusion - Substance abuse is a shared problem; with families, schools, government and communities working together, its rise among our youth can be reversed.', null, '[{"point": "Introduction: the problem (alcohol, tobacco, cannabis, prescription and other drugs among youth) and its effects", "marks": 4}, {"point": "Main causes: peer pressure, curiosity, unemployment and idleness, family problems/ broken homes, easy availability (border towns, wild cannabis), stress and mental-health problems, lack of guidance, social acceptance of alcohol", "marks": 10}, {"point": "Measures: family role, schools (counselling, life-skills, clubs), youth employment and activities, law enforcement (Narcotic Drugs, Psychotropic Substances and Substance Abuse Act 2015, BNCA), treatment and rehabilitation, community and religious leaders, media awareness", "marks": 10}, {"point": "Personal view/ priority", "marks": 3}, {"point": "Conclusion", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'essay-writing'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 30,
    3240, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 B.Ed. Graduates Examination, Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'E3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'E3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Thought and content', 'Relevant, well-developed ideas with examples; answers the question.', 15.0, 1 from me_q where key = 'E3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Communicative competence and vocabulary', 'Clear organisation, coherence, apt and varied vocabulary.', 10.5, 2 from me_q where key = 'E3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Grammatical accuracy and variety', 'Accurate grammar, spelling, punctuation; varied sentences.', 4.5, 3 from me_q where key = 'E3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Read the passage below and answer the questions that follow.

You know that you''re doing something big when your company name becomes a verb. Ask Xerox. In 1959 they created the first plain paper copy machine. It was one of the most successful products ever. The company name Xerox grew into a verb that means "to copy," as in "Bob, can you Xerox this for me?" Around 50 years later, the same thing happened to Google. Their company name grew into a verb that means "to do an internet search." Now everyone and their grandma knows what it means to Google it.

Unlike Xerox, Google wasn''t the first company to invent their product, not by a long shot. Lycos released their search engine in 1993. Yahoo! came out in 1994. AltaVista began serving results in 1995. Google did not come out until years later, in 1998. Though a few years difference may not seem like much, this is a major head start in the fast moving world of tech. So how did Google do it? How did they overtake their competitors who had such huge leads in time and money? Maybe one good idea made all the difference.

There are millions and millions of sites on the internet. How does a search engine know which ones are relevant to your search? This is a question that great minds have been working on for decades. To understand how Google changed the game, you need to know how search engines worked in 1998. Back then most websites looked at the words in your query. They counted how many times those words appeared on each page. Then they might return pages where the words in your query appeared the most. This system did not work well and people often had to click through pages and pages of results to find what they wanted.

Google was the first search engine that began considering links. Links are those blue underlined words that take you to other pages when you click on them. Larry Page, cofounder of Google, believed that meaningful data could be drawn from how those links connect. Page figured that websites with many links pointing at them were more important than those that had few. He was right. Google''s search results were much better than their rivals. They would soon become the world''s most used search engine.

It wasn''t just the great search results that led to Google becoming so well liked. It also had to do with the way that they presented their product. Most of the other search engines were cluttered. Their home pages were filled with everything from news stories to stock quotes. But Google''s homepage was, and still is, clean. There''s nothing on it but the logo, the search box, and a few links. It almost appears empty. In fact, when they were first testing it, users would wait at the home page and not do anything. When asked why, they said that they were, "waiting for the rest of the page to load." People couldn''t imagine such a clean and open page as being complete. But the fresh design grew on people once they got used to it.

These days Google has its hands in everything from self-driving cars to helping humans live longer. Though they have many other popular products, they will always be best known for their search engine. The Google search engine has changed our lives and our language. Not only is it a fantastic product, it is a standing example that one good idea (and a lot of hard work) can change the world.

Question I (15 x 1 = 15 marks). Write the letter of the correct answer, e.g. 16 (C).
1. Which event happened last? (A) Lycos released their search engine. (B) Yahoo! released their search engine. (C) Google released their search engine. (D) Xerox released their copy machine.
2. Which statement would the author of this text most likely disagree with? (A) Part of Google''s success is due to the design of their homepage. (B) Google succeeded by following examples of others in their field. (C) Google wasn''t the first search engine, but it was the best. (D) Google''s success may not have been possible without Larry Page.
3. Which best expresses the main idea of the third paragraph? (A) There are lots and lots of websites connected to the internet. (B) Google created a better way to organize search results. (C) Many smart people have worked on search engines over the years. (D) Older search engines used unreliable methods to order results.
4. What is the author''s main purpose in writing this article? (A) To explain how Google overtook its rivals (B) To compare and contrast Google and Xerox (C) To persuade readers to use Google for internet searches (D) To discuss how companies can influence language over time
5. Which statement would the author most likely agree with? (A) Google became successful because its founders were well-connected. (B) Google was the world''s first and best search engine. (C) Google changed the world by solving an old problem in a new way. (D) Google''s other products are now more important to its success than search.
6. Which best expresses the main idea of the fourth paragraph? (A) Links allow people to surf from one website to the next. (B) Larry Page''s ideas about links helped Google get to the top. (C) Larry Page contributed to the internet by inventing the link. (D) Google is a website that serves important links to users.
7. Which best explains why the author discusses Xerox in this text? (A) He is discussing big companies that came before Google. (B) He is explaining how companies must change with the times. (C) He is showing how companies can affect our language. (D) He is comparing and contrasting Google and Xerox.
8. How did Google improve search quality in 1998? (A) They counted how many times queries appeared on each page. (B) They looked more closely at the words in search queries. (C) They linked to more pages. (D) They studied the relationships of links.
9. Which was cited as a reason why Google became so popular? (A) Google''s homepage was clean. (B) Google provided catchy news stories on their homepage. (C) Google homepage loaded quickly. (D) Google provided useful stock quotes on their homepage.
10. Which title best expresses the author''s main purpose in writing this text? (A) Xerox Vs. Google: Battle of the Titans (B) Search Engines: How They Work and Why They''re Important (C) A Better Way: How Google Rose to the Top (D) Search Engines: A Short History of Important Tools
11. (New question) "Most of the other search engines were cluttered." As used here, ''cluttered'' most nearly means: (A) colourful (B) slow to load (C) crowded with too many things (D) almost empty
12. (New question) What happened when users first tested Google''s homepage? (A) They complained that it had no stock quotes. (B) They waited, thinking the rest of the page was still loading. (C) They could not find the search box. (D) They clicked on the news stories.
13. What advantage does Google have over other search engines? (A) Better search results and product presentation (B) Better products than other search engines (C) Empty web page (D) Colourful web page and box
14. "Though a few years difference may not seem like much, this is a major head start in the fast moving world of tech." The words ''head start'' in the sentence refer to: (A) The early start by the other search engines (B) Google''s ability to overcome other search engines (C) Google''s early beginnings (D) The ability of other search engines to compete with Google.
15. "These days Google has its hands in everything ..." What does this idiomatic expression mean? (A) Google is into various businesses (B) Google bothers every other website (C) Google tries to compete with almost any company (D) Google is successful in competing with other companies (15 marks)', 'Answers: 1 C, 2 B, 3 D, 4 A, 5 C, 6 B, 7 C, 8 D, 9 A, 10 C, 11 C, 12 B, 13 A, 14 A, 15 A
1: Xerox 1959, Lycos 1993, Yahoo! 1994, Google 1998. 3: the third paragraph explains that search engines in 1998 counted query words, which ''did not work well''. 8: Google ''began considering links'' and how they connect. 11: their home pages ''were filled with everything from news stories to stock quotes''. 12: users said they were ''waiting for the rest of the page to load''. 14: Lycos, Yahoo! and AltaVista started years before Google - a head start.', null, '[{"point": "1 C", "marks": 1}, {"point": "2 B", "marks": 1}, {"point": "3 D", "marks": 1}, {"point": "4 A", "marks": 1}, {"point": "5 C", "marks": 1}, {"point": "6 B", "marks": 1}, {"point": "7 C", "marks": 1}, {"point": "8 D", "marks": 1}, {"point": "9 A", "marks": 1}, {"point": "10 C", "marks": 1}, {"point": "11 C", "marks": 1}, {"point": "12 B", "marks": 1}, {"point": "13 A", "marks": 1}, {"point": "14 A", "marks": 1}, {"point": "15 A", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 B.Ed. Graduates Examination, Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-2-beddzo2014-cp', 1, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'B0', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'B0' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Thought and content', 'Relevant, well-developed ideas with examples; answers the question.', 8.0, 1 from me_q where key = 'B0';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Communicative competence and vocabulary', 'Clear organisation, coherence, apt and varied vocabulary.', 5.0, 2 from me_q where key = 'B0';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Grammatical accuracy and variety', 'Accurate grammar, spelling, punctuation; varied sentences.', 2.0, 3 from me_q where key = 'B0';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question II. 1) What can readers learn about Google''s approach to doing business based on reading this article? Use information from the text to support your response. (re-marked from 6 to 5 marks) (5 marks)', 'Google''s approach is to win through innovation rather than by being first: it entered the market years after Lycos, Yahoo! and AltaVista, but its new idea - ranking pages by the links that point to them - gave much better results. It focused on what users need, quality results, and dared to keep a clean, simple homepage when rivals were cluttered, even though testers at first thought the page had not finished loading. The article also stresses hard work and a willingness to expand into new fields such as self-driving cars and helping people live longer.', null, '[{"point": "Innovation: one good new idea (using links to rank pages) rather than copying rivals", "marks": 1.5}, {"point": "Focus on quality for users - better search results", "marks": 1}, {"point": "Simple, clean, user-friendly design even when users were surprised at first", "marks": 1}, {"point": "Hard work and persistence despite a late start; growth into many new areas (self-driving cars, longer life)", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 B.Ed. Graduates Examination, Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-2-beddzo2014-cp', 2, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'B1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'B1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Thought and content', 'Relevant, well-developed ideas with examples; answers the question.', 2.0, 1 from me_q where key = 'B1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Communicative competence and vocabulary', 'Clear organisation, coherence, apt and varied vocabulary.', 2.0, 2 from me_q where key = 'B1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Grammatical accuracy and variety', 'Accurate grammar, spelling, punctuation; varied sentences.', 1.0, 3 from me_q where key = 'B1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question II. 2) Explain how Google was able to overcome its competitors. Cite information from the text to support your response. (re-marked from 6 to 5 marks) (5 marks)', 'In 1998 other search engines simply counted how often the words of a query appeared on a page, so users had to click through page after page of poor results. Google, following Larry Page''s idea, was the first to study links: a website with many links pointing to it was judged more important. Its results were therefore far better, and it soon became the world''s most used search engine. Its clean homepage - only the logo, the search box and a few links - also won users over once they got used to it, while rivals were cluttered with news and stock quotes.', null, '[{"point": "Rivals ranked pages by counting query words, which gave poor results", "marks": 1}, {"point": "Google was the first to consider links: pages with many links pointing at them are more important (Larry Page)", "marks": 2}, {"point": "Its results were much better, so it became the most used search engine", "marks": 1}, {"point": "Its clean, uncluttered homepage, which people grew to like", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 B.Ed. Graduates Examination, Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-2-beddzo2014-cp', 3, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'B2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'B2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Thought and content', 'Relevant, well-developed ideas with examples; answers the question.', 2.0, 1 from me_q where key = 'B2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Communicative competence and vocabulary', 'Clear organisation, coherence, apt and varied vocabulary.', 2.0, 2 from me_q where key = 'B2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Grammatical accuracy and variety', 'Accurate grammar, spelling, punctuation; varied sentences.', 1.0, 3 from me_q where key = 'B2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question II. 3) What do Google and Xerox have in common? Support your answer with information from the text. (5 marks)', 'Both companies made products so successful that their names turned into verbs. Xerox created the first plain paper copy machine in 1959, and ''to Xerox'' came to mean ''to copy''. About fifty years later, ''to Google'' came to mean ''to search the internet''. In both cases one outstanding product changed how people work and even the language they speak.', null, '[{"point": "Both company names became verbs", "marks": 2}, {"point": "Xerox = ''to copy'' (first plain paper copy machine, 1959); Google = ''to do an internet search''", "marks": 1.5}, {"point": "Both made hugely successful products that changed daily life and language", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 B.Ed. Graduates Examination, Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-2-beddzo2014-cp', 4, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'B3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'B3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Thought and content', 'Relevant, well-developed ideas with examples; answers the question.', 2.0, 1 from me_q where key = 'B3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Communicative competence and vocabulary', 'Clear organisation, coherence, apt and varied vocabulary.', 2.0, 2 from me_q where key = 'B3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Grammatical accuracy and variety', 'Accurate grammar, spelling, punctuation; varied sentences.', 1.0, 3 from me_q where key = 'B3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question II. 4) "Now everyone and their grandma knows what it means to Google it." Explain this sentence in your own words. (re-marked from 3 to 5 marks) (5 marks)', 'To ''Google it'' means to look something up on the internet. The phrase ''everyone and their grandma'' is a humorous, informal way of saying ''absolutely everybody'' - even elderly people, who are usually the last to learn new technology. The sentence therefore means that Google has become so famous and so much a part of daily life that practically everyone understands its name as an ordinary verb.', null, '[{"point": "''Google it'' means to search for something on the internet", "marks": 1.5}, {"point": "''Everyone and their grandma'' is an informal way of saying absolutely everybody, even older people who know little about technology", "marks": 2}, {"point": "So the sentence shows how widely known and used Google and the verb have become", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 B.Ed. Graduates Examination, Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-2-beddzo2014-cp', 5, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'B4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'B4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Thought and content', 'Relevant, well-developed ideas with examples; answers the question.', 2.0, 1 from me_q where key = 'B4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Communicative competence and vocabulary', 'Clear organisation, coherence, apt and varied vocabulary.', 2.0, 2 from me_q where key = 'B4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Grammatical accuracy and variety', 'Accurate grammar, spelling, punctuation; varied sentences.', 1.0, 3 from me_q where key = 'B4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The police are ______ an investigation into the robbery.', null, 'We ''carry out'' (conduct) an investigation.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'language-and-grammar'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 B.Ed. Graduates Examination, Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C1-1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'C1-1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'making out', false, 1), ('B', 'searching out', false, 2), ('C', 'carrying out', true, 3), ('D', 'working out', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C1-1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Did you have any problems ______ our house?', null, '''Have problems/ difficulty'' is followed by the -ing form.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'language-and-grammar'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 B.Ed. Graduates Examination, Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C1-2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'C1-2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'to find', false, 1), ('B', 'finding', true, 2), ('C', 'for finding', false, 3), ('D', 'find', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C1-2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'When Sam was a small child, he ______ spend hours every day playing with stones in the garden.', null, '''Would'' + verb describes repeated past habits; ''used'' would need ''to'' (used to spend).', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'language-and-grammar'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 B.Ed. Graduates Examination, Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C1-3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'C1-3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'used', false, 1), ('B', 'would', true, 2), ('C', 'was', false, 3), ('D', 'should', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C1-3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Please don''t forget to ring me when you ______ home.', null, 'After ''when'' in a time clause about the future we use the present simple.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'language-and-grammar'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 B.Ed. Graduates Examination, Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C1-4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'C1-4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'get', true, 1), ('B', 'are getting', false, 2), ('C', 'will get', false, 3), ('D', 'are going to get', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C1-4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'You should read this novel - it''s been ______ recommended by all the critics.', null, 'The fixed collocation is ''highly recommended''.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'language-and-grammar'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 B.Ed. Graduates Examination, Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C1-5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'C1-5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'fully', false, 1), ('B', 'deeply', false, 2), ('C', 'truly', false, 3), ('D', 'highly', true, 4)) as v(label, body, ok, pos) where me_q.key = 'C1-5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Supposing ______ injured. What would I have done then?', null, 'An imagined past situation (would have done) needs the past perfect: supposing you had been injured.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'language-and-grammar'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 B.Ed. Graduates Examination, Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C1-6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'C1-6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'you have been', false, 1), ('B', 'you have', false, 2), ('C', 'you had', false, 3), ('D', 'you had been', true, 4)) as v(label, body, ok, pos) where me_q.key = 'C1-6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'I''d rather you ______ ask her round.', null, '''I''d rather you'' + past simple expresses a preference about someone else''s action: I''d rather you didn''t.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'language-and-grammar'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 B.Ed. Graduates Examination, Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C1-7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'C1-7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'should', false, 1), ('B', 'didn''t', true, 2), ('C', 'might have to', false, 3), ('D', 'could', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C1-7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'If only you ______ me earlier, I could have helped you out.', null, 'A regret about the past: ''if only'' + past perfect.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'language-and-grammar'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 B.Ed. Graduates Examination, Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C1-8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'C1-8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'would have told', false, 1), ('B', 'have told', false, 2), ('C', 'were telling', false, 3), ('D', 'had told', true, 4)) as v(label, body, ok, pos) where me_q.key = 'C1-8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Scarcely ______ taken off when the plane was forced to make an emergency landing.', null, 'After ''scarcely'' at the start of a sentence the subject and auxiliary are inverted (had we), with the past perfect, followed by ''when''.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'language-and-grammar'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 B.Ed. Graduates Examination, Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C1-10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'C1-10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'had we', true, 1), ('B', 'we had', false, 2), ('C', 'have we', false, 3), ('D', 'we have', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C1-10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which sentence uses the word ''lenient'' correctly (in a way that shows its meaning)?', null, '''Lenient'' means not strict; merciful in punishing.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'language-and-grammar'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 B.Ed. Graduates Examination, Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C2-1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'C2-1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'She was lenient to finish the race first.', false, 1), ('B', 'The lenient rope snapped under the heavy load.', false, 2), ('C', 'The judge was lenient and let the young offender go with only a warning.', true, 3), ('D', 'The soup tasted lenient after we added salt.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C2-1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which sentence uses the word ''superfluous'' correctly (in a way that shows its meaning)?', null, '''Superfluous'' means more than is needed; unnecessary.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'language-and-grammar'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 B.Ed. Graduates Examination, Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C2-2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'C2-2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'She speaks superfluous Dzongkha after years of practice.', false, 1), ('B', 'He was superfluous at the news and could not stop smiling.', false, 2), ('C', 'Cut out the superfluous words so that your essay stays within the word limit.', true, 3), ('D', 'The superfluous mountain was too steep to climb.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C2-2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which sentence uses the word ''tedious'' correctly (in a way that shows its meaning)?', null, '''Tedious'' means long, dull and tiring.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'language-and-grammar'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 B.Ed. Graduates Examination, Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C2-3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'C2-3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Copying the long list of names by hand was a tedious job.', true, 1), ('B', 'We need a tedious knife to cut the bread.', false, 2), ('C', 'The tedious child finished the test in five minutes.', false, 3), ('D', 'The news was so tedious that everyone cheered and danced.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C2-3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which sentence uses the word ''moribund'' correctly (in a way that shows its meaning)?', null, '''Moribund'' means dying or close to coming to an end; without life or energy.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'language-and-grammar'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 B.Ed. Graduates Examination, Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C2-4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'C2-4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The athlete felt moribund and celebrated his gold medal all night.', false, 1), ('B', 'With no new members joining, the old village club was moribund and closed a year later.', true, 2), ('C', 'Her moribund smile made everyone in the room happy.', false, 3), ('D', 'Please moribund the papers before the meeting starts.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C2-4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which sentence uses the word ''conspicuous'' correctly (in a way that shows its meaning)?', null, '''Conspicuous'' means easily seen; standing out.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'language-and-grammar'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 B.Ed. Graduates Examination, Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C2-5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'C2-5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Her bright red jacket made her conspicuous in the crowd of dark coats.', true, 1), ('B', 'The thief was so conspicuous that nobody saw him enter.', false, 2), ('C', 'Conspicuous the door before you leave the house.', false, 3), ('D', 'He spoke in a conspicuous whisper that no one could hear.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C2-5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'descriptive', 'Read the information given below carefully and write a précis in not more than 100 words: in one paragraph, including the main points, with a short title. (20 marks)

It is physically impossible for a well-educated, intellectual, or brave man to make money the chief object of his thoughts just as it is for him to make his dinner the principal object of his health. All healthy people like their dinners, but their dinner is not the main object of their lives. So all healthy minded people who like making money ought to like it and enjoy the sensation of winning it; it is something better than money.

A good soldier, for instance, mainly wishes to do his fighting well. He is glad of his pay - very properly so and justly grumbles when you keep him ten years without it - still, his main mission of life is to win battles, not to be paid for winning them. So of clergymen. The clergyman''s object is essentially religion and preaching not to be paid for preaching. So of doctors. They like fees no doubt - ought to like them; yet if they are dedicated and well-educated the entire object to their lives is not fees. They on the other hand, desire to cure the sick; and if they are good doctors and the choice were fairly left to them, would rather cure their patient and lose their fee than kill him and get it. And so with all the other brave and rightly trained men: their work is first, their fee second - very important always; but still second.

A good clergyman is more interested in the moral welfare of his people than his returns. A doctor (good) values the care of his patient far more than his fees. Thus with all the well-educated, intellectual persons, their work is first, money next.', 'Title: Work Before Money
An educated, thoughtful or brave person cannot make money the main aim of life, just as a healthy person enjoys dinner without living for it; they may enjoy earning, but value something higher. A good soldier is glad of his pay, yet his real aim is to win battles. A clergyman''s purpose is religion and the moral good of his people, not his income, and a good doctor would rather cure a patient and lose his fee than harm him and earn it. For all such well-trained people, work comes first and money, though important, second.', null, '[{"point": "Suitable short title", "marks": 2}, {"point": "An educated, intelligent or brave person cannot make money the chief aim of life, just as a healthy person does not live for dinner; money is enjoyed but something is better", "marks": 5}, {"point": "Examples: the soldier wants to win battles, the clergyman to preach and serve, the doctor to cure - though each rightly expects pay", "marks": 5}, {"point": "Conclusion: for all well-educated, rightly trained people, work comes first and money second", "marks": 4}, {"point": "One paragraph, own words, within 100 words, correct language", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'precis-writing'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 B.Ed. Graduates Examination, Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'D1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'D1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Thought and content', 'Relevant, well-developed ideas with examples; answers the question.', 10.0, 1 from me_q where key = 'D1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Communicative competence and vocabulary', 'Clear organisation, coherence, apt and varied vocabulary.', 7.0, 2 from me_q where key = 'D1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Grammatical accuracy and variety', 'Accurate grammar, spelling, punctuation; varied sentences.', 3.0, 3 from me_q where key = 'D1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Neither the teacher nor the students ______ aware of the change in the timetable.', null, 'With ''neither ... nor'', the verb agrees with the nearer subject (''the students'', plural), and the past setting needs ''were''.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'language-and-grammar'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2014, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'CN1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'was', false, 1), ('B', 'has', false, 2), ('C', 'were', true, 3), ('D', 'is', false, 4)) as v(label, body, ok, pos) where me_q.key = 'CN1';
commit;
