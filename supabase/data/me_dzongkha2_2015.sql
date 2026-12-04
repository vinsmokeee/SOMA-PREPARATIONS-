-- ME Paper II (Dzongkha category): BCSE 2015, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language-current-affairs'), 'comprehension', 'Comprehension' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language-current-affairs'), 'current-affairs-economy', 'Current affairs: economy' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language-current-affairs'), 'current-affairs-health', 'Current affairs: health' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language-current-affairs'), 'current-affairs-international-organisations', 'Current affairs: international organisations' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language-current-affairs'), 'current-affairs-people', 'Current affairs: people' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language-current-affairs'), 'current-affairs-sports', 'Current affairs: sports' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language-current-affairs'), 'current-affairs-world', 'Current affairs: world' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language-current-affairs'), 'essay-development-and-gnh', 'Essay: development and GNH' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language-current-affairs'), 'essay-language', 'Essay: language' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language-current-affairs'), 'essay-social-issues', 'Essay: social issues' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language-current-affairs'), 'letter-writing-formal-letters', 'Letter writing: formal letters' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language-current-affairs'), 'letter-writing-informal-letters', 'Letter writing: informal letters' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language-current-affairs'), 'translation-dzongkha-to-english', 'Translation: Dzongkha to English' on conflict (subject_id, slug) do nothing;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'essay', 'Write an essay of 300-350 words on the following topic.
(You will be awarded marks for your knowledge on the subject, analytical ability, orderly and coherent presentation of ideas, appropriate use of style, and accuracy of spelling, punctuation and grammar.)

In Bhutan there is a general perception that language learners prefer English to Dzongkha. However, on the one hand, the government''s implicit policy is to promote Dzongkha as the language of national unity and identity. On the other hand, English is increasingly used as the language for advanced education in Bhutan. In your judgment, what is the best language policy for Bhutan? Evaluate the pros and cons of your judgment. (25 marks)', 'Introduction: Many Bhutanese students prefer English to Dzongkha, because English is the language of textbooks, the internet and good jobs. Yet Dzongkha is our national language and a symbol of unity and identity. In my judgment, the best policy for Bhutan is balanced bilingualism: English for advanced education and international communication, and a strong, protected place for Dzongkha in public life.
The policy: Dzongkha should remain the language of government, the courts, national ceremonies and community life, and it should be taught well from pre-primary to college, with good teachers, modern textbooks, dictionaries and digital tools. Some subjects such as history, culture and values education could be taught in Dzongkha. English should remain the medium for science, technology, higher education and international relations. Government jobs and examinations should reward good Dzongkha, so that learners see its value.
Pros: Bilingualism keeps our identity and culture alive, since much of our history, literature and religious heritage is in Dzongkha and Chhoekey. At the same time, English gives our young people access to world knowledge, scholarships and jobs abroad, and helps Bhutan deal with other nations. A shared national language also unites Bhutanese who speak many different mother tongues.
Cons: The policy is costly: we need trained Dzongkha teachers, new terms for modern subjects and more books, films and apps in Dzongkha. Students may still give more time to English, which brings more money and status, and learning two languages well puts pressure on them. These problems can be reduced by investing in the Dzongkha Development Commission''s work, encouraging Dzongkha media and making Dzongkha learning interesting and practical.
Conclusion: Bhutan cannot give up English, but it must not lose Dzongkha. A balanced bilingual policy, with Dzongkha valued and supported, lets us be both global and truly Bhutanese.', null, '[{"point": "Introduction: the tension between Dzongkha (national language, identity) and English (medium of instruction, higher education, global use); a clear stand on the best policy (e.g. balanced bilingualism with Dzongkha protected)", "marks": 4}, {"point": "The policy explained: what each language is used for (e.g. Dzongkha for government, culture, early schooling and public life; English for science, higher education, international work) and how Dzongkha is strengthened (teaching, terminology, media, incentives)", "marks": 7}, {"point": "Pros of the chosen policy: national unity and identity, culture preserved, global access and jobs, education quality", "marks": 5}, {"point": "Cons/ challenges honestly evaluated: cost, teacher shortage, students'' preference for English, weak Dzongkha resources, risk of neglecting one language - and how to manage them", "marks": 6}, {"point": "Conclusion; organisation, style and accuracy (300-350 words)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'essay-language'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 25,
    2700, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Dzongkha category, Paper II", "year": 2015, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'E1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'E1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and analysis', 'Relevant, well-developed points that answer exactly what is asked.', 10.0, 1 from me_q where key = 'E1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Orderly, coherent presentation; correct format for letters; paragraphs.', 6.0, 2 from me_q where key = 'E1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language accuracy', 'Grammar, spelling, punctuation and appropriate vocabulary.', 9.0, 3 from me_q where key = 'E1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'essay', 'Write an essay of 300-350 words on the following topic.
(You will be awarded marks for your knowledge on the subject, analytical ability, orderly and coherent presentation of ideas, appropriate use of style, and accuracy of spelling, punctuation and grammar.)

In a news report by one of the reputed news channels in the world, the BBC News (http://www.bbc.com/news/world-south-asia-12641778) reported that "Prime Minister Tshering Tobgay says Bhutan''s much lauded concept of Gross National Happiness is overused and masks the real problems facing the country like increasing debt, chronic unemployment, poverty and corruption". Evaluate the Prime Minister''s statement in the light of the country''s development goals and philosophies and economic prosperity. (25 marks)', 'Introduction: Gross National Happiness (GNH) has made Bhutan famous. Yet the Prime Minister, Tshering Tobgay, told the BBC that GNH is overused and hides real problems such as rising debt, chronic unemployment, poverty and corruption. In my view his statement is partly true: GNH is not the problem, but it can become an excuse for not facing hard economic facts.
Why the statement is valid: Abroad, GNH is often presented as if Bhutan were a perfectly happy country. At home, however, our external debt is high, mostly because of hydropower loans; many young graduates cannot find jobs; some rural families still live in poverty; and corruption cases damage public trust. When leaders speak about happiness but do not create jobs or control spending, GNH turns into a slogan.
Why GNH still matters: GNH is not against economic growth. Its four pillars - sustainable and equitable socio-economic development, conservation of the environment, preservation and promotion of culture, and good governance - are a sensible guide. Because of GNH thinking, Bhutan provides free health care and education, protects its forests, keeps its culture alive and screens policies for their effect on wellbeing. Many countries now copy this broader idea of progress.
The way forward: GNH should be used as a practical tool with clear targets. The government must grow the private sector, create jobs for youth, manage debt carefully, use hydropower income well and punish corruption firmly. Economic prosperity is one of the conditions for happiness; GNH only asks that it be balanced with the other pillars.
Conclusion: The Prime Minister was right to warn against using GNH as decoration. But the answer is not to abandon our development philosophy; it is to make it work, so that GNH is measured by better lives, not by fine words.', null, '[{"point": "Introduction: GNH as Bhutan''s development philosophy and the Prime Minister''s claim; a clear, balanced stand", "marks": 4}, {"point": "Where the statement is valid: GNH used as a slogan abroad; real problems - debt (largely hydropower), youth unemployment, rural poverty, corruption, rising imports; talk without results", "marks": 7}, {"point": "Where GNH still matters: four pillars/ nine domains guide policy (free health and education, environment, culture, good governance); GNH screening of policies; GNH is not opposed to economic growth", "marks": 7}, {"point": "Way forward: GNH as a practical tool with measurable targets; private sector, jobs, fiscal discipline, anti-corruption", "marks": 4}, {"point": "Conclusion; organisation, style and accuracy", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'essay-development-and-gnh'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 25,
    2700, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Dzongkha category, Paper II", "year": 2015, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'E2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'E2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and analysis', 'Relevant, well-developed points that answer exactly what is asked.', 10.0, 1 from me_q where key = 'E2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Orderly, coherent presentation; correct format for letters; paragraphs.', 6.0, 2 from me_q where key = 'E2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language accuracy', 'Grammar, spelling, punctuation and appropriate vocabulary.', 9.0, 3 from me_q where key = 'E2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'essay', 'Write an essay of 300-350 words on the following topic.
(You will be awarded marks for your knowledge on the subject, analytical ability, orderly and coherent presentation of ideas, appropriate use of style, and accuracy of spelling, punctuation and grammar.)

Around the world, late night pubs and clubs can be a source of annoyance to neighbours. Loud music, anti-social behaviour by customers, litter and late night activities can all cause problems. As a matter of fact, one Briton went to the extent of posting this: "I live close to a local pub and am constantly bothered by their late night weekend discos, what can I do?" to the Elmbridge Borough Council''s blog in Britain (http://www.elmbridge.gov.uk/envhealth/noise/pubsclubs.htm). Are late night pubs and clubs in Bhutan similarly a source of nuisance to the society? What would you do if you were the annoyed Briton? (25 marks)', 'Introduction: Pubs, bars, discos and drayangs have spread quickly in Bhutan''s towns. They give people a place to relax, but they also disturb neighbours. In my view, late-night entertainment places in Bhutan are indeed a source of nuisance when they are badly located and badly managed.
Nuisance in Bhutan: Many bars are on the ground floor of apartment buildings in Thimphu, Phuentsholing and other towns. Loud music late at night keeps families, students preparing for exams, babies and the elderly awake. Drunk customers shout, fight and sometimes drive home, causing accidents. Bottles, cigarette butts and vomit are left on the streets in the morning. Young people, sometimes under age, spend money and time on alcohol, which affects their studies and health.
The other side: These places also create jobs, pay taxes and give tourists and residents somewhere to meet. The problem is not their existence but noise, location and closing hours. Bhutan already has rules on licences, closing times and dry days; they need to be enforced.
If I were the annoyed Briton: First, I would speak politely to the pub owner and explain how the late discos affect my family; many owners will lower the volume or close windows. Second, I would keep a diary of dates, times and the kind of disturbance, with recordings if possible. Third, I would contact the borough council''s environmental health team, which can measure noise, warn the owner and review the licence. I could also join neighbours in a joint complaint. Only as a last resort would I take legal action.
Conclusion: Entertainment is part of modern life, but it must not take away others'' right to peace and sleep. Responsible owners, strict enforcement and considerate customers can let both sides live together.', null, '[{"point": "Introduction and a clear stand on whether Bhutanese pubs/ clubs/ drayangs are a nuisance", "marks": 4}, {"point": "Nuisances in Bhutan with examples: noise in residential areas, drunken fights, drink-driving, litter, youth and alcohol, disturbed students and elderly", "marks": 7}, {"point": "Balance: they provide jobs, recreation and revenue; regulated by licences and closing hours", "marks": 4}, {"point": "What you would do as the annoyed Briton: talk politely to the owner, keep a record, complain to the council/ environmental health office, mediation, legal action as a last resort", "marks": 7}, {"point": "Conclusion; organisation, style and accuracy", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'essay-social-issues'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 25,
    2700, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Dzongkha category, Paper II", "year": 2015, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'E3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'E3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and analysis', 'Relevant, well-developed points that answer exactly what is asked.', 10.0, 1 from me_q where key = 'E3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Orderly, coherent presentation; correct format for letters; paragraphs.', 6.0, 2 from me_q where key = 'E3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language accuracy', 'Grammar, spelling, punctuation and appropriate vocabulary.', 9.0, 3 from me_q where key = 'E3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'Write a letter of at least 150 words on the following situation. Marks will be awarded for correct layout, appropriate language and content.

The father of a very close friend of yours died in a car accident. You would have wished to attend the funeral; however, you are in a hospital in India, attending to your own father who is a terminal cancer patient. Write a letter of condolence to your friend in Thimphu. In your letter, empathize with your friend on the loss, show sympathy, and express regret for not being able to attend the funeral, explaining your personal predicament. (20 marks)', 'Room 214, Tata Medical Center
Kolkata, India
12 October 2015

Dear Karma,

I was shocked and deeply saddened to hear of your father''s sudden death in the accident. I can hardly believe that Aap Tshering, who always welcomed me into your home with a smile and a cup of suja, is no longer with us.

I know how close you were to him and how much you looked up to him. Losing a father so suddenly, without a chance to say goodbye, must be very hard for you, your mother and your sisters. Please know that you are in my thoughts and prayers every day. I have lit butter lamps here and asked a lama to say prayers for his peaceful journey and a good rebirth.

I am truly sorry that I could not be with you at the funeral. As you know, my own father is in hospital here in Kolkata, and the doctors have told us that his cancer is in its last stage. I am the only one with him, so I cannot leave his side even for a few days. It pains me that I cannot share your grief in person.

When I return to Thimphu, I will come to see you and help with the remaining rituals in any way I can. Please take care of your mother and of yourself.

With heartfelt sympathy,
Your friend,
Sonam', null, '[{"point": "Informal letter layout: address, date, warm salutation, closing", "marks": 4}, {"point": "Empathy with the friend''s loss and memories of the father", "marks": 6}, {"point": "Sympathy and offers of support/ prayers (e.g. rituals, help on return)", "marks": 5}, {"point": "Regret for missing the funeral with the personal predicament explained; sensitive tone; at least 150 words", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'letter-writing-informal-letters'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Dzongkha category, Paper II", "year": 2015, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'L1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'L1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and analysis', 'Relevant, well-developed points that answer exactly what is asked.', 8.0, 1 from me_q where key = 'L1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Orderly, coherent presentation; correct format for letters; paragraphs.', 5.0, 2 from me_q where key = 'L1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language accuracy', 'Grammar, spelling, punctuation and appropriate vocabulary.', 7.0, 3 from me_q where key = 'L1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'Write a letter of at least 150 words on the following situation. Marks will be awarded for correct layout, appropriate language and content.

In the current issue of Kuensel you have come across a job vacancy announcement made by the Tashi Group of Companies Ltd. for which you believe you are the right candidate. However, you will be graduating only in December 2015 with a degree in accounting from Gaedu College of Business Studies. Write a letter to the Chief Executive Officer (CEO) of the company persuading the company to postpone the selection interview. You need to convince the CEO that there can be no better candidate for the position than you, considering your past work experience and the nature of the degree that you are about to complete. (20 marks)', 'Pema Wangchuk
Gaedu College of Business Studies
Gedu, Chhukha
15 October 2015

The Chief Executive Officer
Tashi Group of Companies Ltd.
Phuentsholing

Subject: Request to postpone the selection interview for the post of Accounts Officer

Dear Sir/Madam,

I read with great interest your announcement in Kuensel of 10 October 2015 for the post of Accounts Officer. I am confident that I am the right person for the position, and I respectfully request you to consider postponing the selection interview until after December 2015, when I will complete my Bachelor of Commerce (Accounting) at Gaedu College of Business Studies.

My degree covers financial and management accounting, auditing, taxation, business law and computerised accounting, which are exactly the skills the post requires. I am now in the final semester and have consistently been among the top students of my class.

I also bring practical experience. Before joining college, I worked for two years as an accounts assistant with a trading firm in Phuentsholing, where I maintained ledgers, prepared monthly statements and handled tax returns. During college I completed an internship with a financial institution in Thimphu.

I believe this combination of up-to-date knowledge and real experience would allow me to contribute to your company from the first day. I would be grateful if the interview could be held in the first week of January 2016. I enclose my CV, mark sheets and a reference letter from my former employer.

Thank you for your kind consideration.

Yours faithfully,
(Signature)
Pema Wangchuk', null, '[{"point": "Formal letter layout with subject line and reference to the advertisement", "marks": 4}, {"point": "Clear, polite request to postpone the interview, with the reason (graduation in December 2015) and a proposed date", "marks": 5}, {"point": "Persuasive case: relevant degree and subjects, past work experience, skills and achievements", "marks": 7}, {"point": "Courteous, confident tone; offer of documents/ references; at least 150 words", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'letter-writing-formal-letters'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Dzongkha category, Paper II", "year": 2015, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'L2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'L2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and analysis', 'Relevant, well-developed points that answer exactly what is asked.', 8.0, 1 from me_q where key = 'L2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Orderly, coherent presentation; correct format for letters; paragraphs.', 5.0, 2 from me_q where key = 'L2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language accuracy', 'Grammar, spelling, punctuation and appropriate vocabulary.', 7.0, 3 from me_q where key = 'L2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'Write a letter of at least 150 words on the following situation. Marks will be awarded for correct layout, appropriate language and content.

Recently you purchased a refrigerator from an electronics shop in Thimphu. While you were at the shop, the salesperson did not treat you with the courtesy that any business owes its customers. On reaching home, you found that the refrigerator you bought was faulty. Write a letter of complaint to the manager of the shop about the shop''s poor customer service and the defect in the refrigerator. Also give a deadline in the letter for either the repair or the replacement of the faulty refrigerator. (20 marks)', 'Dechen Wangmo
Changzamtog, Thimphu
20 October 2015

The Manager
Druk Electronics
Norzin Lam, Thimphu

Subject: Complaint about a faulty refrigerator and poor customer service

Dear Sir/Madam,

On 15 October 2015 I bought a double-door refrigerator (model RF-260) from your shop for Nu 32,500, receipt number 4471. It carries a one-year warranty.

When I reached home and switched it on, the refrigerator did not cool at all, even after twenty-four hours, and the compressor makes a loud rattling noise. Clearly, the unit is defective.

I am also disappointed by the way I was treated in your shop. The salesperson was busy with his phone, answered my questions rudely and refused to show me how the appliance works. A customer spending a large sum deserves courtesy and proper guidance, and I hope you will look into this.

I therefore request you either to repair the refrigerator completely or to replace it with a new one by 27 October 2015. If the matter is not settled by then, I will be compelled to report it to the Office of Consumer Protection.

I look forward to your prompt action.

Yours faithfully,
(Signature)
Dechen Wangmo', null, '[{"point": "Formal letter layout with subject line", "marks": 4}, {"point": "Purchase details (date, model, receipt/ warranty) and the defect described clearly", "marks": 5}, {"point": "Complaint about the salesperson''s behaviour, stated politely but firmly", "marks": 5}, {"point": "Clear demand: repair or replacement by a stated deadline, and what you will do otherwise (e.g. consumer protection office); at least 150 words", "marks": 6}]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'letter-writing-formal-letters'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Dzongkha category, Paper II", "year": 2015, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'L3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'L3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and analysis', 'Relevant, well-developed points that answer exactly what is asked.', 8.0, 1 from me_q where key = 'L3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Orderly, coherent presentation; correct format for letters; paragraphs.', 5.0, 2 from me_q where key = 'L3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language accuracy', 'Grammar, spelling, punctuation and appropriate vocabulary.', 7.0, 3 from me_q where key = 'L3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Read the passage below and then answer the questions that follow.
(Marks will be awarded for your ability to understand, analyze and express thoughts clearly)

The Student (from Mitch Albom, ''Tuesdays with Morrie'', 1997)

At this point, I should explain what had happened to me since that summer day when I last hugged my dear and wise professor, and promised to keep in touch.

I did not keep in touch.

In fact, I lost contact with most of the people I knew in college, including my beer-drinking friends and the first woman I ever woke up with in the morning. The years after graduation hardened me into someone quite different from the strutting graduate who left campus that day headed for New York City, ready to offer the world his talent.

The world, I discovered, was not all that interested. I wandered around my early twenties, paying rent and reading classifieds and wondering why the lights were not turning green for me. My dream was to be a famous musician (I played the piano), but after several years of dark, empty nightclubs, broken promises, bands that kept breaking up and producers who seemed excited about everyone but me, the dream soured. I was failing for the first time in my life.

At the same time, I had my first serious encounter with death. My favorite uncle, my mother''s brother, the man who had taught me music, taught me to drive, teased me about girls, thrown me a football - that one adult whom I targeted as a child and said, "That''s who I want to be when I grow up" - died of pancreatic cancer at the age of forty-four. He was a short, handsome man with a thick mustache, and I was with him for the last year of his life, living in an apartment just below his. I watched his strong body wither, then bloat, saw him suffer, night after night, doubled over at the dinner table, pressing on his stomach, his eyes shut, his mouth contorted in pain. "Ahhhhh, God," he would moan. "Ahhhhhh, Jesus!" The rest of us - my aunt, his two young sons, me - stood there, silently, cleaning the plates, averting our eyes.

It was the most helpless I have ever felt in my life. One night in May, my uncle and I sat on the balcony of his apartment. It was breezy and warm. He looked out toward the horizon and said, through gritted teeth, that he wouldn''t be around to see his kids into the next school year. He asked if I would look after them. I told him not to talk that way. He stared at me sadly.

He died a few weeks later.

After the funeral, my life changed. I felt as if time was suddenly precious, water going down an open drain, and I could not move quickly enough. No more playing music at half-empty night clubs. No more writing songs in my apartment, songs that no one would hear. I returned to school. I earned a master''s degree in journalism and took the first job offered, as a sports writer. Instead of chasing my own fame, I wrote about famous athletes chasing theirs. I worked for newspapers and freelanced for magazines. I worked at a pace that knew no hours, no limits. I would wake up in the morning, brush my teeth, and sit down at the typewriter in the same clothes I had slept in. My uncle had worked for a corporation and hated it - same thing, every day - and I was determined never to end up like him.

I bounced around from New York to Florida and eventually took a job in Detroit as a columnist for the Detroit Free Press. The sports appetite in that city was insatiable - they had professional teams in football, basketball, baseball, and hockey - and it matched my ambition. In a few years, I was not only penning columns, I was writing sports books, doing radio shows, and appearing regularly on TV, spouting my opinions on rich football players and hypocritical college sports programs. I was part of the media thunderstorm that now soaks our country. I was in demand.

I stopped renting. I started buying. I bought a house on a hill. I bought cars. I invested in stocks and built a portfolio. I was cranked to a fifth gear, and everything I did, I did on a deadline. I exercised like a demon. I drove my car at breakneck speed. I made more money than I had ever figured to see. I met a dark-haired woman named Janine who somehow loved me despite my schedule and the constant absences. We married after a seven year courtship. I was back to work a week after the wedding. I told her - and myself - that we would one day start a family, something she wanted very much. But that day never came.

Instead, I buried myself in accomplishments, because with accomplishments, I believed I could control things, I could squeeze in every last piece of happiness before I got sick and died, like my uncle before me, which I figured was my natural fate.

As for Morrie? Well, I thought about him now and then, the things he had taught me about "being human" and "relating to others," but it was always in the distance, as if from another life. Over the years, I threw away any mail that came from Brandeis University, figuring they were only asking for money. The people who might have told me were long forgotten, their phone numbers buried in some packed-away box in the attic.

It might have stayed that way, had I not been flicking through the TV channels late one night, when something caught my ear ...

Question A (5 x 1 = 5 marks)
Answer the following questions by writing the correct option against each question number, for example 10 (a).
1. The sentence ''The sports appetite in that city was insatiable'' means
a) People in that city wanted more and more sports.  b) People in that city got fed up of sports.  c) People in that city advocated sports.  d) People in that city played all kinds of sports.
2. The sentence ''why the lights were not turning green for me'' means
a) Why were the traffic lights not turning green so that the author could drive across the street?  b) Why were opportunities not coming to the author?  c) Why wasn''t the author playing music, which he loved to play, in a pub or restaurant with green lights on?  d) Why was the author not given the permission to play music?
3. By ''I was cranked to a fifth gear'' the author means that
a) The author found himself driving his car at a top speed.  b) The author became unsuccessful in life.  c) The author became successful in life.  d) The author''s car engine cranked in the fifth gear.
4. Why did the author avert his eyes from his uncle who would moan in pain?
a) To make his uncle believe that the author did not see him in pain.  b) That''s the best thing to do since the author could not do anything else but see his uncle suffer.  c) Because it is their culture to do so.  d) To calm down his uncle.
5. Why didn''t the author keep in touch with his favourite professor?
a) The author just did not care about the professor.  b) After a casual and relaxed student life the author became too busy with his material life.  c) The author lost the contact details of the professor.  d) Because the author thought that his professor was not as close as his college friends and girlfriend with whom he did not keep in touch after college.', '1 (a)  2 (b)  3 (c)  4 (b)  5 (b)
1: insatiable = can never be satisfied - the city always wanted more sport.
2: a green light means "go": he wondered why opportunities never opened for him.
3: "fifth gear" is the top gear - he was working and living at full speed and doing very well (house, cars, money, fame); of the options, "became successful" fits.
4: they were helpless; looking away was all they could do while he suffered.
5: after graduation he became absorbed in work, ambition and possessions; he thought of Morrie only "in the distance".', null, '[{"point": "1 (a)", "marks": 1}, {"point": "2 (b)", "marks": 1}, {"point": "3 (c)", "marks": 1}, {"point": "4 (b)", "marks": 1}, {"point": "5 (b)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Dzongkha category, Paper II", "year": 2015, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, 'me-dzongkha-2-2015b1-s3-cp', 1, null, null, null, null)
  returning id
)
insert into me_q select 'S3A', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'S3A' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and analysis', 'Relevant, well-developed points that answer exactly what is asked.', 2.0, 1 from me_q where key = 'S3A';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Orderly, coherent presentation; correct format for letters; paragraphs.', 1.0, 2 from me_q where key = 'S3A';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language accuracy', 'Grammar, spelling, punctuation and appropriate vocabulary.', 2.0, 3 from me_q where key = 'S3A';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question B (5 marks)
In the beginning of the passage the author does not mention his uncle''s name. However, in the second last paragraph he mentions a name, Morrie. Do you think it is the name of the author''s uncle? If yes, why? If not, why not?', 'No, Morrie is not the uncle''s name. Morrie is the "dear and wise professor" mentioned in the first sentence, whom the author promised to keep in touch with. Several clues show this. First, the uncle has already died of cancer, while the author still "thought about him now and then" when speaking of Morrie, as of someone alive. Second, Morrie is remembered for "the things he had taught me about ''being human'' and ''relating to others''", which is what a teacher does. Third, the paragraph links Morrie with mail from Brandeis University, the author''s college, and with people who "might have told me" news about him. So Morrie is his old college professor.', null, '[{"point": "Answer: No - Morrie is the professor, not the uncle", "marks": 1}, {"point": "Evidence: the uncle has died; Morrie is linked with what he taught ''about being human'' (a teacher), with Brandeis University (the college) and with the promise to keep in touch at the start", "marks": 3}, {"point": "Clear explanation in own words", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Dzongkha category, Paper II", "year": 2015, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, 'me-dzongkha-2-2015b1-s3-cp', 2, null, null, null, null)
  returning id
)
insert into me_q select 'S3B', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'S3B' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and analysis', 'Relevant, well-developed points that answer exactly what is asked.', 2.0, 1 from me_q where key = 'S3B';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Orderly, coherent presentation; correct format for letters; paragraphs.', 1.0, 2 from me_q where key = 'S3B';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language accuracy', 'Grammar, spelling, punctuation and appropriate vocabulary.', 2.0, 3 from me_q where key = 'S3B';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question C (5 marks)
How did the uncle''s death change the author''s life? What do you think would have contributed to that change in the author''s life?', 'After his uncle''s death, the author felt that time was precious and running out "like water going down an open drain". He gave up his failing music career, went back to school, earned a master''s degree in journalism and threw himself into work as a sports writer, later a famous columnist, author and radio and TV personality. He worked without limits, bought a house, cars and stocks, and even went back to work a week after his wedding.
What caused the change was the shock of watching a strong, much-loved uncle wither and die at forty-four while he stood by helplessly. He feared that he too would die young, so he wanted to squeeze in every achievement and piece of happiness before then. He was also determined never to end up like his uncle in a job he hated. Achievements gave him a feeling of control over a life he felt he could lose at any time.', null, '[{"point": "Changes: felt time was precious; gave up music, returned to study, master''s in journalism, worked non-stop as a sports writer and columnist, books, radio, TV; bought house, cars, stocks; little time for wife or family", "marks": 3}, {"point": "What contributed: watching the uncle suffer and feeling helpless; fear that he too would die young (''natural fate''); determination not to end up in a job he hated; wish to control life through achievements", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Dzongkha category, Paper II", "year": 2015, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, 'me-dzongkha-2-2015b1-s3-cp', 3, null, null, null, null)
  returning id
)
insert into me_q select 'S3C', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'S3C' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and analysis', 'Relevant, well-developed points that answer exactly what is asked.', 2.0, 1 from me_q where key = 'S3C';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Orderly, coherent presentation; correct format for letters; paragraphs.', 1.0, 2 from me_q where key = 'S3C';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language accuracy', 'Grammar, spelling, punctuation and appropriate vocabulary.', 2.0, 3 from me_q where key = 'S3C';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question D (5 marks)
The author''s wife, Janine, wanted to start a family, which never happened. Why do you think they could not start a family?', 'They could not start a family mainly because of the author himself. He was "cranked to a fifth gear": he worked day and night, wrote columns and books, did radio and TV shows, and was constantly away. He even went back to work a week after the wedding. He kept telling Janine, and himself, that they would start a family "one day", but that day never came because there was always another deadline.
I think there was also a deeper reason. After his uncle''s death he believed he would also die young, so he buried himself in achievements to feel in control. A child needs time, patience and commitment to the future, which he was not ready to give. His priorities were success and possessions, not relationships - the very lessons about "being human" that Morrie had tried to teach him.', null, '[{"point": "The author''s obsession with work and success: no time, constant absences, everything on a deadline, back to work a week after the wedding", "marks": 3}, {"point": "Fear of dying young like his uncle; he kept postponing (''one day'') and buried himself in accomplishments to feel in control; own reasoned view", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Dzongkha category, Paper II", "year": 2015, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, 'me-dzongkha-2-2015b1-s3-cp', 4, null, null, null, null)
  returning id
)
insert into me_q select 'S3D', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'S3D' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and analysis', 'Relevant, well-developed points that answer exactly what is asked.', 2.0, 1 from me_q where key = 'S3D';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Orderly, coherent presentation; correct format for letters; paragraphs.', 1.0, 2 from me_q where key = 'S3D';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language accuracy', 'Grammar, spelling, punctuation and appropriate vocabulary.', 2.0, 3 from me_q where key = 'S3D';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In early September 2015, Tropical Storm Etau caused extensive and destructive floods in which of the following countries?', null, 'Etau''s remnants and a stalled rain band caused record rain in eastern Japan in September 2015; the Kinu river burst its banks at Joso, Ibaraki.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'current-affairs-world'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Dzongkha category, Paper II", "year": 2015, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'V1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'V1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'China', false, 1), ('B', 'Australia', false, 2), ('C', 'Sri Lanka', false, 3), ('D', 'Japan', true, 4)) as v(label, body, ok, pos) where me_q.key = 'V1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Chengalikodan, which was accorded Geographical Indication (GI) status in April 2015, is a variety of', null, 'Chengalikodan (Chengazhikodan) Nendran is a banana of Thrissur, Kerala, registered as a Geographical Indication in India.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'current-affairs-world'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Dzongkha category, Paper II", "year": 2015, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'V2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'V2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Orange', false, 1), ('B', 'Mango', false, 2), ('C', 'Coconut', false, 3), ('D', 'Banana', true, 4)) as v(label, body, ok, pos) where me_q.key = 'V2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In India, the sowing of Kharif crops generally takes place from which of the following months?', null, 'Kharif (monsoon) crops such as rice and maize are sown with the onset of the south-west monsoon in June-July and harvested in autumn; Rabi crops are sown in winter.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'current-affairs-world'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Dzongkha category, Paper II", "year": 2015, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'V3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'V3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'June', true, 1), ('B', 'November', false, 2), ('C', 'March', false, 3), ('D', 'September', false, 4)) as v(label, body, ok, pos) where me_q.key = 'V3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following countries in South Asia has the highest GDP per capita (current prices)?', null, 'The Maldives has by far the highest GDP per capita in South Asia (IMF World Economic Outlook), thanks to tourism and a small population.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'current-affairs-economy'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Dzongkha category, Paper II", "year": 2015, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'V7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'V7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'India', false, 1), ('B', 'Maldives', true, 2), ('C', 'Bangladesh', false, 3), ('D', 'Sri Lanka', false, 4)) as v(label, body, ok, pos) where me_q.key = 'V7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following countries celebrate Independence Day on 31 August?', null, 'Malaysia (Malaya, 1957), Trinidad and Tobago (1962) and Kyrgyzstan (1991) all mark independence on 31 August.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'current-affairs-world'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Dzongkha category, Paper II", "year": 2015, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'V8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'V8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Malaysia', false, 1), ('B', 'Kyrgyzstan', false, 2), ('C', 'All of the above', true, 3), ('D', 'Trinidad and Tobago', false, 4)) as v(label, body, ok, pos) where me_q.key = 'V8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which country will host the world''s first international bank of low-enriched uranium (LEU), controlled by the International Atomic Energy Agency?', null, 'The IAEA Low Enriched Uranium Bank is located at the Ulba Metallurgical Plant, Ust-Kamenogorsk, Kazakhstan (agreement 2015; opened 2019).', '[]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'current-affairs-world'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Dzongkha category, Paper II", "year": 2015, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'V9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'V9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Australia', false, 1), ('B', 'Russia', false, 2), ('C', 'Kazakhstan', true, 3), ('D', 'Turkmenistan', false, 4)) as v(label, body, ok, pos) where me_q.key = 'V9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Ghirmay Ghebreslassie (born 14 November 1995) became the first teenager to win the marathon at the 2015 World Championships in Athletics in Beijing, China. Which country does he belong to?', null, 'Ghirmay Ghebreslassie of Eritrea won the marathon at the 2015 World Championships at 19, the youngest-ever world marathon champion.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'current-affairs-sports'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Dzongkha category, Paper II", "year": 2015, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'V10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'V10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Uganda', false, 1), ('B', 'Eritrea', true, 2), ('C', 'Kenya', false, 3), ('D', 'Ethiopia', false, 4)) as v(label, body, ok, pos) where me_q.key = 'V10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'translation', 'Read the following passage carefully and translate it into English.
(Marks will be awarded for clarity in expression, accuracy and completeness in translation and correctness of spelling, grammar and punctuation) (25 marks)

ཐིམ་ཕུག་ཁྲོམ་ནང་ འཐུང་ཆུ་མ་ལང་པའི་དཀའ་ངལ།

༉ ལོ་རེ་བཞིན་དུ་ ཆརཔ་ཉུང་བའི་ དགུན་ཁའི་དུས་ཚོད་ལུ་ ཐིམ་ཕུག་ཁྲོམ་གྱི་ ས་ཁོངས་ལེ་ཤ་ཅིག་ནང་ ཁྱིམ་ཚང་ཚུ་ལུ་ འཐུང་ཆུ་ ལངམ་སྦེ་ མ་འཐོབ་པའི་ དཀའ་ངལ་ འབྱུང་དོ་ཡོདཔ་ཨིན། ལ་ལུ་ཅིག་ནང་ ཉིན་གྲངས་ ༣ དང་ ༤ གི་རིང་ ཆུ་མ་འོང་པའི་སྐབས་ མི་ཚུ་གིས་ ཆུ་ ཐག་རིང་ས་ལས་ འབག་འོང་དགོཔ་ཡོདཔ་ཨིན་མས།

ཁྲོམ་སྡེའི་འགོ་དཔོན་ཚུ་གིས་ སླབ་མིའི་ནང་ ཁྲོམ་ནང་ མི་རློབས་ མགྱོགས་དྲགས་སྦེ་ ཡར་འཕར་འགྱོ་མི་དང་ ཆུ་དུང་རྙིངམ་ཚུ་ ཆག་སྟེ་ ཆུ་ལེ་ཤ་ཅིག་ འཕྲོ་བརླག་འགྱོ་མི་ལུ་བརྟེན་ དཀའ་ངལ་འདི་ བྱུང་དོ་ཡོདཔ་ཨིན་མས། ཁྲོམ་སྡེ་གིས་ ཆུ་དུང་གསརཔ་ཚུ་ བཙུགས་ནི་དང་ ཆུ་མཛོད་ ཁ་སྐོང་ བཟོ་ནིའི་ འཆར་གཞི་ཡོདཔ་ཨིན་མས།

དེ་དང་གཅིག་ཁར་ མི་མང་ཚུ་གིས་ཡང་ ཆུ་ འཕྲོ་བརླག་མ་གཏང་བར་ ལག་ལེན་འཐབ་དགོཔ་ད་ སྣུམ་འཁོར་འཁྱུ་ནི་དང་ ཞིང་ཀ་ལུ་ ཆུ་གཏང་ནི་ལུ་ འཐུང་ཆུ་ ལག་ལེན་མ་འཐབ་ནི་ དེ་ལས་ ཆུ་དུང་ཆག་སྟེ་ཡོད་པ་ཅིན་ ཁྲོམ་སྡེ་ལུ་ འཕྲལ་འཕྲལ་ར་ བརྡ་སྤྲོད་འབད་དགོ་ཟེར་ ཞུ་ཡོདཔ་ཨིན། ཆུ་འདི་ ང་བཅས་རའི་ ཚེ་སྲོག་གི་རྩ་བ་ཨིན་མི་ལས་ ཆུ་ཐིག་རེ་རེ་ཡང་ གཅེས་འཛིན་འབད་དགོཔ་ཨིན།', 'The problem of drinking water shortage in Thimphu city

Every year, during the winter months when there is little rain, households in many parts of Thimphu city do not get enough drinking water. In some areas, when there is no water for three or four days, people have to carry water from far away.

According to the officials of the thromde, this problem is caused by the rapid growth of the city''s population and by old water pipes that break and waste a great deal of water. The thromde plans to lay new pipes and to build additional water reservoirs.

At the same time, the public has been asked to use water without wasting it: not to use drinking water for washing cars or watering fields, and to inform the thromde immediately if a pipe is broken. Since water is the very basis of our lives, we must value every single drop.', null, '[{"point": "Accuracy: the meaning of every sentence kept, with no additions or omissions (drinking water shortage in Thimphu, its causes and what the thromde and the public should do)", "marks": 10}, {"point": "Completeness: all details (every year in the dry winter months; many areas; no water for 3-4 days and carrying water from far; rapid population growth; old pipes breaking and wasting water; new pipes and more reservoirs planned; public asked not to waste water, not to use drinking water to wash cars or water fields, report broken pipes at once; water is the basis of life, value every drop)", "marks": 6}, {"point": "Clarity and natural English expression", "marks": 5}, {"point": "Correct spelling, grammar and punctuation", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'translation-dzongkha-to-english'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 25,
    2700, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha text: please have a fluent Dzongkha reader check it before publishing.", "New passage written by Claude (the real 2015 passage could not be read with certainty from the PDF, which has no Dzongkha text layer): a fluent Dzongkha reader must check spelling, grammar and naturalness."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2015, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'T2', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and analysis', 'Relevant, well-developed points that answer exactly what is asked.', 10.0, 1 from me_q where key = 'T2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Orderly, coherent presentation; correct format for letters; paragraphs.', 6.0, 2 from me_q where key = 'T2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language accuracy', 'Grammar, spelling, punctuation and appropriate vocabulary.', 9.0, 3 from me_q where key = 'T2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'At the G20 Leaders'' Summit hosted by India in New Delhi in September 2023, which organisation was admitted as a permanent member of the G20?', null, 'The African Union became a permanent member of the G20 at the New Delhi summit, 9-10 September 2023 (the EU was already a member).', '[]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'current-affairs-international-organisations'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: G20 New Delhi Leaders'' Declaration 2023, MEA India, https://www.mea.gov.in/bilateral-documents.htm?dtl/37084"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2015, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'V12', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The African Union', true, 1), ('B', 'The South Asian Association for Regional Cooperation (SAARC)', false, 2), ('C', 'The Association of Southeast Asian Nations (ASEAN)', false, 3), ('D', 'The European Union', false, 4)) as v(label, body, ok, pos) where me_q.key = 'V12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which city hosted the 2022 Commonwealth Games after Durban, South Africa, lost the right to host them?', null, 'Durban was stripped of the 2022 Games in 2017 and Birmingham, England, hosted them from 28 July to 8 August 2022.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'current-affairs-sports'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: Commonwealth Games Federation, Birmingham 2022, https://thecgf.com/games/birmingham-2022"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2015, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'V13', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Birmingham', true, 1), ('B', 'Gold Coast', false, 2), ('C', 'Glasgow', false, 3), ('D', 'Delhi', false, 4)) as v(label, body, ok, pos) where me_q.key = 'V13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In May 2013, who became the first woman amputee to climb Mount Everest?', null, 'Arunima Sinha, a former national volleyball player who lost a leg in 2011, reached the summit of Everest on 21 May 2013; she received the Padma Shri in 2015.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'current-affairs-people'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: Padma Awards 2015 list, https://padmaawards.gov.in/"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2015, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'V14', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Santosh Yadav', false, 1), ('B', 'Arunima Sinha', true, 2), ('C', 'Junko Tabei', false, 3), ('D', 'Bachendri Pal', false, 4)) as v(label, body, ok, pos) where me_q.key = 'V14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In June 2015, the World Health Organization validated which country as the first in the world to eliminate mother-to-child transmission of HIV and syphilis?', null, 'WHO validated Cuba on 30 June 2015 as the first country to eliminate mother-to-child transmission of HIV and syphilis.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'current-affairs-health'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: WHO news release, 30 June 2015, https://www.who.int/news/item/30-06-2015-who-validates-elimination-of-mother-to-child-transmission-of-hiv-and-syphilis-in-cuba"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2015, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'V15', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Sri Lanka', false, 1), ('B', 'Bhutan', false, 2), ('C', 'Cuba', true, 3), ('D', 'Thailand', false, 4)) as v(label, body, ok, pos) where me_q.key = 'V15';
commit;
