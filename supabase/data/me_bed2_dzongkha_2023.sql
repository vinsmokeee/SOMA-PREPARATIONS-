-- ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2023, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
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

The growing trend of English being used by Bhutanese educated parents to communicate with their early-aged children is a concern on the position of Dzongkha as the medium of communication. Discuss.', 'Outline (800-word essay):
Introduction - Many educated Bhutanese parents now speak English to their young children at home. Dzongkha is our national language and a pillar of our identity, so the trend raises real concern.
Why it happens - English is the medium of instruction from pre-primary, the language of higher studies, jobs and the internet; parents want their children to start ahead; English carries social prestige; some families have parents with different mother tongues.
Concerns - Early childhood is when a first language takes root. Children who hear only English often speak Dzongkha poorly, feel shy using it and see it as just a school subject. They lose easy access to oral tradition, prayers, songs and stories, and may struggle to talk with grandparents. Over time this weakens a key part of our culture, which GNH asks us to preserve, and Dzongkha''s place as the everyday language of communication.
Balanced view - English is necessary, and children can become fully bilingual. The problem is not English but neglecting Dzongkha at home. Parents can speak Dzongkha (or the mother tongue) at home and leave English to school; read Dzongkha stories, sing songs and watch Dzongkha programmes; schools and the Dzongkha Development Commission can make the language attractive with modern materials; leaders and public figures can use it with pride.
Conclusion - The trend is a genuine concern, but it can be reversed if parents make a conscious choice: English for the world, Dzongkha for who we are.', null, '[{"point": "Introduction: the trend (educated, urban parents speaking English at home with young children) and Dzongkha''s status as the national language", "marks": 4}, {"point": "Why parents do it: English as the medium of instruction and of jobs, global opportunities, social status, mixed-language families", "marks": 6}, {"point": "Concerns: children lose fluency and pride in Dzongkha, weaker link to culture, tradition and identity (GNH: cultural preservation), generation gap with grandparents, Dzongkha seen as a ''school subject'' only", "marks": 9}, {"point": "Balanced view and suggestions: bilingualism is possible and useful; speak Dzongkha/ mother tongue at home, stories, songs and media in Dzongkha, school and national efforts (Dzongkha Development Commission), role models", "marks": 8}, {"point": "Conclusion", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'essay-writing'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 30,
    3240, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, B.Ed. Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2023, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'E1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'E1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Thought and content', 'Relevant, well-developed ideas with examples; answers the question.', 15.0, 1 from me_q where key = 'E1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Communicative competence and vocabulary', 'Clear organisation, coherence, apt and varied vocabulary.', 10.5, 2 from me_q where key = 'E1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Grammatical accuracy and variety', 'Accurate grammar, spelling, punctuation; varied sentences.', 4.5, 3 from me_q where key = 'E1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'essay', 'Write an essay in about 800 words on the following topic. (Assessed on thought and content development 15, communicative competence and vocabulary 10, grammatical accuracy and variety 5.) (30 marks)

Technology has already made a place in the Bhutanese education system. Discuss the opportunities and challenges of using technology in the classroom teaching-learning process.', 'Outline (800-word essay):
Introduction - Technology is now part of Bhutanese education: ICT and coding in the curriculum, smart classrooms and tablets in many schools, and online lessons during the COVID-19 school closures.
Opportunities - Students can reach a vast range of information and learning resources; videos, simulations and interactive tools make lessons engaging and learner-centred; teachers can cater to different learning styles and paces; students gain digital skills needed for a knowledge economy; e-learning keeps learning going in emergencies and reaches remote learners; technology helps teachers plan, assess and share materials efficiently.
Challenges - The digital divide: many rural schools have weak internet, few devices and unreliable power, and poorer families cannot afford devices; equipment is costly to buy and maintain; many teachers need training to use technology well rather than as a digital blackboard; devices distract students, increase screen time and expose them to cyberbullying and harmful content; over-reliance can weaken handwriting, reading and independent thinking.
Way forward - Invest in connectivity and devices for rural schools; train teachers continuously; use blended learning in which technology supports, not replaces, good teaching; set clear rules for safe and responsible use.
Conclusion - Used wisely and fairly, technology can greatly improve teaching and learning in Bhutan; its challenges must be managed so that no learner is left behind.', null, '[{"point": "Introduction: technology in Bhutanese schools (ICT curriculum, coding, smart boards, tablets, e-learning during COVID-19, iSherig/ Digital Drukyul)", "marks": 4}, {"point": "Opportunities: access to information and resources, interactive and learner-centred lessons, catering to diverse learners, digital skills for the future, distance learning, teacher efficiency and assessment", "marks": 10}, {"point": "Challenges: digital divide (rural connectivity, devices, electricity), cost and maintenance, teacher competence and training, distraction/ screen time/ misuse, cyber safety, over-reliance reducing thinking and writing skills", "marks": 10}, {"point": "Way forward: infrastructure, teacher training, blended use, policies on safe use", "marks": 3}, {"point": "Conclusion", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'essay-writing'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 30,
    3240, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, B.Ed. Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2023, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'E2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'E2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Thought and content', 'Relevant, well-developed ideas with examples; answers the question.', 15.0, 1 from me_q where key = 'E2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Communicative competence and vocabulary', 'Clear organisation, coherence, apt and varied vocabulary.', 10.5, 2 from me_q where key = 'E2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Grammatical accuracy and variety', 'Accurate grammar, spelling, punctuation; varied sentences.', 4.5, 3 from me_q where key = 'E2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Read the passage below and answer the questions that follow.

The Taboo of ''Selling Out'' for a Better-paying Job (by Bryan Lufkin)

These days, swapping a passion role for a less-interesting job with better pay and benefits could well make sense. Is it time to end the stigma of ''selling your soul''?

Molly, a US tech worker in her 30s, used to work at a company whose mission she was deeply invested in. "It was part of my identity," she says. But when the pandemic hit, bringing rolling redundancies, uncertainty, long hours and burnout, Molly decided it was time to change jobs.

The move came with trade-offs; while her new role paid better and offered more remote work, Molly didn''t click with the company''s mission, and she wasn''t particularly interested in the sector. Though she initiated the move, she felt conflicted. "I felt like I was selling out," says Molly, whose full name is being withheld for job-security concerns. Even though she was burnt out, it "felt like I was very at war with my inner values".

In an age in which workers have been conditioned to follow their passions and find roles that are meaningful, the idea of pivoting from a fulfilling job to a boring one with better conditions is, to some, practically taboo. This dilemma can be particularly acute for younger workers; studies show that nearly half of millennial and Gen Z workers want a role at a company that aligns with their personal ethics; 15% reported they made value-based career decisions during the pandemic.

It''s clear, however, that the global pandemic has left employees questioning every aspect of work - from pay levels to flexibility to those all-important work-life boundaries. Many people want to change how they work, to find better ways of accommodating professional duties and personal lives. After so much uncertainty over the last two years, some workers are also more conscious of how precarious financial stability can be.

For some, swapping a lower-paid, potentially long-hours passion role for a less-interesting job with better pay and benefits could well make sense. And, with salaries rising across sectors, companies offering new work models and awareness of work-related mental health issues at an all-time high, now might just be a good time for people to seek out a role that sets them up for the life they want to lead. Perhaps calling this kind of transition ''selling out'' isn''t quite right anymore.

''Going to the dark side''

Multiple factors triggered Molly''s decision to switch roles, including wanting more stability amid a wave of pandemic redundancies, a desire to protect her mental well-being and better pay. A crucial factor was her wish to continue working remotely; her previous employer was pushing staff to come to the office as much as possible.

Yet, despite her valid reasons for leaving, Molly says her colleagues judged her when she disclosed her new role; there was a sense she was "going to the dark side", she says. "There''s some expectation of what is a ''good switch''; [for example], if you''re going to a very mission-driven company or starting your own business. It kind of bummed me out that I wasn''t able to be like, ''I''m going here'', and have people be like, ''Oh, I''m so proud of you, that''s amazing''."

"There''s no need for judgmental views ever, and surely not when one is taking care of their needs and commitments, financial and any other" - Anat Lechner

At issue is the fact that many workers, especially millennials like Molly, have absorbed the idea they should be in ''dream jobs'' that align with their values. Catherine Shea, assistant professor of organizational behaviour and theory at Carnegie Mellon University, US, says this is a long-standing dilemma: do you want "a job where you find meaning, or do you find meaning somewhere else and a job funds that?"

Work people are passionate about, she points out, often comes with a penalty; a 2019 study showed that many organisations exploit workers'' passion to pay them less or allocate them menial tasks. So-called dream jobs can also feed into toxic ''hustle culture'' that convinces workers they need to work all hours to prove their passion and commitment to others as well as themselves.

Question I (15 x 1 = 15 marks). Write the letter of the correct answer, e.g. 16 (C).
1. What prompted Molly to change jobs? (A) A desire to work longer hours. (B) A wish to join a mission-driven company. (C) Pandemic-related factors like redundancies and burnout. (D) A need to prove her commitment to "hustle culture."
2. (New question) According to the passage, why did Molly''s colleagues judge her? (A) She started her own business. (B) She moved to a job they did not see as a ''good switch''. (C) She refused to work remotely. (D) She was dismissed during the pandemic.
3. What percentage of millennial and Gen Z workers desire a role aligned with their personal ethics? (A) 25% (B) 50% (C) 75% (D) 100%
4. The impact that can happen while pursuing "dream jobs" on workers is that (A) it often leads to high pay. (B) it may result in overworking and exploitation. (C) it guarantees a perfect work-life balance. (D) it eliminates the need for financial stability.
5. What does "hustle culture" encourage workers to do? (A) Balance work and personal life. (B) Prove their dedication through excessive work. (C) Pursue jobs that align with their values. (D) Focus on remote work opportunities.
6. According to Catherine Shea, what dilemma do workers often face when considering their career? (A) Choosing between a high-paying job and a low-paying one. (B) Deciding whether to work in a mission-driven company or start their own business. (C) Finding meaning in their job or funding their passions outside of work. (D) Balancing work and personal commitments.
7. How did the pandemic impact workers'' perceptions of work-life balance? (A) It emphasized the need to work longer hours. (B) It encouraged workers to prioritize work over personal life. (C) It led workers to question and seek better work-life balance. (D) It reduced the importance of remote work options.
8. What term is used to describe the phenomenon where workers are judged for moving from fulfilling roles to less engaging ones? (A) Conflict of interest. (B) The "selling out" dilemma. (C) Professional transition. (D) Ethical challenge.
9. (New question) "Molly decided it was time to change jobs." The word ''decided'' is a (A) noun. (B) verb. (C) adverb. (D) conjunction.
10. Choose the odd one out. (A) Precarious, judgemental, dark (B) Want, says, allocate (C) Stigma, workers, salaries (D) Nearly, practically, financial
11. Which perspective does the writer emphasize in the article regarding career choices and the concept of "selling out"? (A) The importance of prioritizing passion-driven work above all else. (B) The evolving shift in attitudes towards career choices and the stigma of "selling out." (C) The negative impact of remote work options on job satisfaction and mental health. (D) The necessity of adhering to traditional values when making career decisions.
12. "It was part of my identity," she says. The antonym of ''identity'' is (A) individuality. (B) anonymity. (C) entity. (D) self-hood.
13. "A 2019 study showed that many organisations exploit workers'' passion to pay them less or allocate them menial tasks." The word ''menial'' means (A) fun. (B) lowly. (C) skilful. (D) prestigious.
14. Which sentence correctly uses a semicolon? (A) "Molly decided it was time to change jobs; when the pandemic hit." (B) "Her previous employer was pushing staff to come to the office as much as possible; despite her valid reasons for leaving." (C) "Molly says her colleagues judged her when she disclosed her new role; a sense she was ''going to the dark side''." (D) "There was a sense she was ''going to the dark side''; Molly says her colleagues judged her when she disclosed her new role."
15. (New question) What does the writer suggest about calling a move to a better-paid, less interesting job ''selling out''? (A) It is always the right description. (B) It may no longer be a fair description. (C) It applies only to tech workers. (D) It is a term used by employers. (15 marks)', 'Answers: 1 C, 2 B, 3 B, 4 B, 5 B, 6 C, 7 C, 8 B, 9 B, 10 D, 11 B, 12 B, 13 B, 14 D, 15 B
3: ''nearly half'' = about 50%. 10: (A) adjectives, (B) verbs, (C) nouns; (D) mixes two adverbs with an adjective (''financial''), so it is the odd one out. 14: only (D) joins two complete sentences.', null, '[{"point": "1 C", "marks": 1}, {"point": "2 B", "marks": 1}, {"point": "3 B", "marks": 1}, {"point": "4 B", "marks": 1}, {"point": "5 B", "marks": 1}, {"point": "6 C", "marks": 1}, {"point": "7 C", "marks": 1}, {"point": "8 B", "marks": 1}, {"point": "9 B", "marks": 1}, {"point": "10 D", "marks": 1}, {"point": "11 B", "marks": 1}, {"point": "12 B", "marks": 1}, {"point": "13 B", "marks": 1}, {"point": "14 D", "marks": 1}, {"point": "15 B", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, B.Ed. Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2023, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-2-beddzo2023-cp', 1, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'B0', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'B0' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Thought and content', 'Relevant, well-developed ideas with examples; answers the question.', 8.0, 1 from me_q where key = 'B0';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Communicative competence and vocabulary', 'Clear organisation, coherence, apt and varied vocabulary.', 5.0, 2 from me_q where key = 'B0';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Grammatical accuracy and variety', 'Accurate grammar, spelling, punctuation; varied sentences.', 2.0, 3 from me_q where key = 'B0';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question II. 1) Why did Molly say "I felt like I was selling out"? (5 marks)', 'Molly had worked for a company whose mission she was deeply committed to - it was part of her identity. Because of pandemic redundancies, burnout and the wish for better pay and remote work, she moved to a better-paid job but did not connect with the new company''s mission or sector. She felt she was trading her values and passion for money and comfort, which felt like being ''at war with her inner values''. Society''s expectation that people follow their passion, and her colleagues'' judgement that she was ''going to the dark side'', made her feel she had ''sold out''.', null, '[{"point": "She left a company whose mission she deeply believed in (''part of my identity'') for a better-paid job whose mission and sector did not interest her", "marks": 2.5}, {"point": "She felt she was going against her inner values / passion for money and comfort; society expects people to follow their passion, and colleagues judged her (''going to the dark side'')", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, B.Ed. Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2023, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-2-beddzo2023-cp', 2, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'B1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'B1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Thought and content', 'Relevant, well-developed ideas with examples; answers the question.', 2.0, 1 from me_q where key = 'B1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Communicative competence and vocabulary', 'Clear organisation, coherence, apt and varied vocabulary.', 2.0, 2 from me_q where key = 'B1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Grammatical accuracy and variety', 'Accurate grammar, spelling, punctuation; varied sentences.', 1.0, 3 from me_q where key = 'B1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question II. 2) Suggest any two lessons that you have learned from the above passage. (5 marks)', 'First, choosing a job for better pay, stability and well-being is a valid and responsible decision; we should not feel guilty or think we have ''sold out'', because we have needs and commitments to take care of. Second, we should not judge other people''s career choices - as Anat Lechner says, there is no need for judgemental views when people look after their needs. (Other lessons: ''dream jobs'' can be exploited through low pay and hustle culture; meaning can also be found outside work; protecting mental health and work-life balance matters.)', null, '[{"point": "Lesson 1 explained (e.g. it is acceptable to choose a job for stability, pay and well-being; no need to feel guilty)", "marks": 2.5}, {"point": "Lesson 2 explained (e.g. do not judge others'' career choices; passion jobs can be exploited/ hustle culture; meaning can be found outside work; protect mental health and work-life balance)", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, B.Ed. Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2023, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-2-beddzo2023-cp', 3, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'B2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'B2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Thought and content', 'Relevant, well-developed ideas with examples; answers the question.', 2.0, 1 from me_q where key = 'B2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Communicative competence and vocabulary', 'Clear organisation, coherence, apt and varied vocabulary.', 2.0, 2 from me_q where key = 'B2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Grammatical accuracy and variety', 'Accurate grammar, spelling, punctuation; varied sentences.', 1.0, 3 from me_q where key = 'B2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question II. 3) Why did people "sell out" during the pandemic? (5 marks)', 'The pandemic brought waves of redundancies and great uncertainty, so workers realised how fragile their financial stability was and looked for jobs with better pay, benefits and security. Many passion roles meant long hours and burnout, so people wanted to protect their mental well-being and gain flexibility such as remote work and a better balance between work and personal life. With salaries rising and companies offering new work models, many chose a less interesting but better-paying job.', null, '[{"point": "Pandemic insecurity: redundancies, uncertainty, awareness of how precarious financial stability is - so they wanted stable, better-paid jobs with benefits", "marks": 2.5}, {"point": "Burnout and long hours, mental well-being, desire for flexibility/ remote work and better work-life balance; rising salaries and new work models made switching attractive", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, B.Ed. Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2023, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-2-beddzo2023-cp', 4, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'B3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'B3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Thought and content', 'Relevant, well-developed ideas with examples; answers the question.', 2.0, 1 from me_q where key = 'B3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Communicative competence and vocabulary', 'Clear organisation, coherence, apt and varied vocabulary.', 2.0, 2 from me_q where key = 'B3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Grammatical accuracy and variety', 'Accurate grammar, spelling, punctuation; varied sentences.', 1.0, 3 from me_q where key = 'B3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question II. 4) As a Bhutanese, do you value ''passion-driven jobs'' or ''less interesting jobs with better perks''? Evaluate. (5 marks)', 'I value a passion-driven job, but not blindly. In Bhutan many young people carry family responsibilities, the cost of living is rising and many are leaving for better pay abroad, so a job with better pay and perks can be the responsible choice. However, a job we care about - such as teaching children or serving the nation - gives meaning, motivation and long-term happiness, which matter in a GNH society, and committed people perform better. A balanced view is best: choose work that we find meaningful where possible, make sure it meets our basic financial needs, and find passion outside work if the job itself does not provide it.', null, '[{"point": "Clear stand with reasons", "marks": 2}, {"point": "Evaluation of both sides in the Bhutanese context (e.g. family obligations, cost of living, emigration for better pay, civil service, job satisfaction, GNH/ service to Tsa-Wa-Sum)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, B.Ed. Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2023, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-2-beddzo2023-cp', 5, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'B4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'B4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Thought and content', 'Relevant, well-developed ideas with examples; answers the question.', 2.0, 1 from me_q where key = 'B4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Communicative competence and vocabulary', 'Clear organisation, coherence, apt and varied vocabulary.', 2.0, 2 from me_q where key = 'B4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Grammatical accuracy and variety', 'Accurate grammar, spelling, punctuation; varied sentences.', 1.0, 3 from me_q where key = 'B4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Nobody came from the Army, ______?', null, '''Nobody'' is negative and takes ''they''; the verb is past simple (''came''), so the tag is positive ''did they?''.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'language-and-grammar'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, B.Ed. Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2023, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C1-1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'C1-1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'did they', true, 1), ('B', 'do they', false, 2), ('C', 'haven''t they', false, 3), ('D', 'hasn''t it', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C1-1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'He told me that he ______ in MoE in the previous year.', null, 'Reported speech about an earlier time takes the past perfect (continuous): ''had been working''.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'language-and-grammar'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, B.Ed. Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2023, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C1-2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'C1-2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'had been working', true, 1), ('B', 'has been working', false, 2), ('C', 'has worked', false, 3), ('D', 'has been worked', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C1-2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '"Get off my lawn." The above sentence is an example of', null, 'It gives a command, so it is imperative.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'language-and-grammar'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, B.Ed. Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2023, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C1-3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'C1-3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'a declarative sentence.', false, 1), ('B', 'an interrogative sentence.', false, 2), ('C', 'an imperative sentence.', true, 3), ('D', 'an exclamatory sentence.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C1-3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Fill in the blank: "If only I ______ richer."', null, 'Wishes about the present use the subjunctive ''were''.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'language-and-grammar'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, B.Ed. Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2023, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C1-4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'C1-4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'would be', false, 1), ('B', 'will be', false, 2), ('C', 'am', false, 3), ('D', 'were', true, 4)) as v(label, body, ok, pos) where me_q.key = 'C1-4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose the correct phrasal verb to complete the sentence: The convict is trying to ______ a story.', null, '''make up'' fits the meaning.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'language-and-grammar'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, B.Ed. Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2023, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C2-1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'C2-1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'make over', false, 1), ('B', 'make out', false, 2), ('C', 'make up', true, 3), ('D', 'make off', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C2-1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose the correct phrasal verb to complete the sentence: The team decided to ______ a new marketing strategy to attract younger customers.', null, '''roll out'' fits the meaning.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'language-and-grammar'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, B.Ed. Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2023, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C2-2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'C2-2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'roll over', false, 1), ('B', 'roll out', true, 2), ('C', 'roll up', false, 3), ('D', 'roll back', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C2-2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose the correct phrasal verb to complete the sentence: The fire was finally ______.', null, '''put out'' fits the meaning.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'language-and-grammar'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, B.Ed. Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2023, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C2-3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'C2-3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'put up', false, 1), ('B', 'put off', false, 2), ('C', 'put out', true, 3), ('D', 'put across', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C2-3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose the correct phrasal verb to complete the sentence: The concert was ______ due to bad weather as notified by the meteorology department.', null, '''called off'' fits the meaning.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'language-and-grammar'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, B.Ed. Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2023, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C2-4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'C2-4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'called up', false, 1), ('B', 'called off', true, 2), ('C', 'called in', false, 3), ('D', 'called on', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C2-4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose the correct phrasal verb to complete the sentence: She was able to ______ her anxiety and deliver the speech with confidence.', null, '''get over'' fits the meaning.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'language-and-grammar'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, B.Ed. Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2023, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C2-5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'C2-5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'get through', false, 1), ('B', 'get over', true, 2), ('C', 'get along', false, 3), ('D', 'get by', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C2-5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '"Park your car near the park." How is the word ''park'' used, first and then second time?', null, 'The first ''park'' is an action (verb); the second names a thing (noun).', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'language-and-grammar'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, B.Ed. Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2023, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C3-1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'C3-1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'noun, then verb', false, 1), ('B', 'verb both times', false, 2), ('C', 'verb, then noun', true, 3), ('D', 'noun both times', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C3-1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '"The project is an ambitious endeavour, and we need to project its potential outcomes accurately." How is the word ''project'' used, first and then second time?', null, 'The first ''project'' names a thing (noun); the second is an action (verb).', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'language-and-grammar'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, B.Ed. Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2023, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C3-2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'C3-2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'verb both times', false, 1), ('B', 'noun, then verb', true, 2), ('C', 'verb, then noun', false, 3), ('D', 'noun both times', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C3-2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '"The experience of living abroad broadened his perspective, allowing him to experience different cultures." How is the word ''experience'' used, first and then second time?', null, 'The first ''experience'' names a thing (noun); the second is an action (verb).', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'language-and-grammar'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, B.Ed. Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2023, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C3-3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'C3-3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'verb, then noun', false, 1), ('B', 'noun both times', false, 2), ('C', 'verb both times', false, 3), ('D', 'noun, then verb', true, 4)) as v(label, body, ok, pos) where me_q.key = 'C3-3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '"I saw a bear in the woods while trying to bear the weight of my backpack while going for a trek." How is the word ''bear'' used, first and then second time?', null, 'The first ''bear'' names a thing (noun); the second is an action (verb).', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'language-and-grammar'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, B.Ed. Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2023, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C3-4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'C3-4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'noun, then verb', true, 1), ('B', 'noun both times', false, 2), ('C', 'verb both times', false, 3), ('D', 'verb, then noun', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C3-4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '"The play "Julius Caesar" by William Shakespeare was well-received by the audience, and it managed to play on their emotions effectively." How is the word ''play'' used, first and then second time?', null, 'The first ''play'' names a thing (noun); the second is an action (verb).', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'language-and-grammar'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, B.Ed. Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2023, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C3-5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'C3-5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'noun both times', false, 1), ('B', 'verb both times', false, 2), ('C', 'verb, then noun', false, 3), ('D', 'noun, then verb', true, 4)) as v(label, body, ok, pos) where me_q.key = 'C3-5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'descriptive', 'Read the information given below carefully and write a précis in not more than 100 words: in one paragraph, including the main points, with a short title. (20 marks)

Call it a blessing or a curse of Mother Nature, we have to breathe in over 10,000 litres of air in a day (more than four million litres in a year) to remain alive. By making it essential for life, God has wished that we try to keep the air we breathe clean. Everyone can see the food that is not clean and perhaps refrain from eating it, but one cannot stop breathing even if one can feel the air being polluted.

Several harmful and noxious substances can contaminate the air we breathe. Generally, much is said and written about outdoor air pollution, most of which is due to vehicular and industrial exhausts. Given the fact that most of us spend over 90% of our time indoors, it is most important to recognize that the air we breathe in at home or in offices can be polluted. It can be a cause of ill-health. Air pollutants that are generally present in very low concentrations can assume significance in closed ill-ventilated places.

Indoor air pollution can lead to allergic reactions and cause irritation to the skin, the eyes, and the nose. But as is logical to assume, the brunt of insult by pollutants is borne by the lungs. It can lead to the development of fresh breathing problems, especially in those who have allergic tendencies, or it can worsen existing respiratory illnesses like asthma and bronchitis.

There can be several sources of indoor air pollution. Tobacco smoke is one of the most important air pollutants in closed places. "Passive smoking" or environmental tobacco smoke (ETS) pollution can lead to all the harmful effects of tobacco smoking seen in smokers in their non-smoking companions. ETS as a health hazard has been unequivocally proven and is also getting social recognition now. One can occasionally see signs displaying the all-important message: "Your smoking is injurious to my health" in offices and homes. The children of smoking parents are among the worst affected persons. The exposure of young children to ETS leads to increased respiratory problems and hospital admissions as compared to non-exposed children. Several studies, including those done at the PGI, have shown an increased risk of lung cancer among women exposed to passive smoking.', 'Title: The Hidden Danger of Indoor Air
We breathe over 10,000 litres of air daily and, unlike unclean food, cannot avoid polluted air, so keeping it clean is vital. Besides outdoor pollution from vehicles and industries, indoor air at home and work, where we spend over 90% of our time, can also be polluted; even small amounts of pollutants matter in closed, poorly ventilated rooms. Indoor pollution causes allergies and irritation of the skin, eyes and nose, and mainly harms the lungs, causing or worsening asthma and bronchitis. Tobacco smoke is a major source: passive smoking especially harms children and increases lung-cancer risk in women. (100 words)', null, '[{"point": "Suitable short title", "marks": 2}, {"point": "We must breathe huge volumes of air daily and cannot avoid polluted air, so keeping air clean matters", "marks": 4}, {"point": "Indoor air (where we spend over 90% of time) can be polluted; low pollutant levels become significant in closed, ill-ventilated places", "marks": 5}, {"point": "Effects: allergies, irritation of skin/eyes/nose, mainly lung damage - new breathing problems, worse asthma/bronchitis; tobacco smoke/ passive smoking a major source, harming children and raising lung-cancer risk in women", "marks": 5}, {"point": "One paragraph, own words, within 100 words, correct language", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'precis-writing'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, B.Ed. Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2023, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'D1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'D1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Thought and content', 'Relevant, well-developed ideas with examples; answers the question.', 10.0, 1 from me_q where key = 'D1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Communicative competence and vocabulary', 'Clear organisation, coherence, apt and varied vocabulary.', 7.0, 2 from me_q where key = 'D1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Grammatical accuracy and variety', 'Accurate grammar, spelling, punctuation; varied sentences.', 3.0, 3 from me_q where key = 'D1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose the sentence with correct subject-verb agreement ("each of").', null, '''Each'' is singular, so the verb is singular: ''has''.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'language-and-grammar'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2023, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'CN1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Each of the students has a laptop.', true, 1), ('B', 'Each of the students have a laptop.', false, 2), ('C', 'Each of the students have had a laptop.', false, 3), ('D', 'Each of the students are having a laptop.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'CN1';
commit;
