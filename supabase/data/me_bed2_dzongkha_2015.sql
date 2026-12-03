-- ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2015, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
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

All students are faced with the decision of what to do after high school graduation. Some students decide to enrol in college, while others go directly into the job market. Think about your plans beyond graduation. Write an essay identifying your choice and explaining why it is the best decision for you. Give reasons and examples to support your decision.', 'Outline (800-word essay):
Introduction - At the end of Class XII every Bhutanese student must choose: go on to college, or start work at once. I chose to go to college and train as a Dzongkha teacher, and I am sure it was the best decision for me.
Reasons - First, I love our national language and literature, and a degree lets me study them deeply. Second, a teaching career gives security and a chance to serve the country and pass our culture to children. Third, my parents, though farmers, encouraged me, and a government scholarship covered my fees, so money was not a barrier. Fourth, a degree opens more doors later - further study, promotion, leadership in schools.
The other option - Going straight into a job brings early income, work experience and independence, and it suits students who already have a skill or a family business, or whose families need support at once. But without qualifications, my choices would have been limited to low-paid, insecure work.
Plan - I study hard, practise teaching in my placement school, improve my English and ICT skills, and keep a back-up plan (private schools, translation or media work).
Conclusion - There is no single right choice for everyone, but for my interests, goals and circumstances, college was clearly the best decision.', null, '[{"point": "Introduction: the choice faced after Class XII (college/ further study or a job) and a clear statement of the writer''s own choice", "marks": 4}, {"point": "Reasons for the choice, each developed with personal examples (interests, abilities, career goal, family situation, finances)", "marks": 12}, {"point": "Awareness of the other option: its advantages and why it is not best for the writer", "marks": 6}, {"point": "Plan to make the choice work (steps, scholarships, skills, back-up plan)", "marks": 5}, {"point": "Conclusion", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'essay-writing'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 30,
    3240, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 B.Ed. Graduates Examination, Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'E1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'E1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Thought and content', 'Relevant, well-developed ideas with examples; answers the question.', 15.0, 1 from me_q where key = 'E1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Communicative competence and vocabulary', 'Clear organisation, coherence, apt and varied vocabulary.', 10.5, 2 from me_q where key = 'E1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Grammatical accuracy and variety', 'Accurate grammar, spelling, punctuation; varied sentences.', 4.5, 3 from me_q where key = 'E1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'essay', 'Write an essay in about 800 words on the following topic. (Assessed on thought and content development 15, communicative competence and vocabulary 10, grammatical accuracy and variety 5.) (30 marks)

Given the many different personalities at a high school and the varying interests of the students, what kind of a student makes a good leader? What are the qualities that help someone earn the respect of his or her peers? Write an essay in which you describe the qualities of a good student leader.', 'Outline (800-word essay):
Introduction - A high school brings together students of many personalities and interests - the sporty, the studious, the shy, the rebellious. A good student leader is not the loudest or most popular student, but one whom all of them respect.
Integrity and example - A good leader is honest, keeps promises and follows the rules he or she enforces: a captain who comes late cannot ask others to be punctual. Leading by example earns respect faster than giving orders.
Responsibility and discipline - Leaders carry out duties (assemblies, cleaning campaigns, events) without being reminded and keep up their own studies.
Communication and fairness - A good leader listens to classmates, passes their concerns to teachers politely, explains decisions clearly, and treats everyone equally, without favouring friends.
Empathy and teamwork - The leader notices students who are struggling, homesick or bullied, helps them, and draws on others'' talents instead of doing everything alone.
Confidence and humility - The leader makes decisions calmly in difficult moments, admits mistakes and shares credit.
Conclusion - Peers respect a leader who is honest, fair, caring and hard-working; such qualities, learned in school, prepare young people to serve their community and country.', null, '[{"point": "Introduction: variety of personalities in a school and the role of student leaders (captains, prefects, club leaders)", "marks": 4}, {"point": "Qualities described and explained: integrity/ honesty, leading by example, responsibility and discipline", "marks": 8}, {"point": "Qualities: good communication and listening, fairness and respect for all, empathy, teamwork", "marks": 8}, {"point": "Qualities: confidence and decision-making, balancing studies and duties, humility; examples from school life", "marks": 7}, {"point": "Conclusion", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'essay-writing'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 30,
    3240, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 B.Ed. Graduates Examination, Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'E2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'E2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Thought and content', 'Relevant, well-developed ideas with examples; answers the question.', 15.0, 1 from me_q where key = 'E2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Communicative competence and vocabulary', 'Clear organisation, coherence, apt and varied vocabulary.', 10.5, 2 from me_q where key = 'E2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Grammatical accuracy and variety', 'Accurate grammar, spelling, punctuation; varied sentences.', 4.5, 3 from me_q where key = 'E2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'essay', 'Write an essay in about 800 words on the following topic. (Assessed on thought and content development 15, communicative competence and vocabulary 10, grammatical accuracy and variety 5.) (30 marks)

Thanks to the availability of home computers and increasingly powerful Internet access, some schools have the ability to transmit live classroom lectures via computer to students unable to attend class in person. Imagine that a school in Thimphu is considering expanding its "virtual classroom" program to reduce overcrowding and save money on bus transportation for students in distant areas. However, some people argue that students who do not attend school in person will not develop the skills necessary to compete in the real world. Write an essay explaining your opinion about the expansion of virtual classroom learning. Provide reasons and examples to support your position.', 'Outline (800-word essay):
Introduction - A virtual classroom streams live lessons to students at home. A Thimphu school wants to expand it to ease overcrowding and save on buses. I support a limited, blended expansion rather than full online schooling.
For - Fewer students in crowded classrooms means more attention for those present; the school saves money on transport; students from distant areas avoid long, tiring and sometimes unsafe journeys and gain study time; recorded lessons can be watched again; students learn digital skills needed today. The COVID-19 school closures showed that online lessons can keep learning going.
Against - School is more than lectures: students learn teamwork, communication, leadership, sports and values by being together; at home many lack discipline and are distracted; science practicals, arts and games need physical presence; teachers cannot easily check understanding through a screen; not every family can afford a device and reliable internet, so the poorest students may fall behind.
Judgement - A blended model is best: distant students join online on some days and come to school for practicals, tests, sports and group work on others; the school supplies devices or data where needed and trains teachers in online teaching.
Conclusion - Virtual classrooms are a useful tool, but they should support, not replace, real school life.', null, '[{"point": "Introduction: what a virtual classroom is, the school''s reasons, and a clear position", "marks": 4}, {"point": "Arguments for expansion: less overcrowding, savings on transport, safety and time for distant students, access to recorded lessons, digital skills", "marks": 9}, {"point": "Arguments against/ concerns: social and teamwork skills, discipline and motivation, practical subjects, internet cost and connectivity, digital divide, teacher-student interaction", "marks": 9}, {"point": "Reasoned judgement with examples (e.g. a blended model) and conditions for success", "marks": 5}, {"point": "Conclusion", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'essay-writing'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 30,
    3240, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 B.Ed. Graduates Examination, Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'E3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'E3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Thought and content', 'Relevant, well-developed ideas with examples; answers the question.', 15.0, 1 from me_q where key = 'E3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Communicative competence and vocabulary', 'Clear organisation, coherence, apt and varied vocabulary.', 10.5, 2 from me_q where key = 'E3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Grammatical accuracy and variety', 'Accurate grammar, spelling, punctuation; varied sentences.', 4.5, 3 from me_q where key = 'E3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Read the passage below and answer the questions that follow. (Source: H. G. Wells, A Short History of the World, 1922.)

Siddhartha Gautama was the son of an aristocratic family which ruled a small district on the Himalayan slopes. He was married at nineteen to a beautiful cousin. He hunted and played and went about in his sunny world of gardens and groves and irrigated rice-fields. And it was amidst this life that a great discontent fell upon him. It was the unhappiness of a fine brain that seeks employment. He felt that the existence he was leading was not the reality of life, but a holiday - a holiday that had gone on too long.

The sense of disease and mortality, the insecurity and the unsatisfactoriness of all happiness, descended upon the mind of Gautama. While he was in this mood, he met one of those wandering ascetics who already existed in great numbers in India. These men lived under severe rules, spending much time in meditation and in religious discussion. They were supposed to be seeking some deeper reality in life, and a passionate desire to do likewise took possession of Gautama.

He was meditating upon this project, says the story, when the news was brought to him that his wife had delivered a son. "This is another tie to break," said Gautama.

He returned to the village amidst the rejoicings of his fellow clansmen. There was a great feast and a Nautch dance to celebrate the birth of his new tie, and in the night Gautama awoke in a great agony of spirit, "like a man who is told that his house is on fire." He resolved to leave his happy aimless life forthwith. He went softly to the threshold of his wife''s chamber, and saw her by the light of a little oil lamp, sleeping sweetly, surrounded by flowers, with his infant son in her arms. He felt a great craving to take up the child in one first and last embrace before he departed, but the fear of waking his wife prevented him, and at last he turned away and went out into the bright Indian moonshine and mounted his horse and rode off into the world.

Very far he rode that night, and in the morning he stopped outside the lands of his clan, and dismounted beside a sandy river. There he cut off his flowing locks with his sword, removed all his ornaments and sent them and his horse and sword back to his house. Going on he presently met a ragged man and exchanged clothes with him, and so having divested himself of all worldly entanglements he was free to pursue his search for wisdom. He made his way southward to a resort of hermits and teachers in a hilly spur of the Vindhya Mountains. There lived a number of wise men in a warren of caves, going into the town for their simple supplies and imparting their knowledge by word of mouth to such as who cared to come to them.

Gautama became versed in all the metaphysics of his age. But his acute intelligence was dissatisfied with the solutions offered to him.

The Indian mind has always been disposed to believe that power and knowledge may be obtained by extreme asceticism, by fasting, sleeplessness, and self-torment, and these ideas Gautama now put to the test. He betook himself with five disciple companions to the jungle and there he gave himself up to fasting and terrible penances. His fame spread, "like the sound of a great bell hung in the canopy of the skies." But it brought him no sense of truth achieved. One day he was walking up and down, trying to think in spite of his enfeebled state. Suddenly he fell unconscious. When he recovered, the preposterousness of these semi-magical ways to wisdom was plain to him.

He horrified his companions by demanding ordinary food and refusing to continue his mortifications. He had realized that whatever truth a man may reach is reached best by a nourished brain in a healthy body. Such a conception was absolutely foreign to the ideas of the land and age. His disciples deserted him, and went off in a melancholy state to Benares. Gautama wandered alone.

When the mind grapples with a great and intricate problem, it makes its advances step by step, with but little realisation of the gains it has made, until suddenly, with an effect of abrupt illumination, it realises its victory. So it happened to Gautama. He had seated himself under a great tree by the side of a river to eat, when this sense of clear vision came to him. It seemed to him that he saw life plain. He is said to have sat all day and all night in profound thought, and then he rose up to impart his vision to the world.

He went on to Benares and there he sought out and won back his lost disciples to his new teaching. In the King''s Deer Park at Benares they built themselves huts and set up a sort of school to which came many who were seeking wisdom.

The starting point of his teaching was his own question as a fortunate young man, "Why am I not completely happy?" It was an introspective question. It was a question very different in quality from the frank and self-forgetful externalized curiosity with which Thales and Heraclitus were attacking the problems of the universe, or the equally self-forgetful burden of moral obligation that the culminating prophets were imposing upon the Hebrew mind. The Indian teacher did not forget the self, he concentrated upon the self and sought to destroy it. All suffering, he taught, was due to the greedy desires of the individual. Until man has conquered his personal cravings his life is trouble and his end sorrow. There were three principal forms that the craving for life took and they were all evil. The first was the desire of the appetites, greed and all forms of sensuousness, the second was the desire for a personal and egotistic immortality, the third was the craving for personal success, worldliness, avarice and the like. All these forms of desire had to be overcome to escape from the distresses and chagrins of life. When they were overcome, when the self had vanished altogether, then serenity of soul, Nirvana, the highest good was attained.

This was the gist of his teaching, a very subtle and metaphysical teaching indeed, not nearly so easy to understand as the Greek injunction to see and know fearlessly and rightly and the Hebrew command to fear God and accomplish righteousness. It was a teaching much beyond the understanding of even Gautama''s immediate disciples, and it is no wonder that so soon as his personal influence was withdrawn it became corrupted and coarsened. There was a widespread belief in India at that time that at long intervals Wisdom came to earth and was incarnate in some chosen person who was known as the Buddha. Gautama''s disciples declared that he was a Buddha, the latest of the Buddhas, though there is no evidence that he himself ever accepted the title. Before he was well dead, a cycle of fantastic legends began to be woven about him. The human heart has always preferred a wonder story to a moral effort, and Gautama Buddha became very wonderful.

Yet there remained a substantial gain in the world. If Nirvana was too high and subtle for most men''s imaginations, if the myth-making impulse in the race was too strong for the simple facts of Gautama''s life, they could at least grasp something of the intention of what Gautama called the Eight-fold way, the Aryan or Noble Path in life. In this there was an insistence upon mental uprightness, upon right aims and speech, right conduct and honest livelihood. There was a quickening of the conscience and an appeal to generous and self-forgetful ends.

Question I (15 x 1 = 15 marks). Write the letter of the correct answer, e.g. 16 (C).
1. Which question(s) is/are left unanswered because insufficient evidence is provided in the passage? I. How does Gautama unveil the Eight-fold way? II. Who did Gautama meet that would lead him away from his wife and young son? III. How did Gautama''s teachings differ from those of the Hebrew scholars? (A) I only (B) II only (C) III only (D) I and II
2. (New question) Which statement can be reasonably inferred from the passage as a whole? (A) Gautama found wisdom mainly through extreme fasting. (B) Gautama turned away from both a life of pleasure and a life of self-torment before he found his insight. (C) Gautama''s disciples stayed with him throughout his search. (D) Gautama himself claimed the title of Buddha.
3. Which of the following best summarizes Gautama Buddha''s philosophy to achieve Nirvana? (A) Nourish your body to satisfy your mind. (B) Abstain from physical cravings to increase your knowledge. (C) Rid yourself of simple pleasures to pursue solitude. (D) Destroy your personal desires and your sorrows will end.
4. As it is used in the passage, the word asceticism most nearly means: (A) torture (B) purity (C) self-denial (D) regard
5. According to the passage, would Gautama Buddha agree with the following statement? "Do not forget self. Concentrate on self, then destroy it." (A) Yes, he would. (B) No, he wouldn''t. (C) Not sure if he would or not. (D) No information in the text.
6. (New question) After he left the lands of his clan, where did Gautama go first to learn from wise men? (A) To Benares (B) To the King''s Deer Park (C) To a resort of hermits and teachers in a hilly spur of the Vindhya Mountains (D) Back to his village
7. "There was a great feast ... to celebrate the birth of his new tie ..." This new tie in the passage refers to: (A) His family that would bar him from his search for truth (B) His present from his wife (C) His new dress to celebrate the birth of his son (D) His marriage to his wife
8. "... and so having divested himself of all worldly entanglements ..." The word ''divested'' in this sentence means: (A) Diverse interests (B) Free to seek truth (C) Free of all attachments (D) Diverted to wisdom
9. Gautama refused to continue his mortifications because: (A) It was the conception at the time and age (B) His disciples deserted him (C) It requires a good brain in a healthy body (D) He wanted to wander alone
10. (New question) According to the passage, what is attained when all forms of desire have been overcome and the self has vanished? (A) Fame like the sound of a great bell (B) A personal and egotistic immortality (C) Power gained through fasting and sleeplessness (D) Serenity of soul - Nirvana, the highest good
11. (New question) The "externalized curiosity" of Thales and Heraclitus was curiosity directed at: (A) their own unhappiness (B) the teachings of the Hebrew prophets (C) the problems of the universe outside themselves (D) Gautama''s new teaching
12. According to the passage, did Buddha accept his title, "The Buddha"? (A) Yes he did. (B) No he did not. (C) Yes he may have. (D) There is no evidence of this.
13. "Yet there remained a substantial gain in the world." What was the substantial gain that is referred to in the passage? (A) To attain Nirvana (B) Encouragement to lead good lives (C) To make myths (D) To grasp the intention
14. (New question) "When the mind grapples with a great and intricate problem ..." As used here, the word ''intricate'' most nearly means: (A) ancient (B) complicated (C) simple (D) sacred
15. (New question) How does the passage describe Gautama''s question "Why am I not completely happy?" (A) As a question about the problems of the universe (B) As a question of moral obligation to God (C) As a frank and self-forgetful question (D) As an introspective question, looking into the self (15 marks)', 'Answers: 1 A, 2 B, 3 D, 4 C, 5 A, 6 C, 7 A, 8 C, 9 C, 10 D, 11 C, 12 D, 13 B, 14 B, 15 D
1: the passage names the Eight-fold way and its parts but never says how Gautama unveiled it; II (a wandering ascetic) and III (Hebrew command to fear God) are answered. 2: he left his life of pleasure, then gave up fasting and penances before his insight came. 6: ''He made his way southward to a resort of hermits and teachers in a hilly spur of the Vindhya Mountains.'' 7: the ''new tie'' is his newborn son, one more family bond holding him back. 10: ''when the self had vanished altogether, then serenity of soul, Nirvana, the highest good was attained.'' 11: their curiosity was ''attacking the problems of the universe''. 12: ''there is no evidence that he himself ever accepted the title.'' 15: ''It was an introspective question.''', null, '[{"point": "1 A", "marks": 1}, {"point": "2 B", "marks": 1}, {"point": "3 D", "marks": 1}, {"point": "4 C", "marks": 1}, {"point": "5 A", "marks": 1}, {"point": "6 C", "marks": 1}, {"point": "7 A", "marks": 1}, {"point": "8 C", "marks": 1}, {"point": "9 C", "marks": 1}, {"point": "10 D", "marks": 1}, {"point": "11 C", "marks": 1}, {"point": "12 D", "marks": 1}, {"point": "13 B", "marks": 1}, {"point": "14 B", "marks": 1}, {"point": "15 D", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 B.Ed. Graduates Examination, Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-2-beddzo2015-cp', 1, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'B0', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'B0' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Thought and content', 'Relevant, well-developed ideas with examples; answers the question.', 8.0, 1 from me_q where key = 'B0';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Communicative competence and vocabulary', 'Clear organisation, coherence, apt and varied vocabulary.', 5.0, 2 from me_q where key = 'B0';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Grammatical accuracy and variety', 'Accurate grammar, spelling, punctuation; varied sentences.', 2.0, 3 from me_q where key = 'B0';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question II. 1) Who did Gautama meet that would lead him away from his wife and young son? 4) "He was meditating upon this project ..." What is the project that the passage talks about? (Questions 1 and 4 are joined; printed 2 + 3 marks.) (5 marks)', '1) While he was troubled by thoughts of disease, death and the emptiness of happiness, Gautama met a wandering ascetic - one of the many holy men in India who lived under strict rules, meditating and discussing religion in search of a deeper reality. 4) The ''project'' was Gautama''s plan to give up his easy princely life and follow the ascetics'' way, seeking the deeper truth of life; he was thinking about it when the news came that his son was born.', null, '[{"point": "He met one of the wandering ascetics, of whom there were many in India", "marks": 1}, {"point": "They lived under severe rules, spending time in meditation and religious discussion, seeking a deeper reality in life", "marks": 1}, {"point": "The project: to leave his comfortable life (and family) and do as the ascetics did", "marks": 2}, {"point": "- that is, to seek the deeper reality/ truth of life", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 B.Ed. Graduates Examination, Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-2-beddzo2015-cp', 2, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'B1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'B1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Thought and content', 'Relevant, well-developed ideas with examples; answers the question.', 2.0, 1 from me_q where key = 'B1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Communicative competence and vocabulary', 'Clear organisation, coherence, apt and varied vocabulary.', 2.0, 2 from me_q where key = 'B1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Grammatical accuracy and variety', 'Accurate grammar, spelling, punctuation; varied sentences.', 1.0, 3 from me_q where key = 'B1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question II. 2) How did Gautama''s teachings differ from those of the Hebrew scholars? (re-marked from 3 to 5 marks) (5 marks)', 'The Hebrew prophets laid on people a self-forgetful burden of moral duty: fear God and do what is right. Their teaching looked outward, to God and to obligation. Gautama''s teaching looked inward: he did not forget the self but concentrated on it in order to destroy it, teaching that suffering comes from personal cravings and that Nirvana is reached when they are overcome. His teaching was also subtle and metaphysical, far harder to understand than the simple Hebrew command.', null, '[{"point": "Hebrew teaching: a self-forgetful burden of moral obligation - fear God and accomplish righteousness (duty directed outward, to God)", "marks": 2}, {"point": "Gautama''s teaching: introspective - concentrated on the self and sought to destroy it; suffering comes from personal desires, Nirvana when they are overcome", "marks": 2}, {"point": "Gautama''s teaching was subtle and metaphysical, much harder to understand than the plain Hebrew command", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 B.Ed. Graduates Examination, Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-2-beddzo2015-cp', 3, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'B2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'B2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Thought and content', 'Relevant, well-developed ideas with examples; answers the question.', 2.0, 1 from me_q where key = 'B2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Communicative competence and vocabulary', 'Clear organisation, coherence, apt and varied vocabulary.', 2.0, 2 from me_q where key = 'B2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Grammatical accuracy and variety', 'Accurate grammar, spelling, punctuation; varied sentences.', 1.0, 3 from me_q where key = 'B2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question II. 3) Summarize Buddha''s advice to attain Nirvana. (5 marks)', 'The Buddha taught that to reach Nirvana a person must overcome every personal craving - greed and the pleasures of the senses, the wish for a personal immortality, and the hunger for success and worldly gain. When these desires are conquered and the self disappears, the soul becomes serene: this is Nirvana, the highest good. In daily life he pointed to the Eight-fold or Noble Path - mental uprightness, right aims and speech, right conduct and an honest livelihood, with a generous, unselfish purpose.', null, '[{"point": "Conquer/ overcome all personal desires and cravings (appetites, desire for personal immortality, craving for success and worldliness)", "marks": 2}, {"point": "When desire is overcome and the self vanishes, serenity of soul - Nirvana - is reached", "marks": 1}, {"point": "Follow the Eight-fold (Noble) Path: mental uprightness, right aims and right speech", "marks": 1}, {"point": "right conduct, honest livelihood, generous and self-forgetful ends", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 B.Ed. Graduates Examination, Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-2-beddzo2015-cp', 4, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'B3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'B3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Thought and content', 'Relevant, well-developed ideas with examples; answers the question.', 2.0, 1 from me_q where key = 'B3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Communicative competence and vocabulary', 'Clear organisation, coherence, apt and varied vocabulary.', 2.0, 2 from me_q where key = 'B3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Grammatical accuracy and variety', 'Accurate grammar, spelling, punctuation; varied sentences.', 1.0, 3 from me_q where key = 'B3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question II. 5) The starting point of his teaching was his own question as a fortunate young man, "Why am I not completely happy?" What were the answers to this question according to the Buddha? (re-marked from 7 to 5 marks) (5 marks)', 'The Buddha''s answer was that we are unhappy because of our own greedy desires. As long as a person has not conquered his cravings, his life is full of trouble and ends in sorrow. These cravings take three forms, all evil: the desire of the appetites and the senses; the desire for a personal, selfish immortality; and the craving for personal success, worldly gain and wealth. Only when all of them are overcome and the self has vanished does a person find serenity of soul - Nirvana, the highest good.', null, '[{"point": "All suffering is due to the greedy desires (cravings) of the individual", "marks": 1.5}, {"point": "Until personal cravings are conquered, life is trouble and its end is sorrow", "marks": 1}, {"point": "Three forms of craving, all evil: desire of the appetites/ sensuousness; desire for personal, egotistic immortality; craving for personal success, worldliness, avarice", "marks": 1.5}, {"point": "Happiness (serenity, Nirvana) comes only when these desires are overcome and the self vanishes", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 B.Ed. Graduates Examination, Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-2-beddzo2015-cp', 5, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'B4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'B4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Thought and content', 'Relevant, well-developed ideas with examples; answers the question.', 2.0, 1 from me_q where key = 'B4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Communicative competence and vocabulary', 'Clear organisation, coherence, apt and varied vocabulary.', 2.0, 2 from me_q where key = 'B4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Grammatical accuracy and variety', 'Accurate grammar, spelling, punctuation; varied sentences.', 1.0, 3 from me_q where key = 'B4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'I''d like to change 100 dollars ______ euros, please.', null, 'We change money ''into'' another currency.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'language-and-grammar'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 B.Ed. Graduates Examination, Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C1-1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C1-1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'from', false, 1), ('B', 'with', false, 2), ('C', 'into', true, 3), ('D', 'by', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C1-1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'I didn''t like the film. I thought it was very ______.', null, '''-ing'' adjectives describe the thing that causes the feeling (a boring film); ''-ed'' adjectives describe how a person feels (I was bored).', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'language-and-grammar'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 B.Ed. Graduates Examination, Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C1-2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C1-2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'boring', true, 1), ('B', 'bored', false, 2), ('C', 'bores', false, 3), ('D', 'bore', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C1-2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'I ______ I pass my driving test.', null, '''Hope'' can be followed by the present simple for a future wish (I hope I pass); ''expect'' and ''think'' would need ''will pass'', and ''wait'' does not fit.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'language-and-grammar'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 B.Ed. Graduates Examination, Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C1-3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C1-3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'wait', false, 1), ('B', 'hope', true, 2), ('C', 'expect', false, 3), ('D', 'think', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C1-3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Maria gave ______ for his birthday.', null, 'With ''give'', the indirect object comes first without a preposition (gave her little brother a football) or after the object with ''to'' (gave a football to her little brother).', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'language-and-grammar'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 B.Ed. Graduates Examination, Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C1-4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C1-4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'her little brother a football', true, 1), ('B', 'to her little brother a football', false, 2), ('C', 'a football for her little brother', false, 3), ('D', 'a football her little brother', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C1-4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'You ______ to listen carefully to your teacher.', null, 'Only ''ought'' is followed by ''to''; should, had better and must take the bare infinitive (should listen).', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'language-and-grammar'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 B.Ed. Graduates Examination, Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C1-5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C1-5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ought', true, 1), ('B', 'had better', false, 2), ('C', 'must', false, 3), ('D', 'should', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C1-5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose the correct phrasal verb to complete the sentence: His father always taught him not to ______ those people with less.', null, '''look down on'' fits the meaning.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'language-and-grammar'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 B.Ed. Graduates Examination, Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C2-1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C2-1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'look over', false, 1), ('B', 'look up to', false, 2), ('C', 'look down on', true, 3), ('D', 'look through', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C2-1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose the correct phrasal verb to complete the sentence: Stop complaining and ______ your work!', null, '''get on with'' fits the meaning.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'language-and-grammar'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 B.Ed. Graduates Examination, Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C2-2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C2-2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'get over', false, 1), ('B', 'get on with', true, 2), ('C', 'get across', false, 3), ('D', 'get away with', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C2-2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose the correct phrasal verb to complete the sentence: The boss wants you to ______ your figures for this month to him.', null, '''hand in'' fits the meaning.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'language-and-grammar'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 B.Ed. Graduates Examination, Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C2-3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C2-3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'hand down', false, 1), ('B', 'hand out', false, 2), ('C', 'hand in', true, 3), ('D', 'hand round', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C2-3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '"The fish were biting, so we decided to stay longer and fish some more." How is the word ''fish'' used, first and then second time?', null, 'The first ''fish'' names a thing (noun); the second is an action (verb).', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'language-and-grammar'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 B.Ed. Graduates Examination, Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C3-1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C3-1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'noun, then verb', true, 1), ('B', 'verb, then noun', false, 2), ('C', 'verb both times', false, 3), ('D', 'noun both times', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C3-1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '"The charge on the credit card was charged to the wrong person." How are ''charge'' and then ''charged'' used?', null, '''The charge'' names a thing (noun: an amount to pay); ''was charged'' is an action (verb).', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'language-and-grammar'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 B.Ed. Graduates Examination, Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C3-2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C3-2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'verb both times', false, 1), ('B', 'verb, then noun', false, 2), ('C', 'noun, then verb', true, 3), ('D', 'noun both times', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C3-2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '"She began to laugh, and I realized that it was the loudest laugh I''d ever heard." How is the word ''laugh'' used, first and then second time?', null, 'The first ''laugh'' is an action (verb); the second names a thing (noun).', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'language-and-grammar'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 B.Ed. Graduates Examination, Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C3-3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C3-3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'noun, then verb', false, 1), ('B', 'noun both times', false, 2), ('C', 'verb both times', false, 3), ('D', 'verb, then noun', true, 4)) as v(label, body, ok, pos) where me_q.key = 'C3-3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '"When I traded with Billy, I knew it was a good trade." How are ''traded'' and then ''trade'' used?', null, '''Traded'' is an action (verb); ''a good trade'' names a thing (noun: an exchange).', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'language-and-grammar'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 B.Ed. Graduates Examination, Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C3-4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C3-4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'noun both times', false, 1), ('B', 'verb, then noun', true, 2), ('C', 'verb both times', false, 3), ('D', 'noun, then verb', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C3-4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '"I could smell that smell from across town!" How is the word ''smell'' used, first and then second time?', null, 'The first ''smell'' is an action (verb); the second names a thing (noun).', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'language-and-grammar'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 B.Ed. Graduates Examination, Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C3-5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C3-5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'noun both times', false, 1), ('B', 'verb both times', false, 2), ('C', 'noun, then verb', false, 3), ('D', 'verb, then noun', true, 4)) as v(label, body, ok, pos) where me_q.key = 'C3-5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'descriptive', 'Read the information given below carefully and write a précis in not more than 100 words: in one paragraph, including the main points, with a short title. (20 marks)

Today, with just twenty-six letters, we can write a letter to our friends or answer an examination question. Thousands of years ago, there was no writing system at all. News, knowledge and information were passed on from one person to another by word of mouth. If you ever played ''rumour clinic'' where a cognate message is passed from one person to another down the chain by mouth, you will understand the inefficiency of the system. Messages passed down are unreliable as the speakers may mix up or lose part of the information.

The first written language was invented by the early cave man. They tied bits of animal hair together to form brushes and painted pictures on the cave wall, telling their friends about their hunts. It was after several centuries that different writing systems like the Chinese characters and hieroglyphs in Egypt were invented. The alphabetical system that we are using currently also came about only after many decades of development.

Besides alphabets, the invention of writing tools is another major transition. In olden times, the kind of writing tools used, depended on the material they wrote on. For example, in the Middle East, where clay is abundant in supply, the early people used hollow reed ''pens'' to carve onto the wet clay tablets. After which, these clay pieces were baked till rock hard to make the writings permanent. In ancient Egypt, Egyptians either wrote on scraped thin pieces of animal skins called ''parchment'' or flattened stems of the papyrus plant known as ''papyrus''. Their writing tool was a primitive kind of fountain pen - a reed with ink inside.

It was only in the 1880s, that fountain pens were invented. Before that, most people used either quill pens - sharpened bird feathers or nibbed pens, which were dipped into ink before writing. Fountain pens invented later have both plus and minus points. With tiny ink tanks in them, fountain pens are superior to quill or nibbed ones as the ink in them do not run out as quickly. The disadvantage is that sometimes, the nibs of the fountain pens may break, causing the ink to leak, staining the writer''s fingers.

The flaw in fountain pens has led to further investigation and the successful invention of the first ''ballpoint'' pen by a Hungarian, Ladislao Biro. There were many people after him who tried to improve upon the appearance of his ballpoint pens. Today, ''ballpoint'' pens are conveniently and widely used in the world.', 'Title: From Spoken Word to Ballpoint Pen
Before writing existed, news passed by word of mouth, which was unreliable because messages got changed or lost. Cave people produced the first written language by painting pictures on cave walls; much later came Chinese characters, Egyptian hieroglyphs and, after long development, the alphabet. Writing tools depended on materials: reed pens on clay tablets in the Middle East, and reed pens with ink on parchment and papyrus in Egypt. Quill and nibbed pens were followed in the 1880s by fountain pens, which held ink but could leak. This weakness led to Biro''s ballpoint pen, now used worldwide. (97 words)', null, '[{"point": "Suitable short title", "marks": 2}, {"point": "Before writing, information passed by word of mouth, which was unreliable", "marks": 3}, {"point": "Cave paintings were the first written language; later Chinese characters, Egyptian hieroglyphs and, after long development, the alphabet", "marks": 4}, {"point": "Writing tools depended on materials: reed pens on clay tablets, reed pens with ink on parchment and papyrus; then quill and nibbed pens", "marks": 4}, {"point": "Fountain pens (1880s) held ink but could leak; this led to Biro''s ballpoint pen, now used everywhere", "marks": 3}, {"point": "One paragraph, own words, within 100 words, correct language", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'precis-writing'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 B.Ed. Graduates Examination, Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'D1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'D1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Thought and content', 'Relevant, well-developed ideas with examples; answers the question.', 10.0, 1 from me_q where key = 'D1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Communicative competence and vocabulary', 'Clear organisation, coherence, apt and varied vocabulary.', 7.0, 2 from me_q where key = 'D1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Grammatical accuracy and variety', 'Accurate grammar, spelling, punctuation; varied sentences.', 3.0, 3 from me_q where key = 'D1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose the correct phrasal verb to complete the sentence: The meeting was ______ until next week because the chairperson was ill.', null, '''put off'' fits the meaning.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'language-and-grammar'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2015, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'CN2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'put on', false, 1), ('B', 'put across', false, 2), ('C', 'put up with', false, 3), ('D', 'put off', true, 4)) as v(label, body, ok, pos) where me_q.key = 'CN2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose the correct phrasal verb to complete the sentence: She ______ smoking after her doctor warned her about her lungs.', null, '''gave up'' fits the meaning.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'language-and-grammar'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2015, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'CN3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'gave in', false, 1), ('B', 'gave up', true, 2), ('C', 'gave out', false, 3), ('D', 'gave away', false, 4)) as v(label, body, ok, pos) where me_q.key = 'CN3';
commit;
