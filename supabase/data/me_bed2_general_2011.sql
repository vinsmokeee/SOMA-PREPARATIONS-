-- ME B.Ed. Paper II (General Graduates, English): BCSE 2011, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language'), 'comprehension', 'Comprehension' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language'), 'essay-writing', 'Essay writing' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language'), 'grammar-and-language', 'Grammar and language' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language'), 'precis-writing', 'Precis writing' on conflict (subject_id, slug) do nothing;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'essay', 'Write an essay in about 1000 words on the following topic. (Assessed on thought and content development 15, communicative competence and vocabulary 10, grammatical accuracy and variety 5.) (30 marks)

Do you think the local government elections in Bhutan are justifiable given the high cost to the exchequer?', 'Outline (1000-word essay):
Introduction - Under the Constitution and the Local Government Act 2009, Bhutanese elect their gups, mangmis, tshogpas and thromde leaders every five years. Each round of elections costs the government a good deal of money. I believe the elections are justified, although the cost should be kept down.
Why they are justified - They bring democracy to the grassroots: people choose leaders who live among them and know local needs. Elected leaders are answerable to voters, which encourages honest and efficient work. Decentralisation lets gewogs and thromdes plan and spend on their own priorities - farm roads, water, schools - instead of waiting for decisions from Thimphu. Elections train citizens in democracy and give women and young people a chance to lead. The cost of not having accountable local leaders - poor decisions, wasted development funds - could be far higher.
Concerns - Elections are expensive for a small economy dependent on aid and hydropower; repeated elections cause voter fatigue and low turnout; campaigning can divide small, close-knit villages; some elected leaders lack the skills to manage budgets.
Making them worth the cost - Use postal ballots and better technology to cut costs, run civic education so voters choose wisely, train elected leaders, and publish how local budgets are spent.
Conclusion - Democracy has a price, but it is an investment in good governance and in people''s ownership of their own development. Local government elections are justified, provided they are run efficiently and the elected leaders deliver.', null, '[{"point": "Introduction: what local government (LG) elections are (gewog, dzongkhag and thromde bodies, Local Government Act 2009) and the cost question; clear stand", "marks": 4}, {"point": "Arguments for: decentralisation and grassroots democracy, people choose leaders who know local needs, accountability, participation of women and youth, a constitutional and democratic duty, development decisions closer to the people", "marks": 9}, {"point": "Arguments against/ concerns: cost of elections, campaigns and salaries for a small economy; voter fatigue; low turnout; possible divisions in close communities; capacity of elected leaders", "marks": 7}, {"point": "Ways to reduce cost/ improve value: combined or electronic processes, postal ballots, civic education, training of local leaders, transparency in LG spending", "marks": 6}, {"point": "Balanced conclusion", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'essay-writing'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 30,
    3240, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 B.Ed. Graduates Examination, Paper I (now Paper II) - Graduate Level English for B.Ed General Subjects", "year": 2011, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'E1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'E1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Thought and content', 'Relevant, well-developed ideas with examples; answers the question.', 15.0, 1 from me_q where key = 'E1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Communicative competence and vocabulary', 'Clear organisation, coherence, apt and varied vocabulary.', 10.5, 2 from me_q where key = 'E1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Grammatical accuracy and variety', 'Accurate grammar, spelling, punctuation; varied sentences.', 4.5, 3 from me_q where key = 'E1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'essay', 'Write an essay in about 1000 words on the following topic. (Assessed on thought and content development 15, communicative competence and vocabulary 10, grammatical accuracy and variety 5.) (30 marks)

Is there merit in saving animals from slaughter while one is not a vegetarian?', 'Outline (1000-word essay):
Introduction - Many Bhutanese practise tshethar, buying animals - cattle, yaks, fish - that were going to be slaughtered and releasing them, often on auspicious days, to gain merit and long life. Yet many who do so still eat meat. Is there merit in it? I believe there is, though it raises honest questions.
Merit in the act - In Buddhist belief, saving a life is one of the greatest virtues; the intention of compassion itself is valuable. Each animal saved is a real life spared from pain and fear. The practice reminds society that animals are sentient beings, reduces the number killed, and may lead people gradually to eat less meat or give it up on holy days and months.
The contradiction - Eating meat creates the demand that leads to slaughter; buying meat from the market and then saving a few animals can look hypocritical or symbolic. Released animals are sometimes neglected, stray onto roads or are sold again; money spent might do more good feeding the poor or caring for stray animals.
My view - No one is perfect; doing some good is better than none, and compassion grows with practice. But the act should be sincere: we should care for the released animals, reduce our own meat eating, avoid waste, and treat all animals kindly.
Conclusion - Saving animals while eating meat is not fully consistent, but it is meritorious and can be a first step on the path of compassion.', null, '[{"point": "Introduction: the practice (e.g. tshethar - buying and releasing animals destined for slaughter) and the apparent contradiction; clear stand", "marks": 4}, {"point": "Arguments for merit: compassion and merit-making in Buddhist belief, each life saved matters, reduces killing, raises awareness, a step towards eating less meat; intention counts", "marks": 9}, {"point": "Arguments against/ the contradiction: eating meat creates demand for slaughter, so it may seem hypocritical or symbolic only; released animals may suffer or be resold; money could do more good elsewhere", "marks": 8}, {"point": "Personal reflection/ way forward: consistency, eating less meat, caring for released animals, kindness to animals in daily life", "marks": 5}, {"point": "Conclusion", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'essay-writing'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 30,
    3240, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 B.Ed. Graduates Examination, Paper I (now Paper II) - Graduate Level English for B.Ed General Subjects", "year": 2011, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'E2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'E2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Thought and content', 'Relevant, well-developed ideas with examples; answers the question.', 15.0, 1 from me_q where key = 'E2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Communicative competence and vocabulary', 'Clear organisation, coherence, apt and varied vocabulary.', 10.5, 2 from me_q where key = 'E2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Grammatical accuracy and variety', 'Accurate grammar, spelling, punctuation; varied sentences.', 4.5, 3 from me_q where key = 'E2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'essay', 'Write an essay in about 1000 words on the following topic. (Assessed on thought and content development 15, communicative competence and vocabulary 10, grammatical accuracy and variety 5.) (30 marks)

Is Bhutan a Shangri-La?', 'Outline (1000-word essay):
Introduction - Shangri-La is the hidden, peaceful valley of James Hilton''s novel Lost Horizon (1933), where people live long, happy lives untouched by the troubles of the world. Travel writers often call Bhutan ''the last Shangri-La''. Bhutan has much that fits the picture, but it is a real country, not a paradise.
Why it seems a Shangri-La - Mountains, rivers and rich forests protected by the Constitution; a living Buddhist culture of dzongs, lhakhangs and tshechus; national dress and language preserved; peace and stability under wise kings; the philosophy of Gross National Happiness; a careful tourism policy; warm, hospitable people.
Why it is not - Bhutan faces youth unemployment and many young people leave for work abroad; poverty remains in remote villages and rural-urban migration leaves gungtong (empty) houses; alcohol and drug abuse, domestic violence and growing waste are real problems; floods, landslides and glacial lakes threaten; the economy relies heavily on hydropower, imports and aid.
Balance - Calling Bhutan a Shangri-La can hide these problems and make people complacent. Yet Bhutan''s values - care for nature, culture and community, and the aim of happiness - are real and worth protecting.
Conclusion - Bhutan is not a mythical paradise; it is a small developing country making a sincere effort to put wellbeing first. Whether it remains special depends on its citizens, not on a label.', null, '[{"point": "Introduction: what ''Shangri-La'' means (James Hilton''s Lost Horizon, an earthly paradise, remote and happy) and why Bhutan is called one; clear stand", "marks": 4}, {"point": "Reasons it seems so: natural beauty and environment (forest cover, carbon negative), living culture and Buddhism, peace and stability, GNH, wise monarchy, warm people", "marks": 9}, {"point": "Reasons it is not: real problems - youth unemployment, poverty in rural areas, rural-urban migration, drugs and alcohol, emigration of youth, waste, natural disasters, dependence on imports and aid", "marks": 9}, {"point": "Balanced view: a real country with real challenges, but with values worth protecting; what citizens can do", "marks": 4}, {"point": "Conclusion", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'essay-writing'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 30,
    3240, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 B.Ed. Graduates Examination, Paper I (now Paper II) - Graduate Level English for B.Ed General Subjects", "year": 2011, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'E3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'E3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Thought and content', 'Relevant, well-developed ideas with examples; answers the question.', 15.0, 1 from me_q where key = 'E3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Communicative competence and vocabulary', 'Clear organisation, coherence, apt and varied vocabulary.', 10.5, 2 from me_q where key = 'E3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Grammatical accuracy and variety', 'Accurate grammar, spelling, punctuation; varied sentences.', 4.5, 3 from me_q where key = 'E3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Read the essay given below carefully and answer the questions that follow. Use your own words in your answers as far as possible.

Question and Answer; In Today''s Business World, Can Doing Good Also Mean Doing Well?
(The New York Times, published October 19, 2002)

Most people want to do "good work" - a combination of high-quality performance and social responsibility, says Howard Gardner, a professor at the Harvard Graduate School of Education. The question is how. So he and two colleagues, Mihaly Csikszentmihalyi, a professor at the School of Management at Claremont University, and William Damon, a professor at Stanford University, created the Good Work Project to research how professionals in fields from science to journalism have answered the question. Felicia R. Lee spoke with Professor Gardner.

Q: In an age when Enron and other Wall Street scandals indicate that unethical, irresponsible practices are often the norm in business, how accurate is your assumption that most people even want to do "good work"?

The idea that most people want to do good work is based on self-reporting of values of the people we studied and the fact that people choose to go into lines of work where affluence will not be the reward. I have no doubt that most people want to do good work, but maybe a sharper way to ask the question is whether good work comes out on top in a head-to-head combat with success by any means. I do worry a lot about the idea that good work is not as important as achieving your ambition. The young people we interviewed all wanted to be respectable workers, but if that gets in the way of ambition, they were willing to bracket it. Among young high school scientists, wealth is what they value.

Q: You are best known for your studies of multiple kinds of intelligence. Why did you start researching the topic of work in 1994?

There have been a lot of studies of morality and a lot of studies of work, but no one has looked at it together. 1994 and 1995 were a time when there was an aggressive conversation that the best mechanism for regulating different spheres of life was the market. The market means letting buyers and sellers adjust to one another''s views and demands: education is available to people who can afford it, medicine is available to those who can afford it.

None of us are economists, but we had an instinctive feeling that there were all kinds of spheres of life in which it was not appropriate to cede to supply-and-demand issues. It took us five years to figure out what the question was that we would ask. Here''s the question: How do people who want to do good work - work that is excellent and responsible - succeed or fail at a time when market forces are unprecedentedly powerful and there are no comparable countervailing forces?

Q: What pushed us into this workaholic world of powerful market forces?

Markets have always been powerful. But until the end of the cold war there were other factors; socialism, fascism, communism, that were counter to the market, and religion. In the 20th century all over the world there has been a waning in religious factors affecting your work life. Until the 20th century, all colleges were religious institutions. If you feel that God is with you all the time and is looking at everything you do, you behave very differently. How you work had an impact on whether you got into heaven. If family and community values say you are home every night for dinner, that''s different from saying you have to work 14 hours a day because the guy next to you works 14 hours.

Q: What do you hope the project accomplishes?

We are trying to do two things. Understand where good work comes from, and, number two, increase the incidence of good work. We will work with high school kids to pose dilemmas, to have focus groups on the issue of good work. We want employers to ask not only is this person a good worker, but is this someone I would want to have in my company?

Q: What issues did you explore in your interviews with the professionals in your study?

We have nine areas in which we code what people say about goals, guiding values, missions, obstacles, strategies. And open-ended questions like "The one person I don''t want to be like: (fill in the blank)." We give them ethical dilemmas and ask them to solve them. Five years from now, we''ll have data on about a dozen professions from all over the world, from age 15 on to people we call "trustees," like Walter Cronkite, who are no longer in the business but care about it. Our hope is to study about a dozen professions. We are largely done with business, done with law, just beginning medicine, and have done a lot of work in higher education and some in social entrepreneurship.

Q: Why were the geneticists you studied mostly happy and the journalists mostly unhappy?

The biggest difference was in the absence of mixed signals about what is wanted from inside and outside the field. The current institutions are pushing journalists to do things they don''t think they should be doing - cranking out copy too fast, not enough research, things that are sensational, and avoiding any investigation that embarrasses the advertisers.

We found that there was very little pressure from the public to have higher quality journalism. The sensationalism got put aside for a while after 9/11 because people really wanted to know what was going on. The geneticists did not face the same conflicts. They kept the stockholders happy and they saw their work as important and meaningful.

Q: What''s next from the project?

We just finished a book on young persons, age 15 to age 35, and how they become good workers. There are three dilemmas that kids confront. One we call vertical dilemmas: the boss tells you something you don''t want to do, like a journalist interviewing a family in mourning. Another is peer relations: people are in great competition with their peers. And then there are internal dilemmas: your conscience tells you one thing but the norm is a different thing. As you get older, more and more of this gets internalized. Bad work occurs when you have no authority figures at all, or the bulk of your peers are acting in an unethical fashion or your own sense of right and wrong begins to atrophy.

Q: What has been the most surprising finding so far?

The finding with the youngest people. Many of them feel they can''t do the right thing now, they have to wait until they get positions of power. The pressures on them - what their bosses tell them to do, what their peers are doing - are such that if they follow their conscience they think they will not be successful.

Question I (Questions 1-5). Choose the correct answer and write the letter, e.g. 16 (C). (5 x 1 = 5 marks)
1. The essay given above is in the form of
(A) a memoir (B) a narrative (C) an interview (D) an examination
2. The person talking to Professor Gardner is
(A) Felicia R. Lee (B) Mihaly Csikszentmihalyi (C) Walter Cronkite (D) William Damon
3. The Good Work Project wanted to collect data across
(A) different professions (B) high school scientists (C) journalists and scientists (D) multiple kinds of intelligence
4. "None of us are economists, but we had an instinctive feeling that there were all kinds of spheres of life in which it was not appropriate to cede to supply-and-demand issues." In this extract, the underlined word (cede) best means
(A) yield (B) ignore (C) refuse (D) understand
5. At the time the essay was published the Good Work Project
(A) had just started the research (B) had accomplished its objectives (C) had made some observations but was still collecting data (D) had just completed the research and published the findings', '1 (C)  2 (A)  3 (A)  4 (A)  5 (C)
1: questions and answers - an interview. 2: ''Felicia R. Lee spoke with Professor Gardner''; the others are his colleagues or a ''trustee'' he mentions. 3: ''about a dozen professions from all over the world''. 4: ''cede'' = give up, yield. 5: they had findings (geneticists happy, journalists unhappy) but were ''just beginning medicine'' and expected full data in five years.', null, '[{"point": "1 (C)", "marks": 1}, {"point": "2 (A)", "marks": 1}, {"point": "3 (A)", "marks": 1}, {"point": "4 (A)", "marks": 1}, {"point": "5 (C)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 B.Ed. Graduates Examination, Paper I (now Paper II) - Graduate Level English for B.Ed General Subjects", "year": 2011, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-2-bedgen2011-cp', 1, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'B0', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'B0' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Thought and content', 'Relevant, well-developed ideas with examples; answers the question.', 2.0, 1 from me_q where key = 'B0';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Communicative competence and vocabulary', 'Clear organisation, coherence, apt and varied vocabulary.', 2.0, 2 from me_q where key = 'B0';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Grammatical accuracy and variety', 'Accurate grammar, spelling, punctuation; varied sentences.', 1.0, 3 from me_q where key = 'B0';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question I (Questions 6-10), on the interview with Howard Gardner above. Choose the correct answer and write the letter, e.g. 16 (C). (5 x 1 = 5 marks)
6. (New question) According to Professor Gardner, which of the following once acted as forces against the power of the market?
(A) advertising and the media (B) ideologies such as socialism, and religion (C) the stock exchange (D) journalism and genetics
7. According to the essay, the research question was formulated approximately in
(A) 1995 (B) 1999 (C) 2002 (D) 2007
8. Another title which best suits the essay is
(A) The Three Dilemmas (B) The Good Work Project (C) Professor Howard Gardner''s work (D) The negative influence of market powers
9. Which of the following statements is true according to the essay?
(A) Most people do not want to do good work. (B) The research is only one part of the Good Work Project. (C) The vertical dilemmas are internal conflicts with one''s conscience. (D) The Good Work Project used nine objective questions to interview people.
10. (New question) Which of the following statements is not true according to the essay?
(A) Journalists were found to be mostly unhappy. (B) The geneticists saw their work as important and meaningful. (C) The project had already finished its study of medicine. (D) The project had done a lot of work in higher education.', '6 (B)  7 (B)  8 (B)  9 (B)  10 (C)
6: ''until the end of the cold war there were other factors; socialism, fascism, communism, that were counter to the market, and religion''. 7: work began in 1994 and ''it took us five years to figure out what the question was'' - about 1999. 8: the whole interview is about the Good Work Project. 9: besides research (understanding where good work comes from) the project aims to increase good work, e.g. focus groups with high school students; vertical dilemmas come from the boss, and the nine areas are coding areas, not questions. 10: they were ''just beginning medicine''.', null, '[{"point": "6 (B)", "marks": 1}, {"point": "7 (B)", "marks": 1}, {"point": "8 (B)", "marks": 1}, {"point": "9 (B)", "marks": 1}, {"point": "10 (C)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 B.Ed. Graduates Examination, Paper I (now Paper II) - Graduate Level English for B.Ed General Subjects", "year": 2011, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-2-bedgen2011-cp', 2, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'B1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'B1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Thought and content', 'Relevant, well-developed ideas with examples; answers the question.', 2.0, 1 from me_q where key = 'B1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Communicative competence and vocabulary', 'Clear organisation, coherence, apt and varied vocabulary.', 2.0, 2 from me_q where key = 'B1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Grammatical accuracy and variety', 'Accurate grammar, spelling, punctuation; varied sentences.', 1.0, 3 from me_q where key = 'B1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question I (Questions 11-15), on the interview with Howard Gardner above. Choose the correct answer and write the letter, e.g. 16 (C). (5 x 1 = 5 marks)
11. Professor Gardner responds to
(A) 6 questions (B) 7 questions (C) 8 questions (D) 9 questions
12. "We give them ethical dilemmas and ask them to solve them." In this statement, the underlined word (ethical) means
(A) moral (B) mixed (C) mental (D) vertical
13. The research findings indicate that young people
(A) do not want to do good work (B) are more willing to do good work than adults (C) feel that the three dilemmas actually help them do good work (D) relate the ability to do good work with powerful positions
14. "In Today''s Business World, Can Doing Good Also Mean Doing Well?" In the title, the underlined phrase "doing well" best implies
(A) prosperity (B) good health (C) peace of mind (D) spiritual happiness
15. "... or your own sense of right and wrong begins to atrophy." In this statement, the underlined word (atrophy) means
(A) grow (B) internalize (C) strengthen (D) deteriorate', '11 (C)  12 (A)  13 (D)  14 (A)  15 (D)
11: there are eight questions (marked Q:). 12: ''ethical'' = to do with right and wrong, moral. 13: many young people ''feel they can''t do the right thing now, they have to wait until they get positions of power''. 14: in business, ''doing well'' means being successful and prosperous; ''doing good'' means acting rightly. 15: ''atrophy'' = waste away, weaken, deteriorate.', null, '[{"point": "11 (C)", "marks": 1}, {"point": "12 (A)", "marks": 1}, {"point": "13 (D)", "marks": 1}, {"point": "14 (A)", "marks": 1}, {"point": "15 (D)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 B.Ed. Graduates Examination, Paper I (now Paper II) - Graduate Level English for B.Ed General Subjects", "year": 2011, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-2-bedgen2011-cp', 3, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'B2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'B2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Thought and content', 'Relevant, well-developed ideas with examples; answers the question.', 2.0, 1 from me_q where key = 'B2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Communicative competence and vocabulary', 'Clear organisation, coherence, apt and varied vocabulary.', 2.0, 2 from me_q where key = 'B2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Grammatical accuracy and variety', 'Accurate grammar, spelling, punctuation; varied sentences.', 1.0, 3 from me_q where key = 'B2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question II. 1. (a) Write the research question framed by the Good Work Project. (b) What are the main objectives of the Good Work Project? How does the project plan to meet the objectives? (1 + 2 + 2 marks) (5 marks)', '(a) ''How do people who want to do good work - work that is excellent and responsible - succeed or fail at a time when market forces are unprecedentedly powerful and there are no comparable countervailing forces?'' (b) The project has two objectives: to understand where good work comes from, and to increase how often good work is done. To meet them it interviews people in about a dozen professions across the world (from age 15 to retired ''trustees''), coding what they say about goals, values, missions, obstacles and strategies, asking open-ended questions and giving them ethical dilemmas to solve; it will also work with high school students through dilemmas and focus groups, and wants employers to ask whether a person is someone they would want in their company, not only a good worker.', null, '[{"point": "(a) How do people who want to do good work - excellent and responsible - succeed or fail when market forces are unprecedentedly powerful and there are no comparable countervailing forces?", "marks": 1}, {"point": "(b) Objectives: to understand where good work comes from, and to increase the incidence of good work", "marks": 2}, {"point": "(b) Plan: interview professionals in about a dozen fields (coding goals, values, missions, obstacles, strategies; open-ended questions; ethical dilemmas); work with high school students using dilemmas and focus groups; encourage employers to value character", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 B.Ed. Graduates Examination, Paper I (now Paper II) - Graduate Level English for B.Ed General Subjects", "year": 2011, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-2-bedgen2011-cp', 4, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'B3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'B3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Thought and content', 'Relevant, well-developed ideas with examples; answers the question.', 2.0, 1 from me_q where key = 'B3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Communicative competence and vocabulary', 'Clear organisation, coherence, apt and varied vocabulary.', 2.0, 2 from me_q where key = 'B3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Grammatical accuracy and variety', 'Accurate grammar, spelling, punctuation; varied sentences.', 1.0, 3 from me_q where key = 'B3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question II. 2. Explain the internal dilemma a journalist might face when interviewing a family in mourning. (5 marks)', 'A journalist sent to interview a family in mourning is torn inside. Conscience says that the family is grieving and deserves privacy, sympathy and respect; pushing a microphone or camera at them for tears and quotes would add to their pain and treat their loss as a product. But the norm of the profession - the boss''s order, the deadline, the competition with other papers for the most moving or sensational story - says the journalist must get the interview. The internal dilemma is choosing between these: obeying conscience (declining, or asking gently and accepting a refusal) at the risk of failing at the job, or following the norm and feeling that one has done something wrong.', null, '[{"point": "Conscience: grieving people deserve privacy, compassion and respect; intruding adds to their pain", "marks": 2}, {"point": "The norm/ pressure: the job, the boss and the competition expect a quick, emotional, sensational story", "marks": 2}, {"point": "The dilemma: whether to follow conscience (refuse, or interview gently with consent) or the professional norm (press for quotes) - risk to career vs. harm to the family", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 B.Ed. Graduates Examination, Paper I (now Paper II) - Graduate Level English for B.Ed General Subjects", "year": 2011, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-2-bedgen2011-cp', 5, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'B4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'B4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Thought and content', 'Relevant, well-developed ideas with examples; answers the question.', 2.0, 1 from me_q where key = 'B4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Communicative competence and vocabulary', 'Clear organisation, coherence, apt and varied vocabulary.', 2.0, 2 from me_q where key = 'B4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Grammatical accuracy and variety', 'Accurate grammar, spelling, punctuation; varied sentences.', 1.0, 3 from me_q where key = 'B4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question II. 3. Which of the three dilemmas do you think is the most difficult to confront? Why? (5 marks)', 'I think the internal dilemma is the hardest to confront. In a vertical dilemma the pressure is open - the boss gives an order - and one can discuss, refuse or seek help; in a peer dilemma the competition is visible. In an internal dilemma the conflict is inside oneself: conscience says one thing while ''the norm is a different thing''. There is no one else to blame, and because ''more and more of this gets internalized'' as we grow older, we may slowly accept wrong practices as normal without noticing - Gardner warns that bad work occurs when ''your own sense of right and wrong begins to atrophy''. Facing it needs strong values and courage to stand alone. (Answers choosing another dilemma with good reasons are accepted.)', null, '[{"point": "Clear choice of one dilemma (vertical, peer or internal) with its meaning", "marks": 1}, {"point": "Reasons with examples (e.g. internal: no one else to blame, conscience vs. the accepted norm, slowly internalised so harder to see; vertical: power of the boss, risk of job; peer: competition and fear of being left behind)", "marks": 3}, {"point": "Link to the passage and a clear concluding judgement", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 B.Ed. Graduates Examination, Paper I (now Paper II) - Graduate Level English for B.Ed General Subjects", "year": 2011, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-2-bedgen2011-cp', 6, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'B5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'B5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Thought and content', 'Relevant, well-developed ideas with examples; answers the question.', 2.0, 1 from me_q where key = 'B5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Communicative competence and vocabulary', 'Clear organisation, coherence, apt and varied vocabulary.', 2.0, 2 from me_q where key = 'B5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Grammatical accuracy and variety', 'Accurate grammar, spelling, punctuation; varied sentences.', 1.0, 3 from me_q where key = 'B5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question II. 4. Do you think the three dilemmas apply to Bhutanese employees? Justify your response. (5 marks)', 'Yes, the three dilemmas apply to Bhutanese employees. Vertical dilemmas arise because our workplaces are hierarchical and respect for seniors is strong: an employee may be asked by a superior to favour a relative in a tender, overlook a rule or show figures that look better than they are, and saying no is very hard. Peer dilemmas arise from competition for promotions, ratings, trainings and good postings, and from pressure to follow colleagues who come late, misuse office vehicles or take long tea breaks. Internal dilemmas arise when conscience conflicts with what has become normal - accepting gifts, helping one''s own people first, thinking ''everyone does it''. Values such as tha damtshig and ley jumdrey, the civil service code of conduct and strong leaders help employees choose good work.', null, '[{"point": "Clear stand (yes, to a large extent)", "marks": 1}, {"point": "Vertical: orders from superiors to bend rules, favour someone or meet targets; hierarchy and respect for seniors make refusal hard", "marks": 1.5}, {"point": "Peer: competition for promotion, performance ratings and postings; pressure to follow colleagues'' practices (late coming, misuse of office resources)", "marks": 1.5}, {"point": "Internal: conscience vs. accepted norms (e.g. accepting gifts, nepotism, ''everyone does it''); link to values such as tha damtshig, ley jumdrey, code of conduct", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 B.Ed. Graduates Examination, Paper I (now Paper II) - Graduate Level English for B.Ed General Subjects", "year": 2011, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-2-bedgen2011-cp', 7, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'B6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'B6' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Thought and content', 'Relevant, well-developed ideas with examples; answers the question.', 2.0, 1 from me_q where key = 'B6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Communicative competence and vocabulary', 'Clear organisation, coherence, apt and varied vocabulary.', 2.0, 2 from me_q where key = 'B6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Grammatical accuracy and variety', 'Accurate grammar, spelling, punctuation; varied sentences.', 1.0, 3 from me_q where key = 'B6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In which of the following sentences is the highlighted word (the garment worn to bed) spelt correctly?', null, 'The correct spelling is ''pajamas'' (American) - British English spells it ''pyjamas''; the other forms are misspellings.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'grammar-and-language'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 B.Ed. Graduates Examination, Paper I (now Paper II) - Graduate Level English for B.Ed General Subjects", "year": 2011, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C1-1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C1-1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'I wore my striped pajamas to bed last night.', true, 1), ('B', 'I wore my striped paijammas to bed last night.', false, 2), ('C', 'I wore my striped pajammas to bed last night.', false, 3), ('D', 'I wore my striped paijamas to bed last night.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C1-1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '"Pema is a chip off the old block." This idiom implies', null, '''A chip off the old block'' = a child who closely resembles a parent in character or looks.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'grammar-and-language'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 B.Ed. Graduates Examination, Paper I (now Paper II) - Graduate Level English for B.Ed General Subjects", "year": 2011, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C1-2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C1-2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Pema is a carpenter.', false, 1), ('B', 'Pema is lazy and carefree.', false, 2), ('C', 'Pema is just like his father.', true, 3), ('D', 'Pema lives close to his office.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C1-2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '"My sister is as thin as a pole." This statement is an example of', null, 'The comparison with ''as ... as'' is a simile, but none of the options names that; of those given, it is exaggeration (hyperbole) - no person is really as thin as a pole. It is not irony (saying the opposite of what is meant), antithesis (contrasting ideas side by side) or oxymoron (contradictory words together).', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'grammar-and-language'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 B.Ed. Graduates Examination, Paper I (now Paper II) - Graduate Level English for B.Ed General Subjects", "year": 2011, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C1-3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C1-3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'antithesis', false, 1), ('B', 'irony', false, 2), ('C', 'exaggeration', true, 3), ('D', 'oxymoron', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C1-3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '"He appeared funny as he looked at us ______ the rim of his glasses."', null, 'One looks ''over the rim (top) of one''s glasses'', above the frame.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'grammar-and-language'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 B.Ed. Graduates Examination, Paper I (now Paper II) - Graduate Level English for B.Ed General Subjects", "year": 2011, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C1-4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C1-4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'over', true, 1), ('B', 'under', false, 2), ('C', 'through', false, 3), ('D', 'on', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C1-4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '"Members of parliament are ______ by the people."', null, 'Members of parliament are chosen by vote - ''elected''; ''voted'' needs a different structure (''voted for''), ''nominated'' means proposed or appointed, and they ''represent'' the people, not the reverse.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'grammar-and-language'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 B.Ed. Graduates Examination, Paper I (now Paper II) - Graduate Level English for B.Ed General Subjects", "year": 2011, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C1-5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C1-5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'nominated', false, 1), ('B', 'represented', false, 2), ('C', 'voted', false, 3), ('D', 'elected', true, 4)) as v(label, body, ok, pos) where me_q.key = 'C1-5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose the preposition that best fills the blank: "The role of the counsellor was crucial in the reconciliation ______ the man and the woman."', null, '''Between'' is used with two people or things; ''among'' with more than two.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'grammar-and-language'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 B.Ed. Graduates Examination, Paper I (now Paper II) - Graduate Level English for B.Ed General Subjects", "year": 2011, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C2-1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C2-1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'with', false, 1), ('B', 'among', false, 2), ('C', 'between', true, 3), ('D', 'from', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C2-1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose the preposition that best fills the blank: "Public transport is popular in Thimphu as the buses always run ______ time."', null, '''On time'' = punctual, at the planned time; ''in time'' = early enough (before it is too late).', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'grammar-and-language'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 B.Ed. Graduates Examination, Paper I (now Paper II) - Graduate Level English for B.Ed General Subjects", "year": 2011, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C2-3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C2-3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'on', true, 1), ('B', 'at', false, 2), ('C', 'in', false, 3), ('D', 'by', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C2-3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose the preposition that best fills the blank: "The carpenter went ______ the ladder to get to the roof."', null, 'To climb towards the roof he went ''up'' the ladder.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'grammar-and-language'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 B.Ed. Graduates Examination, Paper I (now Paper II) - Graduate Level English for B.Ed General Subjects", "year": 2011, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C2-4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C2-4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'on', false, 1), ('B', 'up', true, 2), ('C', 'over', false, 3), ('D', 'across', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C2-4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose the preposition that best fills the blank: "Is anyone else hungry ______ me?"', null, '''Besides'' = in addition to, apart from; ''beside'' means next to.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'grammar-and-language'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 B.Ed. Graduates Examination, Paper I (now Paper II) - Graduate Level English for B.Ed General Subjects", "year": 2011, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C2-5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C2-5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'beside', false, 1), ('B', 'for', false, 2), ('C', 'besides', true, 3), ('D', 'among', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C2-5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In which sentence is the word ''ascent'' used correctly (in its exact form)?', null, '''Ascent'' is a noun meaning a climb or upward movement; (B) needs ''assent'' (agree), (C) ''accent'' and (D) ''scent''.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'grammar-and-language'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 B.Ed. Graduates Examination, Paper I (now Paper II) - Graduate Level English for B.Ed General Subjects", "year": 2011, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C3-1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C3-1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Do you ascent to the new plan?', false, 1), ('B', 'The climbers began their ascent of the mountain at dawn.', true, 2), ('C', 'The ascent of the flowers filled the room.', false, 3), ('D', 'She speaks English with a strong ascent.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C3-1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In which sentence is the word ''accent'' used correctly (in its exact form)?', null, 'An ''accent'' is a way of pronouncing a language; (A) and (D) need ''ascent/ ascend'' and (C) ''assent''.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'grammar-and-language'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 B.Ed. Graduates Examination, Paper I (now Paper II) - Graduate Level English for B.Ed General Subjects", "year": 2011, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C3-2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C3-2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'We must accent the steep slope slowly.', false, 1), ('B', 'The plane began its accent to cruising height.', false, 2), ('C', 'The minister gave his accent to the bill.', false, 3), ('D', 'He speaks English with an American accent.', true, 4)) as v(label, body, ok, pos) where me_q.key = 'C3-2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In which sentence is the word ''breath'' used correctly (in its exact form)?', null, '''Breath'' is the noun (the air taken in); the verb is ''breathe'' (B, C), and width is ''breadth'' (D).', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'grammar-and-language'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 B.Ed. Graduates Examination, Paper I (now Paper II) - Graduate Level English for B.Ed General Subjects", "year": 2011, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C3-3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C3-3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Fish breath through their gills.', false, 1), ('B', 'Take a deep breath before you dive into the pool.', true, 2), ('C', 'It is hard to breath at high altitude.', false, 3), ('D', 'The breath of the river is ten metres.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C3-3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In which sentence is the word ''breathe'' used correctly (in its exact form)?', null, '''Breathe'' is the verb; (A) and (C) need the noun ''breath'', (D) ''breadth''.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'grammar-and-language'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 B.Ed. Graduates Examination, Paper I (now Paper II) - Graduate Level English for B.Ed General Subjects", "year": 2011, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C3-4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C3-4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'He was out of breathe after the race.', false, 1), ('B', 'The breathe of the table is one metre.', false, 2), ('C', 'Hold your breathe for ten seconds.', false, 3), ('D', 'Yoga teaches us to breathe slowly and deeply.', true, 4)) as v(label, body, ok, pos) where me_q.key = 'C3-4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In which sentence is the word ''breadth'' used correctly (in its exact form)?', null, '''Breadth'' means width; the others need ''breath'' (noun) or ''breathe'' (verb).', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'grammar-and-language'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 B.Ed. Graduates Examination, Paper I (now Paper II) - Graduate Level English for B.Ed General Subjects", "year": 2011, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C3-5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C3-5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The room is five metres in breadth.', true, 1), ('B', 'Breadth slowly through your nose.', false, 2), ('C', 'She ran out of breadth on the stairs.', false, 3), ('D', 'Take a deep breadth and relax.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C3-5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'descriptive', 'Given below is an extract of about 395 words on Parker Palmer''s The Courage to Teach. Read it carefully and write a précis in not more than 135 words (about one third of the extract): in one paragraph, including the main points, with a short title. (20 marks)

In one of a number of memorable passages in The Courage to Teach, Parker Palmer dissects a fundamental problem with much of the discussion around educational reform:

The question we most commonly ask is the "what" question - what subjects shall we teach? When the conversation goes a bit deeper, we ask the "how" question - what methods and techniques are required to teach well? Occasionally, when it goes deeper still, we ask the "why" question - for what purposes and to what ends do we teach? But seldom, if ever, do we ask the "who" question - who is the self that teaches? How does the quality of my selfhood form - or deform - the way I relate to my students, my subject, my colleagues, my world? How can educational institutions sustain and deepen the selfhood from which good teaching comes? (Parker Palmer 1998: 4)

We cannot hope to reform education, he argues, if we fail to cherish and challenge ''the human heart that is the source of good teaching'' (Parker Palmer 1998: 3). For Parker Palmer, good teaching is rather more than technique: ''good teaching comes from the identity and integrity of the teacher'' (Parker Palmer 2000: 11). This means that they both know themselves, and that they are seeking to live life as well as they can. Good teachers are, thus, connected, able to be in touch with themselves, with their students and their subjects - and act in ways that further flourishing and wholeness.

In a passage which provides one of the most succinct and direct rationales for a concern with attending to and knowing our selves, Parker Palmer draws out the implications of his argument.

Teaching, like any truly human activity, emerges from one''s inwardness, for better or worse. As I teach, I project the condition of my soul onto my students, my subject, and our way of being together.... When I do not know myself, I cannot know who my students are. I will see them through a glass darkly, in the shadows of my unexamined life - and when I cannot see them clearly, I cannot teach them well. When I do not know myself, I cannot know my subject - not at the deepest levels of embodied, personal meaning. I will know it only abstractly, from a distance, a congeries of concepts as far removed from the world as I am from personal truth. (Parker Palmer 1998: 2)', 'Title: The Self That Teaches
Parker Palmer, in The Courage to Teach, argues that discussions of educational reform ask what should be taught, how and, sometimes, why, but almost never who is teaching - how the teacher''s inner self shapes his relationships with students, subject and colleagues, and how schools can nourish it. Education cannot improve, he says, unless the teacher''s heart is valued and challenged, for good teaching springs from the teacher''s identity and integrity rather than from technique. Good teachers know themselves, live sincerely and stay connected with themselves, their students and their subject. Since teaching comes from within, teachers project their inner condition onto their classes; a teacher who does not know himself cannot truly see his students or understand his subject deeply, and so cannot teach them well. (about 130 words)', null, '[{"point": "Suitable short title", "marks": 2}, {"point": "Debates on educational reform ask what to teach, how and why, but seldom ''who'' - the self that teaches", "marks": 4}, {"point": "Reform fails unless the teacher''s heart is valued and challenged; good teaching comes from the teacher''s identity and integrity, not technique alone", "marks": 5}, {"point": "Good teachers know themselves and are connected to themselves, their students and their subject; teaching comes from inwardness - without self-knowledge a teacher cannot know the students or the subject deeply, and cannot teach well", "marks": 5}, {"point": "One paragraph, own words, within 135 words, correct language", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'precis-writing'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 B.Ed. Graduates Examination, Paper I (now Paper II) - Graduate Level English for B.Ed General Subjects", "year": 2011, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'D1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'D1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Thought and content', 'Relevant, well-developed ideas with examples; answers the question.', 10.0, 1 from me_q where key = 'D1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Communicative competence and vocabulary', 'Clear organisation, coherence, apt and varied vocabulary.', 7.0, 2 from me_q where key = 'D1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Grammatical accuracy and variety', 'Accurate grammar, spelling, punctuation; varied sentences.', 3.0, 3 from me_q where key = 'D1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose the preposition that best fills the blank: "Tashi is very fond ______ music and sings every evening."', null, 'The adjective ''fond'' takes ''of'': fond of music.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'grammar-and-language'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2011, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'CN1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'with', false, 1), ('B', 'of', true, 2), ('C', 'about', false, 3), ('D', 'for', false, 4)) as v(label, body, ok, pos) where me_q.key = 'CN1';
commit;
