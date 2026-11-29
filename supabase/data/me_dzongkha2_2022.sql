-- ME Paper II (Dzongkha category): BCSE 2022, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language-current-affairs'), 'comprehension', 'Comprehension' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language-current-affairs'), 'current-affairs-bhutan', 'Current affairs: Bhutan' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language-current-affairs'), 'current-affairs-constitution-of-bhutan', 'Current affairs: Constitution of Bhutan' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language-current-affairs'), 'current-affairs-education', 'Current affairs: education' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language-current-affairs'), 'current-affairs-literature', 'Current affairs: literature' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language-current-affairs'), 'current-affairs-world', 'Current affairs: world' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language-current-affairs'), 'essay-books-and-reading', 'Essay: books and reading' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language-current-affairs'), 'essay-children-and-the-internet', 'Essay: children and the internet' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language-current-affairs'), 'essay-migration-and-youth', 'Essay: migration and youth' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language-current-affairs'), 'letter-writing-formal-letters', 'Letter writing: formal letters' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language-current-affairs'), 'translation-dzongkha-to-english', 'Translation: Dzongkha to English' on conflict (subject_id, slug) do nothing;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'essay', 'Write an essay of about 300-350 words on the following topic.
(You will be awarded marks for your knowledge on the subject, analytical ability, orderly and coherent presentation of ideas, appropriate use of style, and accuracy of spelling, punctuation and grammar)

"In a digital world, our dual challenge is how to mitigate the harms while maximizing the benefits of the internet for every child". (UNICEF Executive Director Anthony Lake, 2010-2017)
Discuss how we can maximize the benefits of the internet and make the digital world safer for young people. (25 marks)', 'Model outline:

Introduction: the internet is now part of every child''s life in Bhutan, from online classes during the pandemic to social media. As Anthony Lake said, the challenge is to keep its benefits while reducing its harms.

Maximising benefits:
1. Extend affordable connectivity and devices to rural schools so that all children, not only urban ones, can learn online.
2. Build digital literacy and coding skills in the curriculum so that children create, not only consume.
3. Develop good local content in Dzongkha and English - e-libraries, lessons, educational videos.
4. Use the internet for opportunities: online courses, freelancing, small businesses and connecting with mentors.

Making it safer:
1. Parents should guide children, agree on screen time and use parental controls.
2. Schools should teach digital citizenship: privacy, respect online, recognising scams and false news.
3. Strong laws and enforcement against cyberbullying, online sexual exploitation and fraud, with easy reporting to the police, BICMA and child protection services.
4. Platforms and telecom companies should filter harmful content and respond quickly to complaints.
5. Counselling for children affected by bullying or addiction.

Conclusion: the internet is neither good nor bad in itself. With access, skills and protection working together, Bhutan can make the digital world a safe space where every child benefits.', null, '[{"point": "Benefits to maximise: access to learning, information and e-learning, skills and creativity, communication, opportunities for youth (online work, entrepreneurship); ways to maximise (connectivity, devices, digital literacy, local content)", "marks": 8}, {"point": "Harms to mitigate and how: cyberbullying, exploitation and abuse, harmful content, addiction, privacy and fraud - through parental guidance, school digital citizenship, safety settings, laws and reporting (ICM Act, BICMA, police), platform responsibility", "marks": 8}, {"point": "Bhutanese examples and balanced conclusion", "marks": 5}, {"point": "Organisation and language accuracy within 300-350 words", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'essay-children-and-the-internet'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 25,
    2700, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Dzongkha category, Paper II", "year": 2022, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'E1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'E1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and analysis', 'Relevant, well-developed points that answer exactly what is asked.', 10.0, 1 from me_q where key = 'E1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Orderly, coherent presentation; correct format for letters; paragraphs.', 6.0, 2 from me_q where key = 'E1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language accuracy', 'Grammar, spelling, punctuation and appropriate vocabulary.', 9.0, 3 from me_q where key = 'E1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'essay', 'Write an essay of about 300-350 words on the following topic.
(You will be awarded marks for your knowledge on the subject, analytical ability, orderly and coherent presentation of ideas, appropriate use of style, and accuracy of spelling, punctuation and grammar)

Before the emergence of technological advancements, books were the sole source of information and people thronged libraries to quench their thirst for knowledge. However, today, books are losing importance as a source of information and entertainment.
To what extent do you agree? (25 marks)', 'Model outline:

Introduction: libraries were once the only gateway to knowledge; today a phone answers questions in seconds.

To a large extent I agree:
1. Search engines, websites, YouTube and social media give quick, free information, so many people no longer visit libraries.
2. For entertainment, films, games and short videos compete with novels and stories, and young people spend more time on screens than with books.
3. Surveys and teachers note declining reading habits and attention spans among students.

But books have not lost their value:
1. Books provide depth, structure and reliable knowledge that short online content cannot; serious study, research and examinations still depend on them.
2. Books are changing form rather than disappearing - e-books, audiobooks and online libraries are still reading.
3. Reading builds imagination, vocabulary, concentration and empathy; in Bhutan, reading campaigns, school and community libraries and literature festivals such as Bhutan Echoes keep the culture alive.

Conclusion: books are losing their place as the only and quickest source of information, but not their importance. Parents, schools and libraries should encourage a daily reading habit, combining printed and digital books, so that technology supports reading rather than replacing it.', null, '[{"point": "Agreement: internet, smartphones, videos and social media provide quick information and entertainment; fewer library visits; reading habits declining among youth", "marks": 8}, {"point": "Disagreement/ limits: books still valued for depth, reliability and focus; e-books and audiobooks are still books; reading campaigns (Bhutan''s reading year, libraries, literature festivals) and exams rely on books", "marks": 8}, {"point": "Clear judgement on the extent and suggestions", "marks": 5}, {"point": "Organisation and language accuracy within 300-350 words", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'essay-books-and-reading'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 25,
    2700, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Dzongkha category, Paper II", "year": 2022, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'E2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'E2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and analysis', 'Relevant, well-developed points that answer exactly what is asked.', 10.0, 1 from me_q where key = 'E2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Orderly, coherent presentation; correct format for letters; paragraphs.', 6.0, 2 from me_q where key = 'E2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language accuracy', 'Grammar, spelling, punctuation and appropriate vocabulary.', 9.0, 3 from me_q where key = 'E2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'essay', 'Write an essay of about 300-350 words on the following topic.
(You will be awarded marks for your knowledge on the subject, analytical ability, orderly and coherent presentation of ideas, appropriate use of style, and accuracy of spelling, punctuation and grammar)

Australia, Canada, and United States have become a preferred destination for most Bhutanese. Looked up to as the ''door to the future'', the number of Bhutanese applying for visas has risen over the years. However, the exodus of young Bhutanese leaving the country in their prime age is unhealthy for Bhutan, a country that always aspired to make the most of its smallness and uniqueness.
Argue for or against the statement. (25 marks)', 'Model outline (arguing FOR the statement):

Introduction: thousands of young Bhutanese have left for Australia, Canada and the USA in recent years, many of them skilled civil servants and graduates. For a country of under 800,000 people, this exodus is unhealthy.

Arguments:
1. Brain drain: teachers, nurses, doctors, engineers and ICT professionals are leaving; schools and hospitals face shortages and services suffer.
2. Demographic loss: young people in their most productive years leave, so the workforce shrinks, villages face gungtong, and the population ages.
3. Small nation, big impact: Bhutan''s strength lies in a small, united population serving the Tsawa Sum; every capable citizen who leaves is a significant loss.
4. Social costs: families are separated, children are left with grandparents, and some migrants face debt and hardship abroad.
5. Culture and identity weaken among children growing up abroad.

The other side: migrants send remittances, gain skills and exposure, and some may return to contribute; people also have the right to seek opportunities.

Way forward: create better jobs, pay and career growth at home; improve the work environment; support entrepreneurship; engage the diaspora; and attract returnees through programmes and recognition.

Conclusion: migration cannot be stopped, but the large-scale departure of young talent is unhealthy; Bhutan must make staying home a door to the future too.', null, '[{"point": "Clear stand (for or against) stated", "marks": 3}, {"point": "Arguments supporting the stand: e.g. brain drain and loss of skilled civil servants, teachers, doctors; ageing and gungtong; small population; social costs (families separated) - or for the other side: remittances, skills and exposure, return migration, individual freedom", "marks": 9}, {"point": "Recognition of the other side and Bhutanese evidence/ examples", "marks": 5}, {"point": "Solutions/ conclusion; organisation and language", "marks": 8}]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'essay-migration-and-youth'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 25,
    2700, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Dzongkha category, Paper II", "year": 2022, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'E3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'E3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and analysis', 'Relevant, well-developed points that answer exactly what is asked.', 10.0, 1 from me_q where key = 'E3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Orderly, coherent presentation; correct format for letters; paragraphs.', 6.0, 2 from me_q where key = 'E3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language accuracy', 'Grammar, spelling, punctuation and appropriate vocabulary.', 9.0, 3 from me_q where key = 'E3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'Write a letter of at least 150 words on the following situation.

You are Dorji, the village headman of Lamgong gewog in Paro. You are concerned about the increasing number of youths getting in conflict with law in your locality. Write a letter to the Superintendent of Police, Paro, highlighting your concern and provide some suggestions on how to curb such issues. (20 marks)', 'Dorji
Gup, Lamgong Gewog
Paro
(Date)

The Superintendent of Police
Royal Bhutan Police
Paro

Subject: Concern over youth getting in conflict with the law in Lamgong gewog

Respected Sir/Madam,

As the gup of Lamgong gewog, I wish to bring to your attention the increasing number of young people in our gewog who are getting into conflict with the law. In recent months there have been cases of drug and alcohol abuse, fights at night, petty theft and reckless driving. Most of those involved are school dropouts and unemployed youth. Parents are worried and the safety of our community is affected.

I would like to suggest the following measures:
1. More frequent police patrols, especially at night and on weekends, near shops and bars.
2. Awareness programmes in schools and villages on the dangers of drugs and alcohol and on the law.
3. Community policing through the gewog office, village tshogpas and De-suups.
4. Counselling and referral of affected youth to rehabilitation services.
5. Working with the gewog and dzongkhag to provide sports, skills training and job opportunities for youth.

Our gewog administration is ready to cooperate fully. I hope you will kindly consider these suggestions.

Thank you.

Yours sincerely,
(Signature)
Dorji
Gup, Lamgong Gewog', null, '[{"point": "Correct formal letter format: sender''s address and date, recipient (Superintendent of Police, Paro), subject, salutation, closing, signature", "marks": 5}, {"point": "Concern described with examples (drug and alcohol abuse, fights, theft, vandalism, reckless driving) and effects", "marks": 5}, {"point": "Practical suggestions (police patrols, awareness, counselling, youth activities and skills, parent engagement, community policing)", "marks": 6}, {"point": "Polite tone, correct language, at least 150 words", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'letter-writing-formal-letters'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Dzongkha category, Paper II", "year": 2022, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'L1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'L1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and analysis', 'Relevant, well-developed points that answer exactly what is asked.', 8.0, 1 from me_q where key = 'L1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Orderly, coherent presentation; correct format for letters; paragraphs.', 5.0, 2 from me_q where key = 'L1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language accuracy', 'Grammar, spelling, punctuation and appropriate vocabulary.', 7.0, 3 from me_q where key = 'L1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'Write a letter of at least 150 words on the following situation.

You are Pema, the school captain of Samtse Higher Secondary School, Samtse. Your school will be conducting a science exhibition on 28th December 2022. Write a letter to Dasho Dzongda, Samtse requesting him/her to grace the occasion. Include the date, time, venue and the program of the day. (20 marks)', 'Pema
School Captain
Samtse Higher Secondary School
Samtse
(Date)

Dasho Dzongda
Samtse Dzongkhag Administration
Samtse

Subject: Invitation to grace our science exhibition as chief guest

Respected Dasho,

On behalf of the students and teachers of Samtse Higher Secondary School, I have the honour to invite you to grace our annual science exhibition as the chief guest. The exhibition aims to encourage creativity and scientific thinking among students and to show projects on renewable energy, waste management, health and agriculture.

Date: 28 December 2022
Time: 9:30 a.m. to 1:00 p.m.
Venue: School multipurpose hall, Samtse Higher Secondary School

Programme:
9:30 a.m. Arrival of the chief guest and marchang ceremony
9:45 a.m. Welcome address by the Principal
10:00 a.m. Opening of the exhibition by Dasho Dzongda
10:15 a.m. Visit to the project stalls and interaction with students
11:30 a.m. Cultural programme
12:00 noon Address by the chief guest and prize distribution
12:30 p.m. Vote of thanks, followed by lunch

Your presence will greatly inspire our students. We would be grateful if you could kindly accept our invitation.

Yours faithfully,
(Signature)
Pema
School Captain', null, '[{"point": "Correct formal letter format: sender''s address and date, recipient (Dasho Dzongda, Samtse Dzongkhag Administration), subject, salutation, closing, signature", "marks": 5}, {"point": "Purpose and invitation as chief guest; date (28 December 2022), time and venue clearly given", "marks": 5}, {"point": "Programme of the day in order (arrival, marchang/ welcome, opening, address, visit to stalls, prize giving, vote of thanks)", "marks": 6}, {"point": "Polite tone, correct language, at least 150 words", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'letter-writing-formal-letters'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Dzongkha category, Paper II", "year": 2022, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'L2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'L2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and analysis', 'Relevant, well-developed points that answer exactly what is asked.', 8.0, 1 from me_q where key = 'L2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Orderly, coherent presentation; correct format for letters; paragraphs.', 5.0, 2 from me_q where key = 'L2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language accuracy', 'Grammar, spelling, punctuation and appropriate vocabulary.', 7.0, 3 from me_q where key = 'L2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'Write a letter of at least 150 words on the following situation.

You are Sangay, Principal of Mongar Higher Secondary School, Mongar. Write a letter to Education Minister, requesting him to introduce vocational stream in the school providing facility of teaching subjects such as technology, hospitality, automobile, design etc, so as to help students gain practical experience in their chosen career path before they graduate. (20 marks)', 'Sangay
Principal
Mongar Higher Secondary School
Mongar
(Date)

Hon''ble Minister
Ministry of Education and Skills Development
Thimphu

Subject: Request to introduce a vocational stream at Mongar Higher Secondary School

Respected Hon''ble Lyonpo,

I am writing to request your kind support for introducing a vocational stream at our school, offering subjects such as technology, hospitality, automobile engineering and design.

Many of our students have interest and talent in practical fields, but our school offers only the academic streams. Each year, many graduates remain unemployed because they lack practical skills, while jobs in construction, tourism, mechanics and design go to foreign workers. A vocational stream would allow students to gain hands-on experience in their chosen careers before they graduate, in line with the government''s reforms in technical and vocational education.

To start the stream, we would require:
1. Approval of the subjects and curriculum.
2. Workshops and equipment for automobile, technology and hospitality classes.
3. Trained instructors, or support from technical training institutes.
4. Links with local businesses and hotels for internships.

The school has space for workshops, and our teachers and parents fully support the idea. I humbly request you to kindly consider our proposal.

Thank you.

Yours faithfully,
(Signature)
Sangay
Principal', null, '[{"point": "Correct formal letter format: sender''s address and date, recipient (Hon''ble Minister, Ministry of Education and Skills Development, Thimphu), subject, salutation, closing, signature", "marks": 5}, {"point": "Request clearly stated with reasons (youth unemployment, skills mismatch, students'' interests, TVET reform, practical experience)", "marks": 6}, {"point": "Details of what is needed (subjects, workshops, equipment, trained teachers, links with industry) and the school''s readiness", "marks": 5}, {"point": "Polite tone, correct language, at least 150 words", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'letter-writing-formal-letters'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Dzongkha category, Paper II", "year": 2022, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'L3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'L3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and analysis', 'Relevant, well-developed points that answer exactly what is asked.', 8.0, 1 from me_q where key = 'L3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Orderly, coherent presentation; correct format for letters; paragraphs.', 5.0, 2 from me_q where key = 'L3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language accuracy', 'Grammar, spelling, punctuation and appropriate vocabulary.', 7.0, 3 from me_q where key = 'L3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Read the passage below and then answer the questions that follow.
(Marks will be awarded for your ability to understand, analyze and express thoughts clearly)

Head, hand and heart

David Goodhart [retrieved from https://engelsbergideas.com/essays/head-hand-and-heart/

[A] Human aptitude is divided into three: Head (cognitive work), hand (manual work) and heart (caring work). A good society is one with a proper balance between the aptitudes of ''head'', ''hand'' and ''heart''. The modern knowledge economy, however, has produced higher and higher returns to the highly qualified and reduced the relative pay and status of manual and caring jobs. An economic system that once had a place for those of middling and even lower cognitive abilities - in the semi-skilled jobs of the industrial era, on the land, in the military - now favours the cognitive elites and the educationally blessed. Other institutions that have stressed aptitudes other than cognitive ability have been in sharp decline across most of the West and especially in Europe. The decline of religion, family life, the military and traditional industrial employment, along with the increased demand for analytical and numerical skills in the computer and then digital age, has elevated cognitive ability above more traditional virtues and aptitudes.

[B] Sixty or 70 years ago, when we lived in somewhat less complex societies, the people who ran government and business were generally brighter and more ambitious than the average - as they still are today - but it was a time when skills and qualities other than analytical intelligence were held in higher esteem. Today the ''brightest and the best'' trump the ''decent and hardworking''. Those other qualities like character, integrity, experience and willingness to toil hard, are not irrelevant but they command less respect. But there is one overarching explanation that encompasses most of the others: cognitive ability - the analytical intelligence that helps people to pass exams when young and process data efficiently in their professional lives - has become the gold standard of human esteem, and cognitive elites have come to shape society too much in their own interests. To put it more bluntly: smart people have become too powerful.

[C] The pleasure of mastering a task and performing it well is available to people of all levels of ability. It is inevitably the case that more complex and difficult tasks, such as designing a building or helping to invent a new drug, will receive, and deserve to receive, more esteem and reward than being a postal worker or an office cleaner (albeit, a significant proportion of high qualification jobs appear less useful and productive than many low qualification jobs). We are encouraged to live increasingly ''heads'' lives, reinforced by most advances in technology that reduce opportunities for craft, and the need for human contact or attachment to specific places. By contrast, it is the relatively undervalued skills of hand and heart that promote belonging and attachment. Along the way, we have devalued both technical, practical abilities (hand), and social and empathetic skills (heart), while alienating and demoralising the people who do the jobs that require them.

[D] All across the developed world, the one quality-of-life indicator that is going down is mental health. Mental well-being depends on a sense of meaning and purpose. We create meaning and purpose through attachment, belonging, stories, and love. And through transcending a narrow sense of ourselves - the most powerful route to meaning is through self-sacrifice: giving to others. There is nothing more spiritually rewarding than caring for others, or making things with your hands. It is the pleasure of belonging, of attachment, the pleasure of being embodied, in this place and time, the pleasure of being much more than a disembodied intellect, a brain in a jar.

[E] Yet abstraction and detachment dominate our culture. Consider the ethos of the digital giants like Google and Facebook. And joining the world of cognitive achievers generally means detaching yourself from your roots. Society needs the cognitive skills of the knowledge economy but we also need the craft skills of artisans and tradesmen, and the emotional intelligence of those in caring jobs. Hand and heart skills have become chronically undervalued in the modern world. Head work is not destined to become less important in our knowledge-based economies, but there are signs that the hand and the heart will be restored to positions of greater respect.

Question A (5 x 1 = 5 marks)
Answer the following questions by writing the correct option against each question number, for example 6 (d).

1. According to the author, the society today is dominated by
a) hard-working people.  b) skilled personnel.  c) cognitive elite.  d) virtuous people.

2. Which of the following reasons is NOT the cause for the decline in traditional virtues and aptitudes?
a) mounting demand for analytical skills  b) waning religion and family life  c) advancement in technology  d) deteriorating mental health

3. What point does the writer make in paragraph C?
a) Low qualification jobs though considered insignificant can enhance attachment  b) Highly qualified jobs are deemed less significant than lowly qualified jobs  c) Lowly qualified jobs are significant but cannot add much values  d) High qualification jobs are crucial in promoting sense of belonging

4. "...there are signs that the hand and the heart will be restored to positions of greater respect." Which word best express the meaning of ''restored''?
a) replaced  b) reinstated  c) reimposed  d) redesigned

5. What is the tone of the following context: "Head work is not destined to become less important in our knowledge-based economies, but there are signs that the hand and the heart will be restored to positions of greater respect."
a) humorous  b) expectant  c) solemn  d) alarming', '1 (c)  2 (d)  3 (a)  4 (b)  5 (b)

1: "cognitive elites have come to shape society too much in their own interests ... smart people have become too powerful".
2: paragraph A lists the decline of religion and family life, demand for analytical skills and the digital age; declining mental health (paragraph D) is a result, not a cause.
3: paragraph C: "it is the relatively undervalued skills of hand and heart that promote belonging and attachment".
4: ''restored'' means brought back to a former position - reinstated.
5: the writer looks forward hopefully to greater respect for hand and heart - an expectant tone.', null, '[{"point": "1 (c)", "marks": 1}, {"point": "2 (d)", "marks": 1}, {"point": "3 (a)", "marks": 1}, {"point": "4 (b)", "marks": 1}, {"point": "5 (b)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Dzongkha category, Paper II", "year": 2022, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, 'me-dzongkha-2-2022b1-s3-cp', 1, null, null, null, null)
  returning id
)
insert into me_q select 'S3A', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'S3A' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and analysis', 'Relevant, well-developed points that answer exactly what is asked.', 2.0, 1 from me_q where key = 'S3A';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Orderly, coherent presentation; correct format for letters; paragraphs.', 1.0, 2 from me_q where key = 'S3A';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language accuracy', 'Grammar, spelling, punctuation and appropriate vocabulary.', 2.0, 3 from me_q where key = 'S3A';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question B (5 marks)
Bring out the main issues highlighted by the writer in this passage.', 'The writer raises these main issues:
1. Society needs a balance of head (cognitive), hand (manual) and heart (caring) work, but the modern knowledge economy rewards head work far more and lowers the pay and status of manual and caring jobs.
2. Cognitive ability has become "the gold standard of human esteem"; cognitive elites shape society in their own interests, while qualities like character, integrity and hard work command less respect.
3. Institutions that valued other aptitudes - religion, family, the military, industrial work - have declined.
4. People doing hand and heart jobs feel alienated and demoralised, and belonging and attachment are weakened.
5. Mental health is declining, because meaning comes from belonging, caring and making things.
6. Society needs all three; there are signs that hand and heart may regain respect.', null, '[{"point": "Imbalance: the knowledge economy rewards ''head'' (cognitive) work and has reduced the pay and status of ''hand'' (manual) and ''heart'' (caring) work; cognitive elites dominate society", "marks": 3}, {"point": "Consequences and hope: decline of traditional virtues and institutions, alienation of manual/ care workers, falling mental health, loss of belonging and roots; need for balance and signs that hand and heart will regain respect", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Dzongkha category, Paper II", "year": 2022, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, 'me-dzongkha-2-2022b1-s3-cp', 2, null, null, null, null)
  returning id
)
insert into me_q select 'S3B', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'S3B' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and analysis', 'Relevant, well-developed points that answer exactly what is asked.', 2.0, 1 from me_q where key = 'S3B';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Orderly, coherent presentation; correct format for letters; paragraphs.', 1.0, 2 from me_q where key = 'S3B';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language accuracy', 'Grammar, spelling, punctuation and appropriate vocabulary.', 2.0, 3 from me_q where key = 'S3B';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question C (5 marks)
In your opinion, who should be held more valuable, the person who work with head or who work with heart and hand?', 'In my opinion, neither should be held more valuable than the other; a society needs all three, and the hand and heart workers deserve far more respect than they now receive.
Head workers - engineers, doctors, planners, scientists - design solutions and drive progress. But a building designed by an architect needs masons and carpenters to stand; a doctor''s treatment needs nurses and caregivers to heal a patient; and food on our tables comes from farmers. During the COVID-19 pandemic in Bhutan, health workers, De-suups, drivers and farmers kept the country going.
As the passage notes, hand and heart work also gives belonging and meaning. In Bhutan, where many young people prefer office jobs and look down on manual work, we must promote the dignity of labour, fair pay and recognition for skilled and caring work. Value should be measured by contribution to society, not by the type of intelligence used.', null, '[{"point": "Clear, reasoned opinion (a balanced view that all are equally valuable is acceptable if argued)", "marks": 2}, {"point": "Reasons and examples, e.g. farmers, builders, nurses, caregivers vs. engineers, doctors, planners; interdependence; link to the passage and to Bhutan (dignity of labour, GNH)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Dzongkha category, Paper II", "year": 2022, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, 'me-dzongkha-2-2022b1-s3-cp', 3, null, null, null, null)
  returning id
)
insert into me_q select 'S3C', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'S3C' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and analysis', 'Relevant, well-developed points that answer exactly what is asked.', 2.0, 1 from me_q where key = 'S3C';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Orderly, coherent presentation; correct format for letters; paragraphs.', 1.0, 2 from me_q where key = 'S3C';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language accuracy', 'Grammar, spelling, punctuation and appropriate vocabulary.', 2.0, 3 from me_q where key = 'S3C';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question D (5 marks)
The writer laments on the fact that hand and heart skills have become chronically undervalued in the modern world. What are some suggestions you can offer to the government to make such skills valuable?', 'Suggestions to the government:
1. Better wages, allowances and career progression for skilled trades, nurses, caregivers and farmers, so that these jobs become attractive.
2. Strengthen TVET: modern institutes, recognised national qualifications and pathways to higher studies, so that technical education is not seen as second-class.
3. Recognise excellence through national awards and public honour for artisans, skilled workers and caregivers, and promote the dignity of labour in schools and media.
4. Ensure safe working conditions, insurance and pension coverage for workers in construction, agriculture and the private sector.
5. Gradually replace foreign workers with trained Bhutanese through apprenticeships and incentives.
6. Support artisans and small businesses (zorig chusum, crafts, agro-processing) with finance and markets.', null, '[{"point": "At least three practical suggestions, e.g. better pay and career paths for skilled and care workers, quality TVET with recognised qualifications, national awards/ recognition, safe working conditions and social security, awareness on dignity of labour, replacing foreign workers with trained Bhutanese, support for entrepreneurs and artisans", "marks": 3}, {"point": "Brief explanation linked to Bhutan", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Dzongkha category, Paper II", "year": 2022, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, 'me-dzongkha-2-2022b1-s3-cp', 4, null, null, null, null)
  returning id
)
insert into me_q select 'S3D', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'S3D' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and analysis', 'Relevant, well-developed points that answer exactly what is asked.', 2.0, 1 from me_q where key = 'S3D';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Orderly, coherent presentation; correct format for letters; paragraphs.', 1.0, 2 from me_q where key = 'S3D';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language accuracy', 'Grammar, spelling, punctuation and appropriate vocabulary.', 2.0, 3 from me_q where key = 'S3D';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'translation', 'Read the following passage carefully and translate it into English.
(Marks will be awarded for clarity in expression, accuracy and completeness in translation and correctness of spelling, grammar and punctuation) (25 marks)

མི་དབང་མཆོག་གིས་ རྒྱལ་གཞུང་འཛིན་སྐྱོང་སློབ་ཁང་ལས་ མཐར་འཁྱོལ་མི་ཚུ་དང་ མཇལ་ཕྲད་གནང་ཡོདཔ།

༉ ད་རིས་ མི་དབང་མངའ་བདག་རིན་པོ་ཆེ་མཆོག་གིས་ རྒྱལ་གཞུང་འཛིན་སྐྱོང་སློབ་ཁང་ནང་ལས་ སྤྱི་ལོ་༢༠༡༩-༢༠༢༢ ལུ་ སློབ་སྦྱོང་མཐར་འཁྱོལ་མི་ སྡེ་ཚན་ཚུ་དང་ མཇལ་ཕྲད་མཛད་གནང་ཡོདཔ་ཨིན་པས། དེ་ཡང་ སློབ་སྦྱོང་མཐར་འཁྱོལ་མི་༧༤༦ དང་རྒྱལ་གཞུང་འཛིན་སྐྱོང་སློབ་ཁང་གི་ ལས་བྱེདཔ་ཚུ་དང་ གཞུང་འབྲེལ་མིན་པའི་ཐོག་ལས་ གསུངས་གནངམ་དང་འབྲེལ་ མི་དབང་མངའ་ཞབས་མཆོག་གིས་ རྒྱལ་ཁབ་ཀྱི་ གདོང་ལེན་ཚུ་དང་ ད་རེས་ ང་བཅས་ལུ་ བྱུང་མི་ཚ་གྱང་ དེ་ལས་ འབྲུག་གི་མ་འོངས་པའི་གནས་སྟངས་ལེགས་ཤོམ་དང་ ཉེན་སྲུང་དང་ལྡནམ་སྦེ་ བཟོ་དགོ་པ་ཅིན་ མདུན་སྐྱོད་ཀྱི་ ཐབས་ལམ་ཚུ་ལུ་ གཙོ་བོར་བཏོན་དགོ་པའི་སྐོར་ གསུངས་གནང་ནུག།

གནད་དོན་དེ་ཚུ་གི་སྐོར་ལས་ གསལ་བཤད་མ་གནང་པའི་ཧེ་མར་ མི་དབང་མཆོག་གིས་ ད་ལས་ཕར་ རང་མདུན་ལམ་བཟང་སྟེ་འགྱོ་ནིའི་དོན་ལུ་ རང་སོའི་མི་ཚེ་སྐྱོང་ནི་དང་ ལཱ་གཡོག་འབད་ཚུགས་པའི་ ལྕོགས་གྲུབ་ཡོད་མི་ དམིགས་བསལ་དུ་ ན་གཞོན་སློབ་སྦྱོང་མཐར་འཁྱོལ་མི་ཚུ་ལུ་ བཀའ་སློབ་གནང་ནུག།

མི་དབང་མཆོག་གིས་ གསུངས་མིའི་ནང་ ང་བཅས་རའི་ དམིགས་དོན་དང་ རེ་འདུན་ཚུ་ འགྲུབ་ནིའི་དོན་ལུ་ ལཱ་ཚུ་ བརྩོན་འགྲུས་བསྐྱེད་དེ་ འགྱུར་བ་མེད་པར་ བརྟན་ཏོག་ཏོ་དང་ སྒྲིག་ལྡན་གྱི་སྒོ་ལས་ འབད་དགོཔ་དེ་ ག་ནི་་བ་ གལ་ཆེ་མི་དེ་ཡང་ ང་བཅས་ཀྱིས་ཉིན་བསྟར་བཞིན་དུ་ བརྩོན་ཤུགས་དུམ་གྲ་ཅིག་བསྐྱེད་དེ་ འབད་མི་དེ་གིས་ གྲུབ་འབྲས་སྦོམ་འཐོན་ནི་ལུ་ ལྷན་ཐབས་འབྱུང་ཚུགས་ཟེར་ཨིན་པས།

མི་དབང་མཆོག་གི་ ཐུགས་ཚ་གྱང་ཆེ་ཤོས་ར་ དཔལ་འབྱོར་གནས་སྟངས་ལུ་ཨིན་མི་དེ་ཡང་ རྒྱལ་ཁབ་ཀྱི་ ཚོང་ཁྲོམ་ཆུང་དྲགས་པའི་ཁར་ རྒྱུ་དངོས་དང་ ཞབས་ཏོག་ཚུ་ རྒྱ་ཆེ་དྲགས་སྦེ་ ཕྱིར་ཚོང་འཐབ་ས་མེད་མི་ལུ་བརྟེན་ཨིན་པས། མ་གཞི་ མ་འོངས་གནས་སྟངས་ སྒྲིང་སྒྲི་བཟོ་ནིའི་དོན་ལུ་ གཞི་རྟེན་མཁོ་ཆས་དང་ ཤེས་རིག་དེ་ གཞི་འགྱམ་ངོ་མ་ཨིན་རུང་ ད་རེས་དེ་ཚུ་ སྐྱོ་བས་སྦེ་ཡོད་ཟེར་ མི་དབང་མཆོག་གིས་ གསུངས་པའི་ཁར་ དཔལ་འབྱོར་ནུས་ལྡན་བཟོ་ནིའི་ འཆར་གཞི་མ་བརྩམ་པའི་ཧེ་མར་ གཞི་རྟེན་མཐུན་རྐྱེན་དང་ ཁྲིམས་ལུགས་གནས་སྟངས་ ལེགས་བཅོས་འབད་ནིའི་དོན་ལུ་ ཕྱག་ལཱ་གནང་དགོཔ་ ལེ་ཤ་འདུག་ཟེར་གསུངས་ནུག།

ང་བཅས་རའི་ མ་འོངས་གནས་སྟངས་ བསྒྱུར་བཅོས་འབད་དགོ་པ་ཅིན་ གོང་གི་གདོང་ལེན་ཚུ་ སེལ་ཐབས་འབད་དགོཔ་ཨིན་རུང་ཞི་གཡོག་དང་ གཞུང་སྐྱོང་གི་ འགན་འཁྲི་འབག་མི་གིས་ གོ་སྐབས་ལེན་ཐོག་ལས་ འབྲུག་འདི་ མཐར་འཁྱོལ་ཅན་གྱི་ རྒྱལ་ཁབ་སྦེ་བཟོ་ནི་གི་ འོས་ལྡན་ཐབས་ལམ་ཚུ་ བཏོན་ཚུགས་པའི་ ཡིད་ཆེས་ཡོད་ལུགས་ གསུངས་གནང་ནུག།', 'His Majesty grants an audience to graduates of the Royal Institute of Management

Today, His Majesty The King granted an audience to the groups of graduates of the Royal Institute of Management from 2019 to 2022. In an informal address to the 746 graduates and the staff of the institute, His Majesty spoke about the challenges facing the nation and our present anxieties, and about the ways forward that we must prioritise if Bhutan''s future is to be prosperous and secure.

Before speaking on these matters, His Majesty advised the graduates, especially the young ones, that from now on they must be able to support their own lives and be capable of working in order to build a good future for themselves.

His Majesty said that to achieve our goals and aspirations, it is very important to work diligently, consistently and with discipline; even a small effort made every day can help bring about great results.

His Majesty said that his greatest concern is the economy, because the country''s market is very small and it has few opportunities to export goods and services on a large scale.

Although infrastructure and education are the true foundations for a strong future, His Majesty said they are currently weak, and that a great deal of work must be done to improve infrastructure and the legal system before plans to strengthen the economy are launched.

His Majesty said that although we must overcome these challenges if we are to transform our future, he is confident that civil servants and those responsible for governance can seize the opportunity and find the right ways to make Bhutan a successful nation.', null, '[{"point": "Accuracy: the meaning of every sentence kept, with no additions or omissions; correct honorific register for His Majesty", "marks": 10}, {"point": "Completeness: all points translated (audience with 2019-2022 RIM graduates, 746 graduates, informal address, challenges and anxieties, advice to young graduates, hard work and consistency, economy - small market and limited exports, infrastructure and education, laws and systems, confidence in civil servants and leaders)", "marks": 6}, {"point": "Clarity and natural English expression", "marks": 5}, {"point": "Correct spelling, grammar and punctuation", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'translation-dzongkha-to-english'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 25,
    2700, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha text: please have a fluent Dzongkha reader check it before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Dzongkha category, Paper II", "year": 2022, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'T1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'T1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and analysis', 'Relevant, well-developed points that answer exactly what is asked.', 10.0, 1 from me_q where key = 'T1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Orderly, coherent presentation; correct format for letters; paragraphs.', 6.0, 2 from me_q where key = 'T1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language accuracy', 'Grammar, spelling, punctuation and appropriate vocabulary.', 9.0, 3 from me_q where key = 'T1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Who, among the following personalities is the recipient of 2022 Blue Planet Prize along with His Majesty the fourth Druk Gyalpo?', null, 'The 2022 Blue Planet Prize went to His Majesty the Fourth Druk Gyalpo and climate scientist Professor Veerabhadran Ramanathan.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'current-affairs-bhutan'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Dzongkha category, Paper II", "year": 2022, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'V1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'V1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Professor Jeffrey D. Sachs', false, 1), ('B', 'Professor Stephen Carpenter', false, 2), ('C', 'Professor VeeraBhadran Ramanathan', true, 3), ('D', 'Professor Tilman', false, 4)) as v(label, body, ok, pos) where me_q.key = 'V1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Who wrote the famous line, ''A thing of beauty is a joy forever?''', null, 'It is the first line of John Keats''s poem ''Endymion'' (1818).', '[]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'current-affairs-literature'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Dzongkha category, Paper II", "year": 2022, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'V2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'V2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'William Shakespeare', false, 1), ('B', 'George Orwell', false, 2), ('C', 'Charles Dickens', false, 3), ('D', 'John Keats', true, 4)) as v(label, body, ok, pos) where me_q.key = 'V2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'International Day of Happiness is observed on', null, 'The UN International Day of Happiness is 20 March.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'current-affairs-world'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Dzongkha category, Paper II", "year": 2022, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'V4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'V4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '1 March', false, 1), ('B', '20 March', true, 2), ('C', '18 March', false, 3), ('D', '24 March', false, 4)) as v(label, body, ok, pos) where me_q.key = 'V4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Article 19 of the Constitution of the kingdom of Bhutan talks about', null, 'Article 19 is ''Interim Government''; Fundamental Rights are Article 7, Spiritual Heritage Article 3 and Political Parties Article 15.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'current-affairs-constitution-of-bhutan'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Dzongkha category, Paper II", "year": 2022, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'V5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'V5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Fundamental Rights.', false, 1), ('B', 'Interim Government.', true, 2), ('C', 'Spiritual Heritage.', false, 3), ('D', 'Political Parties.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'V5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'World Water Day is celebrated every year on March 22. The theme line of World Water Day 2022 is', null, 'The 2022 theme was ''Groundwater: Making the invisible visible'' (2021: ''Valuing Water''; 2020: ''Water and Climate Change'').', '[]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'current-affairs-world'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Dzongkha category, Paper II", "year": 2022, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'V6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'V6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The World''s Water: Is there enough?', false, 1), ('B', 'Water and Climate Change', false, 2), ('C', 'Valuing Water', false, 3), ('D', 'Groundwater: Making the invisible visible', true, 4)) as v(label, body, ok, pos) where me_q.key = 'V6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the learning philosophies focus on the collaborative aspect of learning?', null, 'Social constructivism (Vygotsky) stresses that learning is built through social interaction and collaboration.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'current-affairs-education'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Dzongkha category, Paper II", "year": 2022, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'V9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'V9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Social constructivism', true, 1), ('B', 'Behaviorist constructivism', false, 2), ('C', 'Radical constructivism', false, 3), ('D', 'Cognitive constructivism', false, 4)) as v(label, body, ok, pos) where me_q.key = 'V9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'How many member states abstained from voting in an emergency session of the United Nation''s General Assembly, condemning Russia''s invasion of Ukraine?', null, 'On 2 March 2022 the resolution passed with 141 votes in favour, 5 against and 35 abstentions.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'current-affairs-world'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Dzongkha category, Paper II", "year": 2022, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'V10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'V10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '193', false, 1), ('B', '141', false, 2), ('C', '35', true, 3), ('D', '5', false, 4)) as v(label, body, ok, pos) where me_q.key = 'V10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Bhutan reopened its borders to international tourists after the COVID-19 pandemic, with a new Sustainable Development Fee, on', null, 'Bhutan reopened to tourists on 23 September 2022 with an SDF of USD 200 per night.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'current-affairs-bhutan'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2022, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'V11', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '1 June 2023', false, 1), ('B', '23 September 2022', true, 2), ('C', '1 January 2022', false, 3), ('D', '1 January 2023', false, 4)) as v(label, body, ok, pos) where me_q.key = 'V11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which country hosted the FIFA World Cup in November-December 2022?', null, 'The 2022 FIFA World Cup was held in Qatar; Argentina won.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'current-affairs-world'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2022, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'V12', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Qatar', true, 1), ('B', 'Russia', false, 2), ('C', 'United Arab Emirates', false, 3), ('D', 'Saudi Arabia', false, 4)) as v(label, body, ok, pos) where me_q.key = 'V12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The 27th Conference of the Parties to the UN Framework Convention on Climate Change (COP27) was held in November 2022 in', null, 'COP27 took place in Sharm el-Sheikh, Egypt, and agreed to set up a loss and damage fund.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'current-affairs-world'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2022, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'V13', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Sharm el-Sheikh, Egypt', true, 1), ('B', 'Dubai, United Arab Emirates', false, 2), ('C', 'Glasgow, United Kingdom', false, 3), ('D', 'Paris, France', false, 4)) as v(label, body, ok, pos) where me_q.key = 'V13';
commit;
