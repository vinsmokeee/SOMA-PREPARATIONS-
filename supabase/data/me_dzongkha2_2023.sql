-- ME Paper II (Dzongkha category): BCSE 2023, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language-current-affairs'), 'comprehension', 'Comprehension' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language-current-affairs'), 'current-affairs-bhutan', 'Current affairs: Bhutan' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language-current-affairs'), 'current-affairs-bhutan-government', 'Current affairs: Bhutan government' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language-current-affairs'), 'current-affairs-constitution-of-bhutan', 'Current affairs: Constitution of Bhutan' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language-current-affairs'), 'current-affairs-books', 'Current affairs: books' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language-current-affairs'), 'current-affairs-environment', 'Current affairs: environment' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language-current-affairs'), 'current-affairs-leadership', 'Current affairs: leadership' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language-current-affairs'), 'current-affairs-quotations', 'Current affairs: quotations' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language-current-affairs'), 'current-affairs-world', 'Current affairs: world' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language-current-affairs'), 'essay-culture-and-festivals', 'Essay: culture and festivals' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language-current-affairs'), 'essay-sport-and-international-events', 'Essay: sport and international events' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language-current-affairs'), 'letter-writing-formal-letters', 'Letter writing: formal letters' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language-current-affairs'), 'translation-dzongkha-to-english', 'Translation: Dzongkha to English' on conflict (subject_id, slug) do nothing;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'essay', 'Write an essay of about 300-350 words on the following topic.
(You will be awarded marks for your knowledge on the subject, analytical ability, orderly and coherent presentation of ideas, appropriate use of style, and accuracy of spelling, punctuation and grammar)

What are the factors contributing to the decline or disappearance of traditional festivals and celebrations in Bhutan? How can Bhutan preserve and safeguard these cultural traditions for future generations? (25 marks)', 'Model outline (about 300-350 words in the answer):

Introduction: Bhutan''s festivals - tshechus, local rituals (bonko, lochoe, kharphu), seasonal celebrations - are living expressions of faith, community and identity. Yet many village festivals are shrinking or disappearing.

Factors:
1. Rural-urban migration and overseas migration leave villages with few people; gungtong households cannot host rituals or contribute.
2. Modern lifestyles, office hours and school calendars leave little time for long community celebrations.
3. Television, the internet and foreign entertainment attract the young more than traditional songs and dances.
4. Fewer young people learn the rituals, mask dances, songs and the knowledge of ritual specialists (pawo, pamo, lay priests).
5. Rising costs of offerings and food, and the decline of community contributions and labour.

Preservation:
1. Document festivals - texts, songs, dances and their meaning - through the Department of Culture, the National Library and researchers.
2. Teach them in schools through culture clubs and extracurricular programmes, and invite elders to teach.
3. Support communities and local governments with small grants and recognition for performers and ritual specialists.
4. Encourage youth and people living in towns or abroad to return for village festivals; use social media to share and promote them.
5. Promote responsible cultural tourism that brings income without turning sacred events into shows.
6. Uphold Article 4 of the Constitution, which makes preserving culture a duty of the State, and the GNH pillar of cultural preservation.

Conclusion: festivals are not museum pieces; they survive when people practise them. With the State, communities, schools and the young working together, Bhutan can carry these traditions forward for future generations.', null, '[{"point": "Factors: rural-urban migration and gungtong (no one left to organise village festivals), modern lifestyle and busy work schedules, influence of media and foreign culture, cost of rituals, fewer young people learning songs, dances and rituals, decline of community labour and contributions", "marks": 8}, {"point": "Ways to preserve: documentation and teaching in schools, support to communities and local governments, involvement of youth and the diaspora, cultural tourism that respects authenticity, recognition of performers and ritual specialists, use of media to share traditions", "marks": 8}, {"point": "Analysis and Bhutanese examples (local festivals such as Ha Lhakhang Karpo, Ura Yakchoe, village rituals; role of GNH and the Constitution''s Article 4 on culture)", "marks": 5}, {"point": "Organisation (introduction, body, conclusion) and language accuracy within 300-350 words", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'essay-culture-and-festivals'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 25,
    2700, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Dzongkha category, Paper II", "year": 2023, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'E1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'E1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and analysis', 'Relevant, well-developed points that answer exactly what is asked.', 10.0, 1 from me_q where key = 'E1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Orderly, coherent presentation; correct format for letters; paragraphs.', 6.0, 2 from me_q where key = 'E1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language accuracy', 'Grammar, spelling, punctuation and appropriate vocabulary.', 9.0, 3 from me_q where key = 'E1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'essay', 'Write an essay of about 300-350 words on the following topic.
(You will be awarded marks for your knowledge on the subject, analytical ability, orderly and coherent presentation of ideas, appropriate use of style, and accuracy of spelling, punctuation and grammar)

"Bhutan made a notable success by securing the championship title in the fiercely contested Five Nations Championship by the Bhutan Basketball team"
Some people think that Bhutan should intensify its effort to engage in international events as it can bring nations together while others think that they are waste of money as the money could be spent elsewhere in more important issues. Discuss on both these views and give your own opinion. (25 marks)', 'Model outline:

Introduction: Bhutan''s victory in the Five Nations basketball championship made the nation proud and revived the debate on whether a small country should spend on international events.

Why Bhutan should engage more:
1. Sport and international events bring nations together; they build friendship and goodwill, a form of soft diplomacy for a small country.
2. Success creates national pride and unity across regions and generations.
3. Young athletes gain exposure, experience and motivation; children see role models and take up sports, which promotes healthy lifestyles and reduces substance abuse.
4. Events raise Bhutan''s visibility and can promote tourism and investment.

Why some see it as a waste:
1. Travel, training and hosting are expensive for a country with a tight budget.
2. Health, education, jobs and climate adaptation are more urgent needs.
3. Benefits reach only a few athletes and officials, and results in many events are poor.

My opinion: participation is worth it if it is planned wisely. Bhutan should take part selectively in events where it can compete and learn, seek sponsorship from the private sector and partners, and invest first in grassroots sport and facilities in schools and dzongkhags. Sport also supports the GNH goals of health and community vitality, so it is not a luxury but an investment in people - provided money is spent transparently and with clear goals.

Conclusion: international events can bring nations and citizens together; the aim should be smart, accountable participation, not either spending lavishly or staying away.', null, '[{"point": "Arguments for participation: friendship and diplomacy among nations, national pride and unity, exposure and motivation for youth, healthy lifestyles, tourism and visibility for Bhutan; example of the basketball title", "marks": 8}, {"point": "Arguments against: cost to a small economy with limited budget, other priorities (health, education, jobs), poor results in some events, benefits reach few people", "marks": 8}, {"point": "Own clear opinion with reasons and suggestions (selective participation, sponsorship, invest in grassroots sport)", "marks": 5}, {"point": "Organisation and language accuracy within 300-350 words", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'essay-sport-and-international-events'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 25,
    2700, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Dzongkha category, Paper II", "year": 2023, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'E2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'E2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and analysis', 'Relevant, well-developed points that answer exactly what is asked.', 10.0, 1 from me_q where key = 'E2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Orderly, coherent presentation; correct format for letters; paragraphs.', 6.0, 2 from me_q where key = 'E2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language accuracy', 'Grammar, spelling, punctuation and appropriate vocabulary.', 9.0, 3 from me_q where key = 'E2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'Write a letter of at least 150 words on the following situation.

You are Tshering, studying at Sherubtse College, Trashigang. Write a letter addressed to Dasho Dzongda, Trashigang, urging him/her to take specific actions to combat environmental challenges in your community. Choose an environmental problem that is prevalent in your area and propose practical and feasible solutions that can make a positive impact. (20 marks)', 'Tshering
Sherubtse College
Kanglung, Trashigang
(Date)

Dasho Dzongda
Trashigang Dzongkhag Administration
Trashigang

Subject: Request for action on waste pollution in Kanglung and along the highway

Respected Dasho,

I am a student of Sherubtse College and would like to draw your kind attention to the growing problem of waste in our community. Plastic bottles, wrappers and household waste are dumped along the highway, in drains and in the streams below Kanglung town. During the monsoon, the waste blocks drains, causes flooding of the road and is washed into the Gamri Chhu. Stray dogs scatter garbage, and the smell and flies affect the health of residents and students.

I humbly propose the following steps:
1. Regular waste collection on fixed days in Kanglung and nearby villages, with separate bins for wet and dry waste.
2. Enforcement of the Waste Prevention and Management Regulation with fines for littering, and signboards at dumping spots.
3. A community clean-up campaign once a month involving the college, schools, De-suups and the gewog.
4. Support for a small recycling and composting centre run by local youth.
5. Awareness programmes for shopkeepers to reduce plastic bags.

Our college clubs are ready to volunteer. I am confident that with your guidance, our community can become clean and green.

Thank you.

Yours faithfully,
(Signature)
Tshering', null, '[{"point": "Correct formal letter format: sender''s address and date, recipient (Dasho Dzongda, Trashigang Dzongkhag Administration), subject line, salutation, closing and signature", "marks": 5}, {"point": "A clear environmental problem in the area described with its effects (e.g. waste and plastic along roads and the Gamri Chhu, forest fires, water shortage, landslides)", "marks": 5}, {"point": "Practical, feasible solutions with roles for the dzongkhag, gewogs, schools and community", "marks": 6}, {"point": "Polite, persuasive tone; correct language; at least 150 words", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'letter-writing-formal-letters'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Dzongkha category, Paper II", "year": 2023, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'L1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'L1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and analysis', 'Relevant, well-developed points that answer exactly what is asked.', 8.0, 1 from me_q where key = 'L1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Orderly, coherent presentation; correct format for letters; paragraphs.', 5.0, 2 from me_q where key = 'L1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language accuracy', 'Grammar, spelling, punctuation and appropriate vocabulary.', 7.0, 3 from me_q where key = 'L1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'Write a letter of at least 150 words on the following situation.

You are Norbu Thayee, the School Captain of Meto High School, Thimphu. You intend to organize an annual cultural tour for a team of student leaders to visit the National Museum, Ta-Dzong Paro. Write a letter to the Director, National Museum, Paro seeking approval for the visit. Clearly state the purpose of the tour, the required assistance from the museum staff, and the number of participants who will be taking part in the visit. (20 marks)', 'Norbu Thayee
School Captain
Meto High School
Thimphu
(Date)

The Director
National Museum of Bhutan
Ta Dzong, Paro

Subject: Request for approval of a cultural visit by student leaders

Respected Sir/Madam,

On behalf of Meto High School, I am writing to seek your kind approval for our annual cultural tour to the National Museum, Ta Dzong, Paro, on (date), from 10 a.m. to 1 p.m.

The purpose of the tour is to help our student leaders learn about Bhutan''s history, religion, art and heritage, so that they can promote our culture and values among other students. The visit is part of our leadership programme approved by the Principal.

A total of 30 participants will take part: 26 student leaders from Classes IX to XII and 4 teachers who will supervise them.

We would be grateful for the following assistance:
1. A museum guide to take us through the galleries and explain the exhibits.
2. A short briefing on the history of Ta Dzong and the importance of preserving heritage.
3. Guidance on museum rules, including photography.

We assure you that our students will maintain discipline, follow the rules and respect the exhibits. Kindly let us know if any fee or form is required.

Thank you for your kind consideration.

Yours faithfully,
(Signature)
Norbu Thayee
School Captain, Meto High School', null, '[{"point": "Correct formal letter format: sender''s address and date, recipient (The Director, National Museum of Bhutan, Ta Dzong, Paro), subject line, salutation, closing and signature", "marks": 5}, {"point": "Purpose of the tour clearly stated (learning about Bhutan''s history, art and heritage; leadership and cultural awareness)", "marks": 5}, {"point": "Details: date and time, number of participants (students and teachers), assistance requested (guide, briefing, permission, any fee waiver), assurance of discipline", "marks": 6}, {"point": "Polite tone, correct language, at least 150 words", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'letter-writing-formal-letters'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Dzongkha category, Paper II", "year": 2023, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'L2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'L2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and analysis', 'Relevant, well-developed points that answer exactly what is asked.', 8.0, 1 from me_q where key = 'L2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Orderly, coherent presentation; correct format for letters; paragraphs.', 5.0, 2 from me_q where key = 'L2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language accuracy', 'Grammar, spelling, punctuation and appropriate vocabulary.', 7.0, 3 from me_q where key = 'L2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Read the passage below and then answer the questions that follow.
(Marks will be awarded for your ability to understand, analyze and express thoughts clearly)

The Nature of Resilience

The research on resilience, drawing from sources such as studies on school effectiveness as well as ethnographic investigations that incorporate the perspectives of youth, families, and teachers highlights certain aspects of family, school, and community environments that can counteract anticipated negative outcomes. These factors, often referred to as "protective factors" or "protective processes," can be categorized into three main groups:

CARING RELATIONSHIPS

The presence of at least one caring person - someone who conveys an attitude of compassion, who understands that no matter how awful a child behave, will understand that the child is doing the best he or she can give his or her experience to provide support for healthy development and learning. Werner and Smith''s (1989) study, covering more than 40 years, found that, among the most frequently encountered positive role models in the lives of resilient children, outside of the family circle, was a favorite teacher who was not just an instructor for academic skills for the youngsters but also a confident and positive model for personal identification. Furthermore, as the research of Noddings (1988) has articulated, a caring relationship with a teacher gives youth the motivation for wanting to succeed: "At a time when the traditional structures of caring have deteriorated, schools must become places where teachers and students live together, talk with each other, take delight in each other''s company. It is obvious that children will work harder and do things - for people they love and trust." Even beyond the teacher-student relationship, creating a schoolwide ethos of caring creates the opportunities for caring student-to-student, teacher-to-teacher, and teacher-to-parent relationships. An ethic of caring is obviously not a "program" or "strategy" per se, but rather a way of being in the world, a way of relating to youth, their families, and each other that conveys compassion, understanding, respect, and interest. It is also the wellspring from which flow the two other protective factors.

HIGH EXPECTATIONS

Research has indicated that schools that establish high expectations for all youth--and give them the support necessary to achieve them--have high rates of academic success. They also have lower rates of problem behaviors such as dropping out, drug abuse, teen pregnancy, and delinquency than other schools (Rutter et al., 1979). The conveying of positive and high expectations in a classroom and school occurs at several levels. The most obvious and powerful is at the relationship level in which the teacher and other school staff communicate the message that the student has everything he or she needs to be successful. As Tracy Kidder (1990) writes, "For children who are used to thinking of themselves as stupid or not worth talking to, a good teacher can provide an astonishing revelation. A good teacher can give a child at least a chance to feel. She thinks I''m worth something; may be I am''." Through relationships that convey high expectations, students learn to believe in themselves and in their futures, developing the critical resilience traits of self-esteem, self-efficacy, autonomy, and optimism. Schools also communicate expectations in the way they are structured and organized. The curriculum that supports resilience respects the way humans learn. Such a curriculum is thematic, experiential, challenging, comprehensive, and inclusive of multiple perspectives especially those of silenced groups. Instruction that supports resilience focuses on a broad range of learning styles; builds from perceptions of student strengths, interests, and experience; and is participatory and facilitative, creating ongoing opportunities for self-reflection, critical inquiry, problem solving, and dialogue. Grouping practices that support resilience promote heterogeneity and inclusion, cooperation, shared responsibility, and a sense of belonging. And, lastly, evaluation that supports resilience focuses on multiple intelligences, utilizes authentic assessments, and fosters self-reflection.

OPPORTUNITIES FOR PARTICIPATION

Providing youth with opportunities for meaningful involvement and responsibility within the school is a natural outcome in schools that have high expectations. Participation, like caring and respect, is a fundamental human need. Several educational reformers believe that when schools ignore these basic needs of both students and teachers, schools become alienating places (Sarason, 1990). On the other hand, certain practices provide youth with opportunities to give their gifts back to the school community and do indeed foster all the traits of resilience. These practices include asking questions that encourage critical thinking and dialogue (especially around current social issues), making learning more hands-on, involving students in curriculum planning, using participatory evaluation strategies, letting students create the governing rules of the classroom, and employing cooperative approaches (such as cooperative learning, peer helping, cross-age mentoring, and community service).

Question A (5 x 1 = 5 marks)
Answer the following questions by writing the correct option against each question number, for example 6 (d).

1. According to the passage, what role does a teacher play in fostering resilience in students?
a) An architect of a robust teacher-student bond  b) A provider of academic resources and support  c) A trusted mentor and archetype for self-identification  d) A facilitator of potentials and possibilities for children

2. Schools can convey high expectations that can contribute to resilience among students by
a) enforcing stringent rules and regulations  b) creating a competitive learning environment  c) establishing relationships that convey a sense of worth  d) offering excessive rewards for academic accomplishments

3. The inclusion of Tracy Kidder''s quote within paragraph 3 serves to underscore the idea that an effective teacher possesses the ability to
a) disrupt children''s negative self-perception and assumptions  b) impart the idea of susceptibility to self-doubt and aggression  c) support children to recognize their potential to grow and progress  d) dissuade children to pursue advanced academic success and progress

4. How does a curriculum that supports resilience respect the way human learn?
a) By offering restricted opportunities for children to learn in the school  b) By making children and teacher take delights in each other''s company  c) By incorporating various perspectives, including those of marginalized groups  d) By focusing on specific learning styles to help acquire the intended knowledge

5. Under what circumstances does a school environment tend to foster feelings of alienation?
a) When the teachers and students'' basic needs are ignored  b) When students and teachers are engaged in participatory activities  c) When school fail to establish high expectations for their performance  d) When schools prioritize the fundamental needs of students and teachers', '1 (c)  2 (c)  3 (a)  4 (c)  5 (a)

1: the favourite teacher was "not just an instructor for academic skills ... but also a confident and positive model for personal identification".
2: teachers "communicate the message that the student has everything he or she needs to be successful" - relationships that convey worth.
3: for children "used to thinking of themselves as stupid", a good teacher provides "an astonishing revelation" - it overturns their negative self-image (option (c) is also defensible).
4: the curriculum is "inclusive of multiple perspectives especially those of silenced groups".
5: "when schools ignore these basic needs of both students and teachers, schools become alienating places".', null, '[{"point": "1 (c)", "marks": 1}, {"point": "2 (c)", "marks": 1}, {"point": "3 (a) - (c) also accepted", "marks": 1}, {"point": "4 (c)", "marks": 1}, {"point": "5 (a)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Item 3: option (a) is the closest to the passage, but (c) is also defensible - accept either."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Dzongkha category, Paper II", "year": 2023, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, 'me-dzongkha-2-2023b1-s3-cp', 1, null, null, null, null)
  returning id
)
insert into me_q select 'S3A', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'S3A' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and analysis', 'Relevant, well-developed points that answer exactly what is asked.', 2.0, 1 from me_q where key = 'S3A';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Orderly, coherent presentation; correct format for letters; paragraphs.', 1.0, 2 from me_q where key = 'S3A';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language accuracy', 'Grammar, spelling, punctuation and appropriate vocabulary.', 2.0, 3 from me_q where key = 'S3A';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question B (5 marks)
Discuss the significance of conveying high expectations in a school''s classroom and organizational structure for fostering resilience. How do these expectations contribute to the development of key resilience traits among students?', 'According to the passage, schools that set high expectations for all students - and give the support to meet them - have higher academic success and lower rates of dropping out, drug abuse, teen pregnancy and delinquency. Expectations are conveyed at two levels. In relationships, teachers tell students that they have everything they need to succeed; as Tracy Kidder notes, this can change a child who thinks he is stupid into one who believes "maybe I am" worth something. In the structure of the school, a thematic, experiential, challenging and inclusive curriculum, participatory teaching that builds on students'' strengths, cooperative grouping and evaluation based on multiple intelligences all show respect for students'' abilities.
Through these expectations students learn to believe in themselves and their futures, developing the key resilience traits of self-esteem, self-efficacy, autonomy and optimism.', null, '[{"point": "Significance from the passage: higher academic success and lower dropping out, drug abuse, teen pregnancy and delinquency; expectations conveyed through relationships and through structure (curriculum, instruction, grouping, evaluation)", "marks": 3}, {"point": "Traits developed: students believe in themselves and their futures - self-esteem, self-efficacy, autonomy and optimism", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Dzongkha category, Paper II", "year": 2023, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, 'me-dzongkha-2-2023b1-s3-cp', 2, null, null, null, null)
  returning id
)
insert into me_q select 'S3B', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'S3B' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and analysis', 'Relevant, well-developed points that answer exactly what is asked.', 2.0, 1 from me_q where key = 'S3B';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Orderly, coherent presentation; correct format for letters; paragraphs.', 1.0, 2 from me_q where key = 'S3B';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language accuracy', 'Grammar, spelling, punctuation and appropriate vocabulary.', 2.0, 3 from me_q where key = 'S3B';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question C (5 marks)
What are some possible obstacles that might hinder the effective implementation of the three protective factors as strategies to foster resilience within Bhutanese schools?', 'Several obstacles could make it hard to apply caring relationships, high expectations and participation in Bhutanese schools:
1. Large classes and heavy workloads: teachers handle many students, extra duties and paperwork, leaving little time for individual care; recent teacher attrition has made this worse.
2. Exam-oriented system: pressure to complete the syllabus and produce results can push teachers towards rote learning and labelling weak students, lowering expectations for some.
3. Limited counselling and support services, especially in remote schools.
4. Rigid curriculum and timetable, and limited resources, materials and ICT in rural schools, which restrict experiential and participatory learning.
5. Cultural hierarchy: students may hesitate to question teachers or take part in planning and rule-making.
6. Weak family involvement: parents working far away or abroad, broken families, or parents unaware of how to support learning.
Addressing these requires smaller classes, teacher support, counselling, and a culture that values every child.', null, '[{"point": "Obstacles to caring relationships and high expectations: large classes, heavy teacher workload and attrition, exam-oriented system, limited counselling, low expectations of some students", "marks": 3}, {"point": "Obstacles to participation and others: rigid curriculum and time, limited resources in remote schools, cultural hierarchy discouraging student voice, weak parental involvement, migration of parents; some realistic Bhutanese examples", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Dzongkha category, Paper II", "year": 2023, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, 'me-dzongkha-2-2023b1-s3-cp', 3, null, null, null, null)
  returning id
)
insert into me_q select 'S3C', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'S3C' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and analysis', 'Relevant, well-developed points that answer exactly what is asked.', 2.0, 1 from me_q where key = 'S3C';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Orderly, coherent presentation; correct format for letters; paragraphs.', 1.0, 2 from me_q where key = 'S3C';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language accuracy', 'Grammar, spelling, punctuation and appropriate vocabulary.', 2.0, 3 from me_q where key = 'S3C';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question D (5 marks)
In addition to the three protective factors mentioned, what other elements or factors contribute significantly to the development of resilience in children?', 'Besides caring relationships, high expectations and opportunities for participation, other factors also build resilience in children:
1. A stable, supportive family: warm parenting, routines and parents who listen give children security.
2. Positive peers and community: friends, neighbours, monks, sports coaches and youth groups provide belonging and role models.
3. Good health and nutrition, adequate sleep and physical activity, which help children cope with stress.
4. Life skills and emotional intelligence: problem solving, self-control, communication and coping skills taught at home and school.
5. Values, faith and a sense of purpose: Buddhist teachings on impermanence, compassion and patience, and a feeling of contributing to others.
6. Safe environments free from violence, abuse and substance use, with access to counselling when needed.
7. Opportunities to succeed in sport, arts and community service, which build confidence.', null, '[{"point": "At least three relevant factors beyond the passage, e.g. supportive family and stable home, community and peer support, good health and nutrition, life skills and emotional regulation, faith/ values and sense of purpose, safe environment, positive role models, opportunities in sport and arts", "marks": 3}, {"point": "Brief explanation of how each builds resilience", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Dzongkha category, Paper II", "year": 2023, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, 'me-dzongkha-2-2023b1-s3-cp', 4, null, null, null, null)
  returning id
)
insert into me_q select 'S3D', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'S3D' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and analysis', 'Relevant, well-developed points that answer exactly what is asked.', 2.0, 1 from me_q where key = 'S3D';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Orderly, coherent presentation; correct format for letters; paragraphs.', 1.0, 2 from me_q where key = 'S3D';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language accuracy', 'Grammar, spelling, punctuation and appropriate vocabulary.', 2.0, 3 from me_q where key = 'S3D';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'translation', 'Read the following passage carefully and translate it into English.
(Marks will be awarded for clarity in expression, accuracy and completeness in translation and correctness of spelling, grammar and punctuation) (25 marks)

འབྲུག་རྒྱལ་ཁབ་འདི་ ལྟ་བཤལ་ས་ཁོངས་སྦེ་ཚོང་འབྲེལ་འཐབ་ནིའི་ཐབས་ལམ་གསར་བཙུགས།

༉ ལྟ་བཤལ་ལས་ཁུངས་ཀྱིས་འབྲུག་རྒྱལ་ཁབ་འདི་ལྟ་བཤལ་གྱི་ས་ཁོངས་ཅིག་སྦེ་ ཚོང་འབྲེལ་འཐབ་ནི་དང་མིང་གཏམ་ཡར་དྲག་གཏང་ནིའི་ལྷན་ཐབས་འབད་འདོད་ཡོད་མི་རྒྱལ་སྤྱི་ལྟ་སྐོར་ལས་སྡེ་ཚུ་གི་དོན་ལུ་ གོམས་འདྲིས་ལྟ་སྐོར་ལས་རིམ་ཅིག་ དུས་ཅི་སྤྱི་ཟླ་ ༦ པའི་ཚེས་ ༡ ལས་འགོ་བཙུགས་ནུག།

ལས་རིམ་དེ་གི་ཐོག་ལས་ ད་རེས་རྒྱལ་ཁབ་ནང་རྒྱ་གར་ལས་ལྟ་བཤལ་ལས་སྡེའི་ངོ་ཚབ་ ༤༢ ལྷོད་དེ་ཡོདཔ་ད་ སྡེ་ཚན་འདི་ འབྲུག་གི་ལྟ་བཤལ་ལས་སྡེ་༢ ཀྱིས་འགོ་འདྲེན་འཐབ་སྟེ་གོམས་འདྲིས་ལྟ་སྐོར་ལུ་འོང་ཡོདཔ་ཨིན་པས། ལས་སྡེའི་ངོ་ཚབ་ཚུ་གིས་ རྒྱལ་ཁབ་ནང་ཡོད་མི་ཟ་ཁང་དང་ལྟ་བཤལ་ས་ཁོངས་ཚུ་ནང་ ལྟ་སྐོར་འབད་ཞིནམ་ལས་ ཁོང་གི་ཚོང་མགྲོན་པ་ཚུ་ལུ་འབྲུག་གི་སྐོར་ལས་ ངོ་སྤྲོད་འབད་དེ་ལྟ་སྐོར་ལུ་འོང་དགོ་པའི་སེམས་ཤུགས་བསྐྱེད་འོང་ཟེར་ ལྟ་བཤལ་ལས་སྡེ་ཅིག་གི་མདོ་ཆེན་གྱིས་བཤདཔ་ཨིན་པས། སྡེ་ཚན་གྱི་འགོ་ཁྲིདཔ་ ར་ཇེསི་བི་བི་རའི་གིས་སླབ་མིའི་ནང་ ཁོ་གིས་འབྲུག་རྒྱལ་ཁབ་ནང་ལྟ་སྐོར་ལུ་འོང་དགོ་པའི་སྐོར་ སྤྱི་ལོ་ ༢༠༠༦ལས་ར་ ཚོང་མགྲོན་པ་ཚུ་ལུ་སེམས་ཤུགས་བསྐྱེད་བཞིན་དུ་ཡོད་པའི་ཁར་ ལོ་བསྟར་བཞིན་དུ་ལྟ་བཤལཔ་༡,༢༠༠ ལས་ ༡,༥༠༠ གི་བར་ན་ འབྲུག་ལུ་གཏང་དོ་ཟེར་ཨིན་པས། ལྟ་བཤལ་ལས་ཁུངས་ཀྱིས་ རྒྱལ་སྤྱི་ལྟ་བཤལ་ལས་སྡེ་ཚུ་ལུ་ རྐྱངམ་གཅིག་མེན་པར་ རྒྱལ་སྤྱིའི་བརྡ་བརྒྱུད་ལས་ཁང་གི་བརྡ་བརྒྱུདཔ་ཚུ་གི་དོན་ལས་ཡང་ ལྟ་སྐོར་ལས་རིམ་འགོ་བཙུགས་ནུག། གོམས་འདྲིས་ལྟ་སྐོར་ནང་འོང་མི་ཚུ་གིས་ དགོས་མཁོ་དང་འཁྲིལ་བྱ་རིམ་ཚུ་ཚང་པ་ཅིན་ ཡུན་བརྟན་གོང་འཕེལ་གྱི་འཐུས་ སྤྲོད་མ་དགོཔ་ཨིན་པས། གོམས་འདྲིས་དང་བརྡ་བརྒྱུད་ལྟ་སྐོར་གྱི་དོན་ལུ་ ལྟ་བཤལ་ལས་ཁུངས་ཀྱིས་ ལག་ལེན་གནས་ཚད་ཀྱི་བྱ་བའི་གནད་སྤྱོད་བཟོ་ཡོད་མི་དང་འཁྲིལ་ ངོས་ལེན་འབད་ནི་ཨིན་པས། སྤྱི་ཟླ་ ༦ པའི་ཚེས་ ༡ ལས་ ལས་ཁུངས་ཀྱིས་གོམས་འདྲིས་ལྟ་སྐོར་གྱི་དོན་ལུ་ ཞུ་ཡིག་ ༤༩༠ ཐོབ་ཡོད་མི་ལས་བརྒྱ་ཆ་ ༥༨ གནང་བ་གྲུབ་ནུག། བྱ་བའི་གནད་སྤྱོད་དང་འཁྲིལཝ་ད་ རྒྱལ་ཁབ་ནང་ཡོད་པའི་ཟ་ཁང་དང་ལྟ་བཤལ་ལས་སྡེ་ག་ར་གིས་ རྒྱལ་སྤྱི་ལྟ་བཤལ་ལས་སྡེ་ཚུ་ལུ་ཡུན་བརྟན་གོང་འཕེལ་གྱི་འཐུས་ དགོངས་ཡངས་གཏང་ནིའི་དོན་ལས་ཞུ་ཡིག་བཙུགས་དགོཔ་བཞིན་དུ་ གོམས་འདྲིས་ལྟ་སྐོར་ཚུ་ག་ར་འབྲུག་གི་ལྟ་བཤལ་ལས་སྡེ་དང་ ཡང་ཅིན་ ཟ་ཁང་ཅིག་གིས་སྦྱིན་བདག་འབད་ནི་ ཡང་ཅིན་ མགྲོན་སྐྱོང་འཐབ་དགོཔ་ཨིན་པས། ལྟ་བཤལ་ལས་ཁུངས་ཀྱི་ཚོང་འབྲེལ་གཙོ་འཛིན་གིས་སླབ་མིའི་ནང་ གོམས་འདྲིས་ལྟ་སྐོར་དེ་རྒྱལ་ཁབ་ཀྱི་དོན་ལུ་ དགོས་མཁོ་ཅན་གྱི་ཚོང་འབྲེལ་ཐབས་བྱུས་ཅིག་ཨིནམ་ལས་ ལྟ་བཤལ་ས་ཁོངས་མཐོང་གསལ་མེད་པར་ལྟ་བཤལཔ་ཚུ་ལུ་ སེམས་ཤུགས་བསྐྱེད་ཐབས་མེད་ཟེར་ཨིན་པས། ལས་ཁུངས་ཀྱི་གནས་ཐོ་དང་འཁྲིལཝ་ད་ སྤྱི་ཟླ་ ༦ པའི་ཚེས་ ༡ ལས་ འབྲུག་ལུ་གོམ་འདྲིས་ལྟ་སྐོར་ནང་ མི་༡༢༠ ལྷོད་ཡོདཔ་ད་ དེ་ཚུ་རྒྱལ་ཁབ་ནང་ལྷོད་མི་ལྟ་བཤལ་པའི་གནས་ཐོ་ནང་ ཚུད་དེ་མེདཔ་ཨིན་པའི་གནས་ཚུལ།', 'New initiative to market Bhutan as a tourist destination

The Department of Tourism launched a familiarisation tour programme on 1 June this year for international tour companies that wish to help market Bhutan as a tourist destination and improve its image.

Under the programme, 42 representatives of tour companies from India have now arrived in the country. The group came on the familiarisation tour led by two Bhutanese tour agencies. The representatives will visit hotels and tourist sites in the country and then introduce Bhutan to their clients and encourage them to visit, said the director of one of the tour agencies. The team leader, Rajesh Bibra (as read from the Dzongkha spelling), said that he has been encouraging his clients to visit Bhutan since 2006 and sends between 1,200 and 1,500 tourists to Bhutan every year. The Department of Tourism has started tour programmes not only for international tour companies but also for journalists of international media houses.

Visitors on familiarisation tours do not have to pay the Sustainable Development Fee if they meet the required procedures. The Department of Tourism approves familiarisation and media tours in line with the standard operating procedure it has drawn up. Since 1 June, the department has received 490 applications for familiarisation tours, of which 58 percent have been approved.

According to the procedure, hotels and tour companies in the country must apply for the waiver of the Sustainable Development Fee for international tour companies, and all familiarisation tours must be sponsored or hosted by a Bhutanese tour company or hotel.

The department''s head of marketing said that the familiarisation tour is a necessary marketing strategy for the country, since tourists cannot be encouraged to come without seeing the destination. According to the department''s records, 120 people have come to Bhutan on familiarisation tours since 1 June, and they are not included in the record of tourist arrivals in the country.', null, '[{"point": "Accuracy: the meaning of every sentence kept, with no additions or omissions (familiarisation tour programme, purpose of marketing Bhutan as a destination)", "marks": 10}, {"point": "Completeness: all details and figures translated correctly (1 June start, 42 agents from India, 2 Bhutanese agencies, since 2006, 1,200-1,500 tourists a year, 490 applications, 58 percent approved, 120 visitors, SDF waiver conditions)", "marks": 6}, {"point": "Clarity and natural English expression", "marks": 5}, {"point": "Correct spelling, grammar and punctuation", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'translation-dzongkha-to-english'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 25,
    2700, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha text: please have a fluent Dzongkha reader check it before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Dzongkha category, Paper II", "year": 2023, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'T1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'T1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and analysis', 'Relevant, well-developed points that answer exactly what is asked.', 10.0, 1 from me_q where key = 'T1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Orderly, coherent presentation; correct format for letters; paragraphs.', 6.0, 2 from me_q where key = 'T1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language accuracy', 'Grammar, spelling, punctuation and appropriate vocabulary.', 9.0, 3 from me_q where key = 'T1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What does Article 13 of the Constitution of the Kingdom of Bhutan address?', null, 'Article 13 is ''Passing of Bills''; Article 12 is the National Assembly, Article 15 Political Parties and Article 17 Formation of Government.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'current-affairs-constitution-of-bhutan'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Dzongkha category, Paper II", "year": 2023, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'V2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'V2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Passing of Bills', true, 1), ('B', 'Political Parties', false, 2), ('C', 'Formation of Government', false, 3), ('D', 'The National Assembly', false, 4)) as v(label, body, ok, pos) where me_q.key = 'V2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '"The greatest glory in living lies not in never falling, but in rising every time we fall," is a famous quote by', null, 'The quotation is widely attributed to Nelson Mandela.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'current-affairs-quotations'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Dzongkha category, Paper II", "year": 2023, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'V3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'V3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Martin Luther King', false, 1), ('B', 'Steve Jobs', false, 2), ('C', 'Nelson Mandela', true, 3), ('D', 'Barack Obama', false, 4)) as v(label, body, ok, pos) where me_q.key = 'V3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'World Food Day is observed annually on 16 October to highlight the millions of people worldwide who cannot afford a healthy diet and the need for regular access to nutritious food. The theme for World Food Day 2023 is', null, 'FAO''s 2023 theme was ''Water is life, water is food. Leave no one behind''.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'current-affairs-world'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Dzongkha category, Paper II", "year": 2023, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'V4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'V4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Water is life, Water is food. Leave no one behind', true, 1), ('B', 'Leave no one behind', false, 2), ('C', 'Food standard saves lives', false, 3), ('D', 'Healthy diets for a zero-hunger world', false, 4)) as v(label, body, ok, pos) where me_q.key = 'V4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Recognized internationally as the sole carbon-negative nation, Bhutan initially made its commitment to carbon neutrality during the COP15 held in Copenhagen in the year', null, 'COP15 was held in Copenhagen in December 2009, where Bhutan pledged to remain carbon neutral.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'current-affairs-environment'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Dzongkha category, Paper II", "year": 2023, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'V5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'V5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '2006', false, 1), ('B', '2009', true, 2), ('C', '2012', false, 3), ('D', '2015', false, 4)) as v(label, body, ok, pos) where me_q.key = 'V5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Who is the author of the book with the title "Married to Bhutan"?', null, '''Married to Bhutan'' (2011) is by the American writer Linda Leaming.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'current-affairs-books'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Dzongkha category, Paper II", "year": 2023, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'V6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'V6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Linda Leaming', true, 1), ('B', 'Karma Ura', false, 2), ('C', 'Jamie Zeppa', false, 3), ('D', 'Kunzang Choden', false, 4)) as v(label, body, ok, pos) where me_q.key = 'V6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Among the given options, which pairing of a ministry and its respective minister is inaccurately matched?', null, 'In 2023 Dorji Tshering headed the Ministry of Infrastructure and Transport; the Minister of Industry, Commerce and Employment was Karma Dorji.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'current-affairs-bhutan-government'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Dzongkha category, Paper II", "year": 2023, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'V7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'V7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'H.E Dechen Wangmo - Ministry of Health', false, 1), ('B', 'H.E Ugyen Dorji - Ministry of Home Affairs', false, 2), ('C', 'H.E Dorji Tshering - Ministry of Industry, Commerce and Employment', true, 3), ('D', 'H.E Lok Nath Sharma - Ministry of Energy and Natural Resources', false, 4)) as v(label, body, ok, pos) where me_q.key = 'V7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which leadership style focuses on giving employees autonomy and allowing them to make decisions within their roles?', null, 'Laissez-faire (delegative) leadership gives employees autonomy to make their own decisions.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'current-affairs-leadership'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Dzongkha category, Paper II", "year": 2023, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'V8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'V8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Transactional leadership', false, 1), ('B', 'Laissez-faire leadership', true, 2), ('C', 'Charismatic leadership', false, 3), ('D', 'Transformational leadership', false, 4)) as v(label, body, ok, pos) where me_q.key = 'V8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The following countries are the new countries to be the members of BRICS, EXCEPT', null, 'In August 2023 BRICS invited Argentina, Egypt, Ethiopia, Iran, Saudi Arabia and the UAE; Switzerland was not among them.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'current-affairs-world'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Dzongkha category, Paper II", "year": 2023, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'V10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'V10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Saudi Arabia', false, 1), ('B', 'Iran', false, 2), ('C', 'Egypt', false, 3), ('D', 'Switzerland', true, 4)) as v(label, body, ok, pos) where me_q.key = 'V10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Bhutan graduated from the United Nations category of Least Developed Countries (LDC) in December of which year?', null, 'Bhutan graduated from the LDC category on 13 December 2023.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'current-affairs-bhutan'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2023, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'V11', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '2024', false, 1), ('B', '2023', true, 2), ('C', '2021', false, 3), ('D', '2022', false, 4)) as v(label, body, ok, pos) where me_q.key = 'V11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The fourth National Assembly elections of Bhutan, whose primary round was held on 30 November 2023 and general round on 9 January 2024, were won by', null, 'The People''s Democratic Party won 30 of the 47 seats in the general round on 9 January 2024.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'current-affairs-bhutan'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2023, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'V12', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Bhutan Tendrel Party', false, 1), ('B', 'Druk Nyamrup Tshogpa', false, 2), ('C', 'Druk Phuensum Tshogpa', false, 3), ('D', 'People''s Democratic Party', true, 4)) as v(label, body, ok, pos) where me_q.key = 'V12';
commit;
