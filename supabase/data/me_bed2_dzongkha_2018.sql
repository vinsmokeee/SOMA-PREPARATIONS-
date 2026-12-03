-- ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2018, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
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

The rapid growth in telecommunications and access to smartphones and tablets has led to an enormous change in people''s lives. One of the biggest changes we see is in children''s consumption of entertainment and knowledge through this new medium. Write an essay examining the impact that technology has had on today''s youth and whether it is a positive or negative effect on their education.', 'Outline (800-word essay):
Introduction - With cheap smartphones and mobile data, Bhutanese children now get most of their entertainment and much of their knowledge from screens. The effect on education is mixed: positive when guided, negative when uncontrolled.
Positive - Students can find information instantly, watch lessons and experiments on YouTube, use learning apps and dictionaries, and take part in online classes, as during the COVID-19 closures. They gain digital and research skills needed for the future and can work with classmates and teachers online.
Negative - Games, TikTok and social media take hours from study and sleep; constant scrolling weakens concentration and the habit of reading books; students copy answers and assignments from the internet; long screen time harms eyes, posture and health; children meet harmful content and cyberbullying. Students without devices or internet, often in rural areas, fall behind.
Judgement - Technology itself is neutral; its effect depends on use. Parents should set screen-time limits and keep devices out of bedrooms at night; schools should teach digital literacy and use technology purposefully in lessons; students must learn self-discipline.
Conclusion - Technology can be a powerful aid to education for today''s youth, but only with guidance and balance; left unchecked, it does more harm than good.', null, '[{"point": "Introduction: spread of smartphones, tablets and mobile internet among young people, and a clear judgement", "marks": 4}, {"point": "Positive effects on education: instant access to information, educational videos and apps, online learning, research and digital skills, communication with teachers and peers", "marks": 9}, {"point": "Negative effects: distraction and addiction (games, social media), less reading and concentration, copying and shortcuts, sleep and health problems, harmful content and cyberbullying, digital divide", "marks": 9}, {"point": "Judgement and suggestions: guided, balanced use by parents and schools", "marks": 5}, {"point": "Conclusion", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'essay-writing'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 30,
    3240, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, B.Ed. Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2018, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'E1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'E1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Thought and content', 'Relevant, well-developed ideas with examples; answers the question.', 15.0, 1 from me_q where key = 'E1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Communicative competence and vocabulary', 'Clear organisation, coherence, apt and varied vocabulary.', 10.5, 2 from me_q where key = 'E1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Grammatical accuracy and variety', 'Accurate grammar, spelling, punctuation; varied sentences.', 4.5, 3 from me_q where key = 'E1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'essay', 'Write an essay in about 800 words on the following topic. (Assessed on thought and content development 15, communicative competence and vocabulary 10, grammatical accuracy and variety 5.) (30 marks)

It is believed that good interactive lessons require all students to be critical thinkers and the teachers to be effective facilitators. To what extent do you think such interaction is successful in Bhutanese classrooms?', 'Outline (800-word essay):
Introduction - Interactive lessons need students who question, analyse and discuss, and teachers who guide rather than lecture. In Bhutan such interaction succeeds only to a limited extent.
Success - Curriculum reforms and teacher education now stress learner-centred methods; many teachers use group work, projects, presentations, debates and ICT; some schools show confident, curious students who learn actively.
Shortcomings - Many classes are large, making real discussion hard; the syllabus is heavy and exams reward memorised answers, so teachers rush to ''cover'' content; many students are used to rote learning, are shy or not confident in English, and wait for the teacher''s answer; resources such as libraries, labs and internet are limited in rural schools; teachers carry heavy workloads and not all are trained as facilitators.
Suggestions - Reduce class sizes; give teachers continuous professional development in questioning and facilitation; shift assessment toward continuous and competency-based tasks that reward thinking; provide resources; encourage a classroom culture where questions and mistakes are welcome.
Conclusion - Interactive teaching is growing in Bhutanese classrooms, but until exams, class sizes and habits change, it will remain only partly successful.', null, '[{"point": "Introduction: what interactive, learner-centred lessons mean (critical thinking, teacher as facilitator) and a clear ''extent'' stand", "marks": 4}, {"point": "Where it succeeds: curriculum reforms, group work, projects, discussions, ICT, trained teachers, examples", "marks": 8}, {"point": "Where it falls short: large classes, exam-oriented and content-heavy syllabus, rote habits, shy students and language barriers, limited resources and time, teacher workload/ training", "marks": 10}, {"point": "Suggestions: smaller classes, teacher professional development, assessment reform (continuous/ competency-based), questioning techniques, resources", "marks": 5}, {"point": "Conclusion", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'essay-writing'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 30,
    3240, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, B.Ed. Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2018, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'E2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'E2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Thought and content', 'Relevant, well-developed ideas with examples; answers the question.', 15.0, 1 from me_q where key = 'E2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Communicative competence and vocabulary', 'Clear organisation, coherence, apt and varied vocabulary.', 10.5, 2 from me_q where key = 'E2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Grammatical accuracy and variety', 'Accurate grammar, spelling, punctuation; varied sentences.', 4.5, 3 from me_q where key = 'E2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Read the passage below and answer the questions that follow. (Source: Nick Butler, Financial Times, September 2018.)

Is the future of electric vehicles (EV) damaged by the chaos surrounding Tesla? Absolutely not. Whether the company survives in its present form or not is irrelevant. The future of EVs will not be determined by anything that happens in California but by decisions being taken 6,000 miles away in Beijing.

This has not been a great summer for Tesla chief Elon Musk. Production problems have delayed development of the model S car. This has added to costs and stretched the company''s finances. An attempt by Mr Musk to become involved in the rescue of young footballers trapped in caves in Thailand resulted in him heaping unsubstantiated abuse on one of the rescuers.

For a few weeks it seemed Mr Musk was going to take the company private, and for an even shorter period it was suggested that the Saudi Arabian Public Investment Fund would be the unlikely source of cash.

Tesla has survived the season but has as many financial problems as ever and confidence in Mr Musk among investors, and indeed his own board of directors, is much diminished. The shares have fallen more than 20 per cent in the past 12 months.

Meanwhile, the EV business goes from strength to strength - not in the US, but in China.

There are some 3m electric vehicles worldwide, about two-thirds of which are made and used in China. Production of electric and other non-petrol vehicles in China rose to 500,000 in the first half of this year. So far this makes no more than a tiny dent in the global market for cars and light vans of some 1.1bn vehicles.

The next step is crucial. Having created a viable commercial operation with functional and efficient cars, will the Chinese government now mandate their use? Consumer goods have become an important part of the political settlement in China: instead of democracy and freedom of speech, the promise is of ever higher living standards defined by improvements in housing and access to cars and other goods.

As China has become more prosperous, car ownership has boomed and is now within the reach of the growing middle class, with possession rising from barely 20 per 1,000 of the population at the turn of the century to more than 100 per 1,000. New vehicle licences are running at more than 1.5m a month. This has contributed both to pollution and the growing volumes of oil imports, which have risen to almost 9m barrels a day. Demand continues to grow; car ownership per head is still only one quarter of the European average.

EVs offer a practical answer. They are cleaner (although as 80 per cent of China''s electricity still comes from coal, that rather reduces their positive impact) and they can reduce oil demand. Even more important, they have the potential to become a new source of employment and export earnings for the country.

The initial public offering of China''s Nio, ahead of its New York listing, will have been watched with interest by the hundreds of other EV start-ups in the country. The loss-making group, backed by Tencent, raised just over half its $1.8bn target, but its shares then jumped 76 per cent on the first day of trading.

The key to sustainable rapid growth for EVs lies in compulsion. If, for instance, China insisted that a quarter of new licences be given to EVs over the next five years, some 25m to 30m would be added to the global total. To speed up the pace of change, older vehicles running on internal combustion engines could be taxed or regulated out of existence. And in some cities licences could be restricted to EVs alone.

This is no fantasy. Several big cities across China are experimenting with incentives and restrictions to force EV take-up.

Having created a huge industry, and no doubt reduced unit costs, there would then be no barrier to exports - starting in Asia and perhaps extending into Africa and Latin America, with Chinese companies managing local production.

This industry would be reinforced by the strength of China''s battery sector, which supplies the majority of all battery production and is a leader in the technology involved. On current plans, its production will soon outstrip the combined total of the rest of the world by a factor of three. No doubt EVs will be manufactured in the US and a few European countries. Tesla deserves the chance to recover under new management. In Europe, the UK and Germany in particular have the potential to combine the strengths of academic research with those of the car industry. Overall, however, any significant shift to EVs will be led by China, with technology backed by the full power of government.

The impact of all this on the oil market is minuscule, at present. But energy companies should avoid complacency in relying on ever-growing sales of oil and gas to China to sustain the global market. An energy transition with Chinese characteristics is already under way.

The writer is visiting professor and chair of the King''s Policy Institute at King''s College London

Question I (15 x 1 = 15 marks). Write the letter of the correct answer, e.g. 16 (C).
1. As used in the last paragraph, the word complacency means (A) fear (B) boredom (C) complaining (D) self-satisfaction
2. According to the passage, what is the key to promoting sustainable growth in the electric vehicles market? (A) Government regulation (B) Exports (C) Academic research (D) Higher living standards
3. Why did the shares in Tesla fall recently? (A) Mr. Musk''s kindness towards the young footballers trapped in caves in Thailand. (B) Loss of confidence in Mr. Musk by investors. (C) The possible involvement of the Saudi Arabian Public Investment Fund. (D) Increased production of electric vehicles in China.
4. As used in the passage, the word mandate (paragraph 7) means to: (A) estimate time (B) monitor (C) require (D) stop
5. Which of the following statements best summarises the passage? (A) The future of electric vehicles lies in China. (B) Energy companies can continue to sell oil and gas to China. (C) Electric vehicles are cleaner than fossil fuel cars. (D) Tesla had a bad business year.
6. As used in the second paragraph, the word unsubstantiated means (A) not new (B) logical (C) not supported by facts (D) rude
7. A "viable commercial operation" can be best defined as (A) a licensed business. (B) a company that is listed on the stock exchange. (C) a business that is capable of succeeding. (D) a business that has stores in more than one location.
8. The word miniscule means (A) measurable (B) small (C) big (D) non-existent
9. Which year is the phrase "turn of the century" referring to? (A) 1900 (B) 1990 (C) 2018 (D) 2000
10. "Several big cities across China are experimenting with incentives and restrictions to force EV take-up." Based on this statement, a 100% sales tax exemption on electric vehicles would be considered (A) an experiment (B) an incentive (C) a restriction (D) a discouragement
11. (New question) According to the passage, about how many electric vehicles are there worldwide? (A) 500,000 (B) 3 million (C) 25 million (D) 1.1 billion
12. As used in the last paragraph, the word transition means (A) change (B) travel (C) production (D) hope
13. (New question) According to the passage, about what share of China''s electricity still comes from coal? (A) 20 per cent (B) 50 per cent (C) 80 per cent (D) 100 per cent
14. Which of the following statements can be reasonably inferred from the passage as a whole? (A) China has a comparative advantage in the electric vehicle market due to the size of its domestic market. (B) China has a comparative advantage in the electric vehicle market because their vehicles are better. (C) China has a comparative advantage in the electric vehicle market because Tesla is failing to meet demand. (D) China has a comparative advantage in the electric vehicle market because they are more environmentally conscious.
15. The word crucial means (A) dangerous (B) important (C) unpredictable (D) likely to be criticised (15 marks)', 'Answers: 1 D, 2 A, 3 B, 4 C, 5 A, 6 C, 7 C, 8 B, 9 D, 10 B, 11 B, 12 A, 13 C, 14 A, 15 B
2: ''The key to sustainable rapid growth for EVs lies in compulsion'' (government rules). 9: possession rose from about 20 per 1,000 ''at the turn of the century'' (2000) to over 100 per 1,000. 11: ''There are some 3m electric vehicles worldwide''. 13: ''80 per cent of China''s electricity still comes from coal''. 14: about two-thirds of the world''s EVs are made and used in China.', null, '[{"point": "1 D", "marks": 1}, {"point": "2 A", "marks": 1}, {"point": "3 B", "marks": 1}, {"point": "4 C", "marks": 1}, {"point": "5 A", "marks": 1}, {"point": "6 C", "marks": 1}, {"point": "7 C", "marks": 1}, {"point": "8 B", "marks": 1}, {"point": "9 D", "marks": 1}, {"point": "10 B", "marks": 1}, {"point": "11 B", "marks": 1}, {"point": "12 A", "marks": 1}, {"point": "13 C", "marks": 1}, {"point": "14 A", "marks": 1}, {"point": "15 B", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, B.Ed. Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2018, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-2-beddzo2018-cp', 1, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'B0', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'B0' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Thought and content', 'Relevant, well-developed ideas with examples; answers the question.', 8.0, 1 from me_q where key = 'B0';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Communicative competence and vocabulary', 'Clear organisation, coherence, apt and varied vocabulary.', 5.0, 2 from me_q where key = 'B0';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Grammatical accuracy and variety', 'Accurate grammar, spelling, punctuation; varied sentences.', 2.0, 3 from me_q where key = 'B0';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question II. 1) Mention a point which shows the EV business has gone from strength to strength in China. 2) According to the passage, what benefits can the electric vehicle industry provide to China? (Questions 1 and 2 are joined.) (5 marks)', '1) About two-thirds of the world''s 3 million electric vehicles are made and used in China, and production of electric and other non-petrol vehicles reached 500,000 in just the first half of the year. 2) EVs are cleaner, so they can reduce pollution; they reduce demand for oil and therefore the huge oil imports; and they can become a new source of jobs and of export earnings, with Chinese companies selling to Asia, Africa and Latin America, helped by China''s leading battery industry.', null, '[{"point": "Point of growth: about two-thirds of the world''s 3m EVs are made and used in China / production of EVs and non-petrol vehicles reached 500,000 in the first half of the year / hundreds of start-ups, Nio''s share jump", "marks": 1}, {"point": "Benefits: cleaner vehicles - less pollution", "marks": 1}, {"point": "Lower oil demand and oil imports", "marks": 1}, {"point": "New source of employment", "marks": 1}, {"point": "Export earnings (exports to Asia, Africa, Latin America; strong battery sector)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, B.Ed. Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2018, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-2-beddzo2018-cp', 2, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'B1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'B1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Thought and content', 'Relevant, well-developed ideas with examples; answers the question.', 2.0, 1 from me_q where key = 'B1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Communicative competence and vocabulary', 'Clear organisation, coherence, apt and varied vocabulary.', 2.0, 2 from me_q where key = 'B1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Grammatical accuracy and variety', 'Accurate grammar, spelling, punctuation; varied sentences.', 1.0, 3 from me_q where key = 'B1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question II. 3) "This has not been a great summer for Tesla chief Elon Musk." List three possible reasons why. (re-marked from 6 to 5 marks) (5 marks)', 'First, production problems delayed development of a model, which increased costs and stretched Tesla''s finances. Second, he damaged his reputation by heaping unsubstantiated abuse on one of the rescuers of the young footballers trapped in a cave in Thailand, and his short-lived plan to take the company private (possibly with Saudi money) came to nothing. Third, investors and even his own board lost much confidence in him, and Tesla''s shares fell by more than 20 per cent in a year.', null, '[{"point": "Production problems delayed the model and raised costs, stretching finances", "marks": 2}, {"point": "Unsubstantiated abuse of a Thai cave rescuer / failed plan to take the company private with Saudi money", "marks": 1.5}, {"point": "Loss of confidence of investors and his own board; shares fell more than 20 per cent", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, B.Ed. Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2018, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-2-beddzo2018-cp', 3, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'B2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'B2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Thought and content', 'Relevant, well-developed ideas with examples; answers the question.', 2.0, 1 from me_q where key = 'B2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Communicative competence and vocabulary', 'Clear organisation, coherence, apt and varied vocabulary.', 2.0, 2 from me_q where key = 'B2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Grammatical accuracy and variety', 'Accurate grammar, spelling, punctuation; varied sentences.', 1.0, 3 from me_q where key = 'B2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question II. 4) What have been some negative consequences of China''s growth in economic prosperity? (re-marked from 4 to 5 marks) (5 marks)', 'As China became richer, car ownership boomed - from about 20 cars per 1,000 people in 2000 to more than 100, with over 1.5 million new vehicle licences a month. This has increased pollution and pushed up oil imports to almost 9 million barrels a day, and demand keeps growing because car ownership is still only a quarter of the European average.', null, '[{"point": "Car ownership boomed (from about 20 to over 100 per 1,000 people; over 1.5m new licences a month)", "marks": 1.5}, {"point": "More pollution", "marks": 1.5}, {"point": "Growing oil imports - almost 9m barrels a day - and still rising demand", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, B.Ed. Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2018, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-2-beddzo2018-cp', 4, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'B3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'B3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Thought and content', 'Relevant, well-developed ideas with examples; answers the question.', 2.0, 1 from me_q where key = 'B3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Communicative competence and vocabulary', 'Clear organisation, coherence, apt and varied vocabulary.', 2.0, 2 from me_q where key = 'B3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Grammatical accuracy and variety', 'Accurate grammar, spelling, punctuation; varied sentences.', 1.0, 3 from me_q where key = 'B3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question II. 5) According to the passage, what are some measures the Chinese government can take to promote the growth of electric vehicles? (re-marked from 4 to 5 marks) (5 marks)', 'The government can mandate EV use, for example by insisting that a quarter of all new vehicle licences go to EVs over the next five years. It can tax or regulate older petrol and diesel vehicles out of existence to speed up the change. In some cities it can restrict new licences to EVs alone, and use incentives and restrictions such as those several big cities are already trying.', null, '[{"point": "Make EV use compulsory (mandate), e.g. a quarter of new licences for EVs over five years", "marks": 2}, {"point": "Tax or regulate older internal-combustion vehicles out of existence", "marks": 1.5}, {"point": "Restrict licences in some cities to EVs only; incentives and restrictions as being tried in big cities", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, B.Ed. Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2018, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-2-beddzo2018-cp', 5, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'B4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'B4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Thought and content', 'Relevant, well-developed ideas with examples; answers the question.', 2.0, 1 from me_q where key = 'B4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Communicative competence and vocabulary', 'Clear organisation, coherence, apt and varied vocabulary.', 2.0, 2 from me_q where key = 'B4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Grammatical accuracy and variety', 'Accurate grammar, spelling, punctuation; varied sentences.', 1.0, 3 from me_q where key = 'B4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'At least two of the questions ______ be attempted by the examinees.', null, 'An instruction or obligation takes ''should'' (or ''must'').', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'language-and-grammar'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, B.Ed. Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2018, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C1-1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C1-1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'might', false, 1), ('B', 'would', false, 2), ('C', 'should', true, 3), ('D', 'could', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C1-1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'All that remained of the ancient city ______ by the archaeologists twenty years ago.', null, '''All that remained'' is singular, the action is in the past and the city was acted on: passive ''was uncovered''.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'language-and-grammar'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, B.Ed. Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2018, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C1-2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C1-2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'is uncovered', false, 1), ('B', 'uncovered', false, 2), ('C', 'was uncovered', true, 3), ('D', 'were uncovered', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C1-2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '"I have seldom seen such a disgraceful sight" has the same meaning as', null, '''Seldom'' means ''rarely''.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'language-and-grammar'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, B.Ed. Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2018, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C1-4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C1-4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'I have never seen such a disgraceful sight.', false, 1), ('B', 'I have rarely seen such a disgraceful sight.', true, 2), ('C', 'I have always seen such a disgraceful sight.', false, 3), ('D', 'I have often seen such a disgraceful sight.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C1-4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Our team would ______ if all the players had been there.', null, 'Third conditional (past, unreal): ''if ... had been ..., would have won''.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'language-and-grammar'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, B.Ed. Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2018, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C1-5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C1-5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'have won', true, 1), ('B', 'won', false, 2), ('C', 'be winning', false, 3), ('D', 'win', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C1-5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose the correct phrasal verb to complete the sentence: They had to cut back production and ______ workers.', null, '''lay off'' fits the meaning.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'language-and-grammar'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, B.Ed. Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2018, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C2-1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C2-1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'lay down', false, 1), ('B', 'lay off', true, 2), ('C', 'lay out', false, 3), ('D', 'lay up', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C2-1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose the correct phrasal verb to complete the sentence: I shall have ______ an appetite with all this heavy work.', null, '''worked up'' fits the meaning.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'language-and-grammar'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, B.Ed. Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2018, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C2-2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C2-2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'worked out', false, 1), ('B', 'worked over', false, 2), ('C', 'worked in', false, 3), ('D', 'worked up', true, 4)) as v(label, body, ok, pos) where me_q.key = 'C2-2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose the correct phrasal verb to complete the sentence: In looks she ______ her father and not her mother.', null, '''takes after'' fits the meaning.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'language-and-grammar'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, B.Ed. Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2018, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C2-3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C2-3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'takes up', false, 1), ('B', 'takes after', true, 2), ('C', 'takes from', false, 3), ('D', 'takes over', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C2-3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose the correct phrasal verb to complete the sentence: The event was going well, however at the last moment we ______ a few problems.', null, '''ran into'' fits the meaning.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'language-and-grammar'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, B.Ed. Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2018, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C2-4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C2-4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ran into', true, 1), ('B', 'ran over', false, 2), ('C', 'ran off', false, 3), ('D', 'ran down', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C2-4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose the correct phrasal verb to complete the sentence: Anna ______ her sandals and jumped on the sofa.', null, '''took off'' fits the meaning.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'language-and-grammar'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, B.Ed. Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2018, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C2-5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C2-5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'took out', false, 1), ('B', 'took off', true, 2), ('C', 'took in', false, 3), ('D', 'took up', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C2-5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '"The wind was too strong to wind the sail." How is the word ''wind'' used, first and then second time?', null, 'The first ''wind'' names a thing (noun); the second is an action (verb).', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'language-and-grammar'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, B.Ed. Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2018, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C3-1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C3-1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'noun, then verb', true, 1), ('B', 'verb, then noun', false, 2), ('C', 'verb both times', false, 3), ('D', 'noun both times', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C3-1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '"The lady began to tear up upon seeing tears in the little girl''s eyes." How are ''tear'' (in ''to tear up'') and then ''tears'' used?', null, '''To tear up'' is an action (verb: to start crying); ''tears'' names things (noun).', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'language-and-grammar'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, B.Ed. Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2018, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C3-2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C3-2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'verb, then noun', true, 1), ('B', 'verb both times', false, 2), ('C', 'noun, then verb', false, 3), ('D', 'noun both times', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C3-2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '"Since there was no time like the present, he presented the gift right away." How is the word ''present'' used, first and then second time?', null, 'The first ''present'' names a thing (noun); the second is an action (verb).', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'language-and-grammar'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, B.Ed. Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2018, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C3-3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C3-3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'verb, then noun', false, 1), ('B', 'noun both times', false, 2), ('C', 'noun, then verb', true, 3), ('D', 'verb both times', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C3-3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '"The bandage was wound tightly around the soldier''s wound." How is the word ''wound'' used, first and then second time?', null, 'The first ''wound'' is an action (verb); the second names a thing (noun).', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'language-and-grammar'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, B.Ed. Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2018, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C3-4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C3-4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'noun both times', false, 1), ('B', 'verb both times', false, 2), ('C', 'noun, then verb', false, 3), ('D', 'verb, then noun', true, 4)) as v(label, body, ok, pos) where me_q.key = 'C3-4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '"The hunting party called off the hunt and decided to hunt the next day." How is ''hunt'' used in ''the hunt'' and then in ''to hunt''?', null, '''The hunt'' names an event (noun); ''to hunt'' is an action (verb).', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'language-and-grammar'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, B.Ed. Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2018, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C3-5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C3-5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'noun both times', false, 1), ('B', 'verb both times', false, 2), ('C', 'noun, then verb', true, 3), ('D', 'verb, then noun', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C3-5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'descriptive', 'Read the information given below carefully and write a précis in not more than 100 words: in one paragraph, including the main points, with a short title. (20 marks)

The term "innovative education" has been presented to scientific community by American pedagogue James Botkin about twenty years ago and received numerous and rather controversial response, for it suggested complete and irreversible revision of the principles traditional educational theories consider to be axiomatic.

To begin with, while traditional education considers the main value of educational process to be the knowledge transferred to the student, Botkin''s innovative education presents the knowledge as a means rather than an end, at the same time orienting at the development of the student''s personality through knowledge. It is less concerned with controlling the educational process, trying to create circumstances in which the student would establish his or her own goals and achieve them, while transforming his or her own self and self-regulating the studying process.

Traditional education represents in itself more or less stable structure, without undergoing dramatic differences in the course of years. The accumulation of knowledge goes on, of course, but only in the subjects where it is impossible to avoid, for example, history and literature, which are being expanded all the time. Curriculum for exact sciences, like physics or mathematics may not change for decades. Botkin offers another decision, which presupposes that educational system is dynamic, ever-changing structure that is being regrouped and renewed constantly, with new programs and educational disciplines appearing all the time.

As opposed to reproductive nature of traditional education (the student perceives information and reproduces it), innovative education is supposed to be only and specifically creative process. It should teach students to create text irrespectively of its subject, understand information even if it has never been perceived by the student yet solve any problems by means of independent thinking rather than applying pre-existing, memorized solutions.

It also cancels the long-lasting tradition of relationship "teacher-student" as "superior-inferior", making both the teacher and the student equal participants of educational process, who work on one and the same task in cooperation, rather than submission. Any kind of outside control is supposed to be harmful for the process and, therefore, abolished, with its place taken by self-control, mutual control and coordination.

Of course, the self-sufficient system of education based on equality of teacher and student may look really alluring, but all the same, it is more of a utopia than reality. Botkin idealizes children and thinks that it is possible to create such system; reality would most likely say "no".', 'Title: Innovative versus Traditional Education
About twenty years ago James Botkin proposed ''innovative education'', which challenged long-accepted principles. Traditional education values the knowledge passed to students; Botkin treats knowledge as a means of developing the learner''s personality, with students setting and managing their own goals. Traditional systems stay stable for decades and expect students to reproduce information, while his system constantly renews itself and makes learning creative, solving problems through independent thinking rather than memorised answers. Teachers and students become equal partners, and outside control gives way to self-control and cooperation. Attractive as it is, the idea is utopian, because Botkin idealises children. (98 words)', null, '[{"point": "Suitable short title", "marks": 2}, {"point": "Botkin''s ''innovative education'' (about twenty years ago) challenged traditional principles; knowledge is a means to develop personality, students set and regulate their own goals", "marks": 4}, {"point": "Traditional education is stable and reproductive; innovative education is dynamic, constantly renewed and creative - independent thinking instead of memorised solutions", "marks": 5}, {"point": "Teacher and student as equal partners cooperating, self- and mutual control replacing outside control; attractive but utopian - Botkin idealises children", "marks": 5}, {"point": "One paragraph, own words, within 100 words, correct language", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'precis-writing'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, B.Ed. Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2018, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'D1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'D1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Thought and content', 'Relevant, well-developed ideas with examples; answers the question.', 10.0, 1 from me_q where key = 'D1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Communicative competence and vocabulary', 'Clear organisation, coherence, apt and varied vocabulary.', 7.0, 2 from me_q where key = 'D1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Grammatical accuracy and variety', 'Accurate grammar, spelling, punctuation; varied sentences.', 3.0, 3 from me_q where key = 'D1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'essay', 'Write an essay in about 800 words on the following topic. (Assessed on thought and content development 15, communicative competence and vocabulary 10, grammatical accuracy and variety 5.) (30 marks)

Bhutan held its first National Assembly elections in March 2008 and adopted its Constitution the same year, becoming a democratic constitutional monarchy. What major changes do you observe in the way the government functions and policies are formed since then? In your opinion, is democracy the right system of government for Bhutan? Cite examples to support your argument.', 'Outline (800-word essay):
Introduction - Bhutan''s democracy was a gift from the Throne: the Fourth King began the change, the first National Council and National Assembly elections were held in 2007-2008, and the Constitution was adopted on 18 July 2008. I believe democracy, under our constitutional monarchy, is the right system for Bhutan.
Changes in governance - Governments are now elected and must answer to voters every five years; an opposition questions the government in Parliament; laws and budgets are debated openly in the National Assembly and reviewed by the National Council; independent constitutional bodies such as the Election Commission, the Anti-Corruption Commission and the Royal Audit Authority check power; local governments plan for their own communities; citizens, media and social media discuss policies publicly. Power has passed peacefully between parties in several elections.
Negative experiences - Party politics has sometimes divided families and villages; parties make costly promises; decisions can be slow; some policies change with each government.
Judgement - Even so, democracy makes leaders accountable, gives every citizen a voice, and allows peaceful correction of mistakes. With the King as a unifying guardian and GNH guiding policy, Bhutan has kept stability while gaining participation.
Conclusion - Democracy has made Bhutan''s governance more open and accountable; with active, informed citizens it is the right system for our future.', null, '[{"point": "Introduction: the transition (gift of democracy from the Throne, 2008 elections, Constitution of 18 July 2008) and a clear stand", "marks": 4}, {"point": "Changes in how government works: elected government and opposition, Parliament debates and passes laws and budgets, National Council review, independent bodies (ECB, ACC, RAA), local government, media and public participation, peaceful changes of government", "marks": 10}, {"point": "Problems/ negative experiences: party politics dividing communities, election promises, slow decisions, populism, low trust in some periods", "marks": 6}, {"point": "Judgement with examples: is democracy right for Bhutan (accountability, participation, stability under the monarchy, GNH)", "marks": 7}, {"point": "Conclusion", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'essay-writing'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 30,
    3240, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2018, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'NE3', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Thought and content', 'Relevant, well-developed ideas with examples; answers the question.', 15.0, 1 from me_q where key = 'NE3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Communicative competence and vocabulary', 'Clear organisation, coherence, apt and varied vocabulary.', 10.5, 2 from me_q where key = 'NE3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Grammatical accuracy and variety', 'Accurate grammar, spelling, punctuation; varied sentences.', 4.5, 3 from me_q where key = 'NE3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'She has been living in Thimphu ______ 2015.', null, 'A point in time with the present perfect (continuous) takes ''since''; ''for'' is used with a length of time.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'language-and-grammar'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2018, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'CN1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'for', false, 1), ('B', 'by', false, 2), ('C', 'from', false, 3), ('D', 'since', true, 4)) as v(label, body, ok, pos) where me_q.key = 'CN1';
commit;
