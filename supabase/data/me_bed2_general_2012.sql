-- ME B.Ed. Paper II (General Graduates, English): BCSE 2012, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language'), 'comprehension', 'Comprehension' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language'), 'essay-writing', 'Essay writing' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language'), 'grammar-and-language', 'Grammar and language' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language'), 'precis-writing', 'Precis writing' on conflict (subject_id, slug) do nothing;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'essay', 'Write an essay in about 1000 words on the following topic. (Assessed on thought and content development 15, communicative competence and vocabulary 10, grammatical accuracy and variety 5.) (30 marks)

Any teaching concerning discipline must be geared towards the development of mind of the students. How true is this for you as a teacher graduate?', 'Outline (1000-word essay):
Introduction - Discipline comes from the same root as ''disciple'' - a learner. True discipline is not silence and obedience in front of the teacher but self-discipline: the ability to control oneself, act responsibly and make good choices when no one is watching. I strongly agree that teaching about discipline must develop the students'' minds.
Why - Rules enforced only through fear or punishment work only while the teacher is present; students learn to avoid being caught, not to behave well. When students understand why honesty, punctuality, respect and care for others matter, the values become their own. Such inner discipline helps them in studies, work and citizenship, and fits Bhutan''s aim of educating the whole child (GNH-infused education, values education).
How I will practise it - Explain the reason behind every class rule and let students help make them; hold class meetings to solve problems; when a student misbehaves, talk privately, help him or her reflect on the effect of the action and make amends (restorative approach); use logical consequences rather than humiliation; praise responsible behaviour; give responsibilities such as class captain or cleaning roster; work with counsellors and parents; above all, model punctuality, fairness and self-control myself.
Balance - Developing the mind takes time. Clear limits and consistent consequences are still needed, especially for safety and with younger children; the aim is that external control gradually gives way to self-control.
Conclusion - A disciplined mind is one of the most valuable things a school can give. As a new teacher I will aim for students who behave well because they understand and believe in it, not because they fear me.', null, '[{"point": "Introduction: discipline understood as self-discipline - a habit of mind (self-control, responsibility, judgement), not mere obedience; clear stand", "marks": 5}, {"point": "Why discipline must develop the mind: rules obeyed out of fear last only while the teacher watches; understanding reasons builds inner control, values and decision-making; links to GNH values and character education", "marks": 8}, {"point": "How I will do it as a teacher: explain reasons for rules, involve students in making them, reflection and restorative talks after mistakes, logical consequences, praise for responsible choices, counselling, role-modelling", "marks": 9}, {"point": "Limits/ balance: some firm external rules and consequences are still needed, especially for safety and for younger learners", "marks": 4}, {"point": "Conclusion", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'essay-writing'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 30,
    3240, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 B.Ed. Graduates Examination, Paper I (now Paper II) - English for B.Ed General Graduates", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'E1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'E1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Thought and content', 'Relevant, well-developed ideas with examples; answers the question.', 15.0, 1 from me_q where key = 'E1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Communicative competence and vocabulary', 'Clear organisation, coherence, apt and varied vocabulary.', 10.5, 2 from me_q where key = 'E1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Grammatical accuracy and variety', 'Accurate grammar, spelling, punctuation; varied sentences.', 4.5, 3 from me_q where key = 'E1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'essay', 'Write an essay in about 1000 words on the following topic. (Assessed on thought and content development 15, communicative competence and vocabulary 10, grammatical accuracy and variety 5.) (30 marks)

It is often said that teachers are there in the schools solely for the students. What does this mean to you as a teacher?', 'Outline (1000-word essay):
Introduction - Schools exist because of students; without them there would be no need for teachers. To me the statement means that every decision I make as a teacher should be judged by one question: does it help my students learn and grow?
In the classroom - Plan and prepare lessons carefully; use methods that suit different learners; give extra time to slow learners and challenges to quick ones; include students with disabilities and those from poor or distant homes; assess fairly and give useful feedback.
Beyond the classroom - Know my students as people; guide and counsel them; keep them safe from bullying and abuse; take part in games, clubs and community service with them; work with parents.
Professional conduct - Be punctual and present; never favour some students; never exploit them for private tuition or personal gain; keep professional boundaries; set an example of honesty and hard work.
The other side - Teachers also serve the school, the community and the nation; they have duties to colleagues and to their own families. A tired, stressed teacher cannot serve students well, so continuing professional development and wellbeing are part of serving students too.
Conclusion - Being ''there solely for the students'' does not mean having no other life; it means that students come first in my professional life. I accept that responsibility with pride.', null, '[{"point": "Introduction: meaning of the statement - the student''s learning and wellbeing are the purpose of the teacher''s work; stand", "marks": 4}, {"point": "What it means in practice: preparing lessons well, caring for every learner (slow, gifted, disadvantaged, with disabilities), fair assessment and feedback, guidance and counselling, safety and wellbeing", "marks": 9}, {"point": "Professional conduct: punctuality, honesty, no favouritism, ethical boundaries, putting students before personal convenience or gain", "marks": 6}, {"point": "Balance: teachers also serve parents, community and nation, and must care for their own growth and wellbeing in order to serve students well", "marks": 6}, {"point": "Conclusion: personal commitment", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'essay-writing'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 30,
    3240, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 B.Ed. Graduates Examination, Paper I (now Paper II) - English for B.Ed General Graduates", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'E2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'E2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Thought and content', 'Relevant, well-developed ideas with examples; answers the question.', 15.0, 1 from me_q where key = 'E2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Communicative competence and vocabulary', 'Clear organisation, coherence, apt and varied vocabulary.', 10.5, 2 from me_q where key = 'E2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Grammatical accuracy and variety', 'Accurate grammar, spelling, punctuation; varied sentences.', 4.5, 3 from me_q where key = 'E2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Read the excerpt given below carefully and answer the questions that follow. Use your own words in your answers as far as possible.

from Brave and Bold - by Horatio Alger, Jr.

There was a thumping of feet, mingled with a clapping of hands, as the professor closed his speech, and a moment later a boy of sixteen, occupying one of the front seats, rose, and, advancing with easy self-possession, drew from his pocket a gold pencil case, containing a pencil and pen, and spoke as follows:

"Professor Granville, the members of your writing class, desirous of testifying their appreciation of your services as teacher, have contributed to buy this gold pencil case, which, in their name, I have great pleasure in presenting to you. Will you receive it with our best wishes for your continued success as a teacher of penmanship?" With these words, he handed the pencil case to the professor and returned to his seat.

The applause that ensued was terrific, causing the dust to rise from the floor where it had lain undisturbed till the violent attack of two hundred feet raised it in clouds, through which the figure of the professor was still visible, with his right arm again extended.

"Ladies and gentlemen," he commenced, "I cannot give fitting utterance to the emotions that fill my heart at this most unexpected tribute of regard and mark of appreciation of my humble services. Believe me, I shall always cherish it as a most valued possession, and the sight of it will recall the pleasant, and, I hope, profitable hours which we have passed together this winter. To you, in particular, Mr. Rushton, I express my thanks for the touching and eloquent manner in which you have made the presentation, and, in parting with you all, I echo your own good wishes, and shall hope that you may be favored with an abundant measure of health and prosperity."

This speech was also vociferously applauded. It was generally considered impromptu, but was, in truth, as stereotyped as the other. Professor Granville had on previous occasions been the recipient of similar testimonials, and he had found it convenient to have a set form of acknowledgment. He was wise in this, for it is a hard thing on the spur of the moment suitably to offer thanks for an unexpected gift.

"The professor made a bully[1] speech," said more than one after the exercises were over.
"So did Bob Rushton," said Edward Kent.
"I didn''t see anything extraordinary in what he said," sneered Halbert Davis. "It seemed to me very commonplace."
"Perhaps you could do better yourself, Halbert," said Kent.
"Probably I could," said Halbert, haughtily.
"Why didn''t you volunteer, then?"
"I didn''t care to have anything to do with it," returned Halbert, scornfully.
"That''s lucky," remarked Edward, "as there was no chance of your getting appointed."
"Do you mean to insult me?" demanded Halbert, angrily.
"No, I was only telling the truth."

Halbert turned away, too disgusted to make any reply. He was a boy of sixteen, of slender form and sallow[2] complexion, dressed with more pretension than taste. Probably there was no boy present whose suit was of such fine material as his. But something more than fine clothes is needed to give a fine appearance, and Halbert''s mean and insignificant features were far from rendering him attractive, and despite the testimony of his glass, Halbert considered himself a young man of distinguished appearance, and was utterly blind to his personal defects.

What contributed to feed his vanity was his position as the son of the richest man in Millville. Indeed, his father was superintendent[3], and part owner, of the great brick factory on the banks of the river, in which hundreds found employment.

Halbert found plenty to fawn upon him, and was in the habit of strutting about the village, swinging a light cane, neither a useful nor an ornamental member of the community.

After his brief altercation with Edward Kent, he drew on a pair of kid gloves, and looked about the room for Hester Paine, the lawyer''s daughter, the reigning belle among the girls of her age in Millville. The fact was that Halbert was rather smitten with Hester, and had made up his mind to escort her home on this particular evening, never doubting that his escort would be thankfully accepted. But he was not quick enough. Robert Rushton had already approached Hester, and said, "Miss Hester, will you allow me to see you home?" "I shall be very glad to have your company, Robert," said Hester.

Robert was a general favorite. He had a bright, attractive face, strong and resolute when there was occasion, frank and earnest at all times. His clothes were neat and clean, but of a coarse, mixed cloth, evidently of low price, suiting his circumstances, for he was poor, and his mother and himself depended mainly upon his earnings in the factory for the necessaries of life.

Hester Paine, being the daughter of a well-to-do lawyer, belonged to the village aristocracy, and so far as worldly wealth was concerned, was far above Robert Rushton. But such considerations never entered her mind, as she frankly, and with real pleasure, accepted the escort of the poor factory boy.

Scarcely had she done so when Halbert Davis approached, smoothing his kid gloves and pulling at his necktie. "Miss Hester," he said, consequentially, "I shall have great pleasure in escorting you home."
"Thank you," said Hester, "but I am engaged[4]."
"Engaged!" repeated Halbert. "And to whom?"
"Robert Rushton has kindly offered to take me home."
"Robert Rushton!" said Halbert, disdainfully. "Never mind. I will relieve him of his duty."
"Thank you, Halbert," said Robert, who was standing by, "I won''t trouble you. I will see Miss Paine home."
"Your escort was accepted because you were the first to offer it," said Halbert.
"Miss Hester," said Robert, "I will resign in favor of Halbert, if you desire it."
"I don''t desire it," said the young girl, promptly. "Come, Robert, I am ready if you are."
With a careless nod to Halbert, she took Robert''s arm and left the schoolhouse.

Mortified and angry, Halbert looked after them, muttering, "I''ll teach the factory boy a lesson. He''ll be sorry for his impudence."

Question I (Questions 1-5). Choose the correct answer and write the letter, e.g. 16 (C). (5 x 1 = 5 marks)
1. The excerpt given above deals mainly with:
(A) wealth (B) contrasting characters (C) love (D) none of the above
2. The person who just finished his speech is:
(A) a teacher of writing (B) a professor in the university (C) a retired teacher (D) a teacher
3. Professor Granville wished his students:
(A) profitable hours (B) health and wealth (C) fitting emotional utterances (D) a lot of appreciations
4. In the excerpt, the word numbered [1] (bully) means:
(A) useless (B) excellent (C) good (D) average
5. "Professor Granville had on previous occasions been the recipient of similar testimonials..." The extract above informs the readers about:
(A) the Professor''s services (B) the Professor''s retirement (C) the Professor''s abilities (D) previous gifts of appreciation from his students', '1 (B)  2 (A)  3 (B)  4 (B)  5 (D)
1: the excerpt sets Halbert (rich, vain, mean) against Robert (poor, frank, liked). 2: Professor Granville teaches the writing (penmanship) class - (D) is true but less exact. 3: he wished them ''an abundant measure of health and prosperity''. 4: ''bully'' as an old informal adjective means excellent, first-rate. 5: ''testimonials'' here are gifts given as tokens of appreciation; he had received such gifts before.', null, '[{"point": "1 (B)", "marks": 1}, {"point": "2 (A)", "marks": 1}, {"point": "3 (B)", "marks": 1}, {"point": "4 (B)", "marks": 1}, {"point": "5 (D)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 B.Ed. Graduates Examination, Paper I (now Paper II) - English for B.Ed General Graduates", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-2-bedgen2012-cp', 1, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'B0', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'B0' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Thought and content', 'Relevant, well-developed ideas with examples; answers the question.', 2.0, 1 from me_q where key = 'B0';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Communicative competence and vocabulary', 'Clear organisation, coherence, apt and varied vocabulary.', 2.0, 2 from me_q where key = 'B0';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Grammatical accuracy and variety', 'Accurate grammar, spelling, punctuation; varied sentences.', 1.0, 3 from me_q where key = 'B0';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question I (Questions 6-10), on the excerpt from Brave and Bold above. Choose the correct answer and write the letter, e.g. 16 (C). (5 x 1 = 5 marks)
6. (New question) "... dressed with more pretension than taste." This phrase tells us that Halbert''s clothes were:
(A) cheap but neat and clean (B) expensive and showy, but not chosen with good taste (C) simple and elegant (D) old and worn out
7. "... through which the figure of the professor was still visible, with his right arm again extended." In this extract, the professor had his arm extended again because:
(A) he wanted to silence the crowd (B) the dust was disturbing him (C) he was about to speak again (D) he was simply overwhelmed
8. Miss Paine accepted the escort of the poor factory boy because:
(A) she was genuine in her thoughts (B) she loved the factory boy (C) she hated Halbert (D) she had no choice
9. Which of the following statements is true according to the excerpt?
(A) Robert was an aristocrat. (B) Miss Paine was an exceptionally beautiful lady. (C) Halbert was very rich and kind. (D) Professor Granville was very emotional receiving the unexpected gift of appreciation.
10. Which of the following statements is not true according to the excerpt?
(A) Professor Granville was a successful teacher of writing. (B) The applause raised a lot of dust. (C) Miss Paine and Robert were engaged and to be married soon. (D) Halbert belonged to a rich family in Millville.', '6 (B)  7 (C)  8 (A)  9 (B)  10 (C)
6: ''pretension'' = trying to look more important or elegant than one is; his suit was of the finest material, but showy rather than tasteful. 7: the raised arm is the speaker''s gesture - he was about to make his speech of thanks. 8: wealth ''never entered her mind''; she accepted ''frankly, and with real pleasure'' - she was sincere. 9: she was ''the reigning belle'' (the most admired beauty) among the girls of her age; (D) is wrong because his speech was a set form, not real emotion. 10: ''engaged'' only meant she had already accepted Robert''s offer to walk her home.', null, '[{"point": "6 (B)", "marks": 1}, {"point": "7 (C)", "marks": 1}, {"point": "8 (A)", "marks": 1}, {"point": "9 (B)", "marks": 1}, {"point": "10 (C)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 B.Ed. Graduates Examination, Paper I (now Paper II) - English for B.Ed General Graduates", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-2-bedgen2012-cp', 2, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'B1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'B1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Thought and content', 'Relevant, well-developed ideas with examples; answers the question.', 2.0, 1 from me_q where key = 'B1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Communicative competence and vocabulary', 'Clear organisation, coherence, apt and varied vocabulary.', 2.0, 2 from me_q where key = 'B1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Grammatical accuracy and variety', 'Accurate grammar, spelling, punctuation; varied sentences.', 1.0, 3 from me_q where key = 'B1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question I (Questions 11-15), on the excerpt from Brave and Bold above. Choose the correct answer and write the letter, e.g. 16 (C). (5 x 1 = 5 marks)
11. In the excerpt, the word numbered [2] (sallow) refers to:
(A) Halbert''s character (B) Halbert''s look (C) Halbert''s pretensions (D) Halbert''s social status
12. (New question) Why did Hester refuse Halbert''s offer to escort her home?
(A) Her father had forbidden it. (B) She had already accepted Robert''s offer and did not wish to change. (C) Halbert had insulted her earlier. (D) She wanted to walk home alone.
13. "This speech was also vociferously applauded." The underlined word (vociferously) means:
(A) appreciated (B) appreciated and acknowledged (C) appreciated thunderously (D) appreciated quietly and meaningfully
14. (New question) According to the excerpt, what was Halbert''s father''s position in Millville?
(A) He was the village lawyer. (B) He was superintendent and part owner of the great brick factory. (C) He was a teacher of penmanship. (D) He was a worker in the factory.
15. "... after his brief altercation with Edward..." In the above statement taken from the excerpt, the underlined word (altercation) means:
(A) argument (B) anger (C) alternative (D) annoyance', '11 (B)  12 (B)  13 (C)  14 (B)  15 (A)
11: ''sallow'' describes an unhealthy yellowish complexion - his looks. 12: she had already said yes to Robert and told Halbert she did not want Robert to give way. 13: ''vociferously'' = loudly, noisily. 14: ''his father was superintendent, and part owner, of the great brick factory''; the lawyer is Hester''s father. 15: an ''altercation'' is a noisy argument or quarrel.', null, '[{"point": "11 (B)", "marks": 1}, {"point": "12 (B)", "marks": 1}, {"point": "13 (C)", "marks": 1}, {"point": "14 (B)", "marks": 1}, {"point": "15 (A)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 B.Ed. Graduates Examination, Paper I (now Paper II) - English for B.Ed General Graduates", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-2-bedgen2012-cp', 3, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'B2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'B2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Thought and content', 'Relevant, well-developed ideas with examples; answers the question.', 2.0, 1 from me_q where key = 'B2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Communicative competence and vocabulary', 'Clear organisation, coherence, apt and varied vocabulary.', 2.0, 2 from me_q where key = 'B2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Grammatical accuracy and variety', 'Accurate grammar, spelling, punctuation; varied sentences.', 1.0, 3 from me_q where key = 'B2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question II. 1. The author of the excerpt sets up a contrast between two young men - Halbert and Robert. Identify their differences with reference to their physique (appearance), background and character. (5 marks)', 'Physique: Halbert is slender, with a sallow complexion and mean, unattractive features, though he dresses in the finest, showiest clothes; Robert has a bright, attractive, resolute face and wears neat, clean but cheap, coarse clothes. Background: Halbert is the son of the richest man in Millville, whose father runs and partly owns the brick factory; Robert is poor, and he and his mother live mainly on his wages from the factory. Character: Halbert is vain, haughty, scornful and spiteful (he sneers at Robert''s speech and threatens to ''teach the factory boy a lesson''), and is of no use to the community; Robert is frank, earnest, polite and generous (he offers to give way to Halbert) and is a general favourite.', null, '[{"point": "Physique/ appearance: Halbert slender, sallow, mean and insignificant features, showily dressed; Robert bright, attractive face, neat clean clothes of cheap coarse cloth", "marks": 1.5}, {"point": "Background: Halbert the son of the richest man in Millville (father superintendent and part owner of the brick factory); Robert poor, works in the factory to support his mother", "marks": 1.5}, {"point": "Character: Halbert vain, haughty, scornful, jealous and spiteful, idle; Robert frank, earnest, resolute, courteous, generally liked", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 B.Ed. Graduates Examination, Paper I (now Paper II) - English for B.Ed General Graduates", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-2-bedgen2012-cp', 4, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'B3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'B3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Thought and content', 'Relevant, well-developed ideas with examples; answers the question.', 2.0, 1 from me_q where key = 'B3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Communicative competence and vocabulary', 'Clear organisation, coherence, apt and varied vocabulary.', 2.0, 2 from me_q where key = 'B3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Grammatical accuracy and variety', 'Accurate grammar, spelling, punctuation; varied sentences.', 1.0, 3 from me_q where key = 'B3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question II. 2. By setting up the contrast, what does the author seem to say about wealth? (5 marks)', 'The author suggests that wealth does not make a person worthy, attractive or respected. Halbert has everything money can buy - the finest suit, kid gloves, a cane, a rich father - yet ''something more than fine clothes is needed to give a fine appearance'': his wealth only feeds his vanity, arrogance and idleness, and he is ''neither a useful nor an ornamental member of the community''. Robert is poor and dressed in cheap cloth, but he is honest, hard-working and kind, and everyone likes him. Hester, though rich herself, never thinks of money and prefers Robert. The author''s message is that true worth lies in character and conduct, not in wealth or social position.', null, '[{"point": "Wealth does not make a person admirable or attractive - fine clothes cannot give a fine appearance", "marks": 1.5}, {"point": "Wealth can feed vanity, arrogance and idleness (Halbert), while the poor Robert is hard-working and good", "marks": 1.5}, {"point": "People of good sense (Hester, the class) value character, not money; worth comes from character and conduct", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 B.Ed. Graduates Examination, Paper I (now Paper II) - English for B.Ed General Graduates", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-2-bedgen2012-cp', 5, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'B4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'B4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Thought and content', 'Relevant, well-developed ideas with examples; answers the question.', 2.0, 1 from me_q where key = 'B4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Communicative competence and vocabulary', 'Clear organisation, coherence, apt and varied vocabulary.', 2.0, 2 from me_q where key = 'B4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Grammatical accuracy and variety', 'Accurate grammar, spelling, punctuation; varied sentences.', 1.0, 3 from me_q where key = 'B4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question II. 3. How many speeches did Professor Granville make according to the excerpt? Give instances from the excerpt. (5 marks)', 'Professor Granville made two speeches. The first had just ended when the excerpt begins: ''as the professor closed his speech'' there was a thumping of feet and clapping of hands - this was his closing speech to the writing class at the end of the winter. The second was his speech of thanks after Robert Rushton presented the gold pencil case: ''Ladies and gentlemen, I cannot give fitting utterance to the emotions that fill my heart...''. The words ''with his right arm again extended'' and ''This speech was also vociferously applauded'' show that it was his second speech; it seemed impromptu but was a set form he had used before.', null, '[{"point": "Two speeches", "marks": 1}, {"point": "First: the speech he had just closed at the start (''as the professor closed his speech'') - his parting speech to the writing class, followed by applause", "marks": 2}, {"point": "Second: his speech of thanks on receiving the gold pencil case (''Ladies and gentlemen... I cannot give fitting utterance...''), ''also vociferously applauded''; arm ''again extended'' shows it was his second", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 B.Ed. Graduates Examination, Paper I (now Paper II) - English for B.Ed General Graduates", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-2-bedgen2012-cp', 6, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'B5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'B5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Thought and content', 'Relevant, well-developed ideas with examples; answers the question.', 2.0, 1 from me_q where key = 'B5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Communicative competence and vocabulary', 'Clear organisation, coherence, apt and varied vocabulary.', 2.0, 2 from me_q where key = 'B5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Grammatical accuracy and variety', 'Accurate grammar, spelling, punctuation; varied sentences.', 1.0, 3 from me_q where key = 'B5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question II. 4. (a) What was gifted to Professor Granville and why? (b) The word engaged [4] in the excerpt can have more than one meaning. State two meanings of the word in two sentences of your own. (2 + 3 marks) (5 marks)', '(a) He was given a gold pencil case containing a pencil and a pen. The members of his writing class bought it with their own contributions to show their appreciation of his services as their teacher of penmanship, as the class was ending. (b) 1. Already promised or booked: ''I cannot come to your party on Saturday because I am already engaged for that evening.'' (This is Hester''s meaning.) 2. Having formally agreed to marry someone: ''Dorji and Pema got engaged last month and will marry in spring.'' (Other accepted meanings: busy or occupied - ''The line is engaged''; involved in - ''She is engaged in research''.)', null, '[{"point": "(a) A gold pencil case containing a pencil and pen, from the members of his writing class, to show their appreciation of his services as their teacher of penmanship", "marks": 2}, {"point": "(b) Meaning in the excerpt: already promised/ booked (she had accepted Robert''s escort) - with a correct own sentence", "marks": 1.5}, {"point": "(b) Another meaning: having formally agreed to marry, or busy/ occupied (e.g. a telephone line), or involved/ employed - with a correct own sentence", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 B.Ed. Graduates Examination, Paper I (now Paper II) - English for B.Ed General Graduates", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-2-bedgen2012-cp', 7, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'B6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'B6' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Thought and content', 'Relevant, well-developed ideas with examples; answers the question.', 2.0, 1 from me_q where key = 'B6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Communicative competence and vocabulary', 'Clear organisation, coherence, apt and varied vocabulary.', 2.0, 2 from me_q where key = 'B6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Grammatical accuracy and variety', 'Accurate grammar, spelling, punctuation; varied sentences.', 1.0, 3 from me_q where key = 'B6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '"Hitler''s army marched down the streets of Germany." The word ''army'' is an example of:', null, '''Army'' names a group of soldiers treated as one unit - a collective noun.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'grammar-and-language'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 B.Ed. Graduates Examination, Paper I (now Paper II) - English for B.Ed General Graduates", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C1-1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C1-1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'collective noun', true, 1), ('B', 'common noun', false, 2), ('C', 'proper noun', false, 3), ('D', 'abstract noun', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C1-1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '"As faithful as a dog..." In English this is:', null, 'A comparison using ''as ... as'' or ''like'' is a simile.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'grammar-and-language'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 B.Ed. Graduates Examination, Paper I (now Paper II) - English for B.Ed General Graduates", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C1-2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C1-2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'a metaphor', false, 1), ('B', 'a simile', true, 2), ('C', 'an idiom', false, 3), ('D', 'an exaggeration', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C1-2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '"A dog alive is better than a dead lion" means:', null, 'The proverb (cf. ''a living dog is better than a dead lion'') says that being alive, however humble, is better than being great but dead - a small thing you have is worth more than a great thing you have lost; of the options, ''something is better than nothing'' is closest.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'grammar-and-language'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 B.Ed. Graduates Examination, Paper I (now Paper II) - English for B.Ed General Graduates", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C1-3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C1-3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'A dead lion is useless.', false, 1), ('B', 'A dog is better as a domestic animal.', false, 2), ('C', 'A live lion would be more useful.', false, 3), ('D', 'Something is better than nothing.', true, 4)) as v(label, body, ok, pos) where me_q.key = 'C1-3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose the correct word: "This is a matter ______ little importance."', null, '''A matter of (little/ great) importance'' - ''of'' introduces the quality.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'grammar-and-language'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 B.Ed. Graduates Examination, Paper I (now Paper II) - English for B.Ed General Graduates", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C1-4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C1-4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'in', false, 1), ('B', 'for', false, 2), ('C', 'with', false, 3), ('D', 'of', true, 4)) as v(label, body, ok, pos) where me_q.key = 'C1-4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose the correct words: "Now I will not forgive him ______ he were not among those who cheated me."', null, '''Even if'' introduces an imagined condition and takes the subjunctive ''were'': even supposing he were not among them, I would not forgive him. ''Even though'' introduces a fact and would need ''was''.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'grammar-and-language'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 B.Ed. Graduates Examination, Paper I (now Paper II) - English for B.Ed General Graduates", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C1-5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C1-5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'as though', false, 1), ('B', 'even if', true, 2), ('C', 'if ever', false, 3), ('D', 'even though', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C1-5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose the preposition that best fills the blank: "He has been waiting ______ 6 o''clock."', null, 'With the present perfect (continuous), a point in time takes ''since''; ''for'' is used with a length of time (for two hours).', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'grammar-and-language'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 B.Ed. Graduates Examination, Paper I (now Paper II) - English for B.Ed General Graduates", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C2-1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C2-1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'since', true, 1), ('B', 'by', false, 2), ('C', 'for', false, 3), ('D', 'at', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C2-1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose the preposition that best fills the blank: "Dorji goes to the Lhakhang ______ auspicious days."', null, 'Days and dates take ''on'' (on Sundays, on auspicious days).', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'grammar-and-language'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 B.Ed. Graduates Examination, Paper I (now Paper II) - English for B.Ed General Graduates", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C2-3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C2-3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'at', false, 1), ('B', 'in', false, 2), ('C', 'on', true, 3), ('D', 'by', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C2-3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose the preposition that best fills the blank: "They killed the mad dog ______ a gun."', null, 'The instrument used to do something takes ''with'' (cut with a knife, killed with a gun).', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'grammar-and-language'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 B.Ed. Graduates Examination, Paper I (now Paper II) - English for B.Ed General Graduates", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C2-4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C2-4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'by', false, 1), ('B', 'from', false, 2), ('C', 'with', true, 3), ('D', 'through', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C2-4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose the preposition that best fills the blank: "The rat fell ______ the bath tub."', null, 'Movement from outside to inside something takes ''into''.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'grammar-and-language'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 B.Ed. Graduates Examination, Paper I (now Paper II) - English for B.Ed General Graduates", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C2-5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C2-5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'at', false, 1), ('B', 'into', true, 2), ('C', 'since', false, 3), ('D', 'with', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C2-5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In which sentence is the word ''except'' used correctly (in its exact form)?', null, '''Except'' means ''apart from, not including''. (B) and (C) need ''accept/ accepted'' (to receive or agree to); (D) needs ''expect''.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'grammar-and-language'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 B.Ed. Graduates Examination, Paper I (now Paper II) - English for B.Ed General Graduates", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C3-1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C3-1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Please except my apology for being late.', false, 1), ('B', 'We except the guests to arrive by noon.', false, 2), ('C', 'Everyone came to the picnic except Dorji.', true, 3), ('D', 'She excepted the job offer at once.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C3-1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In which sentence is the word ''accept'' used correctly (in its exact form)?', null, '''Accept'' is a verb meaning to receive or agree to something; the other sentences need ''except'' (apart from).', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'grammar-and-language'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 B.Ed. Graduates Examination, Paper I (now Paper II) - English for B.Ed General Graduates", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C3-2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C3-2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'I gladly accept your invitation to the wedding.', true, 1), ('B', 'Everyone passed accept Pema.', false, 2), ('C', 'All the shops accept the bakery were closed.', false, 3), ('D', 'Nobody came accept the principal.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C3-2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In which sentence is the word ''alter'' used correctly (in its exact form)?', null, '''Alter'' is a verb meaning to change; the other sentences need ''altar'' (the raised place for offerings).', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'grammar-and-language'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 B.Ed. Graduates Examination, Paper I (now Paper II) - English for B.Ed General Graduates", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C3-3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C3-3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Butter lamps were lit on the alter.', false, 1), ('B', 'The tailor will alter the sleeves of my gho.', true, 2), ('C', 'The couple stood before the alter.', false, 3), ('D', 'The monk bowed before the alter in the lhakhang.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C3-3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In which sentence is the word ''altar'' used correctly (in its exact form)?', null, 'An ''altar'' is the raised table or shrine for offerings and worship; the others need the verb ''alter'' (change).', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'grammar-and-language'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 B.Ed. Graduates Examination, Paper I (now Paper II) - English for B.Ed General Graduates", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C3-4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C3-4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Nothing can altar his decision.', false, 1), ('B', 'The tailor will altar my kira.', false, 2), ('C', 'Please altar the plan before the meeting.', false, 3), ('D', 'Fresh water bowls were offered on the altar of the lhakhang.', true, 4)) as v(label, body, ok, pos) where me_q.key = 'C3-4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In which sentence is the word ''alternate'' used correctly (in its exact form)?', null, '''Alternate'' (adjective) = every other one, e.g. every second Saturday. (B) needs the adverb ''alternately''; (C) means ''replace'', not ''alternate''; (D) needs the past tense ''alternated''.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'grammar-and-language'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 B.Ed. Graduates Examination, Paper I (now Paper II) - English for B.Ed General Graduates", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C3-5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C3-5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The new road will alternate the old bridge.', false, 1), ('B', 'He alternate between hope and fear yesterday.', false, 2), ('C', 'The two teams practise on alternate Saturdays.', true, 3), ('D', 'We meet alternate on Mondays and Thursdays.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C3-5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'descriptive', 'Given below is an extract of approximately 235 words. Read it carefully and write a précis in not more than 80 words (about one third of the extract): in one paragraph, including the main points, with a short title. (20 marks)

"To be good is noble but to teach others how to be good is nobler - and no trouble", said a well known writer. This may account for the great preponderance of preaching over practice. We do not mean the preaching which we get from the pulpit, but that which is given freely and without stint in the buses, in the streets and even in the homes of our land. Where is the parent who does not discover himself telling his child not to do just what he himself does regularly? How many people are there who are certain that they know just how to make a fortune, and who tell others so and they have never made anything save financial mistakes. The man who cannot find his way even to a modest competence knows just how to save the nation from all its economic ills. It is no trouble to preach, but it is considerable trouble to carry out what we preach. This is so true that the honest preacher preaches to himself even more than to his hearers in every season. Only the man who is striving to climb the loftiest heights knows just how difficult is the way. And so the man who climbs as he preaches will preach all the more earnestly and effectively, because he is trying to answer his own prayers and work out his own salvation.', 'Title: Practise What You Preach
Since teaching others to be good costs nothing, people everywhere preach far more than they practise. Parents forbid children what they themselves do, and people who have failed with money confidently advise others how to grow rich or save the nation. Preaching is easy; living by it is hard. The honest preacher therefore addresses himself first, and only one who strives to practise his own advice knows its difficulty and preaches it sincerely and effectively. (about 75 words)', null, '[{"point": "Suitable short title", "marks": 2}, {"point": "Teaching others to be good is easy, so preaching far outweighs practice - not from the pulpit but everywhere in daily life", "marks": 4}, {"point": "Examples: parents forbid children what they themselves do; people who have failed advise others on making fortunes or saving the economy", "marks": 4}, {"point": "Preaching is easy, practising is hard; the honest preacher preaches to himself; only one who strives knows the difficulty, and he who practises what he preaches preaches more earnestly and effectively", "marks": 6}, {"point": "One paragraph, own words, within 80 words, correct language", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'precis-writing'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 B.Ed. Graduates Examination, Paper I (now Paper II) - English for B.Ed General Graduates", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'D1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'D1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Thought and content', 'Relevant, well-developed ideas with examples; answers the question.', 10.0, 1 from me_q where key = 'D1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Communicative competence and vocabulary', 'Clear organisation, coherence, apt and varied vocabulary.', 7.0, 2 from me_q where key = 'D1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Grammatical accuracy and variety', 'Accurate grammar, spelling, punctuation; varied sentences.', 3.0, 3 from me_q where key = 'D1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'essay', 'Write an essay in about 1000 words on the following topic. (Assessed on thought and content development 15, communicative competence and vocabulary 10, grammatical accuracy and variety 5.) (30 marks)

Modern education in Bhutan is now more than a hundred years old. In your view, what have been its greatest achievements, and what must teachers of your generation do to shape the next century of Bhutanese education?', 'Outline (1000-word essay):
Introduction - Modern, Western-style schooling began in Bhutan early in the twentieth century with a handful of schools; today almost every child can attend school. Education has been the foundation of Bhutan''s development, and the next century depends on today''s teachers.
Achievements - Access: schools in every dzongkhag, free basic education, community and central schools, near-universal primary enrolment and rising literacy. People: Bhutanese teachers, doctors, engineers and civil servants trained at home and abroad. Higher education: colleges of the Royal University of Bhutan and others. Equity: more girls in school, special educational needs programmes, non-formal education for adults. Values: Dzongkha and culture in the curriculum and GNH-infused education.
Challenges - Learning outcomes are uneven; much learning is still by rote; graduates face unemployment and skills mismatch; rural schools lack facilities and teachers; experienced teachers have left the profession; technology brings both opportunities and distractions; youth face drugs, mental-health problems and loss of values.
What my generation must do - Keep learning and improving our practice; make classrooms learner-centred, practical and focused on competencies and critical thinking; use ICT wisely; care for every child, including the slow, the gifted and those with disabilities; be ready to serve in remote schools; model the values we teach; work with parents and communities.
Conclusion - The first century gave Bhutan schools and an educated people; the next must give every child quality learning, relevant skills and strong values. Teachers will decide whether that happens.', null, '[{"point": "Introduction: from a few schools early in the twentieth century to a nationwide system; the role of education in national development; clear stand", "marks": 4}, {"point": "Achievements: access (schools, free basic education, high enrolment, literacy), trained Bhutanese teachers and civil servants, higher education (colleges, RUB), girls'' education, inclusion, values/ GNH-infused education", "marks": 9}, {"point": "Remaining challenges: quality and learning outcomes, relevance and graduate unemployment, rural-urban gaps, teacher attrition, technology, wellbeing and values of youth", "marks": 7}, {"point": "What new teachers must do: lifelong learning, learner-centred and competency-based teaching, using technology wisely, caring for every child, upholding values, serving in remote schools", "marks": 6}, {"point": "Conclusion", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'essay-writing'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 30,
    3240, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2012, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'NE3', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Thought and content', 'Relevant, well-developed ideas with examples; answers the question.', 15.0, 1 from me_q where key = 'NE3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Communicative competence and vocabulary', 'Clear organisation, coherence, apt and varied vocabulary.', 10.5, 2 from me_q where key = 'NE3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Grammatical accuracy and variety', 'Accurate grammar, spelling, punctuation; varied sentences.', 4.5, 3 from me_q where key = 'NE3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose the preposition that best fills the blank: "The villagers had no objection ______ the new farm road passing through their fields."', null, 'The noun ''objection'' (and the verb ''object'') takes ''to'': ''no objection to the new road''.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'grammar-and-language'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2012, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'CN1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'to', true, 1), ('B', 'with', false, 2), ('C', 'at', false, 3), ('D', 'for', false, 4)) as v(label, body, ok, pos) where me_q.key = 'CN1';
commit;
