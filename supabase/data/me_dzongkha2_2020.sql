-- ME Paper II (Dzongkha category): BCSE 2020, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language-current-affairs'), 'comprehension', 'Comprehension' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language-current-affairs'), 'current-affairs-bhutan', 'Current affairs: Bhutan' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language-current-affairs'), 'current-affairs-bhutan-institutions', 'Current affairs: Bhutan institutions' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language-current-affairs'), 'current-affairs-environment', 'Current affairs: environment' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language-current-affairs'), 'current-affairs-health', 'Current affairs: health' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language-current-affairs'), 'current-affairs-regional-organisations', 'Current affairs: regional organisations' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language-current-affairs'), 'current-affairs-world-days', 'Current affairs: world days' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language-current-affairs'), 'essay-economy', 'Essay: economy' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language-current-affairs'), 'essay-education', 'Essay: education' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language-current-affairs'), 'letter-writing-formal-letters', 'Letter writing: formal letters' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language-current-affairs'), 'letter-writing-informal-letters', 'Letter writing: informal letters' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language-current-affairs'), 'translation-dzongkha-to-english', 'Translation: Dzongkha to English' on conflict (subject_id, slug) do nothing;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'essay', 'Write an essay of about 300-350 words on the following topic.
(You will be awarded marks for your knowledge on the subject, analytical ability, orderly and coherent presentation of ideas, appropriate use of style, and accuracy of spelling, punctuation and grammar.)

As per the Bhutan Professional Standards for Teachers (2020), teachers in the Proficient Teacher career stage will receive an incentive of 10% proficiency allowance from 2022. Do you think this initiative of the Ministry of Education will achieve the desired outcomes? (25 marks)', 'Introduction: The Bhutan Professional Standards for Teachers (2020) describe what teachers should know and do at each career stage. From 2022, teachers who reach the Proficient Teacher stage receive a 10% proficiency allowance. I believe the initiative can achieve its goals, but only if it is implemented fairly.
For: The allowance links reward to competence instead of only years of service. It motivates teachers to update their knowledge, improve their teaching and take part in professional development. Public recognition of good practice raises the status of the profession and may help retain experienced teachers who might otherwise leave.
Doubts: Money alone rarely changes classroom practice. If assessment for the Proficient stage is unclear or seen as unfair, it may create resentment and paperwork rather than better teaching. Teachers'' effectiveness also depends on workload, class size, resources and school leadership, which an allowance does not solve.
Conditions: Transparent, evidence-based appraisal; strong mentoring and continuous professional development; support for teachers in remote schools; and regular review of whether student learning actually improves.
Conclusion: The proficiency allowance is a positive step that values professional growth. With fair assessment and real support, it can help the Ministry achieve its aim of quality teaching for every child.', null, '[{"point": "Introduction: the Bhutan Professional Standards for Teachers (career stages, standards for practice) and the 10% proficiency allowance; clear stand", "marks": 4}, {"point": "Arguments for: rewards competence and professional growth, motivates continuous learning and better teaching, recognises the profession, may help retain good teachers", "marks": 7}, {"point": "Limits/ doubts: money alone may not change practice; fair and transparent assessment needed; workload, class size and resources also matter; risk of paperwork and resentment", "marks": 7}, {"point": "Conditions for success and conclusion: fair appraisal, professional development, mentoring, monitoring of student outcomes", "marks": 4}, {"point": "Organisation, style and accuracy (300-350 words)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'essay-education'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 25,
    2700, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Dzongkha category, Paper II", "year": 2020, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'E1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'E1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and analysis', 'Relevant, well-developed points that answer exactly what is asked.', 10.0, 1 from me_q where key = 'E1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Orderly, coherent presentation; correct format for letters; paragraphs.', 6.0, 2 from me_q where key = 'E1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language accuracy', 'Grammar, spelling, punctuation and appropriate vocabulary.', 9.0, 3 from me_q where key = 'E1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'essay', 'Write an essay of about 300-350 words on the following topic.
(You will be awarded marks for your knowledge on the subject, analytical ability, orderly and coherent presentation of ideas, appropriate use of style, and accuracy of spelling, punctuation and grammar.)

"More than 200 students from class X and XII dropped out from school when the schools resumed in July" (MOE, 2020). Discuss how this issue could have been addressed despite the current COVID-19 pandemic challenges. (25 marks)', 'Introduction: When COVID-19 closed schools in March 2020, learning moved to TV, radio and online lessons. When classes X and XII resumed in July, more than 200 students did not return. Each dropout is a lost future, so the problem needed a planned response even during the pandemic.
Causes: Many students lost months of learning and confidence; some had no phone, internet or electricity to follow e-learning; families hit by lost income needed their children to work; some girls faced early marriage; others simply lost interest or feared infection.
How it could have been addressed: Schools could have kept a list of every student and contacted those who stopped participating, through teachers, local leaders and parents. Counsellors could have supported anxious students. Remedial and catch-up classes, flexible timetables and reduced syllabus would have helped students who fell behind. The government and private partners could have provided devices, data packages and printed self-instructional materials for students without access. Financial support, stipends, free meals and hostel places could have kept poor students in school. Health protocols in schools would have reassured parents.
Conclusion: The pandemic was a challenge, but early identification, flexible support and community partnership could have prevented many dropouts and protected these students'' futures.', null, '[{"point": "Introduction: school closures in 2020, reopening of classes X and XII in July, the dropout figure and why it matters", "marks": 4}, {"point": "Causes: loss of learning and confidence during closures, economic hardship and need to work, lack of devices/ internet for e-learning, early marriage, disengagement, fear of infection", "marks": 6}, {"point": "Ways it could have been addressed: tracking and contacting at-risk students, counselling, flexible schedules and remedial classes, support with devices, connectivity, TV/ radio lessons, financial help/ scholarships, hostels and meals, community and parental engagement", "marks": 9}, {"point": "Conclusion", "marks": 3}, {"point": "Organisation, style and accuracy (300-350 words)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'essay-education'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 25,
    2700, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Dzongkha category, Paper II", "year": 2020, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'E2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'E2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and analysis', 'Relevant, well-developed points that answer exactly what is asked.', 10.0, 1 from me_q where key = 'E2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Orderly, coherent presentation; correct format for letters; paragraphs.', 6.0, 2 from me_q where key = 'E2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language accuracy', 'Grammar, spelling, punctuation and appropriate vocabulary.', 9.0, 3 from me_q where key = 'E2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'essay', 'Write an essay of about 300-350 words on the following topic.
(You will be awarded marks for your knowledge on the subject, analytical ability, orderly and coherent presentation of ideas, appropriate use of style, and accuracy of spelling, punctuation and grammar.)

The financial institutions in Bhutan had waived off interest on loans and deferred the monthly loan instalment payment for a period of six months starting from April 2020. Is this practice fair for the country''s economic growth? Argue for or against. (25 marks)', 'Introduction: In April 2020, as COVID-19 hit the economy, financial institutions in Bhutan waived interest on loans and deferred monthly instalments for six months. I argue that this was fair and good for the country''s economic growth.
For: The pandemic suddenly cut the income of hotels, tour operators, transporters, small shops and many families. Without relief, many would have defaulted, lost their collateral or closed their businesses, throwing people out of work. Deferring instalments and waiving interest kept businesses alive, protected jobs and kept money circulating in the economy. It also protected the banks themselves from a wave of bad loans that could have caused a financial crisis. In an emergency that was no one''s fault, sharing the burden across society is fair.
Counterpoint: Critics say it cost banks and the government a great deal, that some borrowers who could pay also benefited, and that problems were only postponed. These are real concerns, but they could be reduced by targeting relief to affected sectors and monitoring loans afterwards.
Conclusion: On balance, the measure was a fair and necessary step that cushioned the economy, saved livelihoods and laid the base for recovery.', null, '[{"point": "Introduction: the relief measure (interest waiver and deferral under His Majesty''s Druk Gyalpo''s Relief Kidu / monetary measures) and a clear stand", "marks": 4}, {"point": "Arguments for: protects borrowers and businesses from default and closure, saves jobs, keeps money in circulation, prevents a financial crisis, social fairness in an emergency", "marks": 8}, {"point": "Arguments against/ counterpoints: cost to banks and liquidity, moral hazard (borrowers who could pay also benefit), burden on the state, possible rise in non-performing loans afterwards", "marks": 7}, {"point": "Conclusion consistent with the stand", "marks": 3}, {"point": "Organisation, style and accuracy (300-350 words)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'essay-economy'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 25,
    2700, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Dzongkha category, Paper II", "year": 2020, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'E3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'E3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and analysis', 'Relevant, well-developed points that answer exactly what is asked.', 10.0, 1 from me_q where key = 'E3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Orderly, coherent presentation; correct format for letters; paragraphs.', 6.0, 2 from me_q where key = 'E3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language accuracy', 'Grammar, spelling, punctuation and appropriate vocabulary.', 9.0, 3 from me_q where key = 'E3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'Write a letter of at least 150 words on the following situation. Marks will be awarded for correct layout, appropriate language and content.

In the Kuensel issue dated 30th November 2020, Yangtse Dzongkhag Education Office has advertised the vacancy for the post of a temporary teacher for Kholong Chhu Primary School. Write a letter to the Chief Dzongkhag Education Officer of Trashi Yangtse requesting him/her for a temporary teaching job for three months with effect from 1st March, 2021. In the letter, describe your qualification, interest and the professional experiences that justify your candidature to work in the school. (20 marks)', 'Sonam Choden
Post Box 123
Thimphu
2 December 2020

The Chief Dzongkhag Education Officer
Dzongkhag Education Office
Trashi Yangtse

Subject: Application for the post of temporary teacher, Kholong Chhu Primary School

Respected Sir/Madam,

With reference to the vacancy announcement in Kuensel dated 30th November 2020, I would like to apply for the post of temporary teacher at Kholong Chhu Primary School for three months with effect from 1st March 2021.

I hold a Bachelor''s degree in Dzongkha Language and Literature from the College of Language and Culture Studies, Taktse, and I am preparing for the Bhutan Civil Service Examination. During my studies I completed six weeks of teaching practice at a primary school, where I taught Dzongkha and helped with morning assembly and cultural programmes. I have also volunteered as a tutor for primary children in my community during the school closures this year.

I enjoy working with young children and I am keen to gain experience in a rural school. I am willing to take up any additional responsibility, such as games, clubs and boarding duties.

I have enclosed copies of my academic transcripts, citizenship identity card and character certificate. I would be grateful if you would consider my application favourably.

Thank you.

Yours faithfully,
(Signature)
Sonam Choden', null, '[{"point": "Correct formal layout: sender''s address, date, recipient''s designation and address, subject line, salutation, closing and signature", "marks": 5}, {"point": "Content: reference to the Kuensel advertisement (30 Nov 2020), the post and period (three months from 1 March 2021)", "marks": 5}, {"point": "Qualification, interest and relevant experience that justify the candidature", "marks": 7}, {"point": "Appropriate polite language, at least 150 words", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'letter-writing-formal-letters'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Dzongkha category, Paper II", "year": 2020, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'L1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'L1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and analysis', 'Relevant, well-developed points that answer exactly what is asked.', 8.0, 1 from me_q where key = 'L1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Orderly, coherent presentation; correct format for letters; paragraphs.', 5.0, 2 from me_q where key = 'L1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language accuracy', 'Grammar, spelling, punctuation and appropriate vocabulary.', 7.0, 3 from me_q where key = 'L1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'Write a letter of at least 150 words on the following situation. Marks will be awarded for correct layout, appropriate language and content.

You are a new teacher working in Chamkhar Higher Secondary School, Bumthang. Recently, in your Parent-Teacher Meeting, many parents raised the concern of their children not being able to use the cell phone for learning purposes at home. Write a letter to your friend, Dorji who teaches IT in Dungdung Middle Secondary School in Tashigang explaining to him about the inappropriate usage of cell phones by your students in the community and seeking his suggestions and advice on the matter. (20 marks)', 'Chamkhar Higher Secondary School
Bumthang
5 December 2020

Dear Dorji,

I hope you are doing well in Dungdung and that your students are keeping you busy! I am settling in at Chamkhar and enjoying my new school.

I am writing to ask for your advice. At our Parent-Teacher Meeting last week, many parents complained that their children do not use their phones for learning at home. Instead, they spend hours on games like PUBG, TikTok and Facebook, chat late into the night and sometimes watch unsuitable videos. Some students come to school sleepy and have not done their homework, and a few have been involved in quarrels that started on social media. Parents feel helpless because they do not know much about the apps or how to control them.

Since you teach IT, I am sure you know practical ways to deal with this. Could you suggest how parents can set screen-time limits and parental controls, which useful learning apps and websites students could use, and how the school could teach responsible digital citizenship? I would also like to know whether your school has any rules on phone use that I could share with my Principal.

Please write back when you are free. Take care and say hello to your family.

With warm regards,
Your friend,
Karma', null, '[{"point": "Informal letter layout: sender''s address and date, friendly salutation, closing", "marks": 4}, {"point": "Content: the PTM concern and examples of inappropriate phone use (games, social media, late nights, inappropriate content)", "marks": 7}, {"point": "Request for Dorji''s suggestions and advice as an IT teacher (e.g. parental controls, guidance, school rules)", "marks": 6}, {"point": "Friendly, appropriate tone, at least 150 words", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'letter-writing-informal-letters'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Dzongkha category, Paper II", "year": 2020, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'L2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'L2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and analysis', 'Relevant, well-developed points that answer exactly what is asked.', 8.0, 1 from me_q where key = 'L2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Orderly, coherent presentation; correct format for letters; paragraphs.', 5.0, 2 from me_q where key = 'L2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language accuracy', 'Grammar, spelling, punctuation and appropriate vocabulary.', 7.0, 3 from me_q where key = 'L2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'Write a letter of at least 150 words on the following situation. Marks will be awarded for correct layout, appropriate language and content.

You are Dawa, a farmer residing in Lobesa village in Punakha. You and your family have taken up a vegetable cultivation project to sustain your family livelihood. However, due to the availability of cheap imported vegetables in the market, the family business could not become viable. Write a letter to the Principal of Lobesa Central School, Punakha, requesting him/her to accept your supply of vegetables for the school mess. In your letter, mention the benefits and other terms and conditions you may like to propose for the supply of vegetables. (20 marks)', 'Dawa
Lobesa Village
Punakha
10 December 2020

The Principal
Lobesa Central School
Punakha

Subject: Request to supply fresh vegetables to the school mess

Respected Sir/Madam,

I am Dawa, a farmer of Lobesa village. My family has started a vegetable cultivation project to support our livelihood. We grow cabbages, cauliflower, potatoes, beans, chillies, spinach and radish. However, cheap imported vegetables in the market have made it hard for us to sell our produce, and our business is not yet viable. I therefore request you to kindly consider buying vegetables from us for the school mess.

Our vegetables are fresh, grown nearby without harmful chemicals, and can be delivered on the day they are harvested, so students will get healthier food. Buying locally also supports farmers in your own community and the national goal of food self-sufficiency, and saves transport costs.

I propose the following terms: we will supply the vegetables the mess needs each week according to a list provided by the mess in-charge; prices will be at or below the local market rate; delivery twice a week at the school; any vegetable not of good quality will be replaced free; and payment may be made monthly. We are happy to sign a contract for one academic year, to be renewed if the school is satisfied.

I look forward to your kind and favourable response.

Yours faithfully,
(Signature)
Dawa', null, '[{"point": "Correct formal layout", "marks": 5}, {"point": "Background: the family vegetable project and the problem of cheap imports", "marks": 4}, {"point": "Request and benefits: fresh, local, organic/ safe vegetables, reliable supply, supports local farmers and self-sufficiency, lower transport cost", "marks": 6}, {"point": "Terms and conditions proposed: types and quantities, price, delivery schedule, quality standards, payment terms, contract period", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'letter-writing-formal-letters'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Dzongkha category, Paper II", "year": 2020, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'L3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'L3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and analysis', 'Relevant, well-developed points that answer exactly what is asked.', 8.0, 1 from me_q where key = 'L3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Orderly, coherent presentation; correct format for letters; paragraphs.', 5.0, 2 from me_q where key = 'L3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language accuracy', 'Grammar, spelling, punctuation and appropriate vocabulary.', 7.0, 3 from me_q where key = 'L3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Read the passage below and then answer the questions that follow.
(Marks will be awarded for your ability to understand, analyze and express thoughts clearly)

Less is More (Stuart Jeffries)

The 17th century French artist Poussin is well-known for his paintings, usually set in serene and idyllic pastoral landscapes, which convey serious lessons for mankind. These messages are sometimes a bit obscure, and some continue to puzzle art historians, but in the picture Landscapes with Diogenes, things seem relatively straight forward. The ancient philosopher Diogenes is depicted casting away his last possession, a drinking bowl. He realizes he doesn''t need it after seeing a youth cupping a hand to drink from a river. The significance for us is that Diogenes'' spiritual descendants known as ''new minimalists'' are now everywhere, if not as radically possession-free as he was.

There are hundreds of websites extolling the virtues of uncluttered living. ''I can carry everything I own,'' says Kevin. ''I have a few changes of clothing, laptop, two pots, bowl, spoon, fork, futon and flask. I like sitting on the floor eating fruit, nuts, vegetables and rice.'' At this point I really hated Kevin, but I should have known better because he continued, ''The nice thing about a bare room is that you begin to notice other things like the changing sunlight during the day. Many possessions tend to tie one down mentally and physically - seeing too much permanence in inanimate objects rather than being aware of the vitality of the outside world of nature.''

Everyone is trying to cut down on things these days. People are trying to reduce their carbon footprints, their waistlines, and their monthly outgoings. What''s more, there''s a general fear that people are becoming asphyxiated by their possessions, and this is fuelled by the knowledge that, according to innumerable sociological surveys, the leading pastime these days seems to be shopping.

It''s true, sales of e-readers and e-books outstrip those of paperbacks, and we know that only losers and reactionaries buy camera film today. As a result, the need for bookshelves and photo albums is cut out. However, today''s new minimalists don''t urge us to burn our books and crush our CDs, but just make sure we have them as digital files. So, for example, I have digitized versions of some of my old vinyl LP records and haven''t, as yet, stirred myself to take the LPs to the nearest charity shop - and I admit I shall probably go on keeping them. Technology has, perhaps, gone beyond our dreams and there is always the lurking suspicion that our hard drives will crash and all will be lost. Far more important, however, is the fact that our memories are so inextricably tied to our possessions that we can''t get rid of stuff. No matter how much glossy magazines insist that we should.

We are not exactly suffering withdrawal symptoms as we try to break our addiction to objects. We are just acquiring new stuff that means we can bin or recycle our old stuff. Diogenes, who was quite the cynic philosopher, would have seen through this imposture in seconds. Those who can afford to, buy the kit to make the minimalist dream a reality, but they are still investing in commodities, just different ones from those they collected a decade earlier.

A few years ago I wrote a piece predicting the demise of incredibly expensive watches, believing that they would inevitably be eclipsed by the amazingly more versatile mobile phone, no matter how beautifully crafted and elegant they might be, but they still seem to be covetable objects of conspicuous consumption. Clearly the ostensible function of a £20k watch is negligible enticement to owning it. Here then is another manifestation of the lure of possessions - we are not only sentimental in our attachment to them, but also status driven.

I''m happy to have found another website which seems to solve a whole lot of problems at once - a thriving online advice surgery offering storage solutions. The interior designer responsible for this does not counsel getting rid of stuff, but rather recommends buying more stuff (elegant flexible trugs, colourful lidded containers) to hide the first lot of stuff from view. I love this philosophy - get that decluttered minimalist look, convince yourself you''ve got your desire for possessions under control, without having to lose a thing. There''s no reason to think such bad faith will change soon: we aren''t rootless enough to emulate Diogenes and cast away all our possessions.

Question A (5 x 1 = 5 marks)
Answer the following questions by writing the correct option against each question number, for example 6 (d).
1. In the painting of Poussin, Diogenes represents
a) a contemporary philosopher.  b) a wise philosopher.  c) the significance of minimalism.  d) the significance of possessions.
2. Which of the following lessons did the writer learn from Kevin''s website?
a) Learning to enjoy one''s natural surroundings.  b) Taking pleasure in the simple things of life.  c) Not to become tied down by the possessions.  d) Not to be too quick to judge people.
3. "The ancient philosopher Diogenes is depicted casting away his last possessions, a drinking bowl." The synonym of the word ''depicted'' used in the sentence is
a) exaggerated  b) falsified  c) deformed  d) portrayed
4. In the writer''s opinion, which of the following will NOT help people to reduce their possessions?
a) A desire to create more space.  b) A desire to do more shopping.  c) A desire to reduce their carbon footprints.  d) A desire to take advantage of the new technology.
5. (New question) The writer''s attitude towards the storage-solutions website in the last paragraph is best described as
a) sincere admiration.  b) ironic.  c) indifferent.  d) confused.', '1 (c)  2 (d)  3 (d)  4 (b)  5 (b)
1: Diogenes throwing away his last possession stands for the idea of minimalism.
2: the writer "really hated Kevin" but "should have known better" - he judged him too quickly.
4: shopping is the leading pastime and adds possessions; it does not reduce them.
5: "I love this philosophy ... convince yourself ... without having to lose a thing" and "such bad faith" - the praise is ironic.', null, '[{"point": "1 (c)", "marks": 1}, {"point": "2 (d)", "marks": 1}, {"point": "3 (d)", "marks": 1}, {"point": "4 (b)", "marks": 1}, {"point": "5 (b) - new", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Item 5 is new: the real item 5 had two defensible answers."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Dzongkha category, Paper II", "year": 2020, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, 'me-dzongkha-2-2020b1-s3-cp', 1, null, null, null, null)
  returning id
)
insert into me_q select 'S3A', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'S3A' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and analysis', 'Relevant, well-developed points that answer exactly what is asked.', 2.0, 1 from me_q where key = 'S3A';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Orderly, coherent presentation; correct format for letters; paragraphs.', 1.0, 2 from me_q where key = 'S3A';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language accuracy', 'Grammar, spelling, punctuation and appropriate vocabulary.', 2.0, 3 from me_q where key = 'S3A';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question B (5 marks)
Do you think technology has influenced people to cut down their possessions these days? Justify your answer with reference to the passage.', 'Only partly. Technology has reduced some physical possessions: e-readers and e-books now outsell paperbacks, people no longer buy camera film, and books, music and photos can be kept as digital files, so bookshelves and photo albums are less needed. However, the passage shows that people do not really let go. The writer digitized his vinyl records but still keeps the LPs; people fear their hard drives will crash; and their memories are tied to objects. Moreover, people buy new ''kit'' to live the minimalist dream, so they simply replace old possessions with new ones, and status objects like expensive watches are still bought. Technology changes what we own more than how much we own.', null, '[{"point": "Clear stand (partly/ yes or no) with reasons", "marks": 1}, {"point": "References: e-books outsell paperbacks, no camera film, no need for bookshelves and albums, digital files instead of books/ CDs", "marks": 2}, {"point": "But: people keep the old items (writer keeps his LPs), fear of hard drives crashing, memories tied to objects, they buy new ''kit''/ gadgets and expensive watches survive - so possessions are replaced rather than reduced", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Dzongkha category, Paper II", "year": 2020, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, 'me-dzongkha-2-2020b1-s3-cp', 2, null, null, null, null)
  returning id
)
insert into me_q select 'S3B', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'S3B' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and analysis', 'Relevant, well-developed points that answer exactly what is asked.', 2.0, 1 from me_q where key = 'S3B';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Orderly, coherent presentation; correct format for letters; paragraphs.', 1.0, 2 from me_q where key = 'S3B';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language accuracy', 'Grammar, spelling, punctuation and appropriate vocabulary.', 2.0, 3 from me_q where key = 'S3B';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question C (5 marks)
The concept of "Less is More" has wide application in the real world context. Describe two ways in which you can apply the concept of "Less is More" to enhance the school efficiency in Bhutan.', 'First, a ''less is more'' curriculum: instead of rushing through a heavy syllabus, schools can teach fewer topics in greater depth, with time for understanding, projects and practice. Students learn better and teachers spend less time on rushed revision, as the reduced curriculum during COVID-19 showed. Second, less administrative load: cutting unnecessary paperwork, repeated reports, long meetings and too many events, and using simple digital records, would free teachers'' time for planning lessons and helping students. Schools could also hold fewer but better-designed tests. In both cases doing less, but doing it well, makes the school more efficient.', null, '[{"point": "Way 1 described with how it improves efficiency (e.g. a reduced, focused curriculum - fewer topics taught deeply)", "marks": 2.5}, {"point": "Way 2 described with how it improves efficiency (e.g. less paperwork/ fewer meetings and events; fewer but better assessments; paperless/ digital records; decluttered classrooms; fewer, well-used resources)", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Dzongkha category, Paper II", "year": 2020, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, 'me-dzongkha-2-2020b1-s3-cp', 3, null, null, null, null)
  returning id
)
insert into me_q select 'S3C', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'S3C' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and analysis', 'Relevant, well-developed points that answer exactly what is asked.', 2.0, 1 from me_q where key = 'S3C';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Orderly, coherent presentation; correct format for letters; paragraphs.', 1.0, 2 from me_q where key = 'S3C';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language accuracy', 'Grammar, spelling, punctuation and appropriate vocabulary.', 2.0, 3 from me_q where key = 'S3C';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question D (5 marks)
Write a dialogue between you and the writer where you write a presentation together and bring out the theme of ''Less is More'' in your conversation. In your dialogue, each speaker should have five turns to speak.', 'Me: Good morning, Mr Jeffries. Our presentation is on ''Less is More''. Where should we start?
Writer: Let''s start with Poussin''s painting of Diogenes throwing away his drinking bowl - it shows how little we really need.
Me: Good idea. Then we can talk about people like Kevin who can carry everything they own.
Writer: Yes, though I admit I judged him too quickly. He says owning less helps you notice the world around you.
Me: That is a strong point. Should we include lots of slides with pictures and data?
Writer: Let''s practise what we preach - fewer slides, clear messages. Too much clutter hides the main idea.
Me: Agreed. We must also be honest that many people only replace old things with new gadgets.
Writer: Exactly - buying storage boxes to hide our stuff is not real minimalism. We keep things for sentiment and status.
Me: So our conclusion could be that less is more when we choose experiences and relationships over possessions.
Writer: Perfect. A short, simple presentation will make that point better than a long one.', null, '[{"point": "Dialogue format: two speakers, five turns each, natural conversation about preparing a presentation", "marks": 2}, {"point": "Theme of ''Less is More'' brought out (owning less, clutter, digital vs physical, status and sentimental attachment, Diogenes/ Kevin, applying it to life or the presentation itself)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Dzongkha category, Paper II", "year": 2020, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, 'me-dzongkha-2-2020b1-s3-cp', 4, null, null, null, null)
  returning id
)
insert into me_q select 'S3D', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'S3D' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and analysis', 'Relevant, well-developed points that answer exactly what is asked.', 2.0, 1 from me_q where key = 'S3D';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Orderly, coherent presentation; correct format for letters; paragraphs.', 1.0, 2 from me_q where key = 'S3D';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language accuracy', 'Grammar, spelling, punctuation and appropriate vocabulary.', 2.0, 3 from me_q where key = 'S3D';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'translation', 'Read the following passage carefully and translate it into English.
(Marks will be awarded for clarity in expression, accuracy and completeness in translation and correctness of spelling, grammar and punctuation) (25 marks)

དུས་ཅི་ སློབ་རིམ་༨པ་ཚུན་གྱི་ སློབ་གྲྭ་ཚུ་ སྒོ་མི་ཕྱེ་ནི།

༉ ནད་ཡམས་ཀོ་བིཌ་-༡༩ འི་ གནོད་ཉེན་ཆེ་བའི་ཁར་ སློབ་ཕྲུག་ཚུ་གིས་ གསོ་བའི་ཉེན་སྲུང་གི་ ཐབས་ལམ་ཚུ་ ལག་ལེན་འཐབ་མི་ཤེས་ནི་ཨིནམ་ལས་ དུས་ཅི་ སློབ་གྲྭ་ཆུང་བ་ཚུ་ སྒོ་མི་ཕྱེ་ནི་སྦེ་ ཐག་བཅད་ནུག། དེ་ཡང་ ཁ་ཙ་ གནས་ཚུལ་ཞལ་འཛོམས་ནང་གསོ་བ་བློན་པོ་ བདེ་ཆེན་དབང་མོ་གིས་ ཤེས་རིག་ལྷན་ཁག་དང་ ཨ་ལོའི་ཕམ་ཚུ་དང་ཅིག་ཁར་གྲོས་བསྟུན་འབད་དེ་ སྟབས་མ་བདེཝ་ཚུ་ ག་ཅི་ར་ཡོདཔ་ཨིན་ན་ཞིབ་དཔྱད་འབད་དེ་ སློབ་གྲྭ་ཆུང་བ་ཚུ་ སྒོ་མི་ཕྱེ་ནི་སྦེ་ ཐག་བཅད་ཅི་ཟེར་བཤད་ཅི།

གསོ་བ་བློན་པོ་གིས་ སློབ་གྲྭ་ཚུ་ སྒོ་མ་ཕྱེ་མི་དེ་གཙོ་བོ་ར་ ཉེན་སྲུང་གི་དོན་ལུ་ཨིན་ཟེར་ བཤད་པའི་ཁར་ ཉེན་སྲུང་ལུ་ཡང་ གནས་ཚད་༢ ཡོད་མི་ལས་ ཕྱི་གཟུགས་ཉེན་སྲུང་ ལགཔ་ཆུ་འཁྱུ་ནི་དང་ གཅིག་གིས་གཅིག་གི་བར་ན་ས་སྟོང་བཞག་ནི་ ཁ་རས་ལག་ལེན་དེ་ཨིནམ་ད་ གལ་སྲིད་ ཨ་ལོ་ཚུ་གིས་ དྲོད་འབར་རུང་ སླབ་མ་ཚུགས་པའི་ དཀའ་ངལ་ཡོདཔ་ལས་ ནད་འབུབ་འཐོབ་ནིའི་ ཉེན་ཁ་སྦོམ་འདུག་ཟེར་བཤད་ཅི།

མོ་གིས་འབད་བ་ཅིན་ སློབ་གྲྭ་ཆུང་བ་ཚུ་ སྒོ་མ་ཕྱེ་མིའི་གནད་དོན་གཞན་དེ་ ཕྱིའི་རྒྱལ་ཁབ་ཚུ་ནང་བལྟ་བའི་སྐབས་ མང་ཤོས་ནང་ར་སློབ་གྲྭ་ཆུང་བ་ཚུ་ལས་ ཀོ་བིཌ་-༡༩ དར་ཁྱབ་སོང་སྟེ་ཡོདཔ་ལས་ དེ་ཚུ་ལུ་གཞི་བཞག་སྟེ་ ཐག་བཅད་བཅདཔ་ཨིན་ཟེར་ཨིན་པས།

གལ་སྲིད་ ཨ་ལོ་ཆུང་ཀུ་ཚུ་ ནད་འབུབ་ཐོབ་སྟེ་ ཁོང་ར་རྐྱངམ་གཅིག་སྦེ་ ཟུར་བཞག་ནད་བརྟག་ལྟེ་བ་དང་ ངོ་རྐྱང་སྦེ་བཞག་པའི་སྐབས་ གདོང་ལེན་སྦོམ་འབྱུང་འོང་ཟེར་བཤད་ཅི།

སློབ་གྲྭ་ཚུ་ སྒོ་ཕྱེ་བའི་བསྒང་ལས་ ཚ་གྱང་ལང་དགོཔ་བྱུང་མི་དེ་ཡང་ གལ་སྲིད་ སློབ་གྲྭ་གཅིག་ནང་ལས་ ཨ་ལོ་གཅིག་ལུ་ ནད་འབུབ་ཐོབ་པ་ཅིན་ སློབ་གྲྭ་འདི་ནང་གི་ སློབ་དཔོན་དང་ སློབ་ཕྲུག་ ཨ་ལོའི་ཕམ་ཆ་མཉམ་ཟུར་བཞག་བརྟག་ཞིབ་འབད་དགོཔ་འཐོན་འོང་ཟེར་བཤད་ཅི།།

ཨིན་རུང་ ཨ་ལོ་ཡར་སྐྱེད་གཅེས་སྐྱོང་དང་གོང་འཕེལ་ལྟེ་བ་ཚུ་ ལོག་སྒོ་ཕྱེ་ནིའི་ཐད་ལུ་ ཇོ་བདག་དང་ ཨ་ལོའི་ཕམ་ཚུ་ལུ་ བཞག་སྟེ་ཡོད་པའི་ཁར་ སྒྲིག་གཞི་ཚུ་ བཟོ་བའི་བསྒང་ཡོདཔ་ཨིན་པས།

དེ་ལས་ སློབ་གྲྭ་ཚུ་ སྒོ་བསྡམ་བཞག་པའི་སྐབས་ སློབ་ཕྲུག་ཚུ་འབྲེལ་འཛིན་སྦེ་བཞག་ཐབས་ལུ་ ཡོངས་འབྲེལ་དང་ རང་ཉིད་སློབ་སྟོན་ཐོག་ལུ་ ཤེས་ཡོན་སྦྱང་བཅུག་དགོཔ་ཨིན་པས།', 'Schools up to Class VIII will not reopen this year
Because of the high risk of the COVID-19 pandemic and because young students cannot follow health safety measures, it has been decided that lower schools will not reopen this year. At a recent press conference, Health Minister Dechen Wangmo said the decision was made after consulting the Ministry of Education and parents and studying what difficulties there would be.
The Health Minister said that schools are not being reopened mainly for the sake of safety. She explained that there are two levels of protection; physical protection means washing hands, keeping a distance between one another and wearing masks. However, since children may not be able to tell even if they have a fever, there is a high risk of infection.
According to her, another reason for not reopening lower schools is that in most other countries COVID-19 spread from lower schools, and the decision was based on that experience.
She said that if young children were infected and had to be kept alone in an isolation centre, it would be a great challenge.
The reason for caution when schools reopen is that if one child in a school is infected, all the teachers, students and parents of that school would have to be quarantined and tested.
However, the reopening of early childhood care and development centres has been left to the proprietors and parents, and guidelines are being prepared.
Meanwhile, while schools remain closed, students must be kept engaged and learning through online and self-learning.', null, '[{"point": "Accuracy: the meaning of every sentence kept, with no additions or omissions (schools up to Class VIII not reopening because of COVID-19 risk and young children''s difficulty following health protocols)", "marks": 10}, {"point": "Completeness: all details (Health Minister Dechen Wangmo at the press conference; consultation with the Ministry of Education and parents; two levels of protection - handwashing, distancing, masks; children may not report fever; experience abroad; isolation of young children; quarantine of a whole school if one child is infected; ECCD centres left to proprietors and parents; online and self-learning while closed)", "marks": 6}, {"point": "Clarity and natural English expression", "marks": 5}, {"point": "Correct spelling, grammar and punctuation", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'translation-dzongkha-to-english'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 25,
    2700, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha text: please have a fluent Dzongkha reader check it before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Dzongkha category, Paper II", "year": 2020, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'T1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'T1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and analysis', 'Relevant, well-developed points that answer exactly what is asked.', 10.0, 1 from me_q where key = 'T1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Orderly, coherent presentation; correct format for letters; paragraphs.', 6.0, 2 from me_q where key = 'T1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language accuracy', 'Grammar, spelling, punctuation and appropriate vocabulary.', 9.0, 3 from me_q where key = 'T1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which following set of countries constitutes BIMSTEC?', null, 'BIMSTEC has seven members: Bangladesh, Bhutan, India, Myanmar, Nepal, Sri Lanka and Thailand. (Option d is SAARC.)', '[]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'current-affairs-regional-organisations'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Dzongkha category, Paper II", "year": 2020, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'V1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'V1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'India, Sri Lanka, Thailand, Bangladesh, Bhutan', false, 1), ('B', 'Bangladesh, India, Sri Lanka, Thailand', false, 2), ('C', 'Nepal, Bhutan, Sri Lanka, Maldives, Pakistan, Bangladesh, India, Afghanistan', false, 3), ('D', 'Bangladesh, Bhutan, India, Myanmar, Nepal, Sri Lanka, Thailand', true, 4)) as v(label, body, ok, pos) where me_q.key = 'V1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Bhutan imposed its first 21-day nationwide lockdown due to COVID-19 on', null, 'The first nationwide lockdown began on 11 August 2020 after a community case was detected.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'current-affairs-bhutan'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Dzongkha category, Paper II", "year": 2020, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'V3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'V3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '1 September 2020', false, 1), ('B', '11 August 2020', true, 2), ('C', '6 March 2020', false, 3), ('D', '1 July 2020', false, 4)) as v(label, body, ok, pos) where me_q.key = 'V3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'World Suicide Prevention Day (WSPD) is observed on', null, 'World Suicide Prevention Day is 10 September (10 October is World Mental Health Day).', '[]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'current-affairs-world-days'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Dzongkha category, Paper II", "year": 2020, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'V4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'V4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '10 September', true, 1), ('B', '20 March', false, 2), ('C', '10 October', false, 3), ('D', '20 November', false, 4)) as v(label, body, ok, pos) where me_q.key = 'V4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The National Judicial Commission comprises the following EXCEPT', null, 'Under the Constitution (Art. 21) and the Judicial Service Act, the NJC is the Chief Justice of Bhutan (Chair), the senior-most Drangpon of the Supreme Court, the Chairperson of the Legislative Committee of the National Assembly and the Attorney General.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'current-affairs-bhutan-institutions'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Dzongkha category, Paper II", "year": 2020, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'V5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'V5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The Chief Justice of Bhutan as Chairperson', false, 1), ('B', 'The Chief Justice of the High Court', true, 2), ('C', 'The Chairperson of the Legislative Committee of the National Assembly', false, 3), ('D', 'The Attorney General', false, 4)) as v(label, body, ok, pos) where me_q.key = 'V5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Why are forests important for mitigating climate change?', null, 'Forests absorb and store carbon dioxide - they are carbon sinks.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'current-affairs-environment'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Dzongkha category, Paper II", "year": 2020, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'V6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'V6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Forests provide building materials.', false, 1), ('B', 'Trees are the important source of food.', false, 2), ('C', 'Trees reflect all sunlight away from the earth.', false, 3), ('D', 'Forests serve as sink in the carbon cycle.', true, 4)) as v(label, body, ok, pos) where me_q.key = 'V6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Bhutan and India established formal diplomatic relations in the year', null, 'Formal diplomatic relations were established in January 1968 (the Friendship Treaty dates from 1949; Nehru visited in 1958).', '[]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'current-affairs-bhutan'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'V11', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '1968', true, 1), ('B', '1971', false, 2), ('C', '1949', false, 3), ('D', '1958', false, 4)) as v(label, body, ok, pos) where me_q.key = 'V11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The International Day of Yoga, adopted by the UN General Assembly in 2014, is observed every year on', null, 'The International Day of Yoga is 21 June.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'current-affairs-world-days'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'V12', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '21 December', false, 1), ('B', '21 June', true, 2), ('C', '2 October', false, 3), ('D', '21 March', false, 4)) as v(label, body, ok, pos) where me_q.key = 'V12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'On which date did the World Health Organization declare COVID-19 a global pandemic?', null, 'WHO declared a public health emergency on 30 January 2020 and a pandemic on 11 March 2020.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'current-affairs-health'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'V13', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '6 March 2020', false, 1), ('B', '30 January 2020', false, 2), ('C', '11 March 2020', true, 3), ('D', '1 April 2020', false, 4)) as v(label, body, ok, pos) where me_q.key = 'V13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Bhutan''s first COVID-19 case, detected in March 2020, was', null, 'On 6 March 2020 a 76-year-old American tourist tested positive, Bhutan''s first case.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'current-affairs-bhutan'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'V14', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'a monk returning from Nepal', false, 1), ('B', 'a truck driver from India', false, 2), ('C', 'a tourist from the United States', true, 3), ('D', 'a returning student from Australia', false, 4)) as v(label, body, ok, pos) where me_q.key = 'V14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which Druk Gyalpo first said that Gross National Happiness is more important than Gross National Product?', null, 'His Majesty the Fourth Druk Gyalpo, Jigme Singye Wangchuck, articulated the idea in the 1970s.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'current-affairs-bhutan'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'V15', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The Fourth Druk Gyalpo', true, 1), ('B', 'The Third Druk Gyalpo', false, 2), ('C', 'The Fifth Druk Gyalpo', false, 3), ('D', 'The Second Druk Gyalpo', false, 4)) as v(label, body, ok, pos) where me_q.key = 'V15';
commit;
