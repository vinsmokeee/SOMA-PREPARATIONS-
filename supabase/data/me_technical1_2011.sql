-- ME Paper I (Technical): BCSE 2011, older years round 2: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'language-general-knowledge'), 'case-study', 'Case study' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'language-general-knowledge'), 'dzongkha-comprehension', 'Dzongkha comprehension' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'language-general-knowledge'), 'general-knowledge', 'General knowledge' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'language-general-knowledge'), 'topical-issues-bhutan-and-the-world', 'Topical issues: Bhutan and the world' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'language-general-knowledge'), 'topical-issues-quality-of-education', 'Topical issues: quality of education' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'language-general-knowledge'), 'topical-issues-right-to-information', 'Topical issues: right to information' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'language-general-knowledge'), 'topical-issues-rural-urban-migration', 'Topical issues: rural-urban migration' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'language-general-knowledge'), 'translation-english-to-dzongkha', 'Translation: English to Dzongkha' on conflict (subject_id, slug) do nothing;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'analytical', 'Read the following passage and answer ALL THREE questions.

"Life is not just party and pleasure; it is also pain and despair. Unthinkable things happen. Sometimes everything turns upside down. Bad things happen to good people. Some things are beyond control, such as physical disability and birth defects. We cannot choose our parents or the circumstances of our birth. So if the ball bounced that way, sorry. But what do we do from here; cry or take the ball and run? That is a choice we have to make. On a clear day, there are hundreds of boats sailing in all different directions in a lake. How come? Even though the wind is blowing in one direction, the sailboats are going in different directions. What is the difference?

It depends on the way the sail is set, and that is determined by the sailor. The same is true of our lives. We can''t choose the direction of the wind, but we can choose how we set the sail. We can choose our attitude even though we cannot always choose our circumstances. The choice is either to act like a victor or a victim. It is not our position but our disposition that determines our destiny. It takes both rain and sunshine to create a rainbow.

Our lives are no different. There is happiness and sorrow. There is the good and the bad; dark and bright spots. If we can handle adversity, it only strengthens us. We cannot control all the events that happen in our lives, but we can control how we deal with them.

Richard Blechnyden wanted to promote Indian tea at the St. Louis World fair in 1904. It was very hot and no one wanted to sample his tea. Blechnyden saw that all the other iced drinks were doing flourishing business. It dawned on him to make his tea into an iced drink, mix in sugar and sell it. He did and people loved it. That was the introduction of iced tea to the world.

When things go wrong, as they sometimes will, we can react responsibly or resentfully. Human beings are not like an acorn which has no choice. An acorn cannot decide whether to become a giant tree or to become food for the squirrels. Human beings have choices. If nature gives us a lemon, we have a choice: either cry or make lemonade."

(The 2011 paper prints "action" for "acorn" - a misprint.)

Question 1 (10 marks)
What are the lessons being depicted in the passage above?', 'The passage teaches several lessons about how to live:

1. Life is a mixture of good and bad. It is not only "party and pleasure" but also pain and despair; bad things happen even to good people, and some things - our parents, our birth, disability - are beyond our control. Like rain and sunshine making a rainbow, both happiness and sorrow are part of a full life, and handling adversity makes us stronger.

2. Attitude matters more than circumstances. The wind blows in one direction, yet boats sail in different directions because each sailor sets his sail. We cannot choose the wind (our circumstances), but we can choose our attitude. "It is not our position but our disposition that determines our destiny": we can act as a victor or as a victim.

3. We are responsible for our response. When things go wrong we can react responsibly or resentfully. Unlike an acorn, which cannot decide whether it becomes an oak or squirrel food, human beings have choices.

4. Problems can be turned into opportunities. When nobody wanted hot tea at the 1904 St. Louis fair, Richard Blechnyden did not give up; he served it cold with sugar and introduced iced tea to the world. "If nature gives us a lemon", we can cry or make lemonade.

In short: accept what cannot be changed, keep a positive attitude, take responsibility and look for the opportunity hidden in every difficulty.', null, '[{"point": "Life brings both good and bad (pain, despair, things beyond control such as birth, disability); adversity is part of life and can strengthen us (rain and sunshine make a rainbow)", "marks": 3}, {"point": "We cannot choose our circumstances but we can choose our attitude/ response: ''set the sail'' - disposition, not position, decides destiny; be a victor, not a victim; react responsibly, not resentfully", "marks": 4}, {"point": "Turn problems into opportunities with creativity (Blechnyden''s iced tea; make lemonade from lemons); humans, unlike an acorn, have choices", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'case-study'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2011, older years round 2", "source": {"title": "BCSE 2011 Main Examination, Technical category, Paper I (English Language & GK; Dzongkha)", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, 'me-technical-1-2011r2-cs', 1, null, null, null, null)
  returning id
)
insert into me_q select 'A1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'A1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and relevance', 'Answers exactly what is asked with correct, relevant points (and evidence from the passage where asked).', 4.0, 1 from me_q where key = 'A1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Analysis and examples', 'Explains reasons and effects, gives Bhutanese examples and practical suggestions.', 2.5, 2 from me_q where key = 'A1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language', 'Correct grammar, spelling and vocabulary (Dzongkha items: spelling and honorifics).', 2.0, 3 from me_q where key = 'A1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Logical order, paragraphs or points.', 1.5, 4 from me_q where key = 'A1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'analytical', 'Question 2 (10 marks)
The passage mentioned that ''Even though the wind is blowing in one direction, the sailboats are going in different directions''. Discuss this statement in relation to one of your real life experience.', 'The statement means that people facing the same circumstances can end up in very different places. The wind stands for circumstances that we cannot control; the sail stands for our attitude, effort and choices. The outcome depends on how each person "sets the sail".

My experience: in Class 12, several friends and I were placed in a remote higher secondary school where there was no physics teacher for the first four months of the year. All of us faced the same problem - the same "wind". Some of my classmates complained, decided the year was lost and stopped studying physics. A few of us chose differently. We formed a study group, borrowed notes from a cousin in Thimphu, watched free online lectures in the school library whenever the internet worked, and asked the chemistry teacher to help us with problems after class. When a new teacher came, we were already halfway through the syllabus.

In the BHSEC examination, our study group passed physics with good marks and three of us got scholarships, while many who had given up failed or scored poorly. The school, the teacher shortage and the remoteness were the same for everyone; what differed was our response.

The lesson I learnt is that blaming circumstances does not change them; choosing a positive, responsible response does. Like the sailor who uses even a contrary wind to move forward, we can use difficulties to grow - it is "not our position but our disposition" that decides where we arrive.

(Any genuine, clearly told experience that shows the same idea earns full marks.)', null, '[{"point": "Meaning explained: the wind = circumstances that are the same for everyone; the sail = attitude and choices; different people reach different places from the same situation", "marks": 3}, {"point": "A real, specific personal experience described clearly (situation shared with others, the choice made, what happened)", "marks": 4}, {"point": "Reflection: how attitude/ choice made the difference and the lesson learnt, linked back to the passage", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'case-study'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2011, older years round 2", "source": {"title": "BCSE 2011 Main Examination, Technical category, Paper I (English Language & GK; Dzongkha)", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, 'me-technical-1-2011r2-cs', 2, null, null, null, null)
  returning id
)
insert into me_q select 'A2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'A2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and relevance', 'Answers exactly what is asked with correct, relevant points (and evidence from the passage where asked).', 4.0, 1 from me_q where key = 'A2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Analysis and examples', 'Explains reasons and effects, gives Bhutanese examples and practical suggestions.', 2.5, 2 from me_q where key = 'A2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language', 'Correct grammar, spelling and vocabulary (Dzongkha items: spelling and honorifics).', 2.0, 3 from me_q where key = 'A2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Logical order, paragraphs or points.', 1.5, 4 from me_q where key = 'A2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'analytical', 'Question 3 (10 marks)
In your opinion, do you think our destiny is determined by the choices we make today or is it a karmic outcome of the deeds of your previous life as many of the religions believe. Please elaborate your argument.', 'In my opinion our destiny is shaped mainly by the choices we make today, although our starting circumstances may be the fruit of past deeds - and the two ideas are not as opposed as they seem.

The case for present choices: the passage shows that people in the same situation reach different results because of how they "set the sail". Blechnyden turned a failure into a new product by a creative decision. In daily life, two students from the same village and school can end up very differently because of effort, discipline and attitude. If destiny were fixed, education, hard work and good governance would be pointless.

The case for karma: Buddhism, which shapes Bhutanese values, teaches that our present circumstances - where and to whom we are born, our health, many of the events we meet - are results of past actions (ley jumdrey). This explains what the passage calls the things "beyond control", the direction of the wind.

Reconciling the two: karma is not fatalism. In Buddhist teaching, karma literally means action, and every intentional action we perform now creates future results, in this life and beyond. The past gives us the wind; the present gives us the sail. A person born in poverty may carry past karma, but by right effort, kindness and wisdom now, he or she creates good karma and a better future.

Conclusion: our circumstances may be inherited from the past, but what we become depends on the choices we make today. Believing this makes us responsible and hopeful rather than resigned - the attitude both the passage and the Buddha encourage.', null, '[{"point": "Clear stand (choices, karma, or a reasoned combination)", "marks": 2}, {"point": "Argument for present choices: attitude and effort shape outcomes (passage: set the sail, victor or victim, Blechnyden); examples", "marks": 3}, {"point": "Fair treatment of karma: past deeds explain circumstances (birth, ''the wind''); in Buddhism karma is also made by present actions, so it is not fatalism", "marks": 3}, {"point": "Reasoned conclusion with examples; coherent argument", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'case-study'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2011, older years round 2", "source": {"title": "BCSE 2011 Main Examination, Technical category, Paper I (English Language & GK; Dzongkha)", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, 'me-technical-1-2011r2-cs', 3, null, null, null, null)
  returning id
)
insert into me_q select 'A3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'A3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and relevance', 'Answers exactly what is asked with correct, relevant points (and evidence from the passage where asked).', 4.0, 1 from me_q where key = 'A3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Analysis and examples', 'Explains reasons and effects, gives Bhutanese examples and practical suggestions.', 2.5, 2 from me_q where key = 'A3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language', 'Correct grammar, spelling and vocabulary (Dzongkha items: spelling and honorifics).', 2.0, 3 from me_q where key = 'A3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Logical order, paragraphs or points.', 1.5, 4 from me_q where key = 'A3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'Rural-urban migration is a demographic phenomenon which Bhutan, like other countries in the world, is grappling with. Discuss the catalysts behind rural-urban migration and its impact in both the rural and urban areas. (10 marks)', 'Rural-urban migration is the movement of people from villages to towns. In Bhutan most migrants move to Thimphu, Phuentsholing and other urban centres.

Catalysts:
1. Pull factors: wage jobs and business opportunities are concentrated in towns, especially in Thimphu; schools, colleges, hospitals and other services are better; towns offer modern amenities and a lifestyle that attracts young people.
2. Push factors: farming is hard and gives low and uncertain income; landholdings are small and often without irrigation; wild animals destroy crops; farm labour is scarce; markets and roads are poor in remote areas.
3. Education: most educated youth do not want to farm and look for office jobs, which exist mainly in towns.

Impact on rural areas:
1. Gungtong (empty households) and fallow farmland, which reduces food production and increases dependence on imports.
2. Shortage of farm labour and an ageing rural population; the old are left alone.
3. Loss of community life, traditional skills and local festivals.

Impact on urban areas:
1. Pressure on housing, water supply, sewerage, waste management and roads; rents rise and informal settlements appear.
2. Unemployment and underemployment of youth, with social problems such as crime and substance abuse.
3. Higher cost of living and environmental problems such as pollution and congestion.

Way forward: balanced regional development, better roads, electricity, internet and services in rural areas, farm mechanisation, irrigation and markets for farm produce, protection of crops from wildlife, and creating jobs in dzongkhag towns, so that people stay or return by choice.', null, '[{"point": "Catalysts (push and pull): jobs and income in towns, education and health facilities, better services and amenities, hard farm life, small landholdings, wildlife damage to crops, lack of irrigation/ markets, aspirations of educated youth", "marks": 4}, {"point": "Impact on rural areas: gungtong (empty households), fallow land, labour shortage, ageing population, loss of culture and community life, food self-sufficiency falls", "marks": 3}, {"point": "Impact on urban areas: pressure on housing, water, waste, traffic, unemployment, social problems (crime, drugs), informal settlements; suggestions (rural development, farm mechanisation, services in rural areas, balanced regional growth)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'topical-issues-rural-urban-migration'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2011, older years round 2", "source": {"title": "BCSE 2011 Main Examination, Technical category, Paper I (English Language & GK; Dzongkha)", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'B1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'B1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and relevance', 'Answers exactly what is asked with correct, relevant points (and evidence from the passage where asked).', 4.0, 1 from me_q where key = 'B1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Analysis and examples', 'Explains reasons and effects, gives Bhutanese examples and practical suggestions.', 2.5, 2 from me_q where key = 'B1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language', 'Correct grammar, spelling and vocabulary (Dzongkha items: spelling and honorifics).', 2.0, 3 from me_q where key = 'B1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Logical order, paragraphs or points.', 1.5, 4 from me_q where key = 'B1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'There is a general perception that the quality of education in Bhutan is declining, and much of the blame has been squarely put on the Ministry of Education. Present your views for or against this statement. (10 marks)', 'My view is that there are real problems with the quality of education, but blaming only the Ministry of Education is unfair: responsibility is shared.

Is quality declining? Bhutan has expanded access very fast: enrolment, the number of schools and literacy have risen greatly. Rapid expansion brought large classes, shortages of qualified teachers in some subjects, teacher attrition and pressure on facilities. Employers and colleges often say graduates lack communication, problem-solving and practical skills, and learning has often focused on passing examinations. So the perception has some basis, although more children are now educated than ever before, which is itself an achievement.

Why the Ministry is not alone to blame:
1. Teachers decide what happens in the classroom; their motivation, preparation and commitment matter most.
2. Parents increasingly leave everything to schools and spend less time guiding children; television, phones and social media compete for attention.
3. Students'' own attitude to hard work and reading has changed.
4. Society values certificates and white-collar jobs more than skills and learning.
5. Resources are limited in a small economy.

What the Ministry is responsible for: curriculum relevance, teacher training and deployment, assessment reform, school standards and support to remote schools - and it has taken steps such as curriculum reforms, teacher pay raises and new assessment approaches.

Conclusion: improving quality needs the Ministry, teachers, parents, students and the community to work together. Blaming one agency only lets the rest avoid their part.', null, '[{"point": "Clear stand on both parts (is quality declining? is the Ministry alone to blame?)", "marks": 2}, {"point": "Evidence/ arguments on quality: rapid expansion of access, large classes, teacher shortage and attrition, exam-focused learning, weak English/ maths skills, graduate unemployment; or counter-evidence (higher literacy, more schools, reforms)", "marks": 4}, {"point": "Shared responsibility: teachers, parents, students, society, resources; Ministry''s role (curriculum, teacher training, policies); suggestions", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'topical-issues-quality-of-education'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2011, older years round 2", "source": {"title": "BCSE 2011 Main Examination, Technical category, Paper I (English Language & GK; Dzongkha)", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'B2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'B2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and relevance', 'Answers exactly what is asked with correct, relevant points (and evidence from the passage where asked).', 4.0, 1 from me_q where key = 'B2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Analysis and examples', 'Explains reasons and effects, gives Bhutanese examples and practical suggestions.', 2.5, 2 from me_q where key = 'B2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language', 'Correct grammar, spelling and vocabulary (Dzongkha items: spelling and honorifics).', 2.0, 3 from me_q where key = 'B2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Logical order, paragraphs or points.', 1.5, 4 from me_q where key = 'B2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'On 13 December 2023 Bhutan graduated from the United Nations'' Least Developed Country (LDC) category, becoming the seventh country to do so. Discuss the opportunities and challenges this graduation brings for Bhutan, and suggest how Bhutan can make the transition smooth. (10 marks)', 'Graduation from the LDC category means Bhutan has met the UN''s criteria on income and human assets. It recognises decades of progress in health, education, infrastructure and governance.

Opportunities:
1. Prestige and confidence: graduation improves Bhutan''s international image and may raise investor confidence and access to commercial finance.
2. Self-reliance: it encourages Bhutan to depend less on aid and to build its own revenue, private sector and economic strength, in line with the goal of self-reliance.
3. New partnerships: Bhutan can work with partners as a middle-income country, through trade, investment and technology.

Challenges:
1. Loss of support: over time Bhutan loses LDC benefits such as some grants and concessional loans, special trade preferences in some markets and special treatment in agreements. The UN says trade-related support continues until 13 December 2028, so the effects come gradually.
2. Economic vulnerability remains: dependence on hydropower and on a few markets, a small private sector, youth unemployment, emigration of skilled people and exposure to shocks such as COVID-19 and climate disasters.
3. Higher costs of borrowing as concessional finance becomes harder to obtain.

How to make the transition smooth:
1. Carry out the smooth transition strategy built into the 13th Five Year Plan (2024-2029).
2. Diversify the economy and exports (agriculture products, tourism, ICT, manufacturing, green energy), and strengthen the private sector.
3. Raise domestic revenue and manage public debt prudently.
4. Invest in skills so that young people find work at home.
5. Negotiate continued trade access and build new partnerships.

Conclusion: graduation is a milestone to celebrate, but it must be followed by careful planning so that progress is not reversed.', null, '[{"point": "Meaning/ significance: met graduation criteria (income, human assets) - recognition of development progress and good governance", "marks": 2}, {"point": "Opportunities: better image and credit standing, investor confidence, national pride, chance to build self-reliance and new partnerships", "marks": 3}, {"point": "Challenges: loss over time of LDC support (concessional loans and grants, trade preferences, special treatment) - support measures continue until 2028; economic vulnerability (hydropower dependence, small private sector, youth unemployment, emigration)", "marks": 3}, {"point": "Suggestions for a smooth transition: diversify economy and exports, strengthen private sector and revenue, use the smooth transition strategy in the 13th Plan, new partnerships", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'topical-issues-bhutan-and-the-world'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2011, older years round 2", "source": {"title": "BCSE 2011 Main Examination, Technical category, Paper I (English Language & GK; Dzongkha)", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'NB3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'NB3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and relevance', 'Answers exactly what is asked with correct, relevant points (and evidence from the passage where asked).', 4.0, 1 from me_q where key = 'NB3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Analysis and examples', 'Explains reasons and effects, gives Bhutanese examples and practical suggestions.', 2.5, 2 from me_q where key = 'NB3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language', 'Correct grammar, spelling and vocabulary (Dzongkha items: spelling and honorifics).', 2.0, 3 from me_q where key = 'NB3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Logical order, paragraphs or points.', 1.5, 4 from me_q where key = 'NB3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The book ''The Inheritance of Loss'' was written by', null, 'Kiran Desai wrote The Inheritance of Loss, which won the Man Booker Prize in 2006.', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2011, older years round 2", "source": {"title": "BCSE 2011 Main Examination, Technical category, Paper I (English Language & GK; Dzongkha)", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Jeffrey Archer', false, 1), ('B', 'Kiran Desai', true, 2), ('C', 'Khushwant Singh', false, 3), ('D', 'Salman Rushdie', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Mr. Kurt Waldheim, the fourth Secretary General of the United Nations, was a citizen of', null, 'Kurt Waldheim of Austria was UN Secretary-General from 1972 to 1981 (later President of Austria).', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2011, older years round 2", "source": {"title": "BCSE 2011 Main Examination, Technical category, Paper I (English Language & GK; Dzongkha)", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Norway', false, 1), ('B', 'Sweden', false, 2), ('C', 'Peru', false, 3), ('D', 'Austria', true, 4)) as v(label, body, ok, pos) where me_q.key = 'C5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Who was the first woman Governor of an Indian state?', null, 'Sarojini Naidu became Governor of the United Provinces (Uttar Pradesh) in 1947, the first woman governor in India.', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2011, older years round 2", "source": {"title": "BCSE 2011 Main Examination, Technical category, Paper I (English Language & GK; Dzongkha)", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Sarojini Naidu', true, 1), ('B', 'Mamata Banerjee', false, 2), ('C', 'Sheila Dikshit', false, 3), ('D', 'Indira Gandhi', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Who is the first man to climb Mount Everest without oxygen?', null, 'Reinhold Messner and Peter Habeler first climbed Everest without supplementary oxygen in 1978; none of the listed names is correct.', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2011, older years round 2", "source": {"title": "BCSE 2011 Main Examination, Technical category, Paper I (English Language & GK; Dzongkha)", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Apa Dorji', false, 1), ('B', 'None of the above', true, 2), ('C', 'Phub Dorji', false, 3), ('D', 'Tenzin Sherpa', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The first black person to be awarded the Nobel Peace Prize was', null, 'Ralph Bunche received the Nobel Peace Prize in 1950 for mediating in Palestine; he was the first person of colour to win it.', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2011, older years round 2", "source": {"title": "BCSE 2011 Main Examination, Technical category, Paper I (English Language & GK; Dzongkha)", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Barack Obama', false, 1), ('B', 'Ralph Johnson Bunche', true, 2), ('C', 'Desmond Tutu', false, 3), ('D', 'Nelson Mandela', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The book ''Beyond the Sky and the Earth'' was written by', null, 'Jamie Zeppa, a Canadian teacher in Bhutan, wrote ''Beyond the Sky and the Earth: A Journey into Bhutan'' (1999).', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2011, older years round 2", "source": {"title": "BCSE 2011 Main Examination, Technical category, Paper I (English Language & GK; Dzongkha)", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C11' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Michael Aris', false, 1), ('B', 'Father Mackey', false, 2), ('C', 'Dasho Karma Ura', false, 3), ('D', 'Jamie Zeppa', true, 4)) as v(label, body, ok, pos) where me_q.key = 'C11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is not a Constitutional Body? (Bhutan)', null, 'The Constitution establishes the Election Commission, Royal Audit Authority, Royal Civil Service Commission and Anti-Corruption Commission; the National Land Commission was set up by the Land Act 2007, not by the Constitution.', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2011, older years round 2", "source": {"title": "BCSE 2011 Main Examination, Technical category, Paper I (English Language & GK; Dzongkha)", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C13', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C13' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Election Commission of Bhutan', false, 1), ('B', 'Anti-Corruption Commission', false, 2), ('C', 'National Land Commission', true, 3), ('D', 'Royal Civil Service Commission', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following organisations celebrated its Golden Jubilee in Bhutan in 2011?', null, 'Project DANTAK (India''s Border Roads Organisation) was set up in Bhutan on 24 April 1961, so 2011 was its 50th year; IMTRAT dates from 1962 and the Indian Embassy from 1978.', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2011, older years round 2", "source": {"title": "BCSE 2011 Main Examination, Technical category, Paper I (English Language & GK; Dzongkha)", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C14', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C14' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Embassy of India', false, 1), ('B', 'IMTRAT', false, 2), ('C', 'DANTAK', true, 3), ('D', 'Colombo Plan', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'As per the Constitution of Bhutan, the National Assembly of Bhutan will have a maximum of', null, 'Article 12 of the Constitution sets a maximum of 55 members for the National Assembly (at present 47 constituencies).', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2011, older years round 2", "source": {"title": "BCSE 2011 Main Examination, Technical category, Paper I (English Language & GK; Dzongkha)", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C15', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C15' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '75 members', false, 1), ('B', '67 members', false, 2), ('C', '47 members', false, 3), ('D', '55 members', true, 4)) as v(label, body, ok, pos) where me_q.key = 'C15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The Treaty of Punakha was signed with British India on', null, 'The Treaty of Punakha, revising the 1865 Treaty of Sinchula, was signed on 8 January 1910.', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2011, older years round 2", "source": {"title": "BCSE 2011 Main Examination, Technical category, Paper I (English Language & GK; Dzongkha)", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C17', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C17' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '8th January 1910', true, 1), ('B', '25th January 1910', false, 2), ('C', '18th December 1907', false, 3), ('D', '7th February 1907', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'His Majesty the King announced his Royal Wedding to Ashi Jetsun Pema on 20th May 2011 during the', null, 'His Majesty announced the Royal Wedding at the opening of the 7th session of the first Parliament on 20 May 2011; the wedding took place in Punakha on 13 October 2011.', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2011, older years round 2", "source": {"title": "BCSE 2011 Main Examination, Technical category, Paper I (English Language & GK; Dzongkha)", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C18', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C18' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '6th Session of the Parliament', false, 1), ('B', '4th Session of the Parliament', false, 2), ('C', '7th Session of the Parliament', true, 3), ('D', '5th Session of the Parliament', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'How many National Assembly constituencies are there in Trashigang Dzongkhag?', null, 'Trashigang has five constituencies (Bartsham-Shongphu, Kanglung-Samkhar-Udzorong, Radhi-Sagteng, Thrimshing, Wamrong), the most of any dzongkhag; unchanged by the 2017 delimitation.', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2011, older years round 2", "source": {"title": "BCSE 2011 Main Examination, Technical category, Paper I (English Language & GK; Dzongkha)", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C19', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C19' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '4', false, 1), ('B', '6', false, 2), ('C', '5', true, 3), ('D', '7', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In 2005, His Majesty the King and the people of Bhutan were awarded the ''Champions of the Earth'' award by which organisation?', null, 'UNEP gives the Champions of the Earth award; His Majesty the Fourth King and the people of Bhutan received it in 2005.', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2011, older years round 2", "source": {"title": "BCSE 2011 Main Examination, Technical category, Paper I (English Language & GK; Dzongkha)", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C20', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C20' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'UNESCO', false, 1), ('B', 'United Nations Environment Programme', true, 2), ('C', 'Global Environmental Organization', false, 3), ('D', 'World Wildlife Fund', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C20';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '༉ མི་དབང་མངའ་བདག་རིན་པོ་ཆེ་མཆོག་གིས་ཁྱིམ་མཚེས་རྒྱལ་ཁབ་ཚུའི་ནང་རྒྱལ་ཁབ་ཀྱི་སྲུང་སྐྱོབ་རྩ་བརྟན་བཟོ་ཐབས་དང་ཟུང་ཕྱོགས་ཀྱི་མཐུན་འབྲེལ་ སྔར་ལས་སྒྲིང་སྒྲིང་བཟོ་ནི། ལུང་ཕྱོགས་དང་རྒྱལ་སྤྱིའི་མཐུན་འབྲེལ་ཡར་དྲག་གཏང་ནི་གི་དོན་ལུ་གལ་གནད་ཅན་དང་གྲུབ་འབྲས་ཅན་གྱི་གཟིགས་སྐོར་མང་རབས་ཅིག་གནང་ཡི།

སྤྱི་ལོ་༢༠༡༠ཟླཝ་༡༠པའི་ཚེས་༥ལས་༧ཚུན་མི་དབང་མངའ་བདག་རིན་པོ་ཆེ་མཆོག་གིས་ཁྱིམ་ཚང་རྒྱ་གར་རྒྱལ་ཁབ་ཀྱི་ནུབ་ཕྱོགས་བེང་གཱལ་མངའ་སྡེ་ཀཱོལ་ཀ་ཊ་ལུ་ཡོད་པའི་ཀཱོལ་ཀ་ཀ་ཊ་གཙུག་ལག་སློབ་སྡེའི་ལོ་བསྟར་མཐོ་རིམ་སློབ་གྲྭའི་མཐར་འཁྱོལ་གྱི་དུས་སྟོན་ཐེངས་༡༤༦པ་བརྩི་སྲུང་འབད་ས་ལུ་མི་དབང་མཆོག་གིས་དུས་སྟོན་གྱི་གསུང་བཤད་གནང་ཡི། འདི་ཁར་ཀཱོལ་ཀ་ཊ་གཙུག་ལག་སློབ་སྡེ་གིས་མི་དབང་མངའ་ཞབས་མཆོག་ལུ་ཁྲིམས་སྲོལ་དགེ་བཤེས་མཁས་དབང་གི་གཟེངས་བསྟོད་ཕུལ་ཡོདཔ་ཨིན།

ཟླཝ་དེ་གི་ དབྱིན་ཚེས་༢༠ལས་༢༩ཚུན་མི་དབང་མངའ་བདག་རིན་པོ་ཆེ་མཆོག་གིས་རྒྱ་གར་ལྡི་ལི་རྒྱལ་ཡོངས་དམག་སྦྱོང་མཐོ་རིམ་སློབ་གྲྭའི་ལོ་ངོ་༥༠འཁོར་བའི་ དུས་སྟོན་ནང་བྱོན་ཏེ་དམིགས་བསལ་གྱི་གསུང་བཤད་གནང་པའི་སྐབས་ལུ་མི་ཚུ་གིས་ངལ་རངས་དང་ཡིད་ཆེས་ཀྱི་ཐོག་ལས་གུས་བཏུད་ཕུལ་ཡི།

གཟིགས་བསྐོར་གྱི་ལས་རིམ་གཉིས་ཆ་རའི་སྐོར་ལས་རྒྱ་གར་གྱི་བརྡ་བརྒྱུད་ཚུ་ནང་ཁྱབ་ཆེ་ཏོག་ཏོ་འབད་འགྲེམ་སྤེལ་འབད་ཡི། རྒྱ་གར་གྱི་དབུ་འཁྲིད་ཚུ་གིས་གཙོས་པའི་མི་སྡེའི་སྡེ་རིམ་སྣ་ཚོགས་ཡོད་པའི་རྒྱ་གར་གྱི་མི་ལེ་ཤ་དང་གཅིག་ཁར་ཐུགས་ངལ་བ་མེད་པར་མཇལ་འཕྲད་གནངམ་ལས་བརྟེན་གཟིགས་སྐོར་འདི་ཚུ་གིས་རྒྱལ་ཁབ་གཉིས་ཀྱི་བར་ན་ཡོད་པའི་ཁྱད་འཕགས་ཅན་དང་ཀུན་ཚང་གི་མཐུན་འབྲེལ་ཚུ་སྔར་ལས་ལྷག་པའི་རྩ་བརྟན་དང་། རྒྱ་བསྐྱེད་མཛད་གནང་ཡི།

ཀུཝེཊ་གི་ རྒྱལ་སྲས་ཨ་མིར་མཆོག་གིས་ གདན་འདྲེན་ཞུཝ་བཞིན་དུ་ མི་དབང་མངའ་བདག་རིན་པོ་ཆེ་མཆོག་གིས་ ཀུཝེཊ་ལུ་ སྤྱི་ལོ་༢༠༡༡ ཟླ་༢ པའི་ཚེས་༢༦ ལུ་ རྒྱལ་ཁམས་ཀྱི་འདོད་དབང་གི་དུས་སྟོན་ཐེངས་༢༠ པ་བརྩི་སྲུང་ཞུ་ནི་དང་ རྒྱལ་ཁབ་རང་དབང་གི་དུས་སྟོན་ཐེངས་༥༠ པ་བརྩི་སྲུང་ཞུ་ནི་གི་དོན་ལུ་དམིགས་བསལ་གྱི་གཟིགས་བསྐོར་ནང་བྱོན་གནང་ཡི། རྒྱལ་པོའི་གཟིགས་སྐོར་ནང་ འབྱོནམ་དང་འབྲེལ་ཏེ་ མི་དབང་མངའ་ཞབས་མཆོག་གིས་ འཛམ་གླིང་གི་དབུ་འཁྲིད་ལེ་ཤ་དང་གཅིག་ཁར་ཕན་ཐོགས་ཅན་གྱི་ ཞལ་འབྲེལ་བསྐྱར་བཟོ་དང་གསརཔ་གཞི་བཙུགས་འབད་ཚུགས་ཅི།

མི་དབང་མཆོག་གི་སྐུ་ན་ཕྲ་བའི་རིག་རྩལ་དང་བློ་གྲོས་ཀྱི་རྣམ་དཔྱོད་མཁྱེན་རབ་ཕུན་སུམ་ཚོགས་པའི་བྱིན་རླབས་ལས་བརྟེན་ཕྱིའི་རྒྱལ་ཁབ་ལེ་ཤ་ཅིག་གི་ཡིད་མགུ་ཚུགསཔ་ལས་བརྟེན་ང་བཅས་རའི་རྒྱལ་ཁབ་ཀྱི་མིང་གཏམ་དང་གནས་ཚད་ཚུ་གོང་དུ་འཕར་གནང་ཡི། (མི་རྗེ་བློན་ཆེན་མཆོག་གིས་ སྤྱི་ལོ་༢༠༡༡ལོའི་གཞུང་གི་གྲུབ་འབྲས་སྙན་ཞུ་ཕུལ་མིའི་ནང་ལས་བཏོན་བཏོནམ་ཨིན།)

འོག་གི་དྲི་བ་ཚུ་གི་ལན་བྲིས། སྐུགས་ཚུ་དྲི་བའི་མཐའ་མར་བཀོད་དེ་ཡོད།
༡ མི་དབང་མངའ་བདག་རིན་པོ་ཆེ་མཆོག་ ཁྱིམ་མཚེས་རྒྱལ་ཁབ་ཚུའི་ནང་ གཟིགས་བསྐོར་གནང་དགོ་པའི་ དམིགས་ཡུལ་ག་ཅི་རང་ཨིན་པས་གོ? (༤)

(Marks: 4 - set to the latest RCSC layout; the 2011 paper gave 4.)', 'མི་དབང་མངའ་བདག་རིན་པོ་ཆེ་མཆོག་གིས་ ཁྱིམ་མཚེས་རྒྱལ་ཁབ་ཚུའི་ནང་ གཟིགས་བསྐོར་གནང་དགོ་པའི་ དམིགས་ཡུལ་འདི་ (༡) རྒྱལ་ཁབ་ཀྱི་ སྲུང་སྐྱོབ་ རྩ་བརྟན་བཟོ་ནི། (༢) ཟུང་ཕྱོགས་ཀྱི་ མཐུན་འབྲེལ་ སྔར་ལས་ སྒྲིང་སྒྲིང་བཟོ་ནི། (༣) ལུང་ཕྱོགས་དང་ རྒྱལ་སྤྱིའི་ མཐུན་འབྲེལ་ ཡར་དྲག་གཏང་ནིའི་དོན་ལུ་ཨིན།', null, '[{"point": "རྒྱལ་ཁབ་ཀྱི་ སྲུང་སྐྱོབ་ རྩ་བརྟན་བཟོ་ནི།", "marks": 1.5}, {"point": "ཟུང་ཕྱོགས་ཀྱི་ མཐུན་འབྲེལ་ སྔར་ལས་ སྒྲིང་སྒྲིང་བཟོ་ནི།", "marks": 1.5}, {"point": "ལུང་ཕྱོགས་དང་ རྒྱལ་སྤྱིའི་ མཐུན་འབྲེལ་ ཡར་དྲག་གཏང་ནི།", "marks": 1.0}]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'dzongkha-comprehension'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check it before publishing.", "Real RCSC Dzongkha text taken from the PDF text layer (checked against the page images where doubtful): compare with the PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2011, older years round 2", "source": {"title": "BCSE 2011 Main Examination, Technical category, Paper I (English Language & GK; Dzongkha)", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, 'me-technical-1-2011r2-dz', 1, null, null, null, null)
  returning id
)
insert into me_q select 'D1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'D1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and relevance', 'Answers exactly what is asked with correct, relevant points (and evidence from the passage where asked).', 1.5, 1 from me_q where key = 'D1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Analysis and examples', 'Explains reasons and effects, gives Bhutanese examples and practical suggestions.', 1.0, 2 from me_q where key = 'D1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language', 'Correct grammar, spelling and vocabulary (Dzongkha items: spelling and honorifics).', 1.0, 3 from me_q where key = 'D1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Logical order, paragraphs or points.', 0.5, 4 from me_q where key = 'D1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '༢ མི་དབང་མངའ་བདག་རིན་པོ་ཆེ་མཆོག་ རྒྱ་གར་ལྡི་ལི་ རྒྱལ་ཡོངས་དམག་སྦྱོང་མཐོ་རིམ་སློབ་གྲྭའི་ ལོ་ངོ་༥༠འཁོར་བའི་ དུས་སྟོན་ནང་བྱོན་པའི་ དབྱིན་ཚེས་དང་ དབྱིན་ཟླ་ སྤྱི་ལོ་ཚུ་ཚངམ་འབད་བྲིས། (༣)

(Marks: 4 - set to the latest RCSC layout; the 2011 paper gave 3.)', 'མི་དབང་མངའ་བདག་རིན་པོ་ཆེ་མཆོག་ སྤྱི་ལོ་ ༢༠༡༠ ཟླཝ་ ༡༠ པའི་ དབྱིན་ཚེས་ ༢༠ ལས་ ༢༩ ཚུན་ རྒྱ་གར་ལྡི་ལི་ རྒྱལ་ཡོངས་དམག་སྦྱོང་མཐོ་རིམ་སློབ་གྲྭའི་ ལོ་ངོ་ ༥༠ འཁོར་བའི་ དུས་སྟོན་ནང་ བྱོན་ཡི། (ཡིག་རྒྱུགས་ནང་ "ཟླཝ་དེ་གི" ཟེར་མི་འདི་ ཀཱོལ་ཀ་ཊ་ལུ་བྱོན་པའི་ ཟླ་ ༡༠ པ་ཨིན།)', null, '[{"point": "དབྱིན་ཚེས་ ༢༠ ལས་ ༢༩ ཚུན།", "marks": 1.0}, {"point": "དབྱིན་ཟླ་ ༡༠ པ། (ཟླཝ་དེ་གི = ཟླ་ ༡༠ པ)", "marks": 1.5}, {"point": "སྤྱི་ལོ་ ༢༠༡༠།", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'dzongkha-comprehension'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check it before publishing.", "Real RCSC Dzongkha text taken from the PDF text layer (checked against the page images where doubtful): compare with the PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2011, older years round 2", "source": {"title": "BCSE 2011 Main Examination, Technical category, Paper I (English Language & GK; Dzongkha)", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, 'me-technical-1-2011r2-dz', 2, null, null, null, null)
  returning id
)
insert into me_q select 'D2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'D2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and relevance', 'Answers exactly what is asked with correct, relevant points (and evidence from the passage where asked).', 1.5, 1 from me_q where key = 'D2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Analysis and examples', 'Explains reasons and effects, gives Bhutanese examples and practical suggestions.', 1.0, 2 from me_q where key = 'D2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language', 'Correct grammar, spelling and vocabulary (Dzongkha items: spelling and honorifics).', 1.0, 3 from me_q where key = 'D2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Logical order, paragraphs or points.', 0.5, 4 from me_q where key = 'D2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '༣ ཀཱོལ་ཀ་ཊ་ གཙུག་ལག་སློབ་གྲྭའི་ཧོངས་ལས་ མི་དབང་མཆོག་ལུ་ ག་ཅི་གི་ གཟེངས་བསྟོད་ཕུལ་ནུག? (༢)

(Marks: 4 - set to the latest RCSC layout; the 2011 paper gave 2.)', 'ཀཱོལ་ཀ་ཊ་ གཙུག་ལག་སློབ་སྡེ་གིས་ མི་དབང་མངའ་ཞབས་མཆོག་ལུ་ ཁྲིམས་སྲོལ་དགེ་བཤེས་ མཁས་དབང་གི་ གཟེངས་བསྟོད་ ཕུལ་ནུག། (མཐར་འཁྱོལ་གྱི་ དུས་སྟོན་ ཐེངས་ ༡༤༦ པའི་སྐབས།)', null, '[{"point": "ཁྲིམས་སྲོལ་དགེ་བཤེས་ མཁས་དབང་གི་ གཟེངས་བསྟོད་ (Doctor of Laws, honoris causa) ཕུལ་ནུག", "marks": 4.0}]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'dzongkha-comprehension'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check it before publishing.", "Real RCSC Dzongkha text taken from the PDF text layer (checked against the page images where doubtful): compare with the PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2011, older years round 2", "source": {"title": "BCSE 2011 Main Examination, Technical category, Paper I (English Language & GK; Dzongkha)", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, 'me-technical-1-2011r2-dz', 3, null, null, null, null)
  returning id
)
insert into me_q select 'D3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'D3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and relevance', 'Answers exactly what is asked with correct, relevant points (and evidence from the passage where asked).', 1.5, 1 from me_q where key = 'D3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Analysis and examples', 'Explains reasons and effects, gives Bhutanese examples and practical suggestions.', 1.0, 2 from me_q where key = 'D3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language', 'Correct grammar, spelling and vocabulary (Dzongkha items: spelling and honorifics).', 1.0, 3 from me_q where key = 'D3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Logical order, paragraphs or points.', 0.5, 4 from me_q where key = 'D3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '༤ མི་དབང་མཆོག་གིས་ ནུབ་བེང་གཱལ་དང་ ནིའུ་ལྡི་ལི་ གཉིས་ཀྱི་ གཟིགས་བསྐོར་གྱིས་ ཕན་འབྲས་ག་ཅི་རང་བྱུང་ནུག? (༣)

(Marks: 4 - set to the latest RCSC layout; the 2011 paper gave 3.)', 'མི་དབང་མཆོག་གིས་ རྒྱ་གར་གྱི་ དབུ་འཁྲིད་ཚུ་གིས་ གཙོས་པའི་ མི་སྡེའི་སྡེ་རིམ་ སྣ་ཚོགས་ཀྱི་ མི་ལེ་ཤ་དང་ ཐུགས་ངལ་བ་མེད་པར་ མཇལ་འཕྲད་གནང་ཡི། གཟིགས་སྐོར་གྱི་ ལས་རིམ་འདི་ཚུ་ རྒྱ་གར་གྱི་ བརྡ་བརྒྱུད་ནང་ ཁྱབ་ཆེ་ཏོག་ཏོ་ འགྲེམ་སྤེལ་འབད་ཡི། དེ་ལས་བརྟེན་ འབྲུག་དང་ རྒྱ་གར་ རྒྱལ་ཁབ་གཉིས་ཀྱི་བར་ན་ ཡོད་པའི་ ཁྱད་འཕགས་ཅན་དང་ ཀུན་ཚང་གི་ མཐུན་འབྲེལ་འདི་ སྔར་ལས་ལྷག་པའི་ རྩ་བརྟན་དང་ རྒྱ་བསྐྱེད་བྱུང་ཡི།', null, '[{"point": "རྒྱ་གར་གྱི་ དབུ་འཁྲིད་དང་ མི་སྡེའི་སྡེ་རིམ་ སྣ་ཚོགས་ཀྱི་ མི་ལེ་ཤ་དང་ མཇལ་འཕྲད་གནང་ཡི། གཟིགས་སྐོར་འདི་ རྒྱ་གར་གྱི་ བརྡ་བརྒྱུད་ནང་ ཁྱབ་ཆེ་ཏོག་ཏོ་ འགྲེམ་སྤེལ་འབད་ཡི།", "marks": 2.0}, {"point": "རྒྱལ་ཁབ་གཉིས་ཀྱི་བར་ན་ ཡོད་པའི་ ཁྱད་འཕགས་ཅན་དང་ ཀུན་ཚང་གི་ མཐུན་འབྲེལ་ སྔར་ལས་ལྷག་པའི་ རྩ་བརྟན་དང་ རྒྱ་བསྐྱེད་བྱུང་ཡི།", "marks": 2.0}]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'dzongkha-comprehension'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check it before publishing.", "Real RCSC Dzongkha text taken from the PDF text layer (checked against the page images where doubtful): compare with the PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2011, older years round 2", "source": {"title": "BCSE 2011 Main Examination, Technical category, Paper I (English Language & GK; Dzongkha)", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, 'me-technical-1-2011r2-dz', 4, null, null, null, null)
  returning id
)
insert into me_q select 'D4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'D4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and relevance', 'Answers exactly what is asked with correct, relevant points (and evidence from the passage where asked).', 1.5, 1 from me_q where key = 'D4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Analysis and examples', 'Explains reasons and effects, gives Bhutanese examples and practical suggestions.', 1.0, 2 from me_q where key = 'D4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language', 'Correct grammar, spelling and vocabulary (Dzongkha items: spelling and honorifics).', 1.0, 3 from me_q where key = 'D4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Logical order, paragraphs or points.', 0.5, 4 from me_q where key = 'D4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '༥ མི་དབང་མངའ་བདག་རིན་པོ་ཆེ་མཆོག་ ཕྱིའི་རྒྱལ་ཁབ་ཚུ་ནང་ གཟིགས་བསྐོར་ནང་ མ་འབྱོན་པ་ཅིན་ སྟབས་མ་བདེཝ་ག་ཅི་ར་འོང་ག་ དོན་ཚན་གསུམ་བྲིས། (༣)

(Marks: 4 - set to the latest RCSC layout; the 2011 paper gave 3.)', '༡ ཁྱིམ་མཚེས་དང་ ཕྱིའི་རྒྱལ་ཁབ་ཚུ་དང་ ཟུང་ཕྱོགས་ཀྱི་ མཐུན་འབྲེལ་ རྩ་བརྟན་མ་འགྱོཝ་ལས་ རྒྱལ་ཁབ་ཀྱི་ སྲུང་སྐྱོབ་ལུ་ ཉེན་ཁ་ འོང་སྲིད།
༢ འཛམ་གླིང་གི་ དབུ་འཁྲིད་ཚུ་དང་ ཕན་ཐོགས་ཅན་གྱི་ ཞལ་འབྲེལ་ གསརཔ་ བཙུགས་མ་ཚུགས་པར་ གོང་འཕེལ་གྱི་ རྒྱབ་སྐྱོར་དང་ མཉམ་འབྲེལ་ ཉུང་སུ་ འོང་།
༣ ཕྱི་རྒྱལ་ནང་ འབྲུག་གི་ མིང་གཏམ་དང་ གནས་ཚད་ གོང་དུ་ འཕར་མི་ཚུགས་པར་ ང་བཅས་རའི་ རྒྱལ་ཁབ་ ངོ་མ་ཤེས་པ་ ལུས་འོང་།', null, '[{"point": "སྟབས་མ་བདེཝ་ དོན་ཚན་ གསུམ་ (རེ་ལུ་ ༡) - དཔེར་ན་ ཟུང་ཕྱོགས་དང་ རྒྱལ་སྤྱིའི་ མཐུན་འབྲེལ་ རྩ་བརྟན་མི་འོང་། རྒྱལ་ཁབ་ཀྱི་ སྲུང་སྐྱོབ་ ཉེན་ཁ། འབྲུག་གི་ མིང་གཏམ་དང་ གནས་ཚད་ མི་འཕར། འཛམ་གླིང་གི་ དབུ་འཁྲིད་ཚུ་དང་ ཞལ་འབྲེལ་ གསརཔ་ མི་བཙུགས། ཕྱི་རྒྱལ་གྱི་ རྒྱབ་སྐྱོར་ ཉུང་སུ།", "marks": 4.0}]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'dzongkha-comprehension'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check it before publishing.", "Real RCSC Dzongkha text taken from the PDF text layer (checked against the page images where doubtful): compare with the PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2011, older years round 2", "source": {"title": "BCSE 2011 Main Examination, Technical category, Paper I (English Language & GK; Dzongkha)", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, 'me-technical-1-2011r2-dz', 5, null, null, null, null)
  returning id
)
insert into me_q select 'D5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'D5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and relevance', 'Answers exactly what is asked with correct, relevant points (and evidence from the passage where asked).', 1.5, 1 from me_q where key = 'D5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Analysis and examples', 'Explains reasons and effects, gives Bhutanese examples and practical suggestions.', 1.0, 2 from me_q where key = 'D5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language', 'Correct grammar, spelling and vocabulary (Dzongkha items: spelling and honorifics).', 1.0, 3 from me_q where key = 'D5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Logical order, paragraphs or points.', 0.5, 4 from me_q where key = 'D5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'translation', 'འོག་ལུ་ དབྱིན་སྐད་ནང་ཡོད་མི་དོན་ཚན་དེ་ལེགས་ཤོམ་འབད་ལྷག་ཞིནམ་ལས་ རྫོང་ཁའི་ནང་སྐད་སྒྱུར་འབད། (སྐུགས་ ༡༥)

The 4th Druk Gyalpo, during his accession to throne in 1972, though he was very young, founded philosophy of GNH, with his farsighted wisdom for improving spiritual of people, which is a main source of GNH that strengthened the peace and prosperous of spiritual Country of Bhutan.

His Majesty the 5th Druk Gyalpo, Jigme Khesar Namgyal Wangchuck, accent throne in the year 2007 His Majesty for his first time presided over the 87th National Assembly of Bhutan and in his address which intimidate the Tshogkhang, "I am well aware of myself about the Kidu of people more than everyone. And kidu shall be granted directly without any intervention of mediator." Moreover, it also indicates that, the root of the GNH was also established firmly.

His Majesty prioritizes towards achieving GNH, in every aspect of development, service to country, kidu to people and cooperation with foreign countries. Moreover, he amended the planning commission as GNH commission.

(Chokey Gyeltshen, Author)', 'མི་དབང་འབྲུག་རྒྱལ་བཞི་པ་མཆོག་གིས་ སྤྱི་ལོ་ ༡༩༧༢ ལུ་ རྒྱལ་ཁྲི་ལུ་ མངའ་གསོལ་གནང་པའི་སྐབས་ སྐུ་ན་ ཕྲ་བ་ཨིན་རུང་ ཕུགས་གཟིགས་ཀྱི་ མཁྱེན་རབ་དང་ལྡན་ཏེ་ མི་སེར་གྱི་ སེམས་ཀྱི་ བདེ་སྐྱིད་ ཡར་དྲག་གཏང་ནིའི་དོན་ལུ་ རྒྱལ་ཡོངས་དགའ་སྐྱིད་དཔལ་འཛོམས་ཀྱི་ ལྟ་བ་ གཞི་བཙུགས་གནང་ཡི། འདི་ཡང་ ཆོས་ལྡན་རྒྱལ་ཁབ་ འབྲུག་གི་ ཞི་བདེ་དང་ དཔལ་འབྱོར་ རྩ་བརྟན་བཟོ་མི་ རྒྱལ་ཡོངས་དགའ་སྐྱིད་དཔལ་འཛོམས་ཀྱི་ འབྱུང་ཁུངས་ གཙོ་བོ་ཅིག་ཨིན།

མི་དབང་འབྲུག་རྒྱལ་ལྔ་པ་ འཇིགས་མེད་གེ་སར་རྣམ་རྒྱལ་དབང་ཕྱུག་མཆོག་ སྤྱི་ལོ་ ༢༠༠༧ ལུ་ རྒྱལ་ཁྲི་ལུ་ ཕེབས་ཏེ་ རྒྱལ་ཡོངས་ཚོགས་འདུ་ ཐེངས་ ༨༧ པ་ལུ་ ཐེངས་དང་པ་ ཁྲི་འཛིན་གནང་སྟེ་ ཚོགས་ཁང་ནང་ གསུང་བཤད་གནང་པའི་སྐབས་ "མི་སེར་གྱི་ སྐྱིད་སྡུག་འདི་ ང་རང་གིས་ མི་ག་ར་བཟུམ་ལས་ ལྷག་པར་ ཤེས་ཏེ་ཡོད། སྐྱིད་སྡུག་འདི་ བར་མི་ག་ནི་ཡང་ མེད་པར་ ཐད་ཀར་ གནང་འོང་།" ཟེར་ བཀའ་གནང་ཡི། འདི་གིས་ཡང་ རྒྱལ་ཡོངས་དགའ་སྐྱིད་དཔལ་འཛོམས་ཀྱི་ རྩ་བ་ བརྟན་ཏོག་ཏོ་སྦེ་ བཙུགས་ཡོདཔ་ མངོན་གསལ་སྟོནམ་ཨིན།

མི་དབང་མཆོག་གིས་ གོང་འཕེལ་གྱི་ ཕྱོགས་ག་ར་དང་ རྒྱལ་ཁབ་ལུ་ ཞབས་ཏོག་ མི་སེར་ལུ་ སྐྱིད་སྡུག་ ཕྱིའི་རྒྱལ་ཁབ་ཚུ་དང་ མཉམ་འབྲེལ་ཚུ་ནང་ རྒྱལ་ཡོངས་དགའ་སྐྱིད་དཔལ་འཛོམས་ གྲུབ་ནི་ལུ་ གཙོ་བོ་བཏོན་གནང་ཡོད། དེ་མ་ཚད་ འཆར་གཞི་ལྷན་ཚོགས་འདི་ རྒྱལ་ཡོངས་དགའ་སྐྱིད་དཔལ་འཛོམས་ལྷན་ཚོགས་སྦེ་ བསྒྱུར་བཅོས་གནང་ཡི།

(རྩོམ་པ་པོ་ ཆོས་ཀྱི་རྒྱལ་མཚན།)', null, '[{"point": "གོ་དོན་ཚངམ་ - དོན་ཚན་ཆ་ཚང་ (འབྲུག་རྒྱལ་བཞི་པ་ ༡༩༧༢ ལུ་ རྒྱལ་ཁྲི་ལུ་ཕེབས་ཏེ་ རྒྱལ་ཡོངས་དགའ་སྐྱིད་དཔལ་འཛོམས་ཀྱི་ ལྟ་བ་ གཞི་བཙུགས། འབྲུག་རྒྱལ་ལྔ་པའི་ ཚོགས་འདུ་ ཐེངས་ ༨༧ པའི་ གསུང་བཤད་དང་ སྐྱིད་སྡུག་ བར་མི་མེད་པར་ ཐད་ཀར་ གནང་ནི། གོང་འཕེལ་ཕྱོགས་ག་ར་ནང་ GNH ལུ་ གཙོ་བོ། འཆར་གཞི་ལྷན་ཚོགས་ GNH ལྷན་ཚོགས་སུ་ བསྒྱུར།)", "marks": 8}, {"point": "ཞེ་ས་དང་ ཚིག་ ཀྲིག་ཀྲི་ (རྒྱལ་ཡོངས་དགའ་སྐྱིད་དཔལ་འཛོམས། སྐྱིད་སྡུག ཕུགས་གཟིགས། བཀའ་གནང་།)", "marks": 3}, {"point": "ཡིག་སྦྱོར་དང་ བརྡ་སྤྲོད།", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'translation-english-to-dzongkha'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check it before publishing.", "English passage kept as printed in the 2011 paper, errors included (only missing spaces restored): mark on meaning. It says the Fifth King ascended the throne in 2007 (he became King on 9 December 2006); the model translates the passage as printed."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2011, older years round 2", "source": {"title": "BCSE 2011 Main Examination, Technical category, Paper I (English Language & GK; Dzongkha)", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'T1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'T1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and relevance', 'Answers exactly what is asked with correct, relevant points (and evidence from the passage where asked).', 6.0, 1 from me_q where key = 'T1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Analysis and examples', 'Explains reasons and effects, gives Bhutanese examples and practical suggestions.', 4.0, 2 from me_q where key = 'T1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language', 'Correct grammar, spelling and vocabulary (Dzongkha items: spelling and honorifics).', 3.0, 3 from me_q where key = 'T1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Logical order, paragraphs or points.', 2.0, 4 from me_q where key = 'T1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'Article 7(3) of the Constitution of Bhutan states that a Bhutanese citizen shall have the right to information. A Right to Information Bill was passed by the National Assembly in 2014 but it did not become law, and Bhutan still has no Right to Information Act. Present your arguments for or against whether Parliament should now pass a Right to Information Act. (10 marks)', 'I argue that the time has come for Parliament to pass a Right to Information Act.

The right already exists: Article 7(3) of the Constitution guarantees citizens the right to information. Without an Act, however, there is no clear procedure - whom to ask, how long an agency may take, what may be withheld and where to appeal if refused. A right without a procedure is hard to use. The bill passed by the National Assembly in 2014 stalled in the National Council and lapsed.

Arguments for an Act:
1. Transparency and accountability: officials take decisions more carefully when they know records can be seen by the public.
2. Fighting corruption: access to tender, budget and project information helps citizens, the media and the ACC detect wrongdoing.
3. Informed citizens and a stronger democracy: voters and local leaders can judge government performance on facts, not rumours.
4. Support for the media: journalists often find it hard to get official information; an Act gives them a legal route.
5. Trust: open government builds public trust; many democracies, including India, have RTI laws.

Concerns, and answers:
1. Cost and workload for small agencies - can be reduced by proactive publication of information on websites and by designated information officers.
2. Misuse or frivolous requests - small fees, clear rules and appeals can control this.
3. National security, privacy and commercial secrets - an Act lists exemptions clearly.
4. Existing channels (media, Parliament questions, websites) are useful but not a legal right for every citizen.

Conclusion: a well-designed RTI Act, with clear exemptions and sensible procedures, would make a constitutional right real and strengthen Bhutan''s young democracy and the fight against corruption.', null, '[{"point": "Clear stand; constitutional basis (Article 7(3)); RTI meaning", "marks": 2}, {"point": "Arguments for an Act: makes the right enforceable (procedure, time limits, appeals), transparency and accountability, fights corruption, informed citizens and media, trust in government, practice of other democracies", "marks": 4}, {"point": "Arguments against/ concerns: cost and workload, misuse, security and privacy, existing channels (media, Parliament, ACC, websites); how an Act can address these (exemptions, information officers, proactive disclosure); conclusion", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'topical-issues-right-to-information'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["New question replacing 2011 Topical Q4 (out of date). Sources: Business Standard (PTI), Bhutan''s National Assembly passes RTI bill (Feb 2014), https://www.business-standard.com/article/pti-stories/bhutan-s-national-assembly-passes-rti-bill-114020600888_1.html ; freedominfo.org, Bhutan National Council Delays Action on RTI Bill (May 2014), https://www.freedominfo.org/2014/05/bhutan-national-council-delays-action-rti-bill . Check the RTI status is still current before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2011, older years round 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'NB4', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and relevance', 'Answers exactly what is asked with correct, relevant points (and evidence from the passage where asked).', 4.0, 1 from me_q where key = 'NB4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Analysis and examples', 'Explains reasons and effects, gives Bhutanese examples and practical suggestions.', 2.5, 2 from me_q where key = 'NB4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language', 'Correct grammar, spelling and vocabulary (Dzongkha items: spelling and honorifics).', 2.0, 3 from me_q where key = 'NB4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Logical order, paragraphs or points.', 1.5, 4 from me_q where key = 'NB4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which is the oldest national park in the world?', null, 'Yellowstone in the USA, established in 1872, is generally regarded as the world''s first national park.', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["New question (replaces an uncertain 2011 item). Source: Encyclopaedia Britannica, ''Yellowstone National Park'', https://www.britannica.com/place/Yellowstone-National-Park"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2011, older years round 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Chitwan National Park', false, 1), ('B', 'Jigme Dorji National Park', false, 2), ('C', 'Kaziranga National Park', false, 3), ('D', 'Yellowstone National Park', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Kangchenjunga, the third highest mountain in the world, lies on the border between Nepal and which Indian state?', null, 'Kangchenjunga (8,586 m) lies on the Nepal-Sikkim border.', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["New question (replaces an uncertain 2011 item). Source: Encyclopaedia Britannica, ''Kanchenjunga'', https://www.britannica.com/place/Kanchenjunga"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2011, older years round 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Sikkim', true, 1), ('B', 'Uttarakhand', false, 2), ('C', 'Arunachal Pradesh', false, 3), ('D', 'West Bengal', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The Durand Line forms the international boundary between', null, 'The Durand Line (1893) marks the Afghanistan-Pakistan border; the McMahon Line is India-China and the Oder-Neisse Line is Germany-Poland.', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["New question (replaces an uncertain 2011 item). Source: Encyclopaedia Britannica, ''Durand Line'', https://www.britannica.com/event/Durand-Line"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2011, older years round 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Germany and Poland', false, 1), ('B', 'India and China', false, 2), ('C', 'Afghanistan and Pakistan', true, 3), ('D', 'India and Pakistan', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The national anthem of which country has music but no official words?', null, 'Spain''s national anthem, the Marcha Real, has no official lyrics; the anthems of Bahrain, Kuwait and Qatar all have words.', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["New question (replaces an uncertain 2011 item). Source: Wikipedia, ''Marcha Real'' (no official lyrics; Royal Decree 1560/1997), https://en.wikipedia.org/wiki/Marcha_Real"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2011, older years round 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'N4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Spain', true, 1), ('B', 'Kuwait', false, 2), ('C', 'Qatar', false, 3), ('D', 'Bahrain', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Bhutan''s 13th Five Year Plan covers the period', null, 'The 13th Five Year Plan runs from July 2024 to June 2029; the 12th Plan covered 2018-2023.', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["New question (replaces an uncertain 2011 item). Source: UN OHRLLS / UN DESA, Bhutan''s LDC graduation (smooth transition strategy in the 13th Five Year Plan 2024-2029), https://policy.desa.un.org/themes/cdp-news-and-events/news/bhutan-graduates-from-ldc-status"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2011, older years round 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'N5', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '2024-2029', true, 1), ('B', '2018-2023', false, 2), ('C', '2023-2028', false, 3), ('D', '2025-2030', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Bhutan became a member of the Colombo Plan, its first international organisation, in', null, 'Bhutan joined the Colombo Plan in 1962, its first membership of an international organisation; it joined the UN in 1971 and was a founding member of SAARC in 1985. (Written new instead of the India-Bhutan 1968 item, which the 2010 module already asks as a new item.)', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["New question (replaces an uncertain 2011 item). Source: The Colombo Plan Secretariat, member countries (Bhutan, 1962), https://colombo-plan.org/member-countries/"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2011, older years round 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'N6', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '1971', false, 1), ('B', '1962', true, 2), ('C', '1949', false, 3), ('D', '1985', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N6';
commit;
