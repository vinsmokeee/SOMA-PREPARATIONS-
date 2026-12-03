-- ME B.Ed. Paper II (General Graduates, English): BCSE 2020, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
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

A major change in the education scenario has been the introduction of e-learning and Google Classroom as the schools remained closed due to the Covid-19 pandemic. Could it be argued that this introduction has been a more effective way of teaching-learning compared to the traditional way of classroom teaching?', 'Outline (1000-word essay):
Introduction - When Covid-19 closed schools in March 2020, Bhutan''s schools turned to e-learning: Google Classroom, lessons on BBS television and radio, and WeChat/ Telegram class groups. The change kept learning going, but was it more effective than the classroom? My view: it was a valuable emergency measure and a useful addition, but not a better replacement.
Strengths of e-learning - Learning continued when schools were shut; students could learn at their own pace and revisit materials; teachers and students gained digital skills; videos, simulations and online resources enriched lessons; work was stored and easy to track.
Limits - Many children, especially in rural areas, lacked smartphones, laptops, data or a stable network, so the gap between rich and poor, urban and rural widened. Interaction and immediate feedback were limited; young children and practical subjects (science labs, physical education, arts) suffered; motivation and attendance were hard to monitor; long screen time caused fatigue; parents, many with little education, had to supervise.
Strengths of the classroom - Face-to-face teaching lets teachers read faces, adjust explanations and give instant feedback; school builds friendships, teamwork, discipline, driglam namzha and values; it gives every child equal access to a teacher.
Way forward - Blended learning: keep the best of online tools (resources, flipped lessons, online assignments) inside classroom teaching, and invest in connectivity, devices and teacher training so that no child is left behind.
Conclusion - E-learning proved its worth in a crisis, but it cannot be argued to be more effective overall; the classroom, supported by technology, remains the heart of good teaching and learning.', null, '[{"point": "Introduction: school closures in 2020 and the shift to e-learning (Google Classroom, TV/ radio lessons, social-media groups); clear stand", "marks": 4}, {"point": "Strengths of e-learning: learning continued during closures, self-paced and anytime access, digital skills, varied resources, record of work", "marks": 7}, {"point": "Limits: digital divide (devices, data cost, connectivity in rural Bhutan), little interaction and feedback, hard for young learners and practical subjects, screen fatigue, weak supervision and motivation, burden on parents", "marks": 9}, {"point": "Strengths of classroom teaching: face-to-face interaction, immediate feedback, socialisation, values and wellbeing, equal access; best way forward is blended learning", "marks": 6}, {"point": "Conclusion", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'essay-writing'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 30,
    3240, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, B.Ed. Paper I (now Paper II) - English for General Graduates", "year": 2020, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'E1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'E1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Thought and content', 'Relevant, well-developed ideas with examples; answers the question.', 15.0, 1 from me_q where key = 'E1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Communicative competence and vocabulary', 'Clear organisation, coherence, apt and varied vocabulary.', 10.5, 2 from me_q where key = 'E1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Grammatical accuracy and variety', 'Accurate grammar, spelling, punctuation; varied sentences.', 4.5, 3 from me_q where key = 'E1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'essay', 'Write an essay in about 1000 words on the following topic. (Assessed on thought and content development 15, communicative competence and vocabulary 10, grammatical accuracy and variety 5.) (30 marks)

Discipline is an ever-increasing problem in the 21st century. Some people think that discipline should be the responsibility of teachers, while others think that this is the role of parents. Discuss.', 'Outline (1000-word essay):
Introduction - Discipline is not only obeying rules but learning self-control, respect and responsibility. Today we see more truancy, disrespect, substance abuse, bullying and misuse of phones. Who should deal with it - teachers or parents? I believe both, working together, with parents laying the foundation.
Parents'' role - Parents are a child''s first teachers and spend the most time with the child; habits, manners and values (honesty, respect for elders, tha damtshig) are formed at home in the early years. Children copy what parents do, so parents must model good conduct, set clear limits on screen time and friends, and follow up with fair consequences.
Teachers'' role - At school children learn to live by common rules, routines and deadlines; teachers can use positive discipline instead of corporal punishment, integrate values in lessons, practise driglam namzha, run clubs and scouting, and refer students to counsellors. Teachers often notice problems before parents do.
Why neither alone is enough - Rules at school mean little if they are ignored at home, and the reverse; blaming each other leaves the child without guidance.
Working together - Regular parent-teacher meetings and messages, agreed rules (for example on phones), shared monitoring of attendance and behaviour, and joint celebration of good conduct. The community, monastic bodies and media can support them; above all, the child must grow towards self-discipline.
Conclusion - Discipline is a shared duty: parents build the foundation, teachers reinforce and extend it, and together they help the child govern himself.', null, '[{"point": "Introduction: what discipline means (self-control, respect for rules) and signs of the problem today; stand", "marks": 4}, {"point": "Case for parents: first teachers, most time with the child, role models, values and habits formed at home", "marks": 7}, {"point": "Case for teachers: school rules, structured routines, positive discipline, values education and counselling, peer setting", "marks": 7}, {"point": "Shared responsibility: consistent rules and communication between home and school (PTMs), community and the child''s own self-discipline", "marks": 8}, {"point": "Conclusion", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'essay-writing'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 30,
    3240, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, B.Ed. Paper I (now Paper II) - English for General Graduates", "year": 2020, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'E2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'E2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Thought and content', 'Relevant, well-developed ideas with examples; answers the question.', 15.0, 1 from me_q where key = 'E2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Communicative competence and vocabulary', 'Clear organisation, coherence, apt and varied vocabulary.', 10.5, 2 from me_q where key = 'E2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Grammatical accuracy and variety', 'Accurate grammar, spelling, punctuation; varied sentences.', 4.5, 3 from me_q where key = 'E2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'essay', 'Write an essay in about 1000 words on the following topic. (Assessed on thought and content development 15, communicative competence and vocabulary 10, grammatical accuracy and variety 5.) (30 marks)

Across the world, the Covid-19 pandemic has exposed weaknesses and strengths of countries. Have the people of Bhutan been able to show the strength of unity and cooperation in this challenging time?', 'Outline (1000-word essay):
Introduction - Covid-19 exposed weak health systems, divided societies and poor leadership in many countries. Bhutan, small and with limited resources, faced the same threat; I believe its people showed remarkable unity and cooperation.
Leadership - His Majesty the King travelled across the country, especially to the southern border, to guide preparations, and granted the National Resilience Fund and Druk Gyalpo''s Relief Kidu to those who lost jobs and income. The government set up quarantine facilities, free testing and treatment, and later one of the world''s fastest vaccination campaigns.
People''s unity - Thousands of De-suups and volunteers guarded the border, ran quarantine centres and delivered goods during lockdowns; health workers served far from their families; farmers donated vegetables, hotel owners offered rooms for quarantine, and citizens and civil servants donated money; most people followed protocols, wore masks and used the Druk Trace app.
Weaknesses - Tourism and businesses suffered, some people lost jobs, a few broke protocols, and the crisis showed our dependence on imports and the need for stronger health and food systems.
Lessons - Build on this spirit: food self-sufficiency, a stronger health system, digital services and continued volunteerism.
Conclusion - Bhutan''s response, guided by the Throne and carried out by united citizens, showed that the strength of a small nation lies in its people''s unity and cooperation.', null, '[{"point": "Introduction: how the pandemic tested nations; stand (yes, largely)", "marks": 4}, {"point": "Leadership: His Majesty''s guidance and Kidu (relief), government planning, quarantine and free care, vaccination drive", "marks": 7}, {"point": "People''s unity: De-suups and volunteers, frontline workers, donations of farm produce, money and buildings, following protocols and lockdowns", "marks": 9}, {"point": "Weaknesses and challenges honestly noted (economic hardship, some breaches, dependence on imports) and lessons for the future", "marks": 6}, {"point": "Conclusion", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'essay-writing'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 30,
    3240, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, B.Ed. Paper I (now Paper II) - English for General Graduates", "year": 2020, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'E3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'E3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Thought and content', 'Relevant, well-developed ideas with examples; answers the question.', 15.0, 1 from me_q where key = 'E3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Communicative competence and vocabulary', 'Clear organisation, coherence, apt and varied vocabulary.', 10.5, 2 from me_q where key = 'E3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Grammatical accuracy and variety', 'Accurate grammar, spelling, punctuation; varied sentences.', 4.5, 3 from me_q where key = 'E3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Read the passage below and answer the questions that follow.

What makes a good life? Lessons from the longest study on happiness

What keeps us healthy and happy as we go through life? If you were going to invest now in your future best self, where would you put your time and your energy? There was a recent survey of millennials asking them what their most important life goals were, and over 80 percent said that a major life goal for them was to get rich. And another 50 percent of those same young adults said that another major life goal was to become famous.

And we''re constantly told to lean in to work, to push harder and achieve more. We''re given the impression that these are the things that we need to go after in order to have a good life. Pictures of entire lives, of the choices that people make and how those choices work out for them, those pictures are almost impossible to get. Most of what we know about human life we know from asking people to remember the past, and as we know, hindsight is anything but 20/20. We forget vast amounts of what happens to us in life, and sometimes memory is downright creative.

But what if we could watch entire lives as they unfold through time? What if we could study people from the time that they were teenagers all the way into old age to see what really keeps people happy and healthy?

We did that. The Harvard Study of Adult Development may be the longest study of adult life that''s ever been done. For 75 years, we''ve tracked the lives of 724 men, year after year, asking about their work, their home lives, their health, and of course asking all along the way without knowing how their life stories were going to turn out.

Studies like this are exceedingly rare. Almost all projects of this kind fall apart within a decade because too many people drop out of the study, or funding for the research dries up, or the researchers get distracted, or they die, and nobody moves the ball further down the field. But through a combination of luck and the persistence of several generations of researchers, this study has survived. About 60 of our original 724 men are still alive, still participating in the study, most of them in their 90s. And we are now beginning to study the more than 2,000 children of these men. And I''m the fourth director of the study.

Since 1938, we''ve tracked the lives of two groups of men. The first group started in the study when they were sophomores at Harvard College. They all finished college during World War II, and then most went off to serve in the war. And the second group that we''ve followed was a group of boys from Boston''s poorest neighborhoods, boys who were chosen for the study specifically because they were from some of the most troubled and disadvantaged families in the Boston of the 1930s. Most lived in tenements, many without hot and cold running water.

When they entered the study, all of these teenagers were interviewed. They were given medical exams. We went to their homes and we interviewed their parents. And then these teenagers grew up into adults who entered all walks of life. They became factory workers and lawyers and bricklayers and doctors, one President of the United States. Some developed alcoholism. A few developed schizophrenia. Some climbed the social ladder from the bottom all the way to the very top, and some made that journey in the opposite direction.

The founders of this study would never in their wildest dreams have imagined that I would be standing here today, 75 years later, telling you that the study still continues. Every two years, our patient and dedicated research staff calls up our men and asks them if we can send them yet one more set of questions about their lives.

Many of the inner-city Boston men ask us, "Why do you keep wanting to study me? My life just isn''t that interesting." The Harvard men never ask that question.

To get the clearest picture of these lives, we don''t just send them questionnaires. We interview them in their living rooms. We get their medical records from their doctors. We draw their blood, we scan their brains, we talk to their children. We videotape them talking with their wives about their deepest concerns. And when, about a decade ago, we finally asked the wives if they would join us as members of the study, many of the women said, "You know, it''s about time."

So, what have we learned? What are the lessons that come from the tens of thousands of pages of information that we''ve generated on these lives? Well, the lessons aren''t about wealth or fame or working harder and harder. The clearest message that we get from this 75-year study is this: Good relationships keep us happier and healthier.

We''ve learned three big lessons about relationships. The first is that social connections are really good for us, and that loneliness kills. It turns out that people who are more socially connected to family, to friends, to community, are happier, they''re physically healthier, and they live longer than people who are less well connected. And the experience of loneliness turns out to be toxic. People who are more isolated than they want to be from others find that they are less happy, their health declines earlier in midlife, their brain functioning declines sooner and they live shorter lives than people who are not lonely. And the sad fact is that at any given time, more than one in five Americans will report that they''re lonely.

And we know that you can be lonely in a crowd and you can be lonely in a marriage, so the second big lesson that we learned is that it''s not just the number of friends you have, and it''s not whether or not you''re in a committed relationship, but it''s the quality of your close relationships that matters. It turns out that living in the midst of conflict is really bad for our health. High-conflict marriages, for example, without much affection, turn out to be very bad for our health, perhaps worse than getting divorced. And living in the midst of good, warm relationships is protective.

Once we had followed our men all the way into their 80s, we wanted to look back at them at midlife and to see if we could predict who was going to grow into a happy, healthy octogenarian and who wasn''t. And when we gathered together everything we knew about them at age 50, it wasn''t their middle age cholesterol levels that predicted how they were going to grow old. It was how satisfied they were in their relationships. The people who were the most satisfied in their relationships at age 50 were the healthiest at age 80. And good, close relationships seem to buffer us from some of the slings and arrows of getting old. Our most happily partnered men and women reported, in their 80s, that on the days when they had more physical pain, their mood stayed just as happy. But the people who were in unhappy relationships, on the days when they reported more physical pain, it was magnified by more emotional pain.

And the third big lesson that we learned about relationships and our health is that good relationships don''t just protect our bodies, they protect our brains. It turns out that being in a securely attached relationship to another person in your 80s is protective, that the people who are in relationships where they really feel they can count on the other person in times of need, those people''s memories stay sharper longer. And the people in relationships where they feel they really can''t count on the other one, those are the people who experience earlier memory decline. And those good relationships, they don''t have to be smooth all the time. Some of our octogenarian couples could bicker with each other day in and day out, but as long as they felt that they could really count on the other when the going got tough, those arguments didn''t take a toll on their memories.

So this message, that good, close relationships are good for our health and well-being, this is wisdom that''s as old as the hills. Why is this so hard to get and so easy to ignore? Well, we''re human. What we''d really like is a quick fix, something we can get that''ll make our lives good and keep them that way. Relationships are messy and they''re complicated and the hard work of tending to family and friends, it''s not sexy or glamorous. It''s also lifelong. It never ends. The people in our 75-year study who were the happiest in retirement were the people who had actively worked to replace workmates with new playmates. Just like the millennials in that recent survey, many of our men when they were starting out as young adults really believed that fame and wealth and high achievement were what they needed to go after to have a good life. But over and over, over these 75 years, our study has shown that the people who fared the best were the people who leaned in to relationships, with family, with friends, with community.

So what about you? Let''s say you''re 25, or you''re 40, or you''re 60. What might leaning in to relationships even look like?

Well, the possibilities are practically endless. It might be something as simple as replacing screen time with people time or livening up a stale relationship by doing something new together, long walks or date nights, or reaching out to that family member who you haven''t spoken to in years, because those all-too-common family feuds take a terrible toll on the people who hold the grudges.

I''d like to close with a quote from Mark Twain. More than a century ago, he was looking back on his life, and he wrote this: "There isn''t time, so brief is life, for bickerings, apologies, heartburnings, callings to account. There is only time for loving, and but an instant, so to speak, for that."

The good life is built with good relationships.

(Source: Robert Waldinger, "What makes a good life? Lessons from the longest study on happiness", TED.com)

Question I (5 x 1 = 5 marks). Write the letter of the correct answer, e.g. 6 (A).
1. The word happy in the first paragraph is used as
(A) a noun. (B) a verb. (C) an adverb. (D) an adjective.
2. The first group started in the study when they were sophomores at Harvard College. The study started when these men were in their
(A) first year of college. (B) second year of college. (C) third year of college. (D) final year of college.
3. The study was conducted so as to make people understand that
(A) good relationship expedites happiness and health. (B) happiness and health is determined by hard work. (C) only famous can accomplish happiness and health. (D) good relationship impedes happiness and health.
4. The clearest pictures of these men wouldn''t have been possible if
(A) the study was done just through questionnaire. (B) these men were interviewed in their living rooms. (C) the medical records were collected from their doctors. (D) the researchers talked to these men''s children.
5. "Some climbed the social ladder from the bottom all the way to the very top..." The social ladder as used in the above line is
(A) the social stratum. (B) a twin step ladder. (C) an extension ladder. (D) the social anarchy. (5 marks)', '1 (D)  2 (B)  3 (A)  4 (A)  5 (A)
1: ''What keeps us healthy and happy'' - ''happy'' describes ''us''. 2: a sophomore is a second-year student. 3: ''Good relationships keep us happier and healthier'' (expedite = help along). 4: ''To get the clearest picture of these lives, we don''t just send them questionnaires.'' 5: the social ladder is the order of social classes (strata), climbed from bottom to top.', null, '[{"point": "1 (D)", "marks": 1}, {"point": "2 (B)", "marks": 1}, {"point": "3 (A)", "marks": 1}, {"point": "4 (A)", "marks": 1}, {"point": "5 (A)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, B.Ed. Paper I (now Paper II) - English for General Graduates", "year": 2020, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-2-bedgen2020-cp', 1, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'B0', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'B0' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Thought and content', 'Relevant, well-developed ideas with examples; answers the question.', 2.0, 1 from me_q where key = 'B0';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Communicative competence and vocabulary', 'Clear organisation, coherence, apt and varied vocabulary.', 2.0, 2 from me_q where key = 'B0';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Grammatical accuracy and variety', 'Accurate grammar, spelling, punctuation; varied sentences.', 1.0, 3 from me_q where key = 'B0';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question II. 1. What according to the author is the main cause of good health and happiness? Justify your stand on this. (5 marks)', 'According to the author, the main cause of good health and happiness is good, close relationships with family, friends and community - not wealth, fame or working harder. I agree. People who feel connected and can count on others in times of need are happier, recover better from setbacks and, as the study shows, are healthier at 80 and keep sharper memories. Money and success matter for basic needs, but they cannot comfort us in illness or loss. For example, in a Bhutanese village elderly people living with their families and neighbours often look content and active, while a rich person who is lonely may be unhappy.', null, '[{"point": "Author: good, close relationships (with family, friends, community) - not wealth, fame or hard work", "marks": 2}, {"point": "Own stand (agree/ disagree/ partly) with reasons", "marks": 2}, {"point": "Example from life or the passage", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, B.Ed. Paper I (now Paper II) - English for General Graduates", "year": 2020, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-2-bedgen2020-cp', 2, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'B1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'B1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Thought and content', 'Relevant, well-developed ideas with examples; answers the question.', 2.0, 1 from me_q where key = 'B1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Communicative competence and vocabulary', 'Clear organisation, coherence, apt and varied vocabulary.', 2.0, 2 from me_q where key = 'B1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Grammatical accuracy and variety', 'Accurate grammar, spelling, punctuation; varied sentences.', 1.0, 3 from me_q where key = 'B1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question II. 2. While these kinds of studies seem extremely important and necessary to find out the truth, they are exceedingly rare. Why? (5 marks)', 'Long studies that follow whole lives are rare because they must last for decades. Most such projects fall apart within about ten years: too many participants drop out, the money for the research runs out, and the researchers lose interest, move on to other work or die, with no one to continue. The Harvard study survived only through luck and the persistence of several generations of researchers - it is now on its fourth director.', null, '[{"point": "Participants drop out over the years", "marks": 1.5}, {"point": "Funding for the research dries up", "marks": 1.5}, {"point": "Researchers get distracted, move on or die, and nobody carries the work forward; so most such projects collapse within a decade", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, B.Ed. Paper I (now Paper II) - English for General Graduates", "year": 2020, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-2-bedgen2020-cp', 3, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'B2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'B2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Thought and content', 'Relevant, well-developed ideas with examples; answers the question.', 2.0, 1 from me_q where key = 'B2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Communicative competence and vocabulary', 'Clear organisation, coherence, apt and varied vocabulary.', 2.0, 2 from me_q where key = 'B2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Grammatical accuracy and variety', 'Accurate grammar, spelling, punctuation; varied sentences.', 1.0, 3 from me_q where key = 'B2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question II. 3. Discuss the authenticity of the findings from the study. (5 marks)', 'The findings are highly authentic. The study followed 724 men for 75 years from their teens, asking about their lives as they happened, so it does not depend on people''s faulty memories of the past. It used many kinds of evidence - questionnaires every two years, interviews in their homes, medical records, blood tests, brain scans, and talks with their children and wives - and it compared two very different groups, Harvard students and boys from Boston''s poorest families, so the result holds across classes. Some limits remain: at first only American men of one generation were studied, and showing that relationships go with health is not the same as proving they cause it. Still, few studies give such strong evidence.', null, '[{"point": "Long, prospective study: 75 years, 724 men followed from youth, without knowing how lives would turn out (not relying on memory)", "marks": 2}, {"point": "Many sources: questionnaires every two years, interviews at home, medical records, blood tests, brain scans, children, wives; two contrasting groups (Harvard and poor Boston)", "marks": 2}, {"point": "Limits noted (e.g. men only at first, American 1930s cohort, few survivors; association not proof) or a reasoned judgement", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, B.Ed. Paper I (now Paper II) - English for General Graduates", "year": 2020, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-2-bedgen2020-cp', 4, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'B3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'B3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Thought and content', 'Relevant, well-developed ideas with examples; answers the question.', 2.0, 1 from me_q where key = 'B3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Communicative competence and vocabulary', 'Clear organisation, coherence, apt and varied vocabulary.', 2.0, 2 from me_q where key = 'B3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Grammatical accuracy and variety', 'Accurate grammar, spelling, punctuation; varied sentences.', 1.0, 3 from me_q where key = 'B3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question II. 4. Based on the text, critically analyze how loneliness kills. (5 marks)', 'The author says loneliness is ''toxic''. People who are more isolated than they wish are less happy; their physical health starts to decline earlier, in midlife; their brain functioning declines sooner; and they die earlier than people who are not lonely. Loneliness is not only about being alone: a person can be lonely in a crowd or in an unhappy marriage, because what matters is the quality of close relationships. ''Kills'' is therefore not meant literally as a sudden cause of death; loneliness slowly wears down body and mind and shortens life. It is a serious public problem, since more than one in five Americans report feeling lonely at any time.', null, '[{"point": "Loneliness is toxic: isolated people are less happy", "marks": 1}, {"point": "Their health declines earlier in midlife and brain functioning declines sooner", "marks": 2}, {"point": "They live shorter lives; quality matters - one can be lonely in a crowd or a marriage; conflict also harms", "marks": 1}, {"point": "Critical comment (e.g. ''kills'' is figurative - it shortens life gradually; common: 1 in 5 Americans)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, B.Ed. Paper I (now Paper II) - English for General Graduates", "year": 2020, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-2-bedgen2020-cp', 5, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'B4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'B4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Thought and content', 'Relevant, well-developed ideas with examples; answers the question.', 2.0, 1 from me_q where key = 'B4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Communicative competence and vocabulary', 'Clear organisation, coherence, apt and varied vocabulary.', 2.0, 2 from me_q where key = 'B4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Grammatical accuracy and variety', 'Accurate grammar, spelling, punctuation; varied sentences.', 1.0, 3 from me_q where key = 'B4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question II. 5. How is the life led by Bhutanese in general same or different from what you have read in the text? What conclusion do you draw about the life status of the octogenarian Bhutanese? (5 marks)', 'Bhutanese life is partly the same: like the millennials in the survey, many young Bhutanese now chase well-paid jobs, money and status; they move to towns or abroad, live in nuclear families and spend long hours on phones, so family ties are loosening. But it is also different: most Bhutanese still live close to extended family, villagers help one another in farm work, rituals and hard times, and religious and community events keep people connected. So I conclude that most Bhutanese octogenarians who live with or near their families, visit lhakhangs and meet neighbours are cared for and content, as the study would predict. However, elderly people left alone in empty villages (gungtong households) while their children work far away are at risk of the loneliness the text warns about.', null, '[{"point": "Similarities: young Bhutanese too chase jobs, money and status; urban migration, nuclear families and screen time weaken ties; some elderly left alone", "marks": 2}, {"point": "Differences: strong family and community ties, extended families, village cooperation, religious and community events", "marks": 1.5}, {"point": "Conclusion about Bhutanese in their 80s (e.g. most are cared for and content where family ties remain; those left alone in villages are at risk) with reason", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, B.Ed. Paper I (now Paper II) - English for General Graduates", "year": 2020, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-2-bedgen2020-cp', 6, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'B5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'B5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Thought and content', 'Relevant, well-developed ideas with examples; answers the question.', 2.0, 1 from me_q where key = 'B5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Communicative competence and vocabulary', 'Clear organisation, coherence, apt and varied vocabulary.', 2.0, 2 from me_q where key = 'B5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Grammatical accuracy and variety', 'Accurate grammar, spelling, punctuation; varied sentences.', 1.0, 3 from me_q where key = 'B5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question II. 6. "Many of the inner-city Boston men ask us, ''Why do you keep wanting to study me? My life just isn''t that interesting.'' The Harvard men never ask that question." Why do you think there is a difference in the response between the two groups? (5 marks)', 'The difference comes from their backgrounds and self-image. The inner-city Boston men grew up in poor, troubled families, often in tenements; society treated them as ordinary or unimportant, so they did not think their lives were worth studying and were surprised that researchers kept asking. The Harvard men came from privileged, educated backgrounds; they were confident, used to attention and success, understood the value of research, and took it for granted that their lives were interesting and important.', null, '[{"point": "Boston men: from poor, troubled families; low self-esteem/ feel ordinary and unimportant; not used to being studied", "marks": 2.5}, {"point": "Harvard men: privileged, educated, confident; feel their lives matter and are used to attention and research", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, B.Ed. Paper I (now Paper II) - English for General Graduates", "year": 2020, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-2-bedgen2020-cp', 7, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'B6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'B6' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Thought and content', 'Relevant, well-developed ideas with examples; answers the question.', 2.0, 1 from me_q where key = 'B6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Communicative competence and vocabulary', 'Clear organisation, coherence, apt and varied vocabulary.', 2.0, 2 from me_q where key = 'B6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Grammatical accuracy and variety', 'Accurate grammar, spelling, punctuation; varied sentences.', 1.0, 3 from me_q where key = 'B6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose the word that makes the sentence correct: "If they keep (quiet, quite) they can hear it in the distance."', null, '''Quiet'' (adjective) means silent - ''keep quiet''; ''quite'' means fairly or completely.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'grammar-and-language'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, B.Ed. Paper I (now Paper II) - English for General Graduates", "year": 2020, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C1-1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C1-1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'quit', false, 1), ('B', 'quietly', false, 2), ('C', 'quite', false, 3), ('D', 'quiet', true, 4)) as v(label, body, ok, pos) where me_q.key = 'C1-1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose the word that makes the sentence correct: "The city (counsel, council) erected a sign beside the road at the entrance to the town."', null, 'A ''council'' is an elected body that governs a town or city; ''counsel'' means advice or a lawyer.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'grammar-and-language'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, B.Ed. Paper I (now Paper II) - English for General Graduates", "year": 2020, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C1-2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C1-2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'counsel', false, 1), ('B', 'council', true, 2), ('C', 'consul', false, 3), ('D', 'counselling', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C1-2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose the word that makes the sentence correct: "He lost the next page of his speech and (floundered about, foundered) for a few seconds."', null, '''Flounder'' means to struggle clumsily or be confused; ''founder'' means to sink or fail completely.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'grammar-and-language'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, B.Ed. Paper I (now Paper II) - English for General Graduates", "year": 2020, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C1-3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C1-3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'floundering', false, 1), ('B', 'floundered about', true, 2), ('C', 'foundered', false, 3), ('D', 'founded', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C1-3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose the word that makes the sentence correct: "The President continues to be engulfed by claims that his senior (aide, aid) breached the rule."', null, 'An ''aide'' is an assistant to an important person; ''aid'' means help or assistance.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'grammar-and-language'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, B.Ed. Paper I (now Paper II) - English for General Graduates", "year": 2020, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C1-4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C1-4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'aider', false, 1), ('B', 'aiding', false, 2), ('C', 'aid', false, 3), ('D', 'aide', true, 4)) as v(label, body, ok, pos) where me_q.key = 'C1-4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose the word that makes the sentence correct: "You cannot afford to be (complaisant, complacent) about any of our products."', null, '''Complacent'' means smugly satisfied and careless about dangers or faults; ''complaisant'' means eager to please others.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'grammar-and-language'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, B.Ed. Paper I (now Paper II) - English for General Graduates", "year": 2020, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C1-5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C1-5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'complaint', false, 1), ('B', 'complacency', false, 2), ('C', 'complacent', true, 3), ('D', 'complaisant', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C1-5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose the most suitable answer to complete the sentence: She is a beautiful woman with sound financial ______.', null, '''Acumen'' means keen judgement or skill (''financial acumen''); ''ingenuous'' is an adjective, and ''candidness'' and ''credulity'' (readiness to believe) do not fit ''sound financial''.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'grammar-and-language'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, B.Ed. Paper I (now Paper II) - English for General Graduates", "year": 2020, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C2-1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C2-1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'acumen', true, 1), ('B', 'candidness', false, 2), ('C', 'ingenuous', false, 3), ('D', 'credulity', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C2-1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose the most suitable answer to complete the sentence: I saw her at the party yesterday. She was looking relaxed and ______.', null, '''Convivial'' means friendly, lively and enjoying company - fitting ''relaxed'' at a party.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'grammar-and-language'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, B.Ed. Paper I (now Paper II) - English for General Graduates", "year": 2020, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C2-2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C2-2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'convivial', true, 1), ('B', 'hostile', false, 2), ('C', 'stolid', false, 3), ('D', 'alluvial', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C2-2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose the most suitable answer to complete the sentence: He looked different, but I knew it was ______ Sam.', null, '''Indubitably'' means without doubt, which fits ''but I knew''.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'grammar-and-language'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, B.Ed. Paper I (now Paper II) - English for General Graduates", "year": 2020, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C2-3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C2-3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'dubiously', false, 1), ('B', 'unlikely', false, 2), ('C', 'indubitably', true, 3), ('D', 'questionably', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C2-3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose the most suitable answer to complete the sentence: Driving a long distance with four ______ children is not exactly fun.', null, '''Rambunctious'' means noisy and boisterous - the reason the drive is not fun; the other words all mean calm or quiet.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'grammar-and-language'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, B.Ed. Paper I (now Paper II) - English for General Graduates", "year": 2020, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C2-5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C2-5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'rambunctious', true, 1), ('B', 'placid', false, 2), ('C', 'restrained', false, 3), ('D', 'demure', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C2-5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose the correct form of the verb: "The building you see there (don''t/ doesn''t) look haunted."', null, 'The subject is ''the building'' (singular); ''you see there'' does not change it: ''doesn''t''.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'grammar-and-language'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, B.Ed. Paper I (now Paper II) - English for General Graduates", "year": 2020, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C3-1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C3-1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'don''t', false, 1), ('B', 'are not', false, 2), ('C', 'do not', false, 3), ('D', 'doesn''t', true, 4)) as v(label, body, ok, pos) where me_q.key = 'C3-1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose the correct form of the verb: "Everyone hopes that when the team''s fortunes (improves/ improve) again, the rest of the town will get pulled up with it."', null, 'The subject of the clause is ''fortunes'' (plural), not ''team''s'': ''improve''.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'grammar-and-language'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, B.Ed. Paper I (now Paper II) - English for General Graduates", "year": 2020, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C3-2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C3-2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'improve', true, 1), ('B', 'has improved', false, 2), ('C', 'improves', false, 3), ('D', 'is improving', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C3-2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose the correct form of the verb: "One of my friends (are/ is) leaving for her home town."', null, 'The subject is ''one'' (singular), not ''friends'': ''is leaving''.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'grammar-and-language'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, B.Ed. Paper I (now Paper II) - English for General Graduates", "year": 2020, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C3-4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C3-4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'were', false, 1), ('B', 'have been', false, 2), ('C', 'is', true, 3), ('D', 'are', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C3-4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose the correct form of the verb: "Man''s happiness or misery (is/ are) in a great measure in his own hands."', null, 'Two singular subjects joined by ''or'' take a singular verb: ''is''.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'grammar-and-language'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, B.Ed. Paper I (now Paper II) - English for General Graduates", "year": 2020, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C3-5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C3-5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'were', false, 1), ('B', 'is', true, 2), ('C', 'have been', false, 3), ('D', 'are', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C3-5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'descriptive', 'Given below is an article of approximately 450 words (Psychology Today, 2017). Read it carefully and write a précis in not more than 150 words: in one paragraph, including the main points, with a short title. (20 marks)

Which would you rather have, a dessert or a mouthwatering warm chocolate chip cookie? Chances are, the specific description of the cookie sounds more appealing than the general category of dessert.

Because specific descriptions are more appealing than general ones, specific temptations are also harder to overcome than general ones. Research suggests that if you sit in front of a cookie and think about how wonderfully delicious it will be as it melts in your mouth, you will have a harder time keeping yourself from eating it than if you just think of it as a food. So, if you are trying to avoid snacks or want to save your appetite for dinner, it is better to think about foods abstractly than specifically.

The great thing about this difference between thinking about things specifically and thinking about things abstractly is that it is under your control. That is, you can choose to think about the temptations in your life either as specific things you are trying to avoid or just as generic versions of a broad temptation.

The question is whether being good at shifting the way you think about the items in your world actually helps with your self-control. This was explored in a paper in the April, 2017 issue of the Journal of Personality and Social Psychology by Karen MacGregor, Jessica Carnevale, Nicole Dusthimer, and Kentaro Fujita.

In one study, they looked at people''s judgments of how helpful various statements were in controlling the number of cookies they eat during a taste test. Some of those statements were abstract (I will be evaluating cookies conscientiously), while others were specific (I will be crunching on cookies). Participants differed in whether they recognized that specific statements are less helpful in self-control than abstract statements.

There was also variation within this group in how concerned people were with dieting. Dieters are people who are focused on their self-control related to food. The researchers asked participants to report their height and weight and used that to calculate body mass index (BMI). Then, they correlated BMI with the degree to which participants recognized that abstract statements are helpful for self-control. The more that participants who care about diet recognize that abstract statements are helpful, the lower their BMI.

That is, participants who understand how to use abstract statements to control temptation are better at controlling temptation than those who don''t.

Across several other studies, the researchers used different measures of recognition of the value of abstract statements for self-control and looked both at dieting and studying as long-term goals. In each study, the people who know that abstract statements help with self-control were best at avoiding temptations.

Happily, this skill can be learned.

If you want to prevent short-term temptations from derailing important long-term goals, you can change the way you think about those temptations. Focusing on the specifics of those temptations - particularly their desirable characteristics - makes it harder to resist those temptations. Thinking about the temptations abstractly, though, makes them less likely to engage your motivation to act. And that helps you to continue to do things that will help you to achieve those long-term goals.', 'Title: Think Abstractly, Resist Temptation
Specific descriptions attract us more than general ones, so specific temptations are harder to resist. Imagining how delicious a particular cookie will taste makes it harder not to eat than thinking of it simply as food; anyone avoiding snacks should therefore think of food in general terms. Fortunately, we can choose how we think about temptations. A 2017 study by MacGregor, Fujita and colleagues asked whether knowing this improves self-control. Dieters who recognised that abstract statements help resist cookies had a lower body mass index, and in further studies on dieting and studying, people who understood the value of abstract thinking were best at avoiding temptations. This skill can be learned: dwelling on the attractive details of a temptation weakens our resistance, while thinking of it abstractly reduces its pull and helps us keep working towards our long-term goals. (about 140 words)', null, '[{"point": "Suitable short title", "marks": 2}, {"point": "Specific descriptions are more appealing, so specific temptations are harder to resist; thinking abstractly helps (cookie example)", "marks": 4}, {"point": "How we think about temptations is under our control; MacGregor, Fujita et al. (2017) tested whether knowing this helps self-control", "marks": 4}, {"point": "Findings: dieters who recognised the value of abstract statements had lower BMI; across studies (dieting, studying) such people resisted temptation best; the skill can be learned", "marks": 6}, {"point": "One paragraph, own words, within 150 words, correct language", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'precis-writing'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, B.Ed. Paper I (now Paper II) - English for General Graduates", "year": 2020, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'D1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'D1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Thought and content', 'Relevant, well-developed ideas with examples; answers the question.', 10.0, 1 from me_q where key = 'D1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Communicative competence and vocabulary', 'Clear organisation, coherence, apt and varied vocabulary.', 7.0, 2 from me_q where key = 'D1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Grammatical accuracy and variety', 'Accurate grammar, spelling, punctuation; varied sentences.', 3.0, 3 from me_q where key = 'D1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose the most suitable answer to complete the sentence: Although he earns a good salary, he is so ______ that he refuses to buy his children new school shoes.', null, '''Miserly'' means unwilling to spend money, which fits refusing to buy shoes despite a good salary; ''lavish'' and ''prodigal'' mean spending freely, ''magnanimous'' means generous.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'grammar-and-language'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'CN1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'lavish', false, 1), ('B', 'miserly', true, 2), ('C', 'prodigal', false, 3), ('D', 'magnanimous', false, 4)) as v(label, body, ok, pos) where me_q.key = 'CN1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose the correct form of the verb: "Each of the boys in the hostel (has/ have) his own locker."', null, '''Each'' is singular, even when followed by ''of the boys'': ''has''.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'grammar-and-language'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'CN2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'have', false, 1), ('B', 'were having', false, 2), ('C', 'has', true, 3), ('D', 'are having', false, 4)) as v(label, body, ok, pos) where me_q.key = 'CN2';
commit;
