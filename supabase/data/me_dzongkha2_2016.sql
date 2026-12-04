-- ME Paper II (Dzongkha category): BCSE 2016, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language-current-affairs'), 'comprehension', 'Comprehension' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language-current-affairs'), 'current-affairs-bhutan-history', 'Current affairs: Bhutan history' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language-current-affairs'), 'current-affairs-bhutan-institutions', 'Current affairs: Bhutan institutions' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language-current-affairs'), 'current-affairs-constitution', 'Current affairs: Constitution' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language-current-affairs'), 'current-affairs-dzongkha', 'Current affairs: Dzongkha' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language-current-affairs'), 'current-affairs-environment', 'Current affairs: environment' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language-current-affairs'), 'current-affairs-international-organisations', 'Current affairs: international organisations' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language-current-affairs'), 'current-affairs-media', 'Current affairs: media' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language-current-affairs'), 'current-affairs-world', 'Current affairs: world' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language-current-affairs'), 'current-affairs-world-cultures', 'Current affairs: world cultures' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language-current-affairs'), 'essay-family-and-education', 'Essay: family and education' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language-current-affairs'), 'essay-social-issues', 'Essay: social issues' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language-current-affairs'), 'essay-society', 'Essay: society' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language-current-affairs'), 'letter-writing-formal-letters', 'Letter writing: formal letters' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language-current-affairs'), 'letter-writing-informal-letters', 'Letter writing: informal letters' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language-current-affairs'), 'translation-dzongkha-to-english', 'Translation: Dzongkha to English' on conflict (subject_id, slug) do nothing;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'essay', 'Write an essay of 300-350 words on the following topic.
(You will be awarded marks for your knowledge on the subject, analytical ability, orderly and coherent presentation of ideas, appropriate use of style, and accuracy of spelling, punctuation and grammar.)

Some children receive almost no encouragement from their parents regarding their performance at school, while others receive too much pressure from their over-enthusiastic parents, which can have a negative impact on the child. Why do you think some parents put too much pressure on their children to perform well at school? (25 marks)', 'Introduction: Some Bhutanese children hardly hear a word of encouragement about school, while others are pushed so hard that study becomes a burden. Why do some parents put so much pressure on their children?
Competition: Places in government colleges, scholarships and secure jobs are limited, and they depend on marks. Parents know that a few marks can decide whether a child studies medicine abroad or has no place at all. Fear of unemployment makes them push their children from an early age.
Parents'' own dreams and sacrifices: Many parents could not study themselves and want their children to achieve what they missed. Others spend heavily on fees, tuition and hostels and expect a return on their sacrifice.
Status and comparison: In a small society, results are discussed openly. Parents compare their children with neighbours'' and relatives'' children, and a top rank brings pride to the family.
Love and misunderstanding: Most pressure comes from love and worry. But some parents believe that high marks are the only measure of success and ignore their children''s interests, talents and limits.
Impact: Too much pressure causes stress, anxiety, loss of interest in learning, cheating, and sometimes depression, and it can damage the parent-child relationship.
Conclusion: Parents should encourage, support and guide rather than drive their children. Recognising effort, accepting different talents and keeping communication open will help children do well - and be happy.', null, '[{"point": "Introduction: the two extremes and the focus on over-pressure; thesis", "marks": 4}, {"point": "Reasons: competition for limited college seats, scholarships and jobs (cut-off points, civil service exam); parents'' own unfulfilled dreams; social status and comparison with others; love and fear for the child''s future; belief that marks equal success; investment in fees and tuition", "marks": 10}, {"point": "Negative impact on the child briefly shown (stress, anxiety, loss of interest, cheating, poor health, strained relationship)", "marks": 5}, {"point": "Conclusion: balanced encouragement", "marks": 3}, {"point": "Organisation, style and accuracy (300-350 words)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'essay-family-and-education'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 25,
    2700, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Dzongkha category, Paper II", "year": 2016, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'E1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'E1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and analysis', 'Relevant, well-developed points that answer exactly what is asked.', 10.0, 1 from me_q where key = 'E1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Orderly, coherent presentation; correct format for letters; paragraphs.', 6.0, 2 from me_q where key = 'E1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language accuracy', 'Grammar, spelling, punctuation and appropriate vocabulary.', 9.0, 3 from me_q where key = 'E1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'essay', 'Write an essay of 300-350 words on the following topic.
(You will be awarded marks for your knowledge on the subject, analytical ability, orderly and coherent presentation of ideas, appropriate use of style, and accuracy of spelling, punctuation and grammar.)

In the past the older generation were regarded as a source of knowledge and experience. Nowadays, the older generation have little understanding or experience of the modern world. How true is this with reference to the treatment of the elderly citizens of Bhutan? (25 marks)', 'Introduction: Bhutanese culture has always honoured elders as the holders of wisdom. Today, however, some say that the older generation understand little of the modern world. In my view this is only partly true, and it should not lessen the respect and care we owe our elders.
Why it seems true: Bhutan has changed very fast. Smartphones, the internet, a cash economy and city life are new to many grandparents, while children find answers on Google instead of asking their elders. As young people migrate to towns and abroad, many old people are left alone in villages; some feel lonely and neglected, and the gap between generations grows.
Why it is not true: Knowledge is not only about technology. Our elders hold deep wisdom about values, relationships, farming, the seasons, traditional medicine, history and customs. They teach tha damtshig and ley jumdrey, settle disputes and keep festivals and rituals alive - knowledge no app can replace. Most Bhutanese families still look after their parents, and the state supports senior citizens through Kidu, priority services and community programmes.
Suggestions: Schools and communities can bring generations together - students teaching elders to use phones, and elders sharing stories, songs and skills. Families should keep elders at the centre of family life, and those living alone need visits and support.
Conclusion: Our elders may not know the modern world well, but they know life well. A society that respects both new knowledge and old wisdom will be truly happy.', null, '[{"point": "Introduction: traditional respect for elders in Bhutan and the claim; clear stand (partly true)", "marks": 4}, {"point": "How it is true: rapid change (technology, economy, urban life), youth turn to the internet rather than elders; elders left alone in villages (gungtong), some neglected or in care homes, generation gap", "marks": 7}, {"point": "How it is not true: elders hold wisdom on values, culture, farming, medicine, history, conflict resolution; tha damtshig, ley jumdrey; many families still care for them; state support (old-age care, Kidu, senior citizens'' services)", "marks": 7}, {"point": "Conclusion with suggestions (intergenerational learning, care for the elderly)", "marks": 4}, {"point": "Organisation, style and accuracy (300-350 words)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'essay-society'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 25,
    2700, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Dzongkha category, Paper II", "year": 2016, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'E2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'E2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and analysis', 'Relevant, well-developed points that answer exactly what is asked.', 10.0, 1 from me_q where key = 'E2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Orderly, coherent presentation; correct format for letters; paragraphs.', 6.0, 2 from me_q where key = 'E2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language accuracy', 'Grammar, spelling, punctuation and appropriate vocabulary.', 9.0, 3 from me_q where key = 'E2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'essay', 'Write an essay of 300-350 words on the following topic.
(You will be awarded marks for your knowledge on the subject, analytical ability, orderly and coherent presentation of ideas, appropriate use of style, and accuracy of spelling, punctuation and grammar.)

Many crimes in Bhutan are related to the consumption of alcohol. Many Bhutanese feel that the best way to control the crime rate is to ban alcohol. Do you think this will be effective in the Bhutanese context? (25 marks)', 'Introduction: Police and court records show that alcohol lies behind much domestic violence, fighting, assault and road accidents in Bhutan. It is natural that many people want alcohol banned. Yet I do not think a total ban would be effective in the Bhutanese context.
The case for a ban: Without alcohol there might be fewer fights, accidents and broken families. Money now spent on drinks would go to food and education, and the burden of liver disease on our hospitals would fall.
Why it would not work: Alcohol is woven into Bhutanese culture. Ara is brewed at home in most villages, offered to guests and used in rituals and festivals; a ban would be ignored or resented. Home brewing cannot be policed in thousands of households, and our long, open border with India would make smuggling easy. A black market would grow, illegal liquor could be unsafe, and the government would lose tax revenue and jobs. History shows the same: prohibition in the United States in the 1920s and in some Indian states led to bootlegging and organised crime.
Better ways: Strict licensing and limited sale hours, dry days, a higher legal age, higher taxes, tough action against drink-driving and violence, awareness campaigns, and counselling and rehabilitation for addicts would reduce harm without driving drinking underground.
Conclusion: Alcohol-related crime is serious, but a ban treats the symptom and creates new problems. Regulation, education and treatment are more practical and effective solutions for Bhutan.', null, '[{"point": "Introduction: link between alcohol and crime (domestic violence, assault, drink-driving) and a clear stand", "marks": 4}, {"point": "Arguments that a ban could help: fewer alcohol-related crimes, accidents and health problems, savings for families", "marks": 6}, {"point": "Arguments that it would not be effective in Bhutan: alcohol in culture and religion (ara, offerings), home brewing, smuggling across the porous border, black market, loss of revenue and jobs, enforcement difficulty, prohibition failures elsewhere", "marks": 8}, {"point": "Better alternatives and conclusion: regulation (licences, hours, dry days, age limit), taxes, drink-driving enforcement, awareness, rehabilitation and counselling", "marks": 4}, {"point": "Organisation, style and accuracy (300-350 words)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'essay-social-issues'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 25,
    2700, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Dzongkha category, Paper II", "year": 2016, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'E3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'E3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and analysis', 'Relevant, well-developed points that answer exactly what is asked.', 10.0, 1 from me_q where key = 'E3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Orderly, coherent presentation; correct format for letters; paragraphs.', 6.0, 2 from me_q where key = 'E3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language accuracy', 'Grammar, spelling, punctuation and appropriate vocabulary.', 9.0, 3 from me_q where key = 'E3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'Write a letter of at least 150 words on the following situation. Marks will be awarded for correct layout, appropriate language and content.

Write a letter to a friend expressing your interest to seek employment in a different country. Your letter should include why you want to work in a different country, what type of work you will be looking for, and questions you have about working in a different country that your friend may be able to answer. (20 marks)', 'Motithang
Thimphu
5 October 2016

Dear Tshering,

I hope you are well and settled in Perth. Your photos of the beach and the city look wonderful!

I have some news: I am seriously thinking of working abroad for a few years, and since you have already been in Australia for a year, I would love your advice.

I want to work abroad mainly to gain experience. Since graduating I have only had short contract jobs here, and I feel I could learn new skills and work culture overseas. The income would also help me support my parents and save for a small business when I return.

I have a degree in Dzongkha and English, so I would like to work in an office, a school or a library. If that is not possible at first, I am ready to work in hospitality or aged care while I look for something better.

Could you tell me a few things? What kind of visa do I need, and is it better to go as a student and work part-time? How much does it cost to live there each month, and is it hard to find accommodation? Are the agents in Thimphu reliable? Is it easy to find work without local experience?

Please write back when you have time. Take care of yourself.

With warm regards,
Your friend,
Sonam', null, '[{"point": "Informal letter layout: sender''s address and date, friendly salutation, closing", "marks": 4}, {"point": "Why you want to work abroad (experience, income, skills, family support, travel)", "marks": 5}, {"point": "Type of work you will look for, linked to your qualification", "marks": 5}, {"point": "Relevant questions for the friend (visa/ work permit, cost of living, accommodation, agents, language, studying while working); at least 150 words", "marks": 6}]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'letter-writing-informal-letters'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Dzongkha category, Paper II", "year": 2016, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'L1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'L1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and analysis', 'Relevant, well-developed points that answer exactly what is asked.', 8.0, 1 from me_q where key = 'L1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Orderly, coherent presentation; correct format for letters; paragraphs.', 5.0, 2 from me_q where key = 'L1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language accuracy', 'Grammar, spelling, punctuation and appropriate vocabulary.', 7.0, 3 from me_q where key = 'L1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'Write a letter of at least 150 words on the following situation. Marks will be awarded for correct layout, appropriate language and content.

Your car is hired from a company and while you are driving on holiday, you have a small accident. You will have to write a report to the company to explain it. In your letter describe when and where you hired it, how the accident happened, and what kind of action you took after the accident. (20 marks)', 'Pema Choden
Phuentsholing
20 October 2016

The Manager
Druk Car Rentals
Thimphu

Subject: Report on a minor accident involving hired car BP-1-A-2345

Dear Sir/Madam,

I am writing to report a minor accident involving the car I hired from your company.

I hired a white Hyundai Santro, registration number BP-1-A-2345, from your Thimphu office on 15 October 2016 for five days (booking number 1123) for a family holiday to Punakha and Phuentsholing.

On 18 October at about 4 p.m., while I was driving slowly down from Rinchending towards Phuentsholing in heavy fog, a truck coming up the hill took the bend too wide. I moved to the left to avoid it and the left side of the car scraped against the roadside wall. Nobody was hurt, but the left front door and the side mirror were dented and scratched.

I stopped immediately, put on the hazard lights and made sure my family was safe. I took photographs of the scene and the damage and reported the incident to the Rinchending traffic police, who recorded it; a copy of the police report is enclosed. I also called your office the same evening to inform you.

I regret the inconvenience caused. I will return the car on 20 October as agreed and am ready to cooperate with your company and the insurance company in settling the matter.

Yours faithfully,
(Signature)
Pema Choden', null, '[{"point": "Correct formal layout with subject line", "marks": 5}, {"point": "When and where the car was hired (date, place, vehicle number, booking details)", "marks": 4}, {"point": "Clear, factual account of how the accident happened and the damage", "marks": 6}, {"point": "Action taken (safety, police report, photos, informing the company/ insurance), apology and offer to cooperate", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'letter-writing-formal-letters'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Dzongkha category, Paper II", "year": 2016, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'L2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'L2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and analysis', 'Relevant, well-developed points that answer exactly what is asked.', 8.0, 1 from me_q where key = 'L2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Orderly, coherent presentation; correct format for letters; paragraphs.', 5.0, 2 from me_q where key = 'L2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language accuracy', 'Grammar, spelling, punctuation and appropriate vocabulary.', 7.0, 3 from me_q where key = 'L2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'Write a letter of at least 150 words on the following situation. Marks will be awarded for correct layout, appropriate language and content.

You are organizing an executive event for the company you work for. Write a letter to the person in-charge of Hotel Taj, Thimphu and ask for detailed information regarding dates, services and costs. (20 marks)', 'Karma Wangdi
Administrative Officer
Bhutan Trading Corporation Ltd.
Thimphu
10 October 2016

The Sales and Events Manager
Hotel Taj Tashi
Thimphu

Subject: Enquiry about hosting an executive meeting

Dear Sir/Madam,

Our company is planning a two-day executive meeting and dinner for about 40 senior managers and board members, and we would like to consider your hotel as the venue.

We would prefer 17 and 18 November 2016; if those dates are not available, please suggest other dates in the second half of November.

Kindly send us detailed information on the following: the availability and capacity of your conference hall; audio-visual equipment such as a projector, screen, microphones and internet; meals, including two lunches, tea breaks and a formal dinner on the first evening with Bhutanese and continental menus; rooms for about 15 participants coming from outside Thimphu; and airport transfers and decoration, if offered.

Please also let us know the cost of each service or your package rates per person, any corporate discount, the advance payment required and your cancellation policy.

We would appreciate your reply by 20 October 2016 so that we can finalise our arrangements.

Thank you.

Yours faithfully,
(Signature)
Karma Wangdi', null, '[{"point": "Correct formal (business) layout with subject line", "marks": 5}, {"point": "Purpose: the event described (type, number of guests, preferred dates and duration)", "marks": 5}, {"point": "Information requested on services: venue/ hall, audio-visual equipment, meals and tea, accommodation, transport, decoration", "marks": 6}, {"point": "Information requested on costs (package rates, discounts, payment terms, cancellation), deadline for reply, polite close", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'letter-writing-formal-letters'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Dzongkha category, Paper II", "year": 2016, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'L3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'L3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and analysis', 'Relevant, well-developed points that answer exactly what is asked.', 8.0, 1 from me_q where key = 'L3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Orderly, coherent presentation; correct format for letters; paragraphs.', 5.0, 2 from me_q where key = 'L3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language accuracy', 'Grammar, spelling, punctuation and appropriate vocabulary.', 7.0, 3 from me_q where key = 'L3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Read the passage below and then answer the questions that follow.
(Marks will be awarded for your ability to understand, analyze and express thoughts clearly)

The passage is taken from ''The Rule of the Road'', an essay written by a twentieth century essayist (A.G. Gardiner).

A stout old lady was walking with her basket down the middle of a street in Petrograd to the great confusion of the traffic and with no small peril to herself. It was pointed out to her that the pavement was the place for pedestrians, but she replied: ''I''m going to walk where I like. We''ve got liberty now.'' It did not occur to the dear old lady that if liberty entitled the pedestrian to walk down the middle of the road, then the end of such liberty would be universal chaos. Everybody would be getting in everybody else''s way and nobody would get anywhere. Individual liberty would have become social anarchy.

There is a danger of the world getting liberty-drunk in these days like the old lady with the basket, and it is just as well to remind ourselves of what the rule of the road means. It means that in order that the liberties of all may be preserved, the liberties of everybody must be curtailed. When the policeman, say, at Piccadilly Circus steps into the middle of the road and puts out his hand, he is the symbol not of tyranny, but of liberty. You may not think so. You may, being in a hurry, and seeing your car pulled up by this insolence of office, feel that your liberty has been outraged. How dare this fellow interfere with your free use of the public highway? Then, if you are a reasonable person, you will reflect that if he did not interfere with you, he would interfere with no one, and the result would be that Piccadilly Circus would be a maelstrom that you would never cross at all. You have submitted to a curtailment of private liberty in order that you may enjoy a social order which makes your liberty a reality.

Liberty is not a personal affair only, but a social contract. It is an accommodation of interests. In matters which do not touch anybody else''s liberty, of course, I may be as free as I like. If I choose to go down the road in a dressing-gown who shall say me nay? You have liberty to laugh at me, but I have liberty to be indifferent to you. And if I have a fancy for dyeing my hair, or waxing my moustache (which heaven forbid), or wearing an overcoat and sandals, or going to bed late or getting up early, I shall follow my fancy and ask no man''s permission. I shall not inquire of you whether I may eat mustard with my mutton. And you will not ask me whether you may follow this religion or that, whether you may prefer Ella Wheeler Wilcox to Wordsworth, or champagne to shandy.

In all these and a thousand other details you and I please ourselves and ask no one''s leave. We have a whole kingdom in which we rule alone, can do what we choose, be wise or ridiculous, harsh or easy, conventional or odd. But directly we step out of that kingdom, our personal liberty of action becomes qualified by other people''s liberty. I might like to practise on the trombone from midnight till three in the morning. If I went on to the top of Everest to do it, I could please myself, but if I do it in my bedroom my family will object, and if I do it out in the streets the neighbours will remind me that my liberty to blow the trombone must not interfere with their liberty to sleep in quiet. There are a lot of people in the world, and I have to accommodate my liberty to their liberties.

We are all liable to forget this, and unfortunately we are much more conscious of the imperfections of others in this respect than of our own. A reasonable consideration for the rights or feelings of others is the foundation of social conduct.

It is in the small matters of conduct, in the observance of the rule of the road, that we pass judgment upon ourselves, and declare that we are civilized or uncivilized. The great moments of heroism and sacrifice are rare. It is the little habits of commonplace intercourse that make up the great sum of life and sweeten or make bitter the journey.

Question A (5 x 1 = 5 marks)
Answer the following questions by writing the correct option against each question number, for example 6 (d).
1. The author might have stated his ''rule of the road'' as
a) do not walk in the middle of the road.  b) follow the orders of policemen.  c) do not behave inconsiderately in public.  d) do what you like in private.
2. The author''s attitude to the old lady in paragraph one is
a) condescending  b) intolerant  c) objective  d) sardonic
3. The word ''curtailed'' (paragraph 2: "the liberties of everybody must be curtailed") means
a) celebrated  b) understood  c) explained  d) reduced
4. Which sentence best sums up the author''s main point?
a) "There is a danger of the world getting liberty-drunk in these days ..."  b) "A reasonable consideration for the rights or feelings of others is the foundation of social conduct."  c) "It is in the small matters of conduct ... that we pass judgment upon ourselves ..."  d) "The great moments of heroism and sacrifice are rare."
5. A situation analogous to the ''insolence of office'' described in paragraph 2 would be
a) a teacher correcting grammar errors.  b) an editor shortening the text of an article.  c) a tax inspector demanding to see someone''s accounts.  d) an army officer giving orders to a soldier.', '1 (c)  2 (a)  3 (d)  4 (b)  5 (c)
1: the rule is that personal liberty must be accommodated to other people''s liberty - in public, behave with consideration for others.
2: "the dear old lady" - gently mocking, talking down to her (condescending), not bitter or neutral.
3: curtailed = cut short, reduced.
4: the whole essay argues that liberty means considering others'' rights; this sentence states it directly.
5: an official using authority that annoys a private person but protects the public good, as the policeman stopping your car does; the soldier and editor are not members of the public interrupted in their own business.', null, '[{"point": "1 (c)", "marks": 1}, {"point": "2 (a)", "marks": 1}, {"point": "3 (d)", "marks": 1}, {"point": "4 (b)", "marks": 1}, {"point": "5 (c)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Dzongkha category, Paper II", "year": 2016, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, 'me-dzongkha-2-2016b1-s3-cp', 1, null, null, null, null)
  returning id
)
insert into me_q select 'S3A', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'S3A' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and analysis', 'Relevant, well-developed points that answer exactly what is asked.', 2.0, 1 from me_q where key = 'S3A';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Orderly, coherent presentation; correct format for letters; paragraphs.', 1.0, 2 from me_q where key = 'S3A';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language accuracy', 'Grammar, spelling, punctuation and appropriate vocabulary.', 2.0, 3 from me_q where key = 'S3A';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question B (5 marks)
The author assumes that he may be as free as he likes in certain situations. What are some of these situations? Do you agree with him?', 'The author says he may be as free as he likes in matters that do not affect anyone else''s liberty. He may walk down the road in a dressing-gown, dye his hair, wax his moustache, wear an overcoat with sandals, go to bed late or get up early, and eat mustard with his mutton without asking anyone''s permission. Similarly, others may choose their religion, their favourite poet (Ella Wheeler Wilcox or Wordsworth) or their drink (champagne or shandy).
I largely agree. In private and personal matters that harm nobody, each person should be free. However, even personal choices sometimes touch others: in Bhutan, for example, wearing national dress in dzongs and offices is expected, and dressing carelessly there would offend public feeling. So personal freedom is wide, but it still has to respect social norms.', null, '[{"point": "Situations from the passage: matters that do not touch anybody else''s liberty - walking in a dressing-gown, dyeing his hair, waxing his moustache, wearing an overcoat and sandals, going to bed late or getting up early, eating mustard with mutton, choice of religion, preference in poets or drinks", "marks": 3}, {"point": "Own view (agree/ partly) with a reason, e.g. personal choices are free as long as they harm no one; limits of public decency/ culture (e.g. dress codes in Bhutan)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Dzongkha category, Paper II", "year": 2016, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, 'me-dzongkha-2-2016b1-s3-cp', 2, null, null, null, null)
  returning id
)
insert into me_q select 'S3B', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'S3B' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and analysis', 'Relevant, well-developed points that answer exactly what is asked.', 2.0, 1 from me_q where key = 'S3B';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Orderly, coherent presentation; correct format for letters; paragraphs.', 1.0, 2 from me_q where key = 'S3B';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language accuracy', 'Grammar, spelling, punctuation and appropriate vocabulary.', 2.0, 3 from me_q where key = 'S3B';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question C (5 marks)
In the sentence ''We are all liable to forget this, and unfortunately we are much more conscious of the imperfections of others in this respect than of our own'', what is the author actually trying to tell us?', '''This'' refers to the truth just stated: there are many people in the world and each of us must adjust his liberty to the liberties of others. The author is saying that we often forget this rule. We quickly notice and complain when other people are noisy, rude or careless and disturb our liberty, but we hardly notice when our own behaviour - loud music, careless parking, littering - disturbs them. In other words, we judge others strictly and ourselves leniently. He wants us to examine our own conduct and show the same consideration we expect from others.', null, '[{"point": "''This'' = that our liberty must be accommodated to the liberty of others", "marks": 2}, {"point": "We easily notice when others disturb us but fail to see when we disturb others - a double standard; self-awareness and consideration are needed", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Dzongkha category, Paper II", "year": 2016, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, 'me-dzongkha-2-2016b1-s3-cp', 3, null, null, null, null)
  returning id
)
insert into me_q select 'S3C', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'S3C' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and analysis', 'Relevant, well-developed points that answer exactly what is asked.', 2.0, 1 from me_q where key = 'S3C';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Orderly, coherent presentation; correct format for letters; paragraphs.', 1.0, 2 from me_q where key = 'S3C';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language accuracy', 'Grammar, spelling, punctuation and appropriate vocabulary.', 2.0, 3 from me_q where key = 'S3C';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question D (5 marks)
"There is a danger of the world getting liberty-drunk in these days." How true is this with reference to the present day political situation of Bhutan?', 'To be ''liberty-drunk'' is to enjoy new freedom so carelessly that it harms others, like the old lady who walked in the middle of the road because "we''ve got liberty now".
This warning is partly true for Bhutan. Since democracy was introduced in 2008, citizens have enjoyed freedom of speech, of the press and of political association. Some people misuse this freedom: during elections, party loyalties have divided villages and even families; social media is sometimes used to spread rumours and personal attacks on leaders; and some people demand their rights while forgetting their duties.
At the same time, Bhutan''s transition has been peaceful and orderly. The Constitution balances fundamental rights (Article 7) with fundamental duties (Article 8), the rule of law is respected, and most citizens still value harmony and the guidance of the Throne.
So the danger exists, but it can be avoided if every citizen remembers that liberty in a democracy is a social contract: our freedom is real only when we respect the freedom of others.', null, '[{"point": "Meaning of ''liberty-drunk'': misusing new freedoms without responsibility, like the old lady", "marks": 1}, {"point": "Reasoned stand on Bhutan with examples (e.g. democracy since 2008, freedom of speech and media; misuse such as divisive party politics, rumours and personal attacks on social media, voters'' and candidates'' conduct; but also restraint, rule of law and the Constitution''s duties)", "marks": 3}, {"point": "Conclusion: freedom with responsibility (rights and duties, Article 8)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Dzongkha category, Paper II", "year": 2016, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, 'me-dzongkha-2-2016b1-s3-cp', 4, null, null, null, null)
  returning id
)
insert into me_q select 'S3D', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'S3D' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and analysis', 'Relevant, well-developed points that answer exactly what is asked.', 2.0, 1 from me_q where key = 'S3D';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Orderly, coherent presentation; correct format for letters; paragraphs.', 1.0, 2 from me_q where key = 'S3D';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language accuracy', 'Grammar, spelling, punctuation and appropriate vocabulary.', 2.0, 3 from me_q where key = 'S3D';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'translation', 'Read the following passage carefully and translate it into English.
(Marks will be awarded for clarity in expression, accuracy and completeness in translation and correctness of spelling, grammar and punctuation) (25 marks)

གཞུང་ལམ་ཁར་ ནོར་སེམས་ཅན་འཁྱམས་སྡོད་མི་ཚུ་ བདའ་གཏང་ནིའི་འགན་ཁུར་ ག་ལུ་ཕོགཔ་ཨིན་ན?

༉ ཐིམ་ཕུག་དང་ སྤ་རོའི་ གཞུང་ལམ་བདའ་སྟེ་ སྣུམ་འཁོར་བཏང་མི་ཚུ་གིས་ སེམས་བག་ཡེངས་ཐོག་ལས་མེན་པར་ དྲན་ཤེས་བཏོན་ཏེ་ སྣུམ་འཁོར་གཏང་དགོཔ་འདུག་ཟེར་ཞུ་ནི། གཞུང་ལམ་བདའ་སྟེ་ གྱང་རྩིག་རྐྱབ་ནིའི་ལཱ་ཚུ་ འབད་དོ་ཡོད་པའི་ཁར་ སྒོ་ནོར་སེམས་ཅན་ཚུ་ཡང་ གཞུང་ལམ་གྱི་སྦུག་ལས་ཕར་འཁྱམས་སྡོད་དོ་ཡོདཔ་ལས་ སྣུམ་འཁོར་བཏང་མི་ཚུ་ལུ་ ཉེན་ཁ་སྦོམ་སྦེ་ར་ འདུག་ཟེར་ཞུ་ནི།

ཐིམ་ཕུག་དང་ སྤ་རོའི་གཞུང་ལམ་བདའ་སྟེ་ མི་ཚུ་གིས་འབད་རུང་ རྒྱུན་འགྲུལ་ལེ་ཤ་འཐབ་དོ་ཡོདཔ་བཞིན་དུ་ གཞུང་ལམ་བདའ་སྟེ་ ནོར་སེམས་ཅན་ཚུ་ བདག་མེད་སྦེ་ འཁྱམས་སྡོད་མི་དེ་གིས་ སྣུམ་འཁོར་བཏང་འགྱོ་བའི་སྐབས་ གློ་བུར་གྱི་ དཀའ་ངལ་ཚུ་ བྱུངམ་མས་ཟེར་ཞུ་ནི།

ཨིན་རུང་ སེམས་ཅན་གྱི་ཇོ་བདག་ཚུ་གིས་ ནོར་སེམས་ཅན་ཚུ་ འཁྱམས་སྡོད་མི་དེ་ གཞུང་ལམ་བདའ་སྟེ་རྐྱངམ་གཅིག་མེན་པར་ ཁྲོམ་ཚོགས་ཚུ་ནང་ཡང་ སྡོདཔ་མས་ཟེར་ཨིནམ་ད་ དེ་ཚུའི་ འགན་ཁུར་དེ་ ག་ལུ་ཕོགཔ་ཨིན་ན་ མི་ཤེས་པས་ཟེར་ སླབ་ཨིན་པས།

མ་གཞི་ ནོར་སེམས་ཅན་ཚུ་ གཞུང་ལམ་དང་ ཁྲོམ་ཚོགས་ཚུ་ནང་ འཁྱམས་སྡོད་སར་ མཐོང་གསལ་འབྱུང་པ་ཅིན་ ཉེས་བྱ་བཀལ་ནི་དང་ ཡང་ཅིན་ བཟུང་ཞིནམ་ལས་ རིན་བསྡུར་ཐོག་ བཙོང་སྲོལ་ཡོད་རུང་ དེ་ཡང་ ད་རེས་ནངས་པར་ ཁྲིམས་ལུགས་དང་འཁྲིལ་ཏེ་ དམ་དམ་སྦེ་ ལག་ལེན་འཐབ་སར་ མི་མཐོང་པས་ཟེར་ཞུ་ནི།

ཁ་ཙ་ དེད་གཡོགཔ་ཅིག་ཨིན་མི་ ཁོ་ར་དང་ བཟའ་ཚང་ཚུ་ སྤ་རོ་ལུ་ བཤལ་བར་འགྱོ་བའི་སྐབས་ རྟ་མཆོག་སྒྲུབ་ཆུ་ལུ་ མ་ལྷོདཔ་ཅིག་ཁར་ རྩིགཔ་རྐྱབ་ནིའི་ ལཱ་འབད་ནི་དེ་གིས་ གཞུང་ལམ་གྱི་རྒྱ་ཚད་ ཆུང་སུ་བཟོ་ཡོད་པའི་ཁར་ ནོར་སེམས་ཅན་ཚུ་ གཞུང་ལམ་གྱི་སྦུག་ལུ་ ཡོད་མི་ལུ་བརྟེན་ སྣུམ་འཁོར་ཅིག་གིས་ འཐུ་བཀོ་ནི་ འབད་ཡི་ཟེར་ཞུ་ནི།

གཞུང་ལམ་བདའ་སྟེ་ ཉིན་བསར་བཞིན་དུ་ སྣུམ་འཁོར་བརྒྱ་ལས་བཅད་དེ་ རྒྱུན་འགྲུལ་འཐབ་མི་ཚུ་ལུ་ ནོར་སེམས་ཅན་ཚུ་གིས་ དཀའ་ངལ་བྱིན་དོ་ཡོད་རུང་ དེ་ལུ་ ལྟ་རྟོག་འབད་མི་ ག་ཡང་མེད་འདུག་ཟེར་ཞུ་ནི།', 'Who is responsible for removing stray cattle from the highway?
Drivers on the Thimphu-Paro highway are urged to drive with full attention and not carelessly, it is reported. Because wall-construction work is going on along the highway and livestock are also roaming about in the middle of the road, drivers face a great danger, people say.
While a great many people travel along the Thimphu-Paro highway, cattle roaming along it without owners cause sudden problems for drivers, it is said.
However, the owners of the animals say that cattle roam not only along the highway but also in the towns, and they do not know whose responsibility it is.
In the past, if cattle were seen roaming on the highway or in towns, the practice was to impose a fine or to seize the animals and sell them at auction, but these days this is not seen being strictly enforced according to the law, it is said.
Recently, a driver said that when he and his family were going on an outing to Paro, just before reaching Tachog Drupchhu, a vehicle hit one of the cattle, because the road had been narrowed by wall-construction work and the cattle were in the middle of the road.
Although cattle are causing problems every day to the hundreds of vehicles travelling along the highway, there is no one who looks into it, it is reported.', null, '[{"point": "Accuracy: the meaning of every sentence kept, with no additions or omissions (stray cattle on the Thimphu-Paro highway and the question of who is responsible)", "marks": 10}, {"point": "Completeness: all details (drivers urged to drive attentively; wall construction along the road; livestock in the middle of the road; ownerless cattle cause sudden problems; owners say cattle roam in towns too and they do not know who is responsible; past practice of fines or seizure and auction not strictly enforced now; a driver''s family trip to Paro and a vehicle hitting an animal where the road was narrowed; hundreds of vehicles daily; nobody looks into it)", "marks": 6}, {"point": "Clarity and natural English expression", "marks": 5}, {"point": "Correct spelling, grammar and punctuation", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'translation-dzongkha-to-english'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 25,
    2700, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha text: please have a fluent Dzongkha reader check it before publishing.", "Translation passage re-typed from the page images (the PDF font garbled it): compare word by word with the RCSC PDF; the place name རྟ་མཆོག་སྒྲུབ་ཆུ is uncertain."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Dzongkha category, Paper II", "year": 2016, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'T1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'T1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and analysis', 'Relevant, well-developed points that answer exactly what is asked.', 10.0, 1 from me_q where key = 'T1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Orderly, coherent presentation; correct format for letters; paragraphs.', 6.0, 2 from me_q where key = 'T1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language accuracy', 'Grammar, spelling, punctuation and appropriate vocabulary.', 9.0, 3 from me_q where key = 'T1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The ozone layer restricts', null, 'The stratospheric ozone layer absorbs most of the Sun''s harmful ultraviolet (UV-B and UV-C) radiation.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'current-affairs-environment'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Dzongkha category, Paper II", "year": 2016, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'V2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'V2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ultraviolet radiation', true, 1), ('B', 'visible light', false, 2), ('C', 'X-rays and gamma rays', false, 3), ('D', 'infrared radiation', false, 4)) as v(label, body, ok, pos) where me_q.key = 'V2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The media is often called the', null, 'The press is called the Fourth Estate, after the three traditional estates of the realm (clergy, nobility, commoners).', '[]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'current-affairs-media'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Dzongkha category, Paper II", "year": 2016, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'V3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'V3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Third Estate', false, 1), ('B', 'Fourth Estate', true, 2), ('C', 'Second Estate', false, 3), ('D', 'First Estate', false, 4)) as v(label, body, ok, pos) where me_q.key = 'V3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ESCAP stands for', null, 'ESCAP is the UN Economic and Social Commission for Asia and the Pacific, based in Bangkok.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'current-affairs-international-organisations'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Dzongkha category, Paper II", "year": 2016, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'V5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'V5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'European Society Council for Africa and the Pacific', false, 1), ('B', 'Economic and Social Commission for Africa and the Pacific', false, 2), ('C', 'Economic and Social Commission for Asia and the Pacific', true, 3), ('D', 'None of the above', false, 4)) as v(label, body, ok, pos) where me_q.key = 'V5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The United Nations General Assembly declared the year 2015 as the', null, 'The UN General Assembly (resolution 68/232) declared 2015 the International Year of Soils.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'current-affairs-world'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Dzongkha category, Paper II", "year": 2016, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'V6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'V6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'International Year of Soils', true, 1), ('B', 'International Year of Seas', false, 2), ('C', 'International Year of Food', false, 3), ('D', 'International Year of Vegetables', false, 4)) as v(label, body, ok, pos) where me_q.key = 'V6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which Article of the Constitution of the Kingdom of Bhutan deals with Fundamental Duties?', null, 'Article 8 sets out Fundamental Duties; Article 7 Fundamental Rights; Article 4 Culture; Article 15 Political Parties.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'current-affairs-constitution'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Dzongkha category, Paper II", "year": 2016, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'V7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'V7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Article 7', false, 1), ('B', 'Article 15', false, 2), ('C', 'Article 4', false, 3), ('D', 'Article 8', true, 4)) as v(label, body, ok, pos) where me_q.key = 'V7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The Yangko dance is a traditional folk dance of which one of the following countries?', null, 'Yangko (yangge) is a Chinese folk dance from the north of China.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'current-affairs-world-cultures'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Dzongkha category, Paper II", "year": 2016, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'V9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'V9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Bhutan', false, 1), ('B', 'China', true, 2), ('C', 'Japan', false, 3), ('D', 'Russia', false, 4)) as v(label, body, ok, pos) where me_q.key = 'V9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What number system does the Dzongkha language use?', null, 'Dzongkha counts in a decimal system and also in an older vigesimal (base-20) system, e.g. ཁལ་བཞི ''four score'' (The Grammar of Dzongkha, 2019, pp. 138-139).', '[]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'current-affairs-dzongkha'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Dzongkha category, Paper II", "year": 2016, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'V10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'V10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'vigesimal number system', false, 1), ('B', 'decimal and vigesimal number systems', true, 2), ('C', 'decimal number system', false, 3), ('D', 'quinary number system', false, 4)) as v(label, body, ok, pos) where me_q.key = 'V10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which body is responsible for the development and promotion of Dzongkha, the national language of Bhutan?', null, 'The Dzongkha Development Commission (DDC) is the national body for developing and promoting Dzongkha (dictionaries, standard spelling, terminology).', '[]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'current-affairs-bhutan-institutions'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2016, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'V11', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The Bhutan Media Foundation', false, 1), ('B', 'The Royal Education Council', false, 2), ('C', 'The National Library and Archives of Bhutan', false, 3), ('D', 'The Dzongkha Development Commission', true, 4)) as v(label, body, ok, pos) where me_q.key = 'V11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The Thrimzhung Chenmo, Bhutan''s Supreme Law Code, was passed by the National Assembly in 1959 during the reign of', null, 'The Thrimzhung Chenmo (1959) was part of the reforms of His Majesty the Third Druk Gyalpo, Jigme Dorji Wangchuck, who also set up the National Assembly in 1953.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'current-affairs-bhutan-history'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2016, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'V12', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'the Third Druk Gyalpo', true, 1), ('B', 'the Fourth Druk Gyalpo', false, 2), ('C', 'the Second Druk Gyalpo', false, 3), ('D', 'the First Druk Gyalpo', false, 4)) as v(label, body, ok, pos) where me_q.key = 'V12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The Paris Agreement on climate change (2015) aims to hold the rise in global average temperature to', null, 'The Paris Agreement aims to keep warming well below 2 degrees C above pre-industrial levels and to pursue efforts to limit it to 1.5 degrees C (UNFCCC).', '[]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'current-affairs-environment'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2016, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'V13', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'exactly 0 degrees Celsius', false, 1), ('B', 'below 4 degrees Celsius above today''s levels', false, 2), ('C', 'well below 2 degrees Celsius above pre-industrial levels', true, 3), ('D', 'below 3 degrees Celsius by 2030', false, 4)) as v(label, body, ok, pos) where me_q.key = 'V13';
commit;
