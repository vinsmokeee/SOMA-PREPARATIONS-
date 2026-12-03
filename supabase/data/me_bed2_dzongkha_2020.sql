-- ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2020, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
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

In order to promote our National language, we should have Dzongkha as the medium of instructions in schools. Justify.', 'Outline (800-word essay):
Introduction - The Constitution names Dzongkha as the national language of Bhutan, yet in our schools almost every subject except Dzongkha is taught in English. If we truly want to promote Dzongkha, it must be used to teach, not only be taught.
Arguments - A language grows only when it is used every day for real purposes. If children learn History, Social Studies or Environmental Studies in Dzongkha, they will think, read and write in it fluently, and see it as a language of knowledge, not just a school subject. This protects our culture and identity, one of the pillars of GNH. Children also understand ideas more deeply in a language close to home. Demand for Dzongkha books, media and translators would rise, creating jobs and enriching the language.
Challenges - Dzongkha still lacks standard terms for many scientific and technical ideas; there are few textbooks and teachers trained to teach other subjects in it; and our students need strong English for higher studies abroad and the global economy.
Way forward - Begin with Dzongkha as the medium in the early grades and for subjects rooted in our culture, while keeping English strong as a subject; support the Dzongkha Development Commission to coin and spread terminology; train teachers and produce good materials step by step.
Conclusion - Making Dzongkha a medium of instruction, wisely and gradually, is the surest way to keep our national language alive and respected.', null, '[{"point": "Introduction: Dzongkha as the national language (Constitution, Article 1), English as the main medium of instruction today, and a clear stand", "marks": 4}, {"point": "Arguments for Dzongkha as the medium: daily use builds fluency and pride, preserves culture and identity (GNH), children learn concepts better in a familiar language, more Dzongkha materials and jobs would follow", "marks": 10}, {"point": "Challenges to address honestly: technical and scientific vocabulary, textbooks and trained teachers, English needed for higher studies and the global world", "marks": 8}, {"point": "Practical way forward: Dzongkha medium in early grades/ more subjects (e.g. History, Values), strong English as a subject, DDC terminology work, teacher training", "marks": 5}, {"point": "Conclusion", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'essay-writing'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 30,
    3240, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, B.Ed. Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2020, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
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
  values ('ME', 'essay', 'Write an essay in about 800 words on the following topic. (Assessed on thought and content development 15, communicative competence and vocabulary 10, grammatical accuracy and variety 5.) (30 marks)

With the development of online communication, people will always stay connected and never be alone. To what extent do you agree?', 'Outline (800-word essay):
Introduction - Messaging apps, video calls and social media let us reach anyone instantly. I agree only partly that this means we will always be connected and never alone.
Connection - Bhutanese families with members working or studying in Australia or elsewhere talk to them daily by video; friends share news instantly; people can ask for help in emergencies; online groups support patients, parents and learners; during the COVID-19 lockdowns work and school continued online.
Still alone - Being connected is not the same as being close. Many conversations online are brief and shallow; people scroll through others'' perfect lives and feel lonelier; families sit together but look at their phones; young people may have hundreds of online friends yet no one to confide in. Elderly people and those in remote villages without good internet or skills are left out. Heavy use can become addiction and lead to anxiety and isolation.
Judgement - Online communication gives us the means to stay connected, but whether we are alone depends on how we use it. It should support, not replace, face-to-face relationships: phone-free family time, visiting friends and neighbours, and taking part in community life.
Conclusion - Technology can link us across distance, but only real attention and care keep us from being alone.', null, '[{"point": "Introduction: growth of online communication (messaging apps, video calls, social media) and a clear stand on ''to what extent''", "marks": 4}, {"point": "Ways it keeps people connected: family members abroad, friends, quick help, communities and support groups, work and learning online", "marks": 8}, {"point": "Why people can still be alone: online contact is shallow, loneliness and isolation, comparison, less face-to-face time, the digital divide (elders, rural areas), addiction", "marks": 10}, {"point": "Balanced judgement and suggestions: use technology to support, not replace, real relationships", "marks": 5}, {"point": "Conclusion", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'essay-writing'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 30,
    3240, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, B.Ed. Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2020, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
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
  values ('ME', 'essay', 'Write an essay in about 800 words on the following topic. (Assessed on thought and content development 15, communicative competence and vocabulary 10, grammatical accuracy and variety 5.) (30 marks)

The concern of the youth going astray has long been discussed by the parents, the schools and the society at large. Given that this is a concern that affects the whole society and the nation at large, should there be an implementation of curfew laws for the youths to preserve them from going astray?', 'Outline (800-word essay):
Introduction - Parents, schools and society worry about young people drifting into drugs, alcohol, fights and crime, often late at night in towns. Some suggest a curfew for youths. In my view a curfew may help a little, but it cannot be the main answer.
For a curfew - Many incidents involving youth happen late at night; a curfew could reduce them, keep young people safer, and support parents who struggle to set limits. Some countries use youth curfews and report fewer night-time offences.
Against - A curfew limits the freedom of law-abiding young people, many of whom work or study late. It is hard to enforce fairly and may cause resentment toward the police. Most importantly, it does not address why youth go astray: unemployment, broken or busy families, peer pressure, boredom and easy access to alcohol and drugs. Problems may simply move indoors or to the daytime.
Better measures - Stronger parenting and family time; school guidance counsellors; youth centres, sports, arts and skills programmes; job and internship opportunities; community policing and awareness on drugs and alcohol; strict control of sale of alcohol to minors.
Conclusion - Instead of a blanket curfew, Bhutan should tackle the root causes together - families, schools, communities and government - so that young people choose the right path themselves.', null, '[{"point": "Introduction: youth problems (substance abuse, gangs, violence, late-night drinking) and a clear stand on curfew laws", "marks": 4}, {"point": "Arguments for a curfew: fewer late-night incidents and crimes, protection of young people, support for parents'' authority, examples of curfews elsewhere", "marks": 8}, {"point": "Arguments against/ limits: rights and freedom, hard to enforce fairly, does not touch root causes (unemployment, family problems, peer pressure, boredom), may push problems indoors or create resentment", "marks": 8}, {"point": "Better or complementary measures: parenting and family time, counselling, youth centres, sports and skills, jobs, community policing, awareness", "marks": 7}, {"point": "Conclusion", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'essay-writing'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 30,
    3240, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, B.Ed. Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2020, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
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

Reasons to Do Values Work in School

Even if you don''t give students opportunities to discuss their values, a school already has values in it. Creating a school program means identifying the most important areas of knowledge that students need to learn, and what gets deemed most important depends on values. Boards and departments of education, professional and parent associations, textbook and testing corporations, researchers and advocates, individual teachers and administrators - almost everyone makes pronouncements about what schools should do. These are values statements. Every unit you teach, every activity your students do, every book and poster and piece of furniture in your classroom already reflects someone''s values. Students should have a place at school where they can discover their own values, too.

Also, a growing body of evidence suggests that teaching students to notice how they treat themselves and their social environments - in social-emotional learning programs that sometimes include discussions of personal values - improves academic performance (Durlak, Weissberg, Dymnicki, Taylor, & Schellinger, 2011; Taylor, Oberle, Durlak, & Weissberg, 2017). But achievement is not our agenda here. Doing values work to boost achievement risks corrupting the work; it becomes a means to an end, rather than an end in itself. Worse, doing values work to boost achievement can create the mistaken belief that lower-achieving students have social-emotional deficits that schools need to fix. If we want to boost academic achievement, let''s focus on addressing systemic inequities, not fixing students.

Besides, we don''t see academic achievement as school''s ultimate purpose. Yes, our students need to acquire certain skills and understandings so they can go into the world ready for the next step in their journey, whether that''s more education or career. And then what? We believe that the purpose of school - the reason underlying all the time and effort we put into educating students - is so they can live productive, satisfying, world-bettering lives, not just after they finish school, but right now. The point of discovering and developing their values isn''t to help students achieve academically; rather, the point of their achieving academic skills and knowledge is to help them more effectively build meaningful lives.

In school, we orient students toward achievement - we score tests, fill out rubrics, level classes, and bestow honors distinctions. Even if we gamify achievement, awarding badges or tokens or a fantasy status like science sorcerer when students finish tasks or master skills, we still aim for them to get to the highest level and beat the game. And to do that, they need to follow instructions. They can''t win if they don''t play.

Meanwhile, we''ve rigged the game. Some students live in districts where each student receives a computer on day one, and others live in districts where the teacher needs to start a fundraising campaign to get books. Students have drastically different experiences depending on the color of their skin, the language their parents speak, their immigration status, their gender expression, any physical or mental disabilities, and a variety of other social categories. If school is a game, then some students start with all the cheat codes, while others start at level one on a device with a smashed screen.

Knowing all of this - that they''re playing a game and that the game is rigged - it makes perfect sense that students would look to beat, cheat, or abandon the game. What if we could teach our students to see school as more than just a game? What if students learned to approach school as an opportunity to live a meaningful life, instead of just a series of instructions to follow and levels to reach? That''s what values work is about.

Doing values work in school benefits students in four ways.

1. Connecting schoolwork to values makes the work more intrinsically satisfying.

2. Honoring students'' values can help create a more inclusive community.

3. Focusing on values as qualities of action creates opportunities for connection.

4. Having the ability to choose a values-guided life empowers students.

Connecting Schoolwork to Values Makes the Work More Intrinsically Satisfying

Most students want to do well and get the highest grades possible. Academic performance brings other things students want, such as recognition from the school, compliments from adults, approval from the teacher and family members, and perhaps access to special privileges and material things (as in, "You can have a new phone if you get straight As"). All of these are forms of extrinsic motivation. The students work for rewards they''ll get after achieving some result. The behaviors associated with learning - reading, listening to a classmate, taking notes, writing an essay, solving a problem, making a video, studying for a test, meeting with a teacher - are just means to getting the rewards. If they don''t get the rewards they want (they study but don''t get a good grade, for example), or if they discover they can get the rewards without doing the work (they get a good grade without studying, for example), they might stop bothering. But even when they get the rewards they want, they don''t necessarily find the work itself satisfying.

However, if students learn how their academic behaviors serve their values, they''ll find satisfaction in the behaviors themselves, regardless of the extrinsic rewards (Villatte et al., 2016). Rather than trying to motivate our students with reminders of good things that can happen if they do their work (or bad things that can happen if they don''t), we can help them notice how their actions serve their values.

Honoring Students'' Values Can Help Create a More Inclusive Community

Cultural biases define our notions of good behavior. For example, do we expect higher levels of self-awareness and social awareness from girls than boys? Do we honor the ways students with disabilities manage themselves and navigate social groups? When we imagine someone who makes responsible decisions, what kinds of decisions does that person make, what life and career path does that person end up having, and what color skin does that person have? When we look at the kinds of jobs a responsible decision maker might aspire to, what do the racial demographics in those positions look like? We might say we don''t have these biases, but what do our special needs referrals and discipline records say? What stories do our grades tell? Which students'' names do we hear, and in what contexts? Whose names are missing from our discussions?

When students learn to notice their values and choose behaviors based on those values, they get to define for themselves what constitutes good behavior. This is not to say we can''t have community rules and norms, or that dominant cultural biases don''t influence students just as they influence us. But if students define what''s important to them and decide how they want to approach their world, then their voices - and the process of honoring their voices - become part of our culture, too. When students have a voice at school, school becomes their community. Make no mistake, though: classroom teachers eliciting student voices is not a substitute for education leaders taking all students'' voices seriously and creating equitable and just school systems.

Focusing on Values as Qualities of Action Creates Opportunities for Connection

If two people search for what they have in common, they might find things they both like (favorite foods, shows, or sports), places they both go (a particular restaurant, park, or city), activities they both do (knitting, racing, or gaming), or topics they both discuss (politics, science, or fashion). Our access to things, places, activities, and even topics of interest often relates to our socioeconomic class, geographic origin, cultural background, and other aspects of our identities. If we only connect with people who share our interests, it makes us more likely to stay inside our social categories, spending time with people who identify in the same ways we do.

But what if we saw our values not as what we want from life (the things, places, activities, and topics that matter to us), but rather as how we want to live? Words that describe how we live - the qualities of our actions - are adverbs like compassionately, appreciatively, and generously. Unlike the things, places, activities, and topics that we get out of life, which are often mediated by our social groups, the qualities of our actions transcend the actions themselves. That is, there are many different ways to live, for example, compassionately, appreciatively, or generously. One student might live generously by reading to her brother who''s on the autism spectrum, while another might live generously by making sure his friends all have rides home after a party, and still another might live generously by cleaning up a park. If students think and talk about the qualities of action they want to bring to school - how they want to approach their learning, work, and relationships - they have a chance to notice and appreciate their diversity while also developing a sense of connection across their differences.

Being Able to Choose a Values-Guided Life Empowers Students

School is mandatory for students, but they get to choose how to approach their learning, their work, each other, and themselves. Students can choose to become curious about their own values. They can choose to make their values (and not someone else''s agenda) the reason for doing their schoolwork, and they can choose to create their own opportunities to enact their values at school. They can choose to open up to each other about their genuine values, instead of avoiding the vulnerability that comes with sharing what matters most. They can choose to serve their values even when it''s hard. They can choose to treat each other and themselves according to their values, rather than doing what feels good in the moment. We think the empowerment that comes from choosing what they want their lives to mean is enough of a reason for students to do values work at school.

Question I (15 x 1 = 15 marks). Write the letter of the correct answer, e.g. 16 (C).
1. (New question) According to the passage, which of these is given as an example of living generously? (A) Reading to a brother who is on the autism spectrum. (B) Getting straight As to earn a new phone. (C) Collecting badges for finishing tasks. (D) Spending time only with people who share our interests.
2. The point of students achieving academic skills and knowledge is to (A) help them get good jobs. (B) help improve their self esteem. (C) help them lead meaningful lives. (D) help them become good citizens.
3. When students define what is important to them and decide how they want to approach the world, what becomes part of our culture? (A) Student''s achievements (B) Student''s voices (C) Student''s rights (D) Student''s values
4. (New question) In the first paragraph, the writers call the pronouncements that almost everyone makes about what schools should do (A) values statements. (B) test results. (C) official laws. (D) research findings.
5. "....it becomes a means to an end, rather than an end in itself." This statement is used to emphasise the idea that doing values work to boost achievement (A) can fix students. (B) helps focus on systemic inequities. (C) risks corrupting the work. (D) should be the school''s agenda.
6. (New question) According to the passage, doing values work to boost achievement can create the mistaken belief that (A) lower-achieving students have social-emotional deficits that schools need to fix. (B) values cannot be taught in school. (C) teachers have no values of their own. (D) all students start school with the same chances.
7. Cultural biases hinder students from creating a more inclusive community. The writers put up a number of questions to make their points. These questions are ______. (A) literal (B) contradictory (C) cynical (D) rhetorical
8. The adverbs used to describe how the qualities of our actions transcend the actions themselves are (A) by living compassionately, appreciatively, or honestly. (B) by living compassionately, appreciatively, or generously. (C) by living compassionately, appreciatively, or authentically. (D) by living compassionately, appreciatively, or sincerely.
9. Class XI Arts students won the Inter-Class Debate. As a reward, they were taken for a fieldtrip to Paro Ta Dzong. This could be an example of (A) extrinsic motivation. (B) appropriate motivation. (C) inclusive motivation. (D) intrinsic motivation.
10. This passage highlights the fact that (A) academic achievement be completely ruled out since it corrupts the values work in schools. (B) academic achievement should take the backseat and more focus should be given to the values work. (C) academic achievement to be given more focus than the values work in school. (D) both academic achievement and values work be given equal importance.
11. "...they are playing a game and that game is rigged" In this statement, ''rigged'' means (A) called off. (B) wagered on. (C) betted on. (D) set up.
12. All of the options noted below are examples of extrinsic motivation, EXCEPT (A) Satisfaction in their behaviours. (B) Recognition from the school. (C) Approval from the teacher. (D) Access to special privileges and material things.
13. Values guided life empowers students when they choose to (A) follow someone else''s agenda. (B) avoid the vulnerability that comes with sharing. (C) do what feels good at the moment. (D) be their own values.
14. Students have a chance to notice and appreciate their diversity and develop a sense of connection across their differences, if (A) the teachers think and talk about the qualities of action they want to bring to school. (B) the parents think and talk about the qualities of action they want to bring to school. (C) they think and talk about the qualities of action they want to bring to school. (D) the schools think and talk about the qualities of action they want to bring to school.
15. The word vulnerability (last paragraph) means (A) immunity. (B) susceptibility. (C) invincibility. (D) indomitability. (15 marks)', 'Answers: 1 A, 2 C, 3 B, 4 A, 5 C, 6 A, 7 D, 8 B, 9 A, 10 B, 11 D, 12 A, 13 D, 14 C, 15 B
4: ''These are values statements.'' 9: the field trip is an outside reward for winning, so it is extrinsic. 12: satisfaction in the behaviour itself is intrinsic. 13: (A)-(C) are the opposite of what the passage says students can choose.', null, '[{"point": "1 A", "marks": 1}, {"point": "2 C", "marks": 1}, {"point": "3 B", "marks": 1}, {"point": "4 A", "marks": 1}, {"point": "5 C", "marks": 1}, {"point": "6 A", "marks": 1}, {"point": "7 D", "marks": 1}, {"point": "8 B", "marks": 1}, {"point": "9 A", "marks": 1}, {"point": "10 B", "marks": 1}, {"point": "11 D", "marks": 1}, {"point": "12 A", "marks": 1}, {"point": "13 D", "marks": 1}, {"point": "14 C", "marks": 1}, {"point": "15 B", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, B.Ed. Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2020, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-2-beddzo2020-cp', 1, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'B0', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'B0' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Thought and content', 'Relevant, well-developed ideas with examples; answers the question.', 8.0, 1 from me_q where key = 'B0';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Communicative competence and vocabulary', 'Clear organisation, coherence, apt and varied vocabulary.', 5.0, 2 from me_q where key = 'B0';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Grammatical accuracy and variety', 'Accurate grammar, spelling, punctuation; varied sentences.', 2.0, 3 from me_q where key = 'B0';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question II. 1) Why do the writers say that they don''t see academic achievement as school''s ultimate purpose? 2) According to the essay, how are students oriented towards achievement? (Questions 1 and 2 are joined.) (5 marks)', '1) The writers believe school exists so that students can live productive, satisfying and world-bettering lives, both now and after school. Skills and knowledge are needed for the next step, but they are only a means: the point of academic achievement is to help students build meaningful lives, so achievement cannot be the final goal. 2) Schools push students towards achievement by scoring tests, filling out rubrics, levelling (streaming) classes and giving honours; even ''gamified'' rewards such as badges, tokens or titles aim to make students reach the highest level and ''beat the game'', which they can do only by following instructions.', null, '[{"point": "Purpose of school: so students can live productive, satisfying, world-bettering lives now and later; academic skills are a means to build meaningful lives", "marks": 2.5}, {"point": "Oriented towards achievement by scoring tests, rubrics, levelling classes, honours, gamified badges/ tokens/ levels - students must follow instructions to ''win''", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, B.Ed. Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2020, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-2-beddzo2020-cp', 2, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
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
  values ('ME', 'passage', 'Question II. 3) "If school is a game, then some students start with all the cheat codes, while others start at level one on a device with a smashed screen." How is the given statement justified in the essay? (re-marked from 4 to 5 marks) (5 marks)', 'The writers say the school ''game'' is rigged, so students do not start equally. Some live in districts where every student gets a computer on the first day, while in others the teacher has to raise funds just to buy books. Students'' experiences also differ greatly because of the colour of their skin, the language their parents speak, their immigration status, gender expression, physical or mental disabilities and other social categories. So some begin with every advantage (''cheat codes''), while others start with almost nothing and with broken tools (''a smashed screen'').', null, '[{"point": "The game is ''rigged'': students do not start equal", "marks": 1}, {"point": "Unequal resources: some districts give each student a computer on day one, others need fundraising for books", "marks": 2}, {"point": "Unequal experiences by skin colour, parents'' language, immigration status, gender expression, disabilities and other social categories", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, B.Ed. Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2020, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-2-beddzo2020-cp', 3, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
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
  values ('ME', 'passage', 'Question II. 4) One of the benefits of doing values work in school is helping to create a more inclusive community. Think of an activity you can incorporate in your class room which supports the benefit mentioned above. (5 marks)', 'Activity: ''My values circle''. Each student writes on a card one value that matters to them (for example kindness, honesty, courage) and one way they want to show it in class this week. In small mixed groups, students share their cards and explain why the value matters to them, while others listen without judging. Each group then agrees on one or two class norms drawn from all their values, and these are put up on a ''Our class values'' wall, which we review every Friday. Every student, whatever their background, ability or language, has a voice in deciding what good behaviour means; students learn that classmates value similar qualities in different ways, which builds respect and connection and makes the class a community that includes everyone.', null, '[{"point": "A suitable, concrete classroom activity described (steps)", "marks": 2}, {"point": "How it lets students name and share their own values/ voices", "marks": 1.5}, {"point": "How it makes the class more inclusive (every voice heard, differences respected, connection)", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, B.Ed. Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2020, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-2-beddzo2020-cp', 4, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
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
  values ('ME', 'passage', 'Question II. 5) There are four benefits of doing values work in school according to the writers. Which one do you think is the most important one? Justify your choice with ONE reason. (re-marked from 3 to 5 marks) (5 marks)', 'I think the most important benefit is that choosing a values-guided life empowers students. School is compulsory, but students can still choose how they approach learning, each other and themselves. When they make their own values, not someone else''s agenda, the reason for their work, they keep working even when it is hard and treat others well without needing rewards. For example, a student who values helpfulness will help weaker classmates willingly rather than for marks. This empowerment stays with them for life, so it supports the other three benefits as well.', null, '[{"point": "One of the four benefits clearly chosen and explained", "marks": 2}, {"point": "A convincing reason, linked to the passage", "marks": 2}, {"point": "Example or link to the Bhutanese classroom", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, B.Ed. Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2020, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-2-beddzo2020-cp', 5, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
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
  values ('ME', 'mcq', '"What do you think? Where ______ we go on holiday - New York or Paris?"', null, '''Should'' is used to ask for advice or an opinion about what to do.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'language-and-grammar'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, B.Ed. Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2020, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C1-1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C1-1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'can', false, 1), ('B', 'should', true, 2), ('C', 'must', false, 3), ('D', 'would', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C1-1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'One would think that a considerable amount of money would change his mind, but the young man was rather determined about not selling his family home. What is the antonym of ''determined''?', null, 'Adamant, relentless and steadfast are near-synonyms of ''determined''; ''hesitant'' is the opposite.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'language-and-grammar'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, B.Ed. Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2020, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C1-2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C1-2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'adamant', false, 1), ('B', 'relentless', false, 2), ('C', 'hesitant', true, 3), ('D', 'steadfast', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C1-2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is correct?', null, '''You''re'' = ''you are'': ''You are next.''', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'language-and-grammar'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, B.Ed. Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2020, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C1-4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C1-4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The receptionist said, "Your next, Mr. Dorji."', false, 1), ('B', 'The receptionist said, "You''re next, Mr. Dorji."', true, 2), ('C', 'The receptionist said, "Yours next, Mr. Dorji."', false, 3), ('D', 'The receptionist said, "You next, Mr. Dorji."', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C1-4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Everyone admired the student''s brilliance. The underlined word ''brilliance'' is a/an', null, '''Brilliance'' names a quality, so it is an (abstract) noun.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'language-and-grammar'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, B.Ed. Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2020, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C1-5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C1-5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'adverb', false, 1), ('B', 'verb', false, 2), ('C', 'noun', true, 3), ('D', 'adjective', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C1-5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose the correct phrasal verb to complete the sentence: Her tendency to ______ in the middle of a conversation has always been annoying.', null, '''space out'' fits the meaning.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'language-and-grammar'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, B.Ed. Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2020, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C2-1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C2-1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'space out', true, 1), ('B', 'stay out', false, 2), ('C', 'stay off', false, 3), ('D', 'space up', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C2-1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose the correct phrasal verb to complete the sentence: You cannot ______ the fact that he did serve the organization diligently until that unfortunate incident.', null, '''rule out'' fits the meaning.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'language-and-grammar'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, B.Ed. Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2020, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C2-2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C2-2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'rule over', false, 1), ('B', 'rule away', false, 2), ('C', 'rule out', true, 3), ('D', 'rule off', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C2-2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose the correct phrasal verb to complete the sentence: Your examination is just around the corner so you better get serious about your studies and stop ______.', null, '''fooling around'' fits the meaning.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'language-and-grammar'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, B.Ed. Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2020, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C2-3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C2-3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'fooling around', true, 1), ('B', 'fooling over', false, 2), ('C', 'floating around', false, 3), ('D', 'floating about', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C2-3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose the correct phrasal verb to complete the sentence: Elon Musk had to decide ______ one of his companies. He decided not to give up both.', null, '''closing down'' fits the meaning.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'language-and-grammar'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, B.Ed. Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2020, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C2-4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C2-4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'closing off', false, 1), ('B', 'closing down', true, 2), ('C', 'closing over', false, 3), ('D', 'closing in', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C2-4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose the correct phrasal verb to complete the sentence: You were the last person I expected to ______.', null, '''bump into'' fits the meaning.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'language-and-grammar'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, B.Ed. Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2020, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C2-5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C2-5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'build into', false, 1), ('B', 'build up', false, 2), ('C', 'bump up', false, 3), ('D', 'bump into', true, 4)) as v(label, body, ok, pos) where me_q.key = 'C2-5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose the correct word (homophones) to complete the sentence: "It''s such a hassle for those who have to keep ______ their hair every other week."', null, '''dyeing'' is the word with the right meaning here; ''dying'' sounds the same but means something else.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'language-and-grammar'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, B.Ed. Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2020, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C3-1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C3-1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'dying', false, 1), ('B', 'dyed', false, 2), ('C', 'dieing', false, 3), ('D', 'dyeing', true, 4)) as v(label, body, ok, pos) where me_q.key = 'C3-1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose the correct word (homophones) to complete the sentence: "The instructor said, ''We will all gather in the auditorium at half ______ nine tomorrow morning.''"', null, '''past'' is the word with the right meaning here; ''passed'' sounds the same but means something else.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'language-and-grammar'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, B.Ed. Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2020, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C3-2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C3-2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'paste', false, 1), ('B', 'past', true, 2), ('C', 'passed', false, 3), ('D', 'pass', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C3-2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose the correct word (homophones) to complete the sentence: "The student was reminded that it was the ______ time he was failing to hand in his project."', null, '''fourth'' is the word with the right meaning here; ''forth'' sounds the same but means something else.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'language-and-grammar'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, B.Ed. Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2020, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C3-3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C3-3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'forth', false, 1), ('B', 'four', false, 2), ('C', 'fourth', true, 3), ('D', 'fore', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C3-3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose the correct word (homophones) to complete the sentence: "Sometimes he teaches me how to play a few ______ on the guitar."', null, '''chords'' is the word with the right meaning here; ''cords'' sounds the same but means something else.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'language-and-grammar'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, B.Ed. Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2020, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C3-4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C3-4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'chord''s', false, 1), ('B', 'cords''', false, 2), ('C', 'cords', false, 3), ('D', 'chords', true, 4)) as v(label, body, ok, pos) where me_q.key = 'C3-4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose the correct word (homophones) to complete the sentence: "The Women Association is going to organise a ______ to raise money for the victims of domestic violence."', null, '''fair'' is the word with the right meaning here; ''fare'' sounds the same but means something else.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'language-and-grammar'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, B.Ed. Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2020, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C3-5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C3-5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'fair', true, 1), ('B', 'fear', false, 2), ('C', 'fir', false, 3), ('D', 'fare', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C3-5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'descriptive', 'Read the information given below carefully and write a précis in not more than 100 words: in one paragraph, including the main points, with a short title. (20 marks)

As a parent you have a big job. You''re the one who helps your children grow up to feel a sense of belonging and connection to the family. You teach your children social and life skills. You help your children feel loved. You find ways to ensure that your children feel special, unique, and important. You keep your children safe.

How do you do that? With discipline. Perhaps you think of "discipline" as a means of control through punishment, but Positive Discipline is not about punishment or control. Rather it is about instructing, educating, preparing, training, regulating, skill building, and focusing on solutions. Positive Discipline is constructive, encouraging, affirming, helpful, loving, and optimistic. As children don''t come with directions, parents need to find an approach that gives them a sense of confidence.

Positive Discipline begins at birth and lasts a lifetime. That''s right, it''s never too early or too late to use Positive Discipline, because it is based on mutually respectful relationships in which you respect your child and you respect yourself. If parenting advice focuses only on the needs of the child and not the needs of the adults, it isn''t mutually respectful. That kind of parenting encourages dependence and a lack of courage. If parenting advice focuses only on the needs of the adult and not the needs of the children, that''s also not mutually respectful -it encourages submission, fear, and rebellion.

With Positive Discipline, the emphasis is on a balance of firmness and kindness, and on providing respect for both adults and children. Positive Discipline, because it is neither permissive nor punitive, brings hope, increased skills, and love to your family.', 'Title: Positive Discipline
Parents must help children feel they belong, are loved, special and safe, and teach them social and life skills. They do this through discipline, but Positive Discipline is not punishment or control. It means teaching, training, building skills and finding solutions in an encouraging, loving way. It can begin at birth and last a lifetime because it rests on mutual respect. Advice that serves only the child breeds dependence, while advice that serves only the adult breeds fear, submission and rebellion. By balancing firmness with kindness, being neither permissive nor punitive, Positive Discipline brings hope, skills and love to families. (100 words)', null, '[{"point": "Suitable short title", "marks": 2}, {"point": "Parents'' big job: belonging, social and life skills, love, feeling special, safety - done through discipline", "marks": 4}, {"point": "Positive Discipline is not punishment or control but teaching, training, skill building and solutions; encouraging and loving", "marks": 5}, {"point": "Lifelong, based on mutual respect: child-only focus breeds dependence; adult-only focus breeds submission, fear, rebellion; balance of firmness and kindness, neither permissive nor punitive, brings hope, skills and love", "marks": 5}, {"point": "One paragraph, own words, within 100 words, correct language", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'precis-writing'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, B.Ed. Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2020, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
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
  values ('ME', 'mcq', 'By the time we reached the station, the train ______.', null, 'An action completed before another past action (''reached'') takes the past perfect: ''had left''.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'language-and-grammar'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'CN1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'had left', true, 1), ('B', 'left', false, 2), ('C', 'leaves', false, 3), ('D', 'has left', false, 4)) as v(label, body, ok, pos) where me_q.key = 'CN1';
commit;
