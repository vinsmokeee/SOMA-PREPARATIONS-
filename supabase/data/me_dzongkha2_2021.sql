-- ME Paper II (Dzongkha category): BCSE 2021, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language-current-affairs'), 'comprehension', 'Comprehension' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language-current-affairs'), 'current-affairs-bhutan-economy', 'Current affairs: Bhutan economy' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language-current-affairs'), 'current-affairs-bhutan-geography', 'Current affairs: Bhutan geography' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language-current-affairs'), 'current-affairs-bhutan-governance', 'Current affairs: Bhutan governance' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language-current-affairs'), 'current-affairs-constitution-of-bhutan', 'Current affairs: Constitution of Bhutan' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language-current-affairs'), 'current-affairs-awards', 'Current affairs: awards' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language-current-affairs'), 'current-affairs-development-partners', 'Current affairs: development partners' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language-current-affairs'), 'current-affairs-history', 'Current affairs: history' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language-current-affairs'), 'current-affairs-quotations', 'Current affairs: quotations' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language-current-affairs'), 'current-affairs-world', 'Current affairs: world' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language-current-affairs'), 'essay-food-self-sufficiency', 'Essay: food self-sufficiency' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language-current-affairs'), 'essay-graduate-unemployment', 'Essay: graduate unemployment' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language-current-affairs'), 'essay-robots-and-ai-at-work', 'Essay: robots and AI at work' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language-current-affairs'), 'letter-writing-formal-letters', 'Letter writing: formal letters' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language-current-affairs'), 'translation-dzongkha-to-english', 'Translation: Dzongkha to English' on conflict (subject_id, slug) do nothing;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'essay', 'Write an essay of 300-350 words on the following topic.
(You will be awarded marks for your knowledge on the subject, analytical ability, orderly and coherent presentation of ideas, appropriate use of style, and accuracy of spelling, punctuation and grammar)

Many job vacancies are announced every day or week in the national newspapers and social media, but the number of unemployed university graduates is not decreasing. This shows that the educational institutes have failed to equip the graduates adequately. Argue for or against the above given context. (25 marks)', 'Model outline (arguing that institutes are only PARTLY to blame):

Introduction: vacancies appear every week, yet thousands of Bhutanese graduates remain jobless. Is education the only culprit?

Where institutes have failed:
1. Courses are often theory-heavy, with little practical training, internships or industry links.
2. Graduates lack soft skills - communication, problem solving, teamwork, ICT.
3. Programmes are not matched with the labour market; many graduate in the same fields.
4. Weak career guidance leaves students unaware of real opportunities.

Other causes:
1. Many graduates wait for civil service or office jobs and avoid private-sector, technical or farm work.
2. Many advertised vacancies need technical skills or experience (electricians, plumbers, mechanics, accountants with experience), which general graduates do not have.
3. The private sector is small and pays less, and job security is low.
4. Some vacancies are filled by foreign workers because employers prefer cheaper labour.

Conclusion: the statement is true only in part. Institutes must update curricula, expand internships and teach employable skills; graduates must change their attitude towards work; and the government and private sector must create decent jobs. Unemployment is a shared problem with shared solutions.', null, '[{"point": "Clear stand (for or against) stated", "marks": 3}, {"point": "Arguments for: skills mismatch, theory-heavy courses, weak practical/ soft skills, few internships, outdated curricula, poor career guidance", "marks": 8}, {"point": "Arguments against/ other causes: graduates'' preference for civil service and white-collar jobs, attitude to blue-collar work, vacancies needing technical skills or experience, small private sector, many vacancies for foreign workers", "marks": 8}, {"point": "Conclusion with suggestions; organisation and language", "marks": 6}]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'essay-graduate-unemployment'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 25,
    2700, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Dzongkha category, Paper II", "year": 2021, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'E1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'E1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and analysis', 'Relevant, well-developed points that answer exactly what is asked.', 10.0, 1 from me_q where key = 'E1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Orderly, coherent presentation; correct format for letters; paragraphs.', 6.0, 2 from me_q where key = 'E1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language accuracy', 'Grammar, spelling, punctuation and appropriate vocabulary.', 9.0, 3 from me_q where key = 'E1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'essay', 'Write an essay of 300-350 words on the following topic.
(You will be awarded marks for your knowledge on the subject, analytical ability, orderly and coherent presentation of ideas, appropriate use of style, and accuracy of spelling, punctuation and grammar)

Food self-sufficiency is being able to meet consumption needs (particularly for staple food crops) from own production rather than by buying or importing. Discuss how Bhutan can achieve food self-sufficiency. (25 marks)', 'Model outline:

Introduction: Bhutan imports much of its rice, vegetables and meat, mainly from India. The pandemic and border closures showed how risky this dependence is.

Challenges: steep terrain and small, scattered plots; shortage of farm labour as young people migrate to towns; fallow land (gungtong); damage by wild animals; poor irrigation and farm roads; climate change; low prices and weak markets.

How to achieve self-sufficiency:
1. Irrigation and water harvesting so that farmers are not dependent on rain.
2. Farm mechanisation (power tillers, harvesters) suited to hills, and farm machinery hiring centres.
3. Improved, climate-resilient seeds, soil management and technical support from extension workers.
4. Commercial and cooperative farming on consolidated land; youth-in-agriculture schemes and land leasing of fallow land.
5. Protection from wildlife through electric fencing and crop insurance.
6. Assured markets, buy-back schemes, cold storage and processing to reduce waste.
7. Easy credit (for example through BDBL and CSI banks) and support for young agri-entrepreneurs.
8. Consumer awareness to buy local and diversify diets with maize, buckwheat and potatoes.

Conclusion: complete self-sufficiency may be difficult, but Bhutan can greatly raise self-reliance in staples and vegetables through investment, technology and by making farming attractive to youth, strengthening food security and the economy.', null, '[{"point": "Present situation and challenges: dependence on rice and vegetable imports, small/ fragmented land, steep terrain, labour shortage and rural-urban migration, fallow land, wildlife damage, irrigation, climate change", "marks": 8}, {"point": "Measures: irrigation and farm roads, mechanisation, improved seeds and technology, commercial and cooperative farming, youth in agriculture, wildlife protection (electric fencing), markets, storage and processing, credit and insurance, land use policy, organic/ climate-smart farming", "marks": 10}, {"point": "Analysis and Bhutanese examples; conclusion", "marks": 3}, {"point": "Organisation and language accuracy within 300-350 words", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'essay-food-self-sufficiency'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 25,
    2700, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Dzongkha category, Paper II", "year": 2021, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'E2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'E2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and analysis', 'Relevant, well-developed points that answer exactly what is asked.', 10.0, 1 from me_q where key = 'E2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Orderly, coherent presentation; correct format for letters; paragraphs.', 6.0, 2 from me_q where key = 'E2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language accuracy', 'Grammar, spelling, punctuation and appropriate vocabulary.', 9.0, 3 from me_q where key = 'E2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'essay', 'Write an essay of 300-350 words on the following topic.
(You will be awarded marks for your knowledge on the subject, analytical ability, orderly and coherent presentation of ideas, appropriate use of style, and accuracy of spelling, punctuation and grammar)

The use of robots and artificial intelligence in workplaces should not be encouraged as it increases the rate of unemployment. Argue for or against the statement. (25 marks)', 'Model outline (arguing AGAINST the statement):

Introduction: robots and artificial intelligence are changing workplaces worldwide. Some fear mass unemployment, but discouraging them would be a mistake.

Arguments:
1. Technology creates new jobs as it replaces old ones - programmers, technicians, data analysts, maintenance workers. The computer and the internet eliminated some jobs but created many more.
2. Robots can take over dangerous, dirty and repetitive work (mining, factory assembly, handling chemicals), protecting human health.
3. AI improves productivity and quality: faster diagnosis in hospitals, personalised learning, better weather forecasting and disaster warning.
4. For a small country like Bhutan with labour shortages, automation in construction, agriculture and services can reduce dependence on foreign workers.
5. Countries that refuse technology fall behind in competitiveness.

The other side: some routine jobs will disappear, and workers without skills may suffer, increasing inequality.

Way forward: prepare people rather than stop technology - reskilling and lifelong learning, ICT and AI skills in schools and TVET, social protection during transition, and rules for ethical use of AI.

Conclusion: robots and AI should be encouraged wisely; the real danger is not technology but failing to prepare our workforce for it.', null, '[{"point": "Clear stand stated", "marks": 3}, {"point": "Arguments supporting the stand chosen (e.g. against: AI raises productivity, creates new jobs, does dangerous/ repetitive work, improves services in health, education; history of technology; or for: job losses in routine work, inequality)", "marks": 9}, {"point": "Recognition of the other side with examples (including Bhutan)", "marks": 5}, {"point": "Conclusion/ suggestions (reskilling, policy); organisation and language", "marks": 8}]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'essay-robots-and-ai-at-work'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 25,
    2700, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Dzongkha category, Paper II", "year": 2021, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'E3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'E3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and analysis', 'Relevant, well-developed points that answer exactly what is asked.', 10.0, 1 from me_q where key = 'E3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Orderly, coherent presentation; correct format for letters; paragraphs.', 6.0, 2 from me_q where key = 'E3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language accuracy', 'Grammar, spelling, punctuation and appropriate vocabulary.', 9.0, 3 from me_q where key = 'E3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'Write a letter of at least 150 words on the following situation. Marks will be awarded for correct layout, appropriate language and content.

You are an employee of a private company in Bumthang who is being frequently harassed by your immediate supervisor. Write a letter to the Director of the company about this issue. Your letter should explain the nature of harassment, how this has affected you and what do you expect the Director to do about this. (20 marks)', '(Name)
(Designation), (Company name)
Chamkhar, Bumthang
(Date)

The Director
(Company name)
Bumthang

Subject: Complaint of harassment by my immediate supervisor

Respected Sir/Madam,

I am writing to bring to your notice the harassment I have been facing from my immediate supervisor, Mr/Ms ......, over the past four months.

He/She often shouts at me and uses insulting language in front of colleagues, criticises my work unfairly, assigns me work outside my duties late in the evening, and has threatened to give me a poor performance rating if I complain. On (date), I was humiliated during a staff meeting for a mistake that was not mine.

This has affected me badly. I feel anxious and stressed, I have difficulty sleeping, and my confidence and performance at work have suffered. I have even considered resigning, though I enjoy my job.

I humbly request you to:
1. Conduct a fair and confidential inquiry into the matter.
2. Ensure that I am protected from any retaliation.
3. Take appropriate action under the company''s service rules and the Labour and Employment Act.
4. If possible, arrange for me to report to another supervisor until the matter is resolved.

I am ready to provide further details and names of witnesses.

Thank you for your understanding.

Yours faithfully,
(Signature)
(Name)', null, '[{"point": "Correct formal letter format: sender''s address and date, recipient''s designation and address, subject line, salutation, closing and signature", "marks": 5}, {"point": "Content: nature of the harassment with specific incidents and dates (e.g. verbal abuse, humiliation, unfair assignments, inappropriate remarks), effects on health, morale and work, what is expected (inquiry, confidentiality, protection from retaliation, action under company rules and the Labour and Employment Act)", "marks": 11}, {"point": "Polite, firm tone; correct language; at least 150 words", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'letter-writing-formal-letters'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Dzongkha category, Paper II", "year": 2021, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'L1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'L1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and analysis', 'Relevant, well-developed points that answer exactly what is asked.', 8.0, 1 from me_q where key = 'L1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Orderly, coherent presentation; correct format for letters; paragraphs.', 5.0, 2 from me_q where key = 'L1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language accuracy', 'Grammar, spelling, punctuation and appropriate vocabulary.', 7.0, 3 from me_q where key = 'L1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'Write a letter of at least 150 words on the following situation. Marks will be awarded for correct layout, appropriate language and content.

You live in a crowded part of Gelephu Thromde, and every night your neighbour''s teen-aged son plays his guitar loudly. This has not stopped despite several requests and complaints to his parents. Write a letter to the Superintendent of Police, Gelephu, explaining the situation and how it has been affecting your life, and what action against the neighbour you expect the police to take. (20 marks)', '(Name)
House no. ......, (Area), Gelephu Thromde
Sarpang
(Date)

The Superintendent of Police
Royal Bhutan Police
Gelephu

Subject: Complaint about late-night noise from my neighbour

Respected Sir/Madam,

I wish to report a problem of continuous late-night noise in our neighbourhood in Gelephu Thromde. The teenage son of my neighbour, Mr ......, plays his guitar loudly every night from about 10 p.m. until after midnight, sometimes with amplifiers and friends.

I have requested the family politely several times and complained to his parents, but the noise has not stopped. Because our houses are very close, my family cannot sleep. My two children cannot concentrate on their studies before their examinations, and my elderly mother, who is unwell, is disturbed every night. I go to work tired, and my health has been affected.

I do not wish to harm the boy, who is young and talented. I would therefore request you to:
1. Visit the family and advise them about the disturbance caused to neighbours.
2. Fix reasonable hours for playing music.
3. Take appropriate action under the relevant rules on public nuisance if the noise continues.

I would be grateful for your kind help in restoring peace in our neighbourhood.

Yours faithfully,
(Signature)
(Name)
Contact: ......', null, '[{"point": "Correct formal letter format: sender''s address and date, recipient''s designation and address, subject line, salutation, closing and signature", "marks": 5}, {"point": "Content: the situation (loud guitar every night, times, requests to parents unheeded), effects (sleep, children''s studies, health, elderly), reasonable action expected (police visit and warning, counselling, set quiet hours, action under noise rules if it continues)", "marks": 11}, {"point": "Polite, firm tone; correct language; at least 150 words", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'letter-writing-formal-letters'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Dzongkha category, Paper II", "year": 2021, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'L2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'L2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and analysis', 'Relevant, well-developed points that answer exactly what is asked.', 8.0, 1 from me_q where key = 'L2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Orderly, coherent presentation; correct format for letters; paragraphs.', 5.0, 2 from me_q where key = 'L2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language accuracy', 'Grammar, spelling, punctuation and appropriate vocabulary.', 7.0, 3 from me_q where key = 'L2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'Write a letter of at least 150 words on the following situation. Marks will be awarded for correct layout, appropriate language and content.

You were recently driving along the town when, suddenly, your car went into a deep pothole in the middle of the road causing a major damage to the car.
Write a litter to the Director, Road Safety and Transport Authority (RSTA), explaining the situation. Your letter should state who you think should bear the cost of repairing the car and what you expect the RSTA to do. (20 marks)', '(Name)
(Address), Thimphu
(Date)

The Director
Road Safety and Transport Authority
Thimphu

Subject: Damage to my car caused by a pothole on the town road

Respected Sir/Madam,

I am writing to report an incident on (date) at about 7 p.m. While I was driving slowly along (name of road) in the town, my car (registration no. BP-1-A....) suddenly went into a deep pothole in the middle of the road. There was no warning sign or barrier, and the pothole was filled with water, so it could not be seen.

The front wheel, suspension and bumper of my car were badly damaged. The workshop has estimated the repair cost at Nu ......, and I have attached photographs and the estimate.

I believe the authority responsible for maintaining the road - the thromde or the Department of Roads - should bear the cost of repair, since the accident was caused by poor maintenance and the absence of any warning, not by my negligence.

I request the RSTA to:
1. Forward my complaint to the responsible road authority and help me receive compensation.
2. Ensure that dangerous potholes are repaired quickly and marked with warning signs.
3. Carry out regular road safety inspections so that other road users are not harmed.

Thank you for your kind attention.

Yours faithfully,
(Signature)
(Name)
Contact: ......', null, '[{"point": "Correct formal letter format: sender''s address and date, recipient''s designation and address, subject line, salutation, closing and signature", "marks": 5}, {"point": "Content: the incident (date, time, place, pothole, no warning sign), damage and repair estimate, who should bear the cost with reasons (road owner - thromde/ Department of Roads - negligence in maintenance), what RSTA should do (coordinate with road authorities, inspect and repair roads, warning signs, guide on compensation)", "marks": 11}, {"point": "Polite, firm tone; correct language; at least 150 words", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'letter-writing-formal-letters'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Dzongkha category, Paper II", "year": 2021, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'L3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'L3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and analysis', 'Relevant, well-developed points that answer exactly what is asked.', 8.0, 1 from me_q where key = 'L3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Orderly, coherent presentation; correct format for letters; paragraphs.', 5.0, 2 from me_q where key = 'L3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language accuracy', 'Grammar, spelling, punctuation and appropriate vocabulary.', 7.0, 3 from me_q where key = 'L3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Read the passage below and then answer the questions that follow.
(Marks will be awarded for your ability to understand, analyze and express thoughts clearly)

Babu Chhiri

Obituary from The Times, London

Among the tough and tireless Sherpa people who serve the international expeditions to the world''s highest mountains, Babu Chhiri Sherpa was a national hero and icon. Everest became his specialty and he reached the 29,028 foot summit 10 times, holding the record for the fastest ascent and becoming the first man to survive a night "camping" on the summit.

He died on the mountain he had helped so many clients climb in what first reports suggest was an elementary accident. While taking photographs alone above the notorious Khumbu ice-fall, he fell more than 100 feet into a crevasse. Climbers on the Kathmandu Metropolitan Everest expedition, which he was leading, retrieved his body.

Babu Chhiri did much to improve the status of the Sherpas who cheerfully carry loads for traditionally small reward, supporting the attempts on the giant peaks that are natural backdrop to their villages. There is a stark distinction between the locals simply doing a tough job for which they are naturally equipped and mountaineers whose motive for risking their lives on Everest and its lofty neighbours are more elusive.

Mountaineers pay handsomely for the privilege of facing the physical and objective dangers the Himalayas present. George Mallory famously attempted Everest "because it is there," and while western mountaineers today reach for some intellectual justification for exploring this tilted wilderness, the Sherpas have more pragmatic reasons. Babu Chhiri climbed to provide for his six daughters, to give them a better life than, as he put it, than "having to carry someone else''s gear up Everest.

He concentrated on Everest because the biggest reputations are forged on the biggest mountains. But he was not the epitome of a mountain athlete, being short and even plumply built. His father, Lhakpa Sherpa, was one of the porters hired by the British expedition led by Colonel John Hunt which first conquered the Everest in 1953; in the early 1980s. Babu Chhiri was set to follow his career as a load-carrier in the trekking business. But it was not until 1989, when a Soviet expedition engaged him on an expedition to traverse Kanchenjunga, that he first showed exceptional talent as a high-altitude mountaineer. The climbers spent 100 days on the mountain, which allowed him a crash course in climbing techniques and revealed his remarkable tolerance for surviving at altitudes mountaineers regard as a "death zone." Ten climbers completed the traverse and two of them, accompanied by Babu Chhiri, reached the 28,208 foot summit of Kanchenjunga. Unlike Soviet climbers, he got there without the added boost from bottled oxygen that only a few years earlier many had regarded as essential for survival in thin air above 26,000 feet. Throughout his mountaineering career he never resorted to what the Sherpas once called "English air."

Babu Chhiri beat the speed record up and down the mountain. Starting from base camp, a acclimatized mountaineer may expect to take four days to reach the top. The previous fastest time to the top and back, set by Kaji Sherpa in 1998, was 20 hours. Babu Chhiri jogged into the base camp from the summit in less than 17 hours. In Kathmandu he was given a hero''s welcome.

Sherpas in general have the lungs, stamina and a natural in-built resistance to the effects of thin air; to these qualities Babu Chhiri added a shrewd professionalism. He was an executive director and major shareholder in Nomad Expeditions and was devoted to winning for the local community more of the hard currency earned by the trekking and mountaineering industry in Nepal. His ambition had been to make two ascents of Everest in 2001, which would have established him as having climbed the mountain more times than any other person. Sadly instead, he has joined the 167 climbers and Sherpas who have died on Everest.

(Taken from Passages: Literature and Language)

Question A (5 x 1 = 5 marks)
Answer the following questions by writing the correct option against each question number, for example 6 (d).

1. The purpose of the above article is to
a) celebrate the life of Babu Chhiri.  b) announce the death of Babu Chhiri.  c) advertise the achievements of Babu Chhiri.  d) inform people about the qualities of the Sherpas.

2. "The English air" mentioned in the essay refers to
a) the air of England.  b) the air that is manufactured in England.  c) the air "bottled up" in England.  d) the air available in bottles.

3. Climbers on the Kathmandu Metropolitan Everest expedition, which he was leading, retrieved his body. The word ''retrieved'' can be best replaced by
a) identified.  b) discovered.  c) recovered.  d) recognised.

4. The article implies that Babu Chhiri was not naturally equipped to be a mountain climber because he
a) did not have an education English to guide the climbers.  b) lacked communication skills.  c) climbed faster than the others.  d) was short and fat.

5. The last paragraph mentions about ''hard currency'' which is most likely about money that
a) has long durability.  b) most developed nations use.  c) can be easily converted to other currencies.  d) can be easily exchanged for gold.', '1 (a)  2 (d)  3 (c)  4 (d)  5 (c)

1: an obituary reviews and honours a person''s life and achievements (the death is the occasion, not the purpose).
2: "English air" is bottled oxygen, which Babu Chhiri never used.
3: ''retrieved'' means brought back - recovered.
4: "he was not the epitome of a mountain athlete, being short and even plumply built".
5: hard currency is money (such as US dollars) that is widely accepted and easily converted.', null, '[{"point": "1 (a)", "marks": 1}, {"point": "2 (d)", "marks": 1}, {"point": "3 (c)", "marks": 1}, {"point": "4 (d)", "marks": 1}, {"point": "5 (c)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Dzongkha category, Paper II", "year": 2021, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, 'me-dzongkha-2-2021b1-s3-cp', 1, null, null, null, null)
  returning id
)
insert into me_q select 'S3A', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'S3A' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and analysis', 'Relevant, well-developed points that answer exactly what is asked.', 2.0, 1 from me_q where key = 'S3A';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Orderly, coherent presentation; correct format for letters; paragraphs.', 1.0, 2 from me_q where key = 'S3A';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language accuracy', 'Grammar, spelling, punctuation and appropriate vocabulary.', 2.0, 3 from me_q where key = 'S3A';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question B (5 marks)
Which event in Babu Chhiri''s career, do you think, helped change his life? Explain.', 'The event that changed his life was the 1989 Soviet expedition to traverse Kanchenjunga. Until then Babu Chhiri was only a load-carrier in the trekking business, following his father. The expedition spent 100 days on the mountain, which gave him "a crash course in climbing techniques" and revealed his remarkable tolerance for surviving in the "death zone". He reached the 28,208-foot summit without bottled oxygen, unlike the Soviet climbers. This showed his exceptional talent and turned him into a high-altitude mountaineer. It led to his ten ascents of Everest, the speed record of under 17 hours, a hero''s welcome in Kathmandu and his role as a director of Nomad Expeditions.', null, '[{"point": "Event identified: the 1989 Soviet expedition to traverse Kanchenjunga (or another well-argued event such as the Everest speed record)", "marks": 2}, {"point": "Explanation: 100 days on the mountain - crash course in climbing techniques, showed his tolerance for the ''death zone'', reached the summit without bottled oxygen; turned him from load-carrier to high-altitude mountaineer and led to his Everest records", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Dzongkha category, Paper II", "year": 2021, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, 'me-dzongkha-2-2021b1-s3-cp', 2, null, null, null, null)
  returning id
)
insert into me_q select 'S3B', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'S3B' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and analysis', 'Relevant, well-developed points that answer exactly what is asked.', 2.0, 1 from me_q where key = 'S3B';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Orderly, coherent presentation; correct format for letters; paragraphs.', 1.0, 2 from me_q where key = 'S3B';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language accuracy', 'Grammar, spelling, punctuation and appropriate vocabulary.', 2.0, 3 from me_q where key = 'S3B';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question C (5 marks)
What is the difference between why the Sherpas climb the mountains and why the other people do? Give one example in the Bhutanese context.', 'The passage contrasts their motives. Sherpas climb for practical reasons: it is a tough job that earns a living for their families. Babu Chhiri climbed "to provide for his six daughters" and give them a better life. Western mountaineers, by contrast, pay handsomely to face the dangers; their motives are "more elusive" - adventure, fame, personal challenge or, as George Mallory said, "because it is there".
Bhutanese example: on the Jomolhari or Snowman treks, local horsemen, cooks and guides from Laya and Lingzhi walk the high passes to earn income for their families, while tourists pay to trek for adventure and the beauty of the mountains. (Bhutan also bans climbing peaks above 6,000 m out of respect for the mountain deities.)', null, '[{"point": "Difference: Sherpas climb for practical reasons - livelihood, income for their families (Babu Chhiri for his six daughters); western mountaineers climb for adventure, fame, challenge, personal/ intellectual reasons (''because it is there'') and pay to do so", "marks": 3}, {"point": "A relevant Bhutanese example (e.g. yak herders, porters and guides on the Snowman Trek or Jomolhari trek who work for income vs. tourists who trek for adventure; Bhutan''s ban on climbing peaks above 6,000 m for religious reasons)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Dzongkha category, Paper II", "year": 2021, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, 'me-dzongkha-2-2021b1-s3-cp', 3, null, null, null, null)
  returning id
)
insert into me_q select 'S3C', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'S3C' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and analysis', 'Relevant, well-developed points that answer exactly what is asked.', 2.0, 1 from me_q where key = 'S3C';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Orderly, coherent presentation; correct format for letters; paragraphs.', 1.0, 2 from me_q where key = 'S3C';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language accuracy', 'Grammar, spelling, punctuation and appropriate vocabulary.', 2.0, 3 from me_q where key = 'S3C';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question D (5 marks)
It was luck and coincidence that Babu Chhiri achieved what he did. Argue for or against the statement with reference to the article.', 'I disagree that his success was mainly luck and coincidence. It is true that a chance came his way when a Soviet expedition hired him in 1989, and he was born into a Sherpa family whose father had worked on the 1953 expedition. But he made the most of these chances through his own qualities. He had the natural lungs and stamina of the Sherpas and an exceptional tolerance for high altitude; he learned climbing techniques during 100 hard days on Kanchenjunga; he climbed without bottled oxygen throughout his career; he reached the summit of Everest ten times and set the speed record of under 17 hours; and he showed "shrewd professionalism" as a director and shareholder of Nomad Expeditions. Such repeated success shows talent, determination and hard work, not luck.', null, '[{"point": "Clear stand (against is better supported; for is acceptable if argued)", "marks": 1}, {"point": "Evidence from the article: natural lungs and stamina, hard work, 100 days of training on Kanchenjunga, climbing without oxygen, ten Everest ascents, speed record, shrewd professionalism and business role; luck elements (being hired in 1989, father''s background)", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Dzongkha category, Paper II", "year": 2021, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, 'me-dzongkha-2-2021b1-s3-cp', 4, null, null, null, null)
  returning id
)
insert into me_q select 'S3D', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'S3D' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and analysis', 'Relevant, well-developed points that answer exactly what is asked.', 2.0, 1 from me_q where key = 'S3D';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Orderly, coherent presentation; correct format for letters; paragraphs.', 1.0, 2 from me_q where key = 'S3D';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language accuracy', 'Grammar, spelling, punctuation and appropriate vocabulary.', 2.0, 3 from me_q where key = 'S3D';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'translation', 'Read the following passage carefully and translate it into English.
(Marks will be awarded for clarity in expression, accuracy and completeness in translation and correctness of spelling, grammar and punctuation) (25 marks)

འགན་འཁྲི་བཀལ་དགོཔ།

༉ གཞུང་གི་ལྷན་ཁག་དང་ ལས་ཁུངས་ ལས་སྡེ་ཚུ་གིས་ ལས་སྣ་ག་ཅི་ར་འབད་རུང་ ལོ་ལྔའི་འཆར་གཞི་དང་འཁྲིལ་ འབདཝ་ཨིན་རུང་ དམིགས་གཏད་འགྲུབ་མ་ཚུགས་མི་ཚུ་ལུ་ འགན་འཁྲི་བཀལ་ནི་ཡོདཔ་ཨིན་ན? དེ་བཟུམ་སྦེ་ ཁག་འབགཔ་ཚུ་གིས་ གཞུང་གི་བཟོ་སྐྲུན་གྱི་ལཱ་ དཔེར་ན། གཙུག་སྡེའི་ཡིག་ཚང་དང་། སློབ་གྲྭ། སྨན་ཁང་། ཟམ། ལམ་སེལ་ལ་སོགས་པའི་ལཱ་ཚུ་ དུས་ཚོད་ཁར་མཇུག་བསྡུ་མ་ཚུགས་པའི་ གནད་དོན་ཡང་ ལེ་ཤ་འཐོནམ་ཨིན་མས།

དེ་ལས་ ཁྲོམ་སྡེའི་ལམ་དང་ གཞུང་ལམ་ཚུ་ རྩི་ནག་བཏང་སྟེ་ ལོ་མ་ལངམ་ལས་ར་ ཧ་ཀ་ཧོ་ཀ་ཐོན་མི་ལུ་ འབྲེལ་ཡོད་ཁྲོམ་སྡེ་དང་ལམ་སེལ་ལས་ཁུངས་ཀྱི་ འགོ་འཛིན་དང་ ལྟ་བཀོདཔ་ཚུ་ལུ་ འགན་འཁྲི་བཀལ་ནི་ཕར་བཞག་ འཁོར་ལམ་ཚུ་གི་ གནས་སྟངས་ག་དེ་སྦེ་ སྐྱོ་དྲགས་ཡར་སོཔ་ཨིན་ན་ རྩིས་བདག་ཅིག་ཡང་ གཏང་ནི་མེད་པའི་ ལོ་རྒྱུས་འདུག། རྒྱལ་ས་ལྟེ་བ་ ཐིམ་ཕུག་བཟུམ་ཅིག་ལུ་ ཆ་བཞག་པ་ཅིན་ ནང་འཁོད་ཁྲོམ་ལམ་ཚུ་ ད་རིས་བཟུམ་ཅིག་ཁར་ རྩི་ནག་བཏང་སྟེ་ ནངས་པ་དེ་ཅིག་ཁར་ བཙོག་དུང་དང་ རྒྱང་མཐོང་གི་ཐགཔ། དེ་ལས་གློག་ཐག་ཚུ་ ས་འོག་ལུ་ བཙུགས་ནིའི་དོན་ལས་ ས་རྐོ་རོ་སོག་འབད་དེ་ འཁོར་ལམ་མེདཔ་བཏང་ཡོད་མི་ཚུ་ལུ་ འགན་འཁྲི་བཀལ་བའི་ ལོ་རྒྱུས་ག་ནི་ཡང་མི་གོ་བས། ད་རུང་ རྒྱལ་ས་ལྟེ་བ་ལུ་ མི་མང་གི་ ས་ཁོངས་ཚད་གཅིག་ལས་བརྒལ་ མེད་མི་ཚུ་ནང་ ལུས་སྦྱོང་འབད་ནིའི་ མཐུན་རྐྱེན་ཚུ་ གཞི་བཙུགས་འབད་བའི་ཤུལ་ལས་ བདག་མེད་སྦེ་ བཞག་མི་ལུ་བརྟེན་ ལེ་ཤ་ཅིག་ར་ མེདཔ་ཐལ་ཏེ་ཡོདཔ་ད་ གཞན་འབད་བ་ཅིན་ཁྲོམ་སྡེ་གིས་ བདག་འཛིན་འཐབ་སྟེ་ མི་མང་ལུ་ ཉེན་སྲུང་དང་ལྡནམ་སྦེ་ སྡོད་བཅུག་དགོཔ་ཨིན། མི་མང་གིས་འབད་རུང་ མཐུན་རྐྱེན་ཚུ་ རང་གི་རྒྱུ་དངོས་བཟུམ་སྦེ་ བདག་འཛིན་མ་འཐབ་པར་ ག་ཐོབ་གུ་ཐོབ་སྦེ་སྤྱོད་དེ་ མེདཔ་བཏང་མི་ལུ་ལྟཝ་ད་ འགན་ཁུར་འདྲ་མཉམ་མ་འབག་པའི་ སྐྱོན་ཨིན་མས།

ཐིམ་ཕུག་ལུང་གཤོང་ནང་ མི་མང་གི་ས་གོ་དང་ གཞི་རྟེན་མཐུན་རྐྱེན་ཚུ་ འཛིན་སྐྱོང་འཐབ་ནིའི་ འགན་ཁུར་དེ་ ཁྲོམ་སྡེ་ལུ་ ཕོགཔ་ཨིན་རུང་ མཐུན་རྐྱེན་ཆ་མཉམ་ར་ ཁྲོམ་སྡེ་རྐྱངམ་གཅིག་གིས་ ལྟ་རྟོག་འབད་མི་ཚུགས་ནི་ཨིནམ་ལས་ མི་མང་ལས་ མཉམ་འབྲེལ་དགོ་མི་དེ་ཡང་ གཞི་རྟེན་མཐུན་རྐྱེན་ཚུ་ མི་མང་གི་ རྒྱུ་དངོས་ཨིནམ་ལས་ མི་མང་གིས་ར་ བདག་འཛིན་འཐབ་དགོ། ས་གོ་དང་འཁྲིལ་ མི་སྡེ་ལུ་ཡང་ མཐུན་རྐྱེན་ཚུ་ བདག་འཛིན་འཐབ་ནིའི་ འགན་ཁུར་སྤྲོད་དགོཔ་བཞིན་དུ་ གལ་སྲིད་ མཐུན་རྐྱེན་མེདཔ་བཏང་པའི་ གནད་དོན་རེ་ཐོན་པ་ཅིན་ དེ་དང་བསྟུན་པའི་ འགན་འཁྲི་བཀལ་དགོ།', 'Accountability must be fixed

Government ministries, departments and agencies carry out all their activities in line with the Five-Year Plan, but is anyone held accountable when targets are not achieved? Similarly, there are many cases where contractors fail to complete government construction works - such as dzongkhag offices, schools, hospitals, bridges and roads - on time.

Moreover, when thromde roads and national highways develop potholes within a year of being blacktopped, far from holding the officials and supervisors of the thromde and the road departments concerned accountable, no one even takes stock of how badly the roads have deteriorated. In the capital, Thimphu, for example, town roads are blacktopped one day, and the next day they are dug up and ruined to lay sewer pipes, television cables and electric lines underground, yet one never hears of anyone being held responsible for destroying the roads.

Further, in the capital, outdoor gym facilities set up in public spaces at great expense have been left without anyone to look after them, and many have been damaged. Otherwise, the thromde should take care of them so that people can use them safely. The public, too, instead of looking after these facilities as their own property, use them carelessly and damage them, which shows a failure to share responsibility equally.

Although the responsibility for managing public spaces and infrastructure in the Thimphu valley falls on the thromde, the thromde alone cannot look after all the facilities; cooperation from the public is needed, because infrastructure is public property and the public must also take care of it. Communities should be given the responsibility to look after facilities in their localities, and if facilities are damaged, those responsible should be held accountable accordingly.', null, '[{"point": "Accuracy: the meaning of every sentence kept, with no additions or omissions (accountability of agencies and contractors; roads damaged soon after blacktopping; digging for sewer, cable and power lines; neglected public outdoor gym facilities; public misuse; shared responsibility of thromde and community)", "marks": 10}, {"point": "Completeness: all paragraphs and examples translated (offices, schools, hospitals, bridges, roads; Thimphu)", "marks": 6}, {"point": "Clarity and natural English expression", "marks": 5}, {"point": "Correct spelling, grammar and punctuation", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'translation-dzongkha-to-english'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 25,
    2700, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha text: please have a fluent Dzongkha reader check it before publishing.", "Font repaired by hand (see the module notes): compare the passage with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Dzongkha category, Paper II", "year": 2021, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'T1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'T1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and analysis', 'Relevant, well-developed points that answer exactly what is asked.', 10.0, 1 from me_q where key = 'T1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Orderly, coherent presentation; correct format for letters; paragraphs.', 6.0, 2 from me_q where key = 'T1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language accuracy', 'Grammar, spelling, punctuation and appropriate vocabulary.', 9.0, 3 from me_q where key = 'T1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The famous words, "Ask not what your country can do for you - ask what you can do for your country," is attributed to', null, 'From John F. Kennedy''s inaugural address, 20 January 1961.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'current-affairs-quotations'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Dzongkha category, Paper II", "year": 2021, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'V1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'V1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'George Washington', false, 1), ('B', 'Franklin D. Roosevelt', false, 2), ('C', 'Abraham Lincoln', false, 3), ('D', 'John F. Kennedy', true, 4)) as v(label, body, ok, pos) where me_q.key = 'V1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The written Constitution of the Kingdom of Bhutan begins with', null, 'The Constitution opens with a Preamble (''We, the people of Bhutan...'').', '[]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'current-affairs-constitution-of-bhutan'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Dzongkha category, Paper II", "year": 2021, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'V2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'V2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'a Foreword.', false, 1), ('B', 'an Introduction by the Chief Justice.', false, 2), ('C', 'an Acknowledgment.', false, 3), ('D', 'a Preamble.', true, 4)) as v(label, body, ok, pos) where me_q.key = 'V2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Helvetas, a long-time development partner of Bhutan, is primarily an independent organization of', null, 'Helvetas is a Swiss development organisation working in Bhutan since 1975.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'current-affairs-development-partners'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Dzongkha category, Paper II", "year": 2021, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'V3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'V3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Poland.', false, 1), ('B', 'Holland', false, 2), ('C', 'Switzerland', true, 3), ('D', 'Finland', false, 4)) as v(label, body, ok, pos) where me_q.key = 'V3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The OECD stands for:', null, 'OECD is the Organisation for Economic Co-operation and Development.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'current-affairs-world'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Dzongkha category, Paper II", "year": 2021, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'V4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'V4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Organisation for Economic Cooperation and Development', true, 1), ('B', 'Organisation for Environment Cooperation and Development', false, 2), ('C', 'Organisation for Ecological Cooperation and Development', false, 3), ('D', 'Organisation for Educational Cooperation and Development', false, 4)) as v(label, body, ok, pos) where me_q.key = 'V4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The iconic speech, "I have a Dream..." was delivered by', null, 'Martin Luther King Jr. delivered it in Washington, D.C. on 28 August 1963.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'current-affairs-history'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Dzongkha category, Paper II", "year": 2021, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'V5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'V5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Mahatma Gandhi', false, 1), ('B', 'Martin Luther King Jr.', true, 2), ('C', 'Nelson Mandela', false, 3), ('D', 'Barrack Obama', false, 4)) as v(label, body, ok, pos) where me_q.key = 'V5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Who, among the following personalities has been awarded the Noble Prize for Literature for 2021?', null, 'Abdulrazak Gurnah won the 2021 Nobel Prize in Literature (Maria Ressa shared the Peace Prize).', '[]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'current-affairs-awards'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Dzongkha category, Paper II", "year": 2021, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'V7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'V7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Sir V.S.Naipaul', false, 1), ('B', 'Abdulrazak Gurnah', true, 2), ('C', 'Sully Prudhomme', false, 3), ('D', 'Maria Ressa', false, 4)) as v(label, body, ok, pos) where me_q.key = 'V7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Every developmental plans should pass through _______________ before implementation.', null, 'In 2021 the Gross National Happiness Commission screened and approved development plans and policies.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'current-affairs-bhutan-governance'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Dzongkha category, Paper II", "year": 2021, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'V8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'V8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Gross National Happiness Commission', true, 1), ('B', 'National Development Commission', false, 2), ('C', 'Royal Civil Service Commission', false, 3), ('D', 'National Environment Commission.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'V8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The South Asian Association for Regional Cooperation (SAARC) Secretariat is located at:', null, 'The SAARC Secretariat is in Kathmandu, Nepal.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'current-affairs-world'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Dzongkha category, Paper II", "year": 2021, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'V9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'V9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Dhaka.', false, 1), ('B', 'Kathmandu.', true, 2), ('C', 'Islamabad.', false, 3), ('D', 'Delhi.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'V9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The Commercial arm of the Royal Government of Bhutan is:', null, 'Druk Holding and Investments (DHI), founded in 2007, is the commercial arm of the government.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'current-affairs-bhutan-economy'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Dzongkha category, Paper II", "year": 2021, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'V10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'V10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Druk Trading and Commerce.', false, 1), ('B', 'Druk Commerce and Industry.', false, 2), ('C', 'Druk Holding and Investments.', true, 3), ('D', 'Druk Green Power Corporation', false, 4)) as v(label, body, ok, pos) where me_q.key = 'V10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which dzongkhag is the northernmost and least populated in Bhutan?', null, 'Gasa, home to Laya and Lunana, is the northernmost and least populated dzongkhag.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'current-affairs-bhutan-geography'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2021, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'V11', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Gasa', true, 1), ('B', 'Bumthang', false, 2), ('C', 'Haa', false, 3), ('D', 'Lhuentse', false, 4)) as v(label, body, ok, pos) where me_q.key = 'V11';
commit;
