-- ME Paper II (Dzongkha category): BCSE 2018, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language-current-affairs'), 'comprehension', 'Comprehension' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language-current-affairs'), 'current-affairs-bhutan', 'Current affairs: Bhutan' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language-current-affairs'), 'current-affairs-bhutan-institutions', 'Current affairs: Bhutan institutions' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language-current-affairs'), 'current-affairs-bhutan-international-relations', 'Current affairs: Bhutan international relations' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language-current-affairs'), 'current-affairs-constitution', 'Current affairs: Constitution' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language-current-affairs'), 'current-affairs-books-and-authors', 'Current affairs: books and authors' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language-current-affairs'), 'current-affairs-personalities', 'Current affairs: personalities' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language-current-affairs'), 'current-affairs-world-days', 'Current affairs: world days' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language-current-affairs'), 'essay-education', 'Essay: education' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language-current-affairs'), 'essay-youth-and-society', 'Essay: youth and society' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language-current-affairs'), 'letter-writing-formal-letters', 'Letter writing: formal letters' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language-current-affairs'), 'letter-writing-informal-letters', 'Letter writing: informal letters' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language-current-affairs'), 'translation-dzongkha-to-english', 'Translation: Dzongkha to English' on conflict (subject_id, slug) do nothing;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'essay', 'Write an essay of 300-350 words on the following topic.
(You will be awarded marks for your knowledge on the subject, analytical ability, orderly and coherent presentation of ideas, appropriate use of style, and accuracy of spelling, punctuation and grammar.)

While the quality of education seems to be declining in Bhutan, the vacancies created by experienced teachers resigning have been filled by contract teachers. Do you think this strategy is helpful in solving the problem? (25 marks)', 'Introduction: Parents and policy makers worry that the quality of education in Bhutan is falling. At the same time many experienced teachers have resigned, and schools have filled the gaps with contract teachers. In my view this strategy is a useful stop-gap but does not solve the problem.
How it helps: Contract teachers ensure that classes are not left without a teacher and that the syllabus is covered. They can be recruited quickly and placed where they are needed. Many are young graduates with fresh subject knowledge, energy and good computer skills, and they cost the government less.
Why it falls short: Quality depends heavily on experience and professional training. Many contract teachers have little teaching practice and no B.Ed. Short contracts make them insecure, so some leave as soon as a better job appears, causing frequent changes that disturb students. A teacher who does not know whether he or she will be there next year is less likely to invest in long-term improvement. Most importantly, hiring contract teachers does nothing about why experienced teachers resign - heavy workloads, paperwork, rural postings, limited career growth and pay.
Better solutions: Retain experienced teachers through better working conditions, recognition and career paths; give contract teachers induction, mentoring and training, and a route to regular appointment for those who perform well.
Conclusion: Contract teachers keep the system running, but real improvement in quality needs a motivated, trained and stable teaching force.', null, '[{"point": "Introduction: concern about quality, experienced teachers resigning, contract teachers filling vacancies; clear stand", "marks": 4}, {"point": "How contract teachers help: classes are not left empty, quick and flexible recruitment, fresh graduates bring energy and subject knowledge, lower cost", "marks": 6}, {"point": "Why it does not solve the problem: lack of experience/ training, short contracts and job insecurity, high turnover, less commitment, root causes of resignation (workload, pay, recognition, rural postings) untouched", "marks": 8}, {"point": "Better solutions and conclusion (retain experienced teachers, mentoring and training for contract teachers, career path/ regularisation)", "marks": 4}, {"point": "Organisation, style and accuracy (300-350 words)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'essay-education'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 25,
    2700, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Dzongkha category, Paper II", "year": 2018, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'E1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'E1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and analysis', 'Relevant, well-developed points that answer exactly what is asked.', 10.0, 1 from me_q where key = 'E1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Orderly, coherent presentation; correct format for letters; paragraphs.', 6.0, 2 from me_q where key = 'E1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language accuracy', 'Grammar, spelling, punctuation and appropriate vocabulary.', 9.0, 3 from me_q where key = 'E1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'essay', 'Write an essay of 300-350 words on the following topic.
(You will be awarded marks for your knowledge on the subject, analytical ability, orderly and coherent presentation of ideas, appropriate use of style, and accuracy of spelling, punctuation and grammar.)

With the advent of different technologies and gadgets in the lives of youth, moral degradation seems to be a serious issue in the 21st century. Who can be the main stakeholder in solving this issue and how can this be addressed? (25 marks)', 'Introduction: Smartphones, the internet and social media have opened the world to Bhutanese youth, but they have also brought problems: disrespect for elders, cyber-bullying, exposure to violent and pornographic content, gaming addiction and online crime. Who should solve this problem, and how?
The main stakeholder: I believe parents are the main stakeholders. Values are first learned at home, and parents decide when children get devices and how they use them. Children copy what they see; parents who spend hours on their own phones cannot expect better from their children. However, parents cannot do it alone. Schools, monastic and religious institutions, the media, the government and young people themselves all share the responsibility.
How it can be addressed: Parents should set clear rules on screen time, keep devices in common rooms, use parental controls and, above all, spend time talking with their children. Schools can teach value education and digital citizenship - how to behave online, protect privacy and recognise harmful content - and run counselling services. Communities and youth centres should offer sports, scouts, volunteering and cultural activities so that young people have healthy alternatives. Religious leaders and respected elders can remind youth of Bhutanese values such as tha damtshig and ley jumdrey. The government and internet providers can block harmful content and enforce laws against cybercrime.
Conclusion: Technology is not evil in itself. With parents leading and the whole community supporting, young people can use it wisely while keeping their values.', null, '[{"point": "Introduction: technology in young people''s lives and signs of moral degradation (disrespect, cyber-bullying, unsuitable content, addiction, crime)", "marks": 4}, {"point": "The main stakeholder identified and justified (e.g. parents/ family as first teachers), with the roles of others (schools, religious bodies, media, government, youth themselves)", "marks": 7}, {"point": "Ways to address it: parental guidance and screen rules, value education and digital citizenship, role models, healthy activities, counselling, laws on harmful content", "marks": 9}, {"point": "Conclusion", "marks": 2}, {"point": "Organisation, style and accuracy (300-350 words)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'essay-youth-and-society'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 25,
    2700, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Dzongkha category, Paper II", "year": 2018, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'E2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'E2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and analysis', 'Relevant, well-developed points that answer exactly what is asked.', 10.0, 1 from me_q where key = 'E2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Orderly, coherent presentation; correct format for letters; paragraphs.', 6.0, 2 from me_q where key = 'E2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language accuracy', 'Grammar, spelling, punctuation and appropriate vocabulary.', 9.0, 3 from me_q where key = 'E2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'essay', 'Write an essay of 300-350 words on the following topic.
(You will be awarded marks for your knowledge on the subject, analytical ability, orderly and coherent presentation of ideas, appropriate use of style, and accuracy of spelling, punctuation and grammar.)

Go into any staffroom in any school and ask the teachers what their biggest complaint is. They are likely to say that they have to spend too much time on paperwork and not enough time on what they are paid to do: teach. Will paperless classroom revolutionize teaching in the Bhutanese context? (25 marks)', 'Introduction: Bhutanese teachers often complain that lesson plans, registers, reports and endless forms leave little time for teaching. A paperless classroom, where records, lessons and assessment are digital, promises relief. I believe it can greatly improve teaching, but it will not be a revolution unless some conditions are met.
Benefits: Digital lesson plans can be reused and shared, attendance and marks can be entered once and reports produced automatically, and online quizzes can be marked instantly. Teachers can use videos, simulations and online resources to make lessons lively, and give quick feedback. Schools save paper, printing and storage, and students gain digital skills they will need in the future.
Challenges: Many rural schools still have weak internet and unreliable electricity. Devices are costly and need maintenance. Some teachers lack digital skills, and students may be distracted by screens. If the system demands the same number of reports, the paperwork will simply move onto the computer. Data must also be kept safe.
Conditions: A phased plan, starting where infrastructure exists; investment in connectivity and devices; training and technical support for teachers; and, most importantly, a real reduction in unnecessary reporting.
Conclusion: A paperless classroom is a powerful tool, not a magic solution. If it truly reduces teachers'' administrative load and is supported by infrastructure and training, it can give teachers back their time for what they are paid to do - teach.', null, '[{"point": "Introduction: teachers'' paperwork burden and the idea of a paperless classroom; clear stand", "marks": 4}, {"point": "Benefits: less time on records and marking, digital lesson plans and resources, online assessment and feedback, easy sharing, saves paper and cost, prepares students for the digital world", "marks": 7}, {"point": "Challenges in Bhutan: internet and electricity in rural schools, devices and cost, teachers'' digital skills, students'' screen distraction, data security, paperwork may move online rather than disappear", "marks": 7}, {"point": "Conditions/ conclusion: phased approach, infrastructure, training, reduced reporting demands", "marks": 4}, {"point": "Organisation, style and accuracy (300-350 words)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'essay-education'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 25,
    2700, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Dzongkha category, Paper II", "year": 2018, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'E3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'E3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and analysis', 'Relevant, well-developed points that answer exactly what is asked.', 10.0, 1 from me_q where key = 'E3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Orderly, coherent presentation; correct format for letters; paragraphs.', 6.0, 2 from me_q where key = 'E3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language accuracy', 'Grammar, spelling, punctuation and appropriate vocabulary.', 9.0, 3 from me_q where key = 'E3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'Write a letter of at least 150 words on the following situation. Marks will be awarded for correct layout, appropriate language and content.

Write a letter to one of your former professors requesting him/her to be your referee. Your letter should include why you need the letter and why you choose him/her to be your referee. (20 marks)', 'Karma Yangzom
Post Box 456
Thimphu
10 October 2018

Dr Tashi Phuntsho
Lecturer, Department of Dzongkha
College of Language and Culture Studies
Taktse, Trongsa

Subject: Request to be my referee

Respected Sir,

I hope this letter finds you in good health. I was your student in the Bachelor of Arts in Language and Culture programme from 2014 to 2017, and you supervised my final-year project on Dzongkha folk songs.

I am applying for a scholarship for a Master''s degree in Linguistics at a university in Thailand. The application asks for two letters of reference from people who know my academic work, and the deadline is 15 November 2018. I would be most grateful if you could write one for me.

I chose you because you taught me for three years and guided my research closely, so you know my abilities, my writing and my commitment better than anyone else. Your recommendation would carry great weight with the selection committee.

I have attached my curriculum vitae, transcripts and the scholarship details. The university will send you a short form by e-mail. Please let me know if you need any further information.

Thank you very much for your time and support.

Yours sincerely,
(Signature)
Karma Yangzom', null, '[{"point": "Correct formal layout: sender''s address, date, recipient''s name/ designation and address, subject line, salutation, closing and signature", "marks": 5}, {"point": "Polite request and reminder of who you are (course, year)", "marks": 3}, {"point": "Why the reference is needed: the job/ scholarship/ course, deadline, what the referee will be asked", "marks": 6}, {"point": "Why this professor: taught/ supervised you, knows your work and character; offer of documents (CV); thanks; at least 150 words", "marks": 6}]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'letter-writing-formal-letters'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Dzongkha category, Paper II", "year": 2018, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'L1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'L1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and analysis', 'Relevant, well-developed points that answer exactly what is asked.', 8.0, 1 from me_q where key = 'L1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Orderly, coherent presentation; correct format for letters; paragraphs.', 5.0, 2 from me_q where key = 'L1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language accuracy', 'Grammar, spelling, punctuation and appropriate vocabulary.', 7.0, 3 from me_q where key = 'L1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'Write a letter of at least 150 words on the following situation. Marks will be awarded for correct layout, appropriate language and content.

You want to read a particular book which cannot be found in any of the book shops in Thimphu. Write a letter to your friend who lives in Delhi requesting him to send you that book. In your letter, you should mention the title of the book and why you are particularly interested in reading that book. (20 marks)', 'Changzamtog
Thimphu
12 October 2018

Dear Ugyen,

How are you and how is life in Delhi? I hope your studies are going well and that you are not suffering too much from the heat and traffic!

I am writing to ask you a favour. I have been looking everywhere for the book "Long Walk to Freedom" by Nelson Mandela, but none of the bookshops in Thimphu has it, and they say an order would take months. Delhi has so many big bookshops that I am sure you can find it easily.

I am particularly keen to read it because I am preparing for the civil service examination and want to learn about great leaders and their values. Mandela spent 27 years in prison and still forgave his enemies and united his country. I believe his story of patience, courage and service will inspire me and also give me ideas for my essay writing. My English teacher also recommended it highly.

Could you please send it with someone travelling to Bhutan, or by post? I will pay you back the cost of the book and postage through mobile banking as soon as you tell me the amount.

Thank you so much. Do let me know if you need anything from home - I can send you some ema datshi chillies!

With warm wishes,
Your friend,
Dechen', null, '[{"point": "Informal letter layout: sender''s address and date, friendly salutation, closing", "marks": 4}, {"point": "Greeting and the request, with the title (and author) of the book", "marks": 5}, {"point": "Why the reader is particularly interested in the book (convincing reasons)", "marks": 7}, {"point": "Practical details (how to send, paying back) and friendly tone, at least 150 words", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'letter-writing-informal-letters'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Dzongkha category, Paper II", "year": 2018, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'L2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'L2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and analysis', 'Relevant, well-developed points that answer exactly what is asked.', 8.0, 1 from me_q where key = 'L2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Orderly, coherent presentation; correct format for letters; paragraphs.', 5.0, 2 from me_q where key = 'L2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language accuracy', 'Grammar, spelling, punctuation and appropriate vocabulary.', 7.0, 3 from me_q where key = 'L2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'Write a letter of at least 150 words on the following situation. Marks will be awarded for correct layout, appropriate language and content.

As a resident living in the heart of Thimphu city with two school-going children, your concern is that they cannot concentrate on their studies owing to too much noise from the Clock Tower. Write a letter to the official concerned suggesting ways to curb this noise pollution. You should mention who else is being affected and two solutions for this problem. (20 marks)', 'Dorji Wangchuk
Norzin Lam
Thimphu
15 October 2018

The Thrompon
Thimphu Thromde
Thimphu

Subject: Noise pollution from the Clock Tower Square

Respected Sir,

I live near the Clock Tower Square with my family and two school-going children. I am writing to request your help with the noise that comes from the square almost every evening.

Concerts, shows, promotional events and loudspeakers often continue late into the night. My children, who are in classes VIII and X, cannot concentrate on their homework or prepare for their examinations, and they go to school tired.

We are not the only ones affected. Many students in the neighbourhood face the same problem. Elderly people and patients who need rest, babies, and people who work night shifts cannot sleep, and shops and offices nearby find it hard to work.

I would like to suggest two solutions. First, the Thromde could fix time and volume limits: events with loudspeakers should end by 9 p.m. and keep sound within a set decibel level, with permits that can be cancelled if the rules are broken. Second, large concerts and shows could be moved to an open venue away from homes, such as the Changlimithang grounds, leaving the Clock Tower for quieter gatherings.

I hope you will take action soon so that our children can study in peace.

Yours faithfully,
(Signature)
Dorji Wangchuk', null, '[{"point": "Correct formal layout", "marks": 5}, {"point": "The problem: loud music/ events and loudspeakers at the Clock Tower square and its effect on the children''s studies", "marks": 4}, {"point": "Who else is affected: other students, the elderly, the sick, night-shift workers, babies, offices and shops nearby", "marks": 5}, {"point": "Two practical solutions (e.g. time limits and volume limits for events/ loudspeakers, permits and monitoring, moving big events to another venue)", "marks": 6}]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'letter-writing-formal-letters'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Dzongkha category, Paper II", "year": 2018, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'L3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'L3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and analysis', 'Relevant, well-developed points that answer exactly what is asked.', 8.0, 1 from me_q where key = 'L3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Orderly, coherent presentation; correct format for letters; paragraphs.', 5.0, 2 from me_q where key = 'L3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language accuracy', 'Grammar, spelling, punctuation and appropriate vocabulary.', 7.0, 3 from me_q where key = 'L3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Read the passage below and then answer the questions that follow.
(Marks will be awarded for your ability to understand, analyze and express thoughts clearly)

Why You Should Start Learning a Foreign Language

Tomáš Garrigue Masaryk, a Czech sociologist and philosopher, said once, "As many languages you know, as many times you are a human being." It is difficult to deny the wisdom of these words. Every language is not just a number of rules and grammatical constructions allowing you to understand other people; it is rather a reflection (and at the same time - a determinant) of mentality, the way of thinking of the people who speak it. Learning a language ideally involves not only memorizing a bunch of new words, but also studying its native country''s culture and history, digging into its contemporary context, following its evolution. Believe it or not, but your native language has shaped your personality in the same way your parents and surroundings have. Logically, the more languages you know, the more diverse and profound of a person you can become; by understanding paradigms different from yours, you can broaden your outlook and become more open-minded; you will be able to read between the lines, developing your communications with other people not just in a regular - verbal - way, but in the dimension of gestures, circumlocutions, allegories, etc. You can view it as adopting and integrating a new personality in your mind, which occurs every time you dig deeper into a new language.

Of course, there are more pragmatic and less philosophical reasons to begin studying foreign languages. Since ancient times, people who could communicate with foreigners have been valued greatly. Commerce, diplomacy, and cultural exchange would be difficult or even impossible if there were no people able to converse with the representatives of other countries. Nowadays, the situation has not changed much, even despite the existence of numerous computer-assisted translation tools. Try having business correspondence with a Japanese company using only Google Translate or any of the more advanced tools, and you will realize how inferior they are compared to a real translator or interpreter. Considering that nowadays there are many companies expanding their business abroad, the demand for qualified people speaking at least one foreign language is extremely high. Even if you will not be travelling around the world all the time, you will still be more valued at work (Fluentin3months). Besides, it will be easier for you to find a job in a different country.

Besides your career, there are many other reasons for learning a foreign language. Have you ever found yourself in a situation when you are alone in an unfamiliar country, unable to find your hostel two hours past midnight, and completely unable to say anything in this country''s language? You approach people with a silly smile on your face (you hope it looks polite, but in fact it is rather suspicious), trying to show them your map; some of them ignore you, others nod their heads and start talking quickly, pointing their fingers in all directions - but you cannot understand them. Finally, you find a taxi driver who agrees to help you, and as a result, your ride takes about five minutes, and the driver charges you a hundred dollars. As weird as it may sound to a person from an English-speaking environment, the rest of the world does not speak English; in some countries - European countries, for example - you will find people able to communicate in it, but usually, the farther to the South or to the East you travel, the less English-speaking people you will be able to find. Now, imagine how great it would be to travel to China, for instance, and to have the following conversation:

- Hello! Can you help me?
- Wow!
- What?
- You speak Chinese!
- Oh, yes, a little bit.
- That''s cool, I''ve never met a foreigner able to speak Chinese.
- Well, I just like studying foreign languages. Do you know what transport I should take to get to this hostel (you show it on your map)?
- Oh, you don''t need transport - the hostel is just two blocks away from here. Just walk down this street till you see the crossroad, and then turn right, and you should see it.
- Great! Thanks for your help.
- You''re welcome. Enjoy your stay in China.

When we are at home and a tourist asks us directions, we take it for granted that he or she speaks English. Sometimes we cringe because of their accents or twisted grammar; however, in other countries, people are more grateful when you try to speak their language, and you can find even more help than you are required.

Besides, being able to speak a foreign language can save you a whole lot of money and/or time. If you are a regular English-speaking tourist, you have two options to get to your destination from the airport: either by a shuttle, which is slow (and once you miss one for some reason, you have to wait for a long time until another one arrives), or by taxi, which can cost you a fortune. However, when talking to people in the airport, you can rather often find an alternative; for example, you can learn about a cheaper local bus, or you can run into a person who will agree to drive you up to the city for free, or for a considerably lower sum of money than a taxi (FluentU). This works especially well in poorer countries, where locals are eager to earn some extra coin.

This is not to mention you can easily make new friends from abroad. Even if you are a reserved or introverted person, when abroad, you have to communicate with other people - otherwise, you will not be able to enjoy your travel and sustain yourself. Besides, if you are staying in a hostel or a guest house, the atmosphere of numerous strangers from all over the world gathered at one place often disposes and inspires communication. Sometimes, connections you make when travelling can last for years, transforming into friendships, business contacts, or even romantic relationships. All this is not possible (or would be much harder to achieve) if you do not speak a foreign language (Lingholic).

Learning foreign languages is extremely beneficial for personal development. Not only does it allow you to better understand other cultures and mentalities, but it also enriches your personality with new outlooks, makes you more open-minded - which is extremely valuable nowadays. Besides, speaking at least one foreign language can significantly improve your travelling experience, help you make new friends from abroad, and start business or romantic relationships. In addition, professionals who speak foreign languages are more valued by their companies, and often get a chance to work in different countries. Tomáš Garrigue Masaryk used to say, "As many languages you speak, as many times you are a human being," and it is definitely true.
(Source: https://academichelp.net)

Question A (5 x 1 = 5 marks)
Answer the following questions by writing the correct option against each question number, for example 6 (d).
1. (New question) According to the writer, computer-assisted translation tools such as Google Translate are
a) inferior to a real translator or interpreter.  b) better than a human interpreter for business letters.  c) the reason why foreign languages are no longer needed.  d) used only by Japanese companies.
2. (New question) The story of the tourist who pays a hundred dollars for a five-minute taxi ride shows that
a) taxis are always cheaper than shuttles.  b) not knowing the local language can cost you money.  c) taxi drivers in every country speak English.  d) tourists should never travel at night.
3. The word ''enriches'' (last paragraph) means
a) increases  b) enhances  c) devalues  d) impoverishes
4. "Connections you make when travelling can last for years, transforming into friendships, business contacts, or even romantic relationships." This is possible if
a) you have the art of learning languages.  b) you do not have the art of learning languages.  c) you are an extrovert.  d) you are romantic.
5. "Take it for granted" is an idiomatic phrase. The most correct meaning as evinced in the text is
a) to consider it as unfailingly true.  b) to anticipate correctly.  c) to underestimate or undervalue someone.  d) to consider something as innately available.', '1 (a)  2 (b)  3 (b)  4 (a)  5 (a)
1: "you will realize how inferior they are compared to a real translator or interpreter."
2: unable to ask directions, the tourist is overcharged; later the writer says a foreign language "can save you a whole lot of money and/or time".
3: learning languages ''enriches'' (improves, enhances) your personality.
4: the writer says all this is not possible, or much harder, "if you do not speak a foreign language" - so it is possible if you learn languages.
5: at home we assume, without question, that a tourist speaks English - we treat it as certainly true.', null, '[{"point": "1 (a) - new", "marks": 1}, {"point": "2 (b) - new", "marks": 1}, {"point": "3 (b)", "marks": 1}, {"point": "4 (a)", "marks": 1}, {"point": "5 (a)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Items 1 and 2 are new: the real item 1 had two defensible answers and the real item 2 had no correct answer."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Dzongkha category, Paper II", "year": 2018, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, 'me-dzongkha-2-2018b1-s3-cp', 1, null, null, null, null)
  returning id
)
insert into me_q select 'S3A', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'S3A' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and analysis', 'Relevant, well-developed points that answer exactly what is asked.', 2.0, 1 from me_q where key = 'S3A';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Orderly, coherent presentation; correct format for letters; paragraphs.', 1.0, 2 from me_q where key = 'S3A';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language accuracy', 'Grammar, spelling, punctuation and appropriate vocabulary.', 2.0, 3 from me_q where key = 'S3A';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question B (5 marks)
How do we become more diverse and profound when we know more languages? Do you agree with the author? Justify.', 'According to the writer, a language is not only a set of rules but a reflection of the mentality of the people who speak it. Learning a new language means studying the culture, history and present life of its people. By understanding ways of thinking different from our own, we broaden our outlook, become more open-minded, and learn to read between the lines and understand gestures, hints and allegories. Each new language is like adding a new personality to our mind, so we become more diverse and profound.
I agree. In Bhutan, a person who speaks Dzongkha, English and Sharchopkha or Lhotshamkha can understand people from different regions, enjoy their songs and jokes, and see problems from several points of view. Knowing English opens world literature and ideas, while Dzongkha connects us to our own traditions. Such a person is usually more tolerant and understanding.', null, '[{"point": "How (from the passage): each language reflects a people''s way of thinking; learning it means studying culture and history; understanding other paradigms broadens the outlook and makes us open-minded; reading between the lines, gestures and allegories; ''a new personality''", "marks": 3}, {"point": "Own stand (agree/ disagree) with a relevant justification or example (e.g. Dzongkha, English and Hindi/ Nepali speakers in Bhutan)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Dzongkha category, Paper II", "year": 2018, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, 'me-dzongkha-2-2018b1-s3-cp', 2, null, null, null, null)
  returning id
)
insert into me_q select 'S3B', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'S3B' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and analysis', 'Relevant, well-developed points that answer exactly what is asked.', 2.0, 1 from me_q where key = 'S3B';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Orderly, coherent presentation; correct format for letters; paragraphs.', 1.0, 2 from me_q where key = 'S3B';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language accuracy', 'Grammar, spelling, punctuation and appropriate vocabulary.', 2.0, 3 from me_q where key = 'S3B';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question C (5 marks)
What fact does the author reveal about English language as you travel farther to the South or to the East? What will enable you to have a great travel in China?', 'The writer reveals that, contrary to what English speakers assume, most of the world does not speak English. In some European countries people can communicate in it, but the farther you travel to the South or the East, the fewer English speakers you will find.
What will make travel in China great is being able to speak Chinese, even a little. In the dialogue, the local person is delighted that a foreigner speaks Chinese and gladly explains that the hostel is just two blocks away, so the traveller needs no transport. Speaking the local language brings friendly help, saves money and time, and makes the stay enjoyable.', null, '[{"point": "Fact: the rest of the world does not speak English; in Europe some people can, but the farther south or east you travel, the fewer English speakers you find", "marks": 2.5}, {"point": "China: being able to speak (some) Chinese - locals are surprised and grateful, help you willingly (the hostel was two blocks away), you save money and time and enjoy your stay", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Dzongkha category, Paper II", "year": 2018, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, 'me-dzongkha-2-2018b1-s3-cp', 3, null, null, null, null)
  returning id
)
insert into me_q select 'S3C', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'S3C' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and analysis', 'Relevant, well-developed points that answer exactly what is asked.', 2.0, 1 from me_q where key = 'S3C';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Orderly, coherent presentation; correct format for letters; paragraphs.', 1.0, 2 from me_q where key = 'S3C';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language accuracy', 'Grammar, spelling, punctuation and appropriate vocabulary.', 2.0, 3 from me_q where key = 'S3C';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question D (5 marks)
Explain the line "As many languages you speak, as many times you are a human being."', 'Masaryk means that every language we learn makes us more fully human. A language is not just words and grammar; it carries the history, culture, values and way of thinking of a people. When we learn a new language, we gain a new way of seeing the world - almost a new personality - and can share the thoughts, humour and feelings of another people. As the passage says, this broadens our outlook and makes us open-minded. We can make friends across borders, understand other cultures from the inside and live a richer life. So, the more languages we speak, the more ''lives'' we are able to live, and the more complete we become as human beings.', null, '[{"point": "Meaning: each language carries a culture and a way of thinking, so each new language adds a new perspective/ ''personality'' - you live more fully as a human being", "marks": 3}, {"point": "Support from the passage or own example (understanding other cultures, open-mindedness, friendships, career), clearly expressed", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Dzongkha category, Paper II", "year": 2018, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, 'me-dzongkha-2-2018b1-s3-cp', 4, null, null, null, null)
  returning id
)
insert into me_q select 'S3D', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'S3D' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and analysis', 'Relevant, well-developed points that answer exactly what is asked.', 2.0, 1 from me_q where key = 'S3D';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Orderly, coherent presentation; correct format for letters; paragraphs.', 1.0, 2 from me_q where key = 'S3D';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language accuracy', 'Grammar, spelling, punctuation and appropriate vocabulary.', 2.0, 3 from me_q where key = 'S3D';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'translation', 'Read the following passage carefully and translate it into English.
(Marks will be awarded for clarity in expression, accuracy and completeness in translation and correctness of spelling, grammar and punctuation) (25 marks)

༉ ད་རེས་ནངས་པར་ སྲིད་དོན་ཚོགས་པ་༤ གི་ འདེམས་ངོ་ཚུ་གིས་ མི་མང་རོད་འགྲན་ཚུ་ནང་ ངན་ལྷད་ཀྱི་ གྲོས་བསྡུར་འབད་མི་དེ་གིས་ སྲིད་ཚོགས་གང་རུང་ གཞུང་སྐྱོང་ནིའི་ གོ་སྐབས་འཐོབ་པ་ཅིན་ ངན་ལྷད་སྔོན་འགོག་གི་ ཐབས་ལམ་བཏོན་ནི་ལུ་ ལྷན་ཐབས་འབྱུང་ནི་ཨིན་མས།

ངན་ལྷད་ཟེར་མི་དེ་ གཞུང་དངུལ་ལོག་སྤྱོད་འབད་མི་རྐྱངམ་གཅིག་ལུ་ གོ་ནི་མེན་པར་ ངན་པ་ག་ཅི་ནང་འབད་རུང་ ལྷད་ཞུགས་མི་ཚུ་ལུ་ ངན་ལྷད་ཟེར་ སླབ་དོ་ཡོདཔ་ད་ ངན་ལྷད་ལྷམ་པ་མ་འདྲཝ་ལེ་ཤ་ཡོད་མི་དེ་ཡང་ མི་མང་ཐོན་ཁུངས་ནང་ མི་མང་གི་ མ་དངུལ་དང་ རྒྱུ་དངོས་ མི་སྟོབས་ཐོན་ཁུངས་ དབང་འཛིན་ བརྡ་དོན་ དུས་ཚོད་ རང་བཞིན་ཐོན་ཁུངས་ གཞན་ཡང་ ནང་འཁོད་ལས་དང་ ཕྱི་ཁའི་འབྱུང་ཁུངས་ཚུ་གི་ཐོག་ལས་ བཟོ་ཡོད་པའི་ ཐོན་ཁུངས་གཞན་གྱི་རིགས་ཚུ་ ཚུལ་མིན་ལོག་སྤྱོད་དང་ ལྐོག་ཟ་འབད་བ་ཅིན་ ངན་ལྷད་གྲངས་སུ་ཚུདཔ་ཨིན།

ངན་ལྷད་ཚུ་གི་གྲས་ལས་ མགུ་རྙོགས་དྲགས་དེ་ར་ སྲིད་བྱུས་དང་འབྲེལ་བའི་ ངན་ལྷད་ཨིནམ་ད་ འདི་བཟུམ་མའི་ གནད་དོན་ནང་ ཐ་ན་ ངན་ལྷད་བཀག་སྡོམ་ལྷན་ཚོགས་ལུ་ དམིགས་བསལ་གྱི་ མཁས་མཆོག་ཡོད་ན་མ་གཏོགས་ དེ་མིན་ སྲིད་བྱུས་ཀྱི་ ངན་ལྷད་བདའ་ཟུན་ཚུགས་པར་ ལཱ་ཁག་བཏངམ་ཨིན་མས།

ད་རེས་ནངས་པར་ ངན་ལྷད་བཀག་སྡོམ་ལྷན་ཚོགས་ལུ་ ཉོགས་བཤད་མང་ཤོས་ར་ ལས་སྡེ་ཚུ་ནང་ ལས་བྱེདཔ་གསར་བཙུགས་སྐབས་ ཉེ་རིང་དང་ མཐུན་འགྱུར་ལ་སོགས་པའི་ ངན་ལྷད་ཚུ་ ལག་ལེན་འཐབ་དོ་ཡོད་པའི་སྐོར་བཀོད་དོ་ཡོདཔ་ད་ ད་རེས་སྲིད་དོན་ངོ་ཚབ་ཚུ་གིས་ རྒྱང་མཐོང་རོད་བསྡུར་ནང་ ངན་ལྷད་དང་འབྲེལ་བའི་ གནད་དོན་ཚུ་གི་སྐོར་ལས་ ལོ་རྒྱུས་སླབ་ཨིན་རུང་ གོང་ལུ་འཁོད་མི་ ངན་ལྷད་འདྲ་མིན་སྣ་ཚོགས་ཀྱི་སྐོར་ གྲོས་བསྡུར་གནང་པ་ཅིན་ དེ་ཚུ་ སྔོན་འགོག་འབད་ནིའི་ ཐབས་ལམ་ཚུ་ཡང་ བརྗེ་སོར་འབད་ཚུགས་ནི་ཨིན་མས།', 'The recent discussion on corruption by the candidates of the four political parties in the public debates will help whichever party gets the chance to form the government to find ways to prevent corruption.
Corruption is not understood as only the misuse of government money; any wrongdoing in which there is dishonesty is called corruption, and it takes many different forms. In the use of public resources, if public money and property, human resources, power, information, time, natural resources and other kinds of resources created from internal and external sources are misused or embezzled, it counts as corruption.
Among the kinds of corruption, the most complicated is policy-related corruption. In such matters, it is difficult even for the Anti-Corruption Commission to investigate policy corruption unless it has special experts.
At present, most of the complaints made to the Anti-Corruption Commission are about corruption such as nepotism and favouritism in the recruitment of employees in agencies. Although the political representatives recently spoke generally about issues related to corruption in the television debates, if they had discussed the different kinds of corruption mentioned above, they could also have exchanged ideas on ways to prevent them.', null, '[{"point": "Accuracy: the meaning of every sentence kept, with no additions or omissions (debate on corruption by the candidates of the four parties will help the party that forms the government find ways to prevent corruption)", "marks": 10}, {"point": "Completeness: all details (corruption is not only misuse of government money; the list of resources - public money and property, human resources, power, information, time, natural resources, internal and external sources - misuse and embezzlement; policy corruption the most complex, hard for the ACC to investigate without special experts; most complaints are about nepotism and favouritism in recruitment; TV debates spoke in general terms)", "marks": 6}, {"point": "Clarity and natural English expression", "marks": 5}, {"point": "Correct spelling, grammar and punctuation", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'translation-dzongkha-to-english'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 25,
    2700, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha text: please have a fluent Dzongkha reader check it before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Dzongkha category, Paper II", "year": 2018, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'T1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'T1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and analysis', 'Relevant, well-developed points that answer exactly what is asked.', 10.0, 1 from me_q where key = 'T1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Orderly, coherent presentation; correct format for letters; paragraphs.', 6.0, 2 from me_q where key = 'T1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language accuracy', 'Grammar, spelling, punctuation and appropriate vocabulary.', 9.0, 3 from me_q where key = 'T1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The catchphrase for Royal Civil Service Commission is', null, '"Excellence in Service" is the RCSC''s banner on its annual reports and on the Bhutan Civil Service Rules and Regulations 2023.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'current-affairs-bhutan-institutions'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Dzongkha category, Paper II", "year": 2018, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'V1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'V1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '"Dedication to Tsa Wa Sum"', false, 1), ('B', '"Excellence in Work"', false, 2), ('C', '"Excellence in Service"', true, 3), ('D', '"Excellence in Performance"', false, 4)) as v(label, body, ok, pos) where me_q.key = 'V1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'GNH-Day in Bhutan is observed on', null, '11 November, the birth anniversary of His Majesty the Fourth Druk Gyalpo, who gave the GNH philosophy, is celebrated as GNH Day.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'current-affairs-bhutan'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Dzongkha category, Paper II", "year": 2018, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'V3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'V3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '11th November', true, 1), ('B', '21st February', false, 2), ('C', '4th June', false, 3), ('D', '5th February', false, 4)) as v(label, body, ok, pos) where me_q.key = 'V3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The First Schedule of the Constitution of the Kingdom of Bhutan is', null, 'Article 5 refers the National Flag and National Emblem to the First Schedule; the National Anthem is in the Second Schedule (Article 6).', '[]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'current-affairs-constitution'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Dzongkha category, Paper II", "year": 2018, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'V4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'V4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Oath or Affirmation of Secrecy', false, 1), ('B', 'The National Anthem of Bhutan', false, 2), ('C', 'The National Flag and the National Emblem of Bhutan', true, 3), ('D', 'Oath or Affirmation of Office', false, 4)) as v(label, body, ok, pos) where me_q.key = 'V4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Bhutan joined the World Bank and the International Monetary Fund in', null, 'Bhutan became a member of the IMF (28 September 1981) and of the World Bank in 1981.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'current-affairs-bhutan-international-relations'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Dzongkha category, Paper II", "year": 2018, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'V5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'V5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '1971', false, 1), ('B', '1982', false, 2), ('C', '1991', false, 3), ('D', '1981', true, 4)) as v(label, body, ok, pos) where me_q.key = 'V5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The first person of Indian origin and also the first Asian to be awarded the Nobel Prize was', null, 'Rabindranath Tagore won the Nobel Prize in Literature in 1913 for Gitanjali.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'current-affairs-personalities'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Dzongkha category, Paper II", "year": 2018, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'V8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'V8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Amartya Sen', false, 1), ('B', 'Rabindranath Tagore', true, 2), ('C', 'C.V. Raman', false, 3), ('D', 'Mother Teresa', false, 4)) as v(label, body, ok, pos) where me_q.key = 'V8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The International Day of Peace is observed on', null, 'The UN''s International Day of Peace is 21 September.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'current-affairs-world-days'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Dzongkha category, Paper II", "year": 2018, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'V10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'V10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '21st September', true, 1), ('B', '15th September', false, 2), ('C', '8th September', false, 3), ('D', '5th September', false, 4)) as v(label, body, ok, pos) where me_q.key = 'V10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which literary award, first given in 1969, is awarded every year for the best novel written in English and published in the UK or Ireland?', null, 'The Booker Prize was first awarded in 1969; the Pulitzer is American and the Sahitya Akademi Award is Indian.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'current-affairs-books-and-authors'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2018, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'V11', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The Sahitya Akademi Award', false, 1), ('B', 'The Booker Prize', true, 2), ('C', 'The Pulitzer Prize', false, 3), ('D', 'The Nobel Prize in Literature', false, 4)) as v(label, body, ok, pos) where me_q.key = 'V11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Earth Day, first observed in 1970 and now marked in more than 190 countries, falls every year on', null, 'Earth Day is 22 April. (22 March is World Water Day, 5 June World Environment Day, 16 September World Ozone Day.)', '[]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'current-affairs-world-days'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2018, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'V12', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '16 September', false, 1), ('B', '5 June', false, 2), ('C', '22 March', false, 3), ('D', '22 April', true, 4)) as v(label, body, ok, pos) where me_q.key = 'V12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Under the Constitution of the Kingdom of Bhutan (Article 23), a citizen may vote in elections only if he or she is not younger than', null, 'Article 23(2): every citizen who is not less than 18 years of age and is registered in the civil registry of the constituency for at least one year may vote.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'current-affairs-constitution'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2018, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'V13', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '18 years', true, 1), ('B', '21 years', false, 2), ('C', '16 years', false, 3), ('D', '25 years', false, 4)) as v(label, body, ok, pos) where me_q.key = 'V13';
commit;
