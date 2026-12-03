-- ME B.Ed. Paper II (General Graduates, English): BCSE 2014, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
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

Many of the responses to student problems in schools today are based on outdated assumptions about discipline. Do you agree? Why and why not?', 'Outline (1000-word essay):
Introduction - Older ideas of discipline assume that students obey only out of fear, that punishment cures misbehaviour, and that the teacher''s job is to control rather than understand. I largely agree that many school responses still rest on these assumptions.
Why I agree - Common responses - scolding in public, standing outside the class, extra cleaning, fines, suspension - deal with the behaviour but not its cause. A student who is late, rude or absent may be caring for siblings, facing problems at home, struggling to read, depressed or using drugs. Punishment humiliates, breaks the teacher-student relationship, makes students hide problems and can push them out of school. Research and policy have moved on: corporal punishment is banned in Bhutanese schools and positive discipline is promoted.
The other side - Not every school is outdated: many have counsellors, school-based guidance, wellbeing programmes and restorative practices. Students still need clear rules, fair consequences and firmness; discipline is not the same as permissiveness.
Better responses - Find out why the student behaves as they do; use positive discipline (praise, clear expectations, logical consequences); restorative conversations where the student repairs harm; refer to counsellors; work with parents; make lessons engaging so students are less disruptive; teachers model self-control and respect.
Conclusion - Discipline should mean teaching self-discipline, not inflicting pain. Responses built on understanding and respect produce lasting change in a way that fear-based ones cannot.', null, '[{"point": "Introduction: what the outdated assumptions are (obedience through fear, punishment fixes behaviour, one rule for all, behaviour separate from learning) and a clear stand", "marks": 5}, {"point": "Reasons to agree: punitive responses (shouting, humiliation, suspension, extra work) treat symptoms, not causes (home problems, learning difficulties, mental health, substance use); fear damages relationships and learning; corporal punishment banned", "marks": 9}, {"point": "Reasons to disagree/ balance: many schools now use counselling, positive discipline, restorative practices; clear rules and consequences are still needed", "marks": 6}, {"point": "Better approaches: understanding causes, positive discipline, restorative conversations, counselling and parent partnership, engaging teaching, teacher as role model", "marks": 6}, {"point": "Conclusion", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'essay-writing'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 30,
    3240, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 B.Ed. Graduates Examination, Paper I (now Paper II) - English for B.Ed General Graduates", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'E1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'E1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Thought and content', 'Relevant, well-developed ideas with examples; answers the question.', 15.0, 1 from me_q where key = 'E1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Communicative competence and vocabulary', 'Clear organisation, coherence, apt and varied vocabulary.', 10.5, 2 from me_q where key = 'E1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Grammatical accuracy and variety', 'Accurate grammar, spelling, punctuation; varied sentences.', 4.5, 3 from me_q where key = 'E1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'essay', 'Write an essay in about 1000 words on the following topic. (Assessed on thought and content development 15, communicative competence and vocabulary 10, grammatical accuracy and variety 5.) (30 marks)

We hear many stories about teachers getting into unethical relationships with students. What could be the causes and what would be your prevention strategies?', 'Outline (1000-word essay):
Introduction - Teachers hold great power and trust. A romantic or sexual relationship with a student, grooming, or using a student for personal gain is an abuse of that power: it harms the child, breaks the teachers'' code of conduct and is a crime when the student is a minor.
Causes - A teacher''s weak moral values or misuse of authority; the closeness of boarding schools and remote postings with little supervision; blurred boundaries (private tuition, late-night chatting on social media, gifts); the vulnerability of students who seek affection or help with marks; small age gaps between young teachers and senior students; and a culture of silence in which victims fear to report and cases are hushed up.
My prevention strategies as a teacher - Keep clear professional boundaries; meet students in open places or with the door open; avoid private messaging and social media friendship with students; treat all students fairly without favourites; know and follow the code of conduct; report any concern about a colleague.
School and system - Ethics and child-protection training for all staff; clear written policies; safe, confidential reporting channels for students; age-appropriate education on rights and safe relationships; supervision in hostels; prompt investigation and firm action, including dismissal and prosecution; counselling and support for victims.
Conclusion - Parents entrust their children to us. Protecting students is every teacher''s first duty, and a culture of firm boundaries and zero tolerance keeps schools safe.', null, '[{"point": "Introduction: what an unethical teacher-student relationship is (romantic/ sexual relationships, grooming, favouritism, exploitation) and why it is a grave breach of trust and of the teachers'' code of conduct and law", "marks": 5}, {"point": "Causes: misuse of power and trust, weak personal ethics, isolation and poor supervision (boarding schools, remote postings), unclear boundaries, social media contact, students'' vulnerability, under-reporting and weak action", "marks": 9}, {"point": "Prevention by the teacher: professional boundaries, open-door practice, no private online contact, never alone with a student in private, follow the code of conduct, report concerns", "marks": 7}, {"point": "Prevention by the school/ system: ethics training, clear policies and reporting channels, child-protection education for students, supervision, swift action against offenders, counselling for victims", "marks": 6}, {"point": "Conclusion", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'essay-writing'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 30,
    3240, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 B.Ed. Graduates Examination, Paper I (now Paper II) - English for B.Ed General Graduates", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'E2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'E2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Thought and content', 'Relevant, well-developed ideas with examples; answers the question.', 15.0, 1 from me_q where key = 'E2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Communicative competence and vocabulary', 'Clear organisation, coherence, apt and varied vocabulary.', 10.5, 2 from me_q where key = 'E2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Grammatical accuracy and variety', 'Accurate grammar, spelling, punctuation; varied sentences.', 4.5, 3 from me_q where key = 'E2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'essay', 'Write an essay in about 1000 words on the following topic. (Assessed on thought and content development 15, communicative competence and vocabulary 10, grammatical accuracy and variety 5.) (30 marks)

It is believed that there are ONLY TWO causes of youth suicide cases: parents'' inappropriate guidance and the school''s inappropriate youth programmes. What are your own observations about youth suicides?', 'Outline (1000-word essay):
Introduction - The loss of a young person to suicide devastates families and communities, and Bhutan, like many countries, has been concerned about it. In my observation it is never caused by just two things; it usually results from several problems together.
Family and school - Parents'' guidance and school programmes do matter: family conflict, neglect, harsh criticism or unrealistic expectations, bullying, academic pressure and exam failure, and too little counselling can all add to a young person''s distress.
Other important causes - Mental-health conditions, especially depression, that go unrecognised; alcohol and drug use; broken relationships; unemployment and a sense of hopelessness about the future; cyberbullying and comparison on social media; loneliness; and stigma that makes young people ashamed to ask for help.
What can be done - Teach students, parents and teachers the warning signs (withdrawal, talk of hopelessness, sudden changes in behaviour); talk openly and listen without judging; strengthen school guidance and counselling and mental-health services; teach life skills and coping strategies; involve parents and communities; and make sure every young person knows where to get help - a trusted adult, the school counsellor, a health centre or a helpline.
Conclusion - Blaming only parents or schools oversimplifies a complex problem. Youth suicide can be reduced when families, schools, health services and communities work together and when asking for help is seen as a strength.', null, '[{"point": "Introduction: youth suicide as a serious concern in Bhutan and elsewhere; stand that it has many causes, not only two", "marks": 5}, {"point": "Family and school factors acknowledged (conflict, neglect, high pressure, bullying, exam failure, weak guidance and counselling)", "marks": 6}, {"point": "Other causes: mental illness (especially depression), substance abuse, relationship problems, unemployment and hopelessness, social media and cyberbullying, stigma that stops help-seeking", "marks": 8}, {"point": "Prevention: recognising warning signs, talking openly, counselling and mental-health services, life skills, family-school-community partnership, safe help-seeking (counsellors, health centres, helplines)", "marks": 7}, {"point": "Conclusion", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'essay-writing'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 30,
    3240, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 B.Ed. Graduates Examination, Paper I (now Paper II) - English for B.Ed General Graduates", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'E3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'E3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Thought and content', 'Relevant, well-developed ideas with examples; answers the question.', 15.0, 1 from me_q where key = 'E3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Communicative competence and vocabulary', 'Clear organisation, coherence, apt and varied vocabulary.', 10.5, 2 from me_q where key = 'E3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Grammatical accuracy and variety', 'Accurate grammar, spelling, punctuation; varied sentences.', 4.5, 3 from me_q where key = 'E3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Read the story given below carefully and answer the questions that follow. Use your own words in your answers as far as possible.

City Girl

I am a city girl at heart. I''ve never milked a cow - never wanted to.

I was shocked when I attended my first "pig pickin" after my husband and I moved to North Carolina from Boston. I had to avert my eyes from the huge pig, skin and head still on, splayed open across an oil drum that had been sawed in half lengthwise and fitted with hinges so it opened and closed. This, I later learned, was called a "pig cooker." Part of the pig''s insides were chopped up in a pan beside it and referred to as "barbecue." Seeing all of this did not improve my appetite.

"Y''all in thuh country now, gul," the host told me happily, apparently thrilled to be the one to indoctrinate me into country living.

When, at 8 months pregnant, I volunteered to chaperone my son''s strawberry picking field trip, the other mothers looked at me strangely. I thought strawberries grew on tall bushes, not low to the ground. All that squatting sent me into early labour.

You should keep these incidents in mind in order to understand my attitude when I heard a "huge hurricane" was headed toward our town. I thought back to the snowstorms forecast during my days growing up in Philadelphia. The "20 inches" predicted by the weatherman never seemed to materialize.

The local newspaper ran a long checklist of things townspeople should get to prepare for the hurricane. My neighbour, Wayne, aware that I was new to town, made a point of giving me a copy of the list. I took a cursory glance and thought nothing more of it.

While my neighbours were running around taping their windows, buying fresh batteries, and prepping their generators, I was, quite literally, sitting in my glass house playing with the kids on the floor.

The rains started at 2 o''clock in the afternoon. To my amazement, this was exactly what the weatherman had predicted. These were no ordinary rains, either. From my glass living room, I could no longer see the front lawn or the trees. The rain was as thick as a woollen curtain. By nightfall, my husband''s car had begun to float out of the driveway. The water started insidiously creeping up our front steps, overturning potted plants and benches in its wake.

"This is unbelievable!" I yelled. I reached for the phone to dial Wayne. He had been born and raised in these parts; surely he would know what to do. "Wayne," I said worriedly into the receiver. "The water is coming up our front steps. It''s almost to our door!"

"Ours, too," he said, quite calmly, I thought, given the circumstances.

"What should I do?"

"Put out your sandbags. It will keep the water out as long as it doesn''t get too high."

"Sandbags?"

"You didn''t get any?" he asked in disbelief. "They were on the list."

No, I didn''t.

Question I (Questions 1-5). Choose the correct answer and write the letter, e.g. 16 (C). (5 x 1 = 5 marks)
1. What other title might fit this passage best?
(A) "An Urban Attitude" (B) "Learning about Hurricanes" (C) "Picking Strawberries" (D) "Snow Storms that Don''t Come"
2. What seems to be the author''s main purpose in the first four paragraphs of this passage?
(A) to let the reader know that the narrator went into early labour (B) to let the reader know that the narrator does not like barbecue (C) to let the reader know that the narrator is unfamiliar with country life (D) to let the reader know that the narrator wants to move back to Boston
3. "I had to avert my eyes from the huge pig, skin and head still on, splayed open across half of an oil drum that had been sawed in half lengthwise." Which of the following is the best way to rewrite the sentence while keeping its original meaning as used in the story?
(A) I had to open my eyes to the huge pig, skin and head on, splayed open across an oil drum that had been sawed in half lengthwise. (B) I had to direct my eyes towards the huge pig, ... (C) I had to turn my eyes away from the huge pig, ... (D) I had to fix my eyes upon the huge pig, ...
4. As used in the story, which is the best definition for materialize?
(A) to be false (B) to increase in size (C) to become actual or real (D) to be concerned with consumer goods
5. Which literary term best applies to the following quote: "Y''all in thuh country now, gul."
(A) yarn, meaning an improbable tale (B) trait, characterized as a habit or tendency in one''s personality (C) caprice, characterized as expressing fanciful or odd notions (D) vernacular, meaning the native language of people in a particular geographical area', '1 (A)  2 (C)  3 (C)  4 (C)  5 (D)
1: the whole story is about a city person''s attitude in the country (the hurricane is only one episode). 2: the pig roast, the host''s remark and the strawberry trip all show she does not know country ways. 3: ''avert'' = turn away. 4: the forecast snow never became real. 5: the host speaks in the local dialect (vernacular).', null, '[{"point": "1 (A)", "marks": 1}, {"point": "2 (C)", "marks": 1}, {"point": "3 (C)", "marks": 1}, {"point": "4 (C)", "marks": 1}, {"point": "5 (D)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 B.Ed. Graduates Examination, Paper I (now Paper II) - English for B.Ed General Graduates", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-2-bedgen2014-cp', 1, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'B0', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'B0' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Thought and content', 'Relevant, well-developed ideas with examples; answers the question.', 2.0, 1 from me_q where key = 'B0';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Communicative competence and vocabulary', 'Clear organisation, coherence, apt and varied vocabulary.', 2.0, 2 from me_q where key = 'B0';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Grammatical accuracy and variety', 'Accurate grammar, spelling, punctuation; varied sentences.', 1.0, 3 from me_q where key = 'B0';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question I (Questions 6-10), on the story "City Girl" above. Choose the correct answer and write the letter, e.g. 16 (C). (5 x 1 = 5 marks)
6. Which best describes the narrator''s attitude in this passage?
(A) disdainful of rural life (B) unaware of country ways (C) anxious to get back to Boston (D) wishful for her children to grow up in the city
7. As used in the middle of the story, which is the best antonym for cursory?
(A) angry and wilful (B) fast and intelligent (C) slow and deliberate (D) slow and superficial
8. What does it mean to literally do something?
(A) to think about doing something (B) to do something exactly as said (C) to do something and regret it later (D) to do something with a bad attitude
9. What message does the author convey by having the narrator wait out the storm in a glass room?
(A) It signifies how vulnerable she is. (B) It signifies the narrator''s non-traditional tastes. (C) It lets the reader know that she has not taped up her windows. (D) It lets the reader know she can see everything that''s going on.
10. Which best describes the use of "woollen curtain" in this passage?
(A) simile, meaning the direct comparison of two different things using "like" or "as" (B) comic relief, meaning it offers humour in a tense situation (C) personification, meaning something described as if it were human (D) satire, meaning it ridicules the weakness of an institution', '6 (B)  7 (C)  8 (B)  9 (A)  10 (A)
6: she is not scornful, just ignorant of country life (she did not know how strawberries grow or what sandbags were for). 7: ''cursory'' = quick and superficial, so the opposite is slow and deliberate (careful). 8: ''literally'' = in the exact sense of the words - she really was sitting in a glass house. 9: a glass house is the most exposed place in a storm - it shows how unprotected she is. 10: ''as thick as a woollen curtain'' compares rain and a curtain using ''as'' - a simile.', null, '[{"point": "6 (B)", "marks": 1}, {"point": "7 (C)", "marks": 1}, {"point": "8 (B)", "marks": 1}, {"point": "9 (A)", "marks": 1}, {"point": "10 (A)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 B.Ed. Graduates Examination, Paper I (now Paper II) - English for B.Ed General Graduates", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-2-bedgen2014-cp', 2, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'B1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'B1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Thought and content', 'Relevant, well-developed ideas with examples; answers the question.', 2.0, 1 from me_q where key = 'B1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Communicative competence and vocabulary', 'Clear organisation, coherence, apt and varied vocabulary.', 2.0, 2 from me_q where key = 'B1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Grammatical accuracy and variety', 'Accurate grammar, spelling, punctuation; varied sentences.', 1.0, 3 from me_q where key = 'B1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question I (Questions 11-15), on the story "City Girl" above. Choose the correct answer and write the letter, e.g. 16 (C). (5 x 1 = 5 marks)
11. If the story were to continue, what might reasonably happen next? I. Water might get into the house. II. The narrator might flee to Wayne''s house for safety. III. The narrator might drive back to the store to get sandbags.
(A) I only (B) I and II (C) II and III (D) I, II, and III
12. Which lesson does the narrator most likely learn during the hurricane?
(A) The early bird catches the worm. (B) Marry in haste and repent at leisure. (C) An ounce of prevention is worth a pound of cure. (D) Actions speak louder than words.
13. How might the narrator have been better able to deal with her immediate problem?
(A) She could have taped her windows. (B) She could have replaced the old batteries in her appliances. (C) She could have prepped her generator. (D) She could have purchased the items from the hurricane list.
14. "The water started insidiously creeping up our front steps, overturning potted plants and benches in its wake." As used in the passage, which of the following explanations best gives the meaning of the word "insidiously"?
(A) Creeping into the house slowly (B) Causing harm gradually (C) Causing a lot of water to flow (D) Slowly overturning things
15. "''Ours, too,'' he said, quite calmly, I thought, given the circumstances." The words "given the circumstances" as used in the passage refer to
(A) the condition of her mind (B) the state of the speaker (C) the condition of her house (D) the seriousness of the situation', '11 (A)  12 (C)  13 (D)  14 (B)  15 (D)
11: the water is at her door, so it may enter; Wayne''s house is flooding too and the car is floating away, so II and III are unlikely. 12: preparing in advance (the list) would have prevented the trouble. 13: her problem is water at the door - the sandbags on the list would have kept it out. 14: ''insidiously'' = in a stealthy way that does harm gradually. 15: he was calm considering how serious the flood was.', null, '[{"point": "11 (A)", "marks": 1}, {"point": "12 (C)", "marks": 1}, {"point": "13 (D)", "marks": 1}, {"point": "14 (B)", "marks": 1}, {"point": "15 (D)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 B.Ed. Graduates Examination, Paper I (now Paper II) - English for B.Ed General Graduates", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-2-bedgen2014-cp', 3, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'B2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'B2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Thought and content', 'Relevant, well-developed ideas with examples; answers the question.', 2.0, 1 from me_q where key = 'B2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Communicative competence and vocabulary', 'Clear organisation, coherence, apt and varied vocabulary.', 2.0, 2 from me_q where key = 'B2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Grammatical accuracy and variety', 'Accurate grammar, spelling, punctuation; varied sentences.', 1.0, 3 from me_q where key = 'B2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question II. 1. (a) Which do you like better, the country or the city? Why? (b) If you were the narrator, what would you have done differently? (5 marks)', '(a) I prefer the country. The air is clean, life is quieter and less expensive, people know and help one another, and children can grow up close to nature and our traditions. Cities offer more services and jobs, but they are crowded, noisy and polluted. (b) If I were the narrator I would have taken the warning seriously: read Wayne''s checklist carefully, bought sandbags, batteries and food, taped the windows and asked my experienced neighbours for advice instead of playing on the floor of a glass house.', null, '[{"point": "(a) Clear preference with two or three reasons (e.g. country: clean air, close community, nature; city: services, jobs, convenience)", "marks": 3}, {"point": "(b) Read the hurricane checklist carefully, bought sandbags and other items, taped windows, listened to Wayne/ the forecast, prepared to leave the glass house", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 B.Ed. Graduates Examination, Paper I (now Paper II) - English for B.Ed General Graduates", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-2-bedgen2014-cp', 4, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'B3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'B3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Thought and content', 'Relevant, well-developed ideas with examples; answers the question.', 2.0, 1 from me_q where key = 'B3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Communicative competence and vocabulary', 'Clear organisation, coherence, apt and varied vocabulary.', 2.0, 2 from me_q where key = 'B3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Grammatical accuracy and variety', 'Accurate grammar, spelling, punctuation; varied sentences.', 1.0, 3 from me_q where key = 'B3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question II. 2. What is the immediate problem of the narrator? How could she have prevented this problem? (2 + 3 marks) (5 marks)', 'Her immediate problem is that the flood water has risen up the front steps and is about to enter the house, and she has no sandbags to keep it out (her husband''s car is already floating away). She could have prevented it by taking the hurricane warning seriously instead of comparing it with the snowstorms that never came: reading the checklist that Wayne gave her, buying sandbags and the other listed items before the storm and placing the sandbags at the door in time.', null, '[{"point": "Problem: flood water rising up the front steps and about to enter the house (car already floating away)", "marks": 2}, {"point": "Prevention: take the hurricane warning seriously; read and follow the newspaper checklist Wayne gave her; get sandbags in advance and put them out", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 B.Ed. Graduates Examination, Paper I (now Paper II) - English for B.Ed General Graduates", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-2-bedgen2014-cp', 5, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'B4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'B4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Thought and content', 'Relevant, well-developed ideas with examples; answers the question.', 2.0, 1 from me_q where key = 'B4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Communicative competence and vocabulary', 'Clear organisation, coherence, apt and varied vocabulary.', 2.0, 2 from me_q where key = 'B4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Grammatical accuracy and variety', 'Accurate grammar, spelling, punctuation; varied sentences.', 1.0, 3 from me_q where key = 'B4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question II. 3. (a) Describe some aspects of country life as seen by the narrator. (b) What are the incidents in the passage that indicate the narrator''s unfamiliarity with country life? (2 + 3 marks) (5 marks)', '(a) To the narrator, country life means unfamiliar customs: a ''pig pickin'' where a whole pig is roasted on a ''pig cooker'' and called barbecue, hosts who speak a broad local dialect, school trips to pick strawberries, and neighbours who are friendly and helpful and take weather warnings seriously, preparing carefully for storms. (b) Her unfamiliarity shows when she has to look away from the roast pig and loses her appetite; when she thinks strawberries grow on tall bushes and the squatting sends her into early labour; when she only glances at the hurricane checklist and plays with the children while neighbours prepare; and when she does not even know what sandbags are for.', null, '[{"point": "(a) Country life as she sees it: pig pickin/ whole pig cooked on a ''pig cooker'' called barbecue; local dialect; strawberry-picking trips; close neighbours who help; people who take weather warnings seriously and prepare", "marks": 2}, {"point": "(b) Incidents: shocked by the pig roast and lost her appetite; thought strawberries grew on tall bushes and went into early labour from squatting; glanced at the hurricane list and ignored it; did not know about sandbags", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 B.Ed. Graduates Examination, Paper I (now Paper II) - English for B.Ed General Graduates", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-2-bedgen2014-cp', 6, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'B5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'B5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Thought and content', 'Relevant, well-developed ideas with examples; answers the question.', 2.0, 1 from me_q where key = 'B5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Communicative competence and vocabulary', 'Clear organisation, coherence, apt and varied vocabulary.', 2.0, 2 from me_q where key = 'B5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Grammatical accuracy and variety', 'Accurate grammar, spelling, punctuation; varied sentences.', 1.0, 3 from me_q where key = 'B5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question II. 4. If you were Wayne receiving the phone call from the narrator, what would your reply be? What practical advice would you give her for the rest of the night? (5 marks)', '"Don''t panic - we''ll get through this. I have a few extra sandbags; I''ll bring some over now. Meanwhile, roll towels and blankets against the bottom of the door, lift your valuables, papers and electrical things onto the table or upstairs, and switch off the electricity if water starts coming in. Keep the children with you, away from the glass windows, and keep a torch and your phone charged. If the water keeps rising, come over to our place or call the emergency services - don''t try to drive anywhere."', null, '[{"point": "Calm, kind reply - reassures her, no blaming", "marks": 1}, {"point": "Practical advice: block the door (towels, sandbags if he can share some), move valuables, documents and electrical items up high, switch off electricity if water enters", "marks": 2}, {"point": "Safety: keep the children together and away from glass, keep phone/ torch ready, move to a higher or safer place or to his house if possible, call emergency services if water rises", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 B.Ed. Graduates Examination, Paper I (now Paper II) - English for B.Ed General Graduates", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-2-bedgen2014-cp', 7, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'B6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'B6' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Thought and content', 'Relevant, well-developed ideas with examples; answers the question.', 2.0, 1 from me_q where key = 'B6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Communicative competence and vocabulary', 'Clear organisation, coherence, apt and varied vocabulary.', 2.0, 2 from me_q where key = 'B6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Grammatical accuracy and variety', 'Accurate grammar, spelling, punctuation; varied sentences.', 1.0, 3 from me_q where key = 'B6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose the most suitable answer to complete the sentence: It can be really dangerous when children play ______ the street.', null, '''In the street'' is the usual phrase for being in the roadway itself (children playing, cars passing).', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'grammar-and-language'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 B.Ed. Graduates Examination, Paper I (now Paper II) - English for B.Ed General Graduates", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C1-1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'C1-1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'in', true, 1), ('B', 'up', false, 2), ('C', 'at', false, 3), ('D', 'on', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C1-1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose the most suitable answer to complete the sentence: His parents don''t ______ what he does, but they can''t stop him.', null, '''Approve of'' = think something is good or acceptable; ''accuse'' takes ''someone of something'', and ''regret''/''realize'' take no ''of''.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'grammar-and-language'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 B.Ed. Graduates Examination, Paper I (now Paper II) - English for B.Ed General Graduates", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C1-2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'C1-2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'accuse of', false, 1), ('B', 'regret of', false, 2), ('C', 'approve of', true, 3), ('D', 'realize of', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C1-2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose the most suitable answer to complete the sentence: Dorji is away on holiday. He ______ to Nepal.', null, '''Has gone to'' = went and is still there (he is away); ''has been to'' = went and came back.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'grammar-and-language'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 B.Ed. Graduates Examination, Paper I (now Paper II) - English for B.Ed General Graduates", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C1-3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'C1-3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'is been', false, 1), ('B', 'is gone', false, 2), ('C', 'has gone', true, 3), ('D', 'has been', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C1-3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose the most suitable answer to complete the sentence: Dema doesn''t enjoy her work. She is ______ because she does the same thing every day.', null, '''Bored'' (-ed adjective) describes how a person feels; ''boring'' describes what causes the feeling; ''is felt bored'' is not English.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'grammar-and-language'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 B.Ed. Graduates Examination, Paper I (now Paper II) - English for B.Ed General Graduates", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C1-4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'C1-4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'has felt boring', false, 1), ('B', 'bored', true, 2), ('C', 'felt bored', false, 3), ('D', 'feeling boring', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C1-4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose the correct phrasal verb to complete the sentence: "The music is too loud. Please (turn it, put it) down."', null, '''Turn down'' = reduce the volume; ''put down'' = place on a surface.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'grammar-and-language'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 B.Ed. Graduates Examination, Paper I (now Paper II) - English for B.Ed General Graduates", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C2-2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'C2-2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'put it', false, 1), ('B', 'set it', false, 2), ('C', 'turn it', true, 3), ('D', 'take it', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C2-2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose the correct phrasal verb to complete the sentence: "Once he has signed the agreement, he won''t be able to back (out of, up of) the scheme."', null, '''Back out of'' = withdraw from an agreement or plan.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'grammar-and-language'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 B.Ed. Graduates Examination, Paper I (now Paper II) - English for B.Ed General Graduates", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C2-3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'C2-3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'out of', true, 1), ('B', 'off of', false, 2), ('C', 'up of', false, 3), ('D', 'down of', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C2-3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose the correct phrasal verb to complete the sentence: "She goes (in for, up for) yoga and spends half an hour every day standing on her head."', null, '''Go in for'' = take part in regularly, have as a hobby.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'grammar-and-language'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 B.Ed. Graduates Examination, Paper I (now Paper II) - English for B.Ed General Graduates", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C2-4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'C2-4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'up for', false, 1), ('B', 'off for', false, 2), ('C', 'out for', false, 3), ('D', 'in for', true, 4)) as v(label, body, ok, pos) where me_q.key = 'C2-4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose the correct phrasal verb to complete the sentence: "Unfortunately he was (grown up, brought up) to believe that money was the only thing that mattered."', null, '''Bring up'' = raise and educate a child; ''grow up'' is intransitive and has no passive.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'grammar-and-language'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 B.Ed. Graduates Examination, Paper I (now Paper II) - English for B.Ed General Graduates", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C2-5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'C2-5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'grown up', false, 1), ('B', 'held up', false, 2), ('C', 'taken up', false, 3), ('D', 'brought up', true, 4)) as v(label, body, ok, pos) where me_q.key = 'C2-5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In which sentence is the word ''kill'' used correctly as a noun?', null, 'In (A) ''kill'' follows ''its'' and names the animal killed - a noun; in the others it is a verb.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'grammar-and-language'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 B.Ed. Graduates Examination, Paper I (now Paper II) - English for B.Ed General Graduates", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C3-1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'C3-1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The lion stood guard over its kill.', true, 1), ('B', 'Farmers kill weeds with a hoe.', false, 2), ('C', 'They tried to kill time at the airport.', false, 3), ('D', 'Too much sugar can kill your appetite.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C3-1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In which sentence is the word ''contract'' used correctly as a verb?', null, 'In (B) ''contract'' (stress on the second syllable) is the verb, meaning to become smaller; elsewhere it is the noun (an agreement).', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'grammar-and-language'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 B.Ed. Graduates Examination, Paper I (now Paper II) - English for B.Ed General Graduates", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C3-2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'C3-2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'She read the contract carefully.', false, 1), ('B', 'Metals contract when they are cooled.', true, 2), ('C', 'The workers signed a new contract.', false, 3), ('D', 'The contract was valid for two years.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C3-2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In which sentence is the word ''beauty'' used correctly in its adjective form?', null, 'The adjective form of ''beauty'' is ''beautiful''; ''beautify'' is a verb, ''beautifully'' an adverb and ''beauty'' a noun.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'grammar-and-language'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 B.Ed. Graduates Examination, Paper I (now Paper II) - English for B.Ed General Graduates", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C3-3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'C3-3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Paro is a valley of great beauty.', false, 1), ('B', 'The villagers worked to beautify the temple.', false, 2), ('C', 'Bumthang is a beautiful valley.', true, 3), ('D', 'The dancers moved beautifully.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C3-3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In which sentence is the word ''friendly'' used correctly in its noun form?', null, '''Friendliness'' is the noun formed from the adjective ''friendly''; ''befriend'' is a verb and ''friendly'' stays an adjective in (B) and (D).', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'grammar-and-language'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 B.Ed. Graduates Examination, Paper I (now Paper II) - English for B.Ed General Graduates", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C3-4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'C3-4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'He tried to befriend the lonely boy.', false, 1), ('B', 'They greeted us in a friendly way.', false, 2), ('C', 'The villagers were friendly to the visitors.', false, 3), ('D', 'Her friendliness made the new students feel welcome.', true, 4)) as v(label, body, ok, pos) where me_q.key = 'C3-4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In which sentence is the word ''match'' used correctly as a verb?', null, 'In (C) ''match'' is the verb (to go well together); in the others it is a noun (a game, a stick for fire).', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'grammar-and-language'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 B.Ed. Graduates Examination, Paper I (now Paper II) - English for B.Ed General Graduates", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C3-5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'C3-5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'He struck a match to light the lamp.', false, 1), ('B', 'Her gho and kira colours match well.', true, 2), ('C', 'The match was postponed.', false, 3), ('D', 'We watched the football match on TV.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C3-5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'descriptive', 'Given below is an extract of approximately 375 words. Read it carefully and write a précis in not more than 100 words (about one third of the extract): in one paragraph, including the main points, with a short title. (20 marks)

The work which Gandhiji had taken up was not only the achievement of political freedom but also the establishment of a social order based on truth and non-violence, unity and peace, equality and universal brotherhood and maximum freedom for all. The unfinished part of his experiment was perhaps even more difficult to achieve than the achievement of political freedom. In the political struggle the fight was against a foreign power and all one could do was either join it or wish it success and give it their moral support. In establishing a social order of the pattern there was a likely possibility of a conflict arising between groups and classes of our own people. Experience shows that man values his possessions even more than his life because in the former he sees the means for perpetuation and survival of his descendants even after his body is reduced to ashes. A new order cannot be established without changing the mind and attitude of men, for at some stage or the other, the ''haves'' have to yield place to the ''have-nots'' to achieve a kind of egalitarian society.

The root cause of class conflict is possessiveness or the acquisitive instinct. So long as the ideal that is to be achieved is one of securing maximum material satisfaction, possessiveness is neither suppressed nor eliminated but grows on what it feeds.

If egalitarianism is to endure, it has to be based not on the possession of the maximum material goods by a few or by all but on voluntary enlightened renunciation of those goods, which cannot be shared by others or can be enjoyed only at the expense of others. This calls for substitution of spiritual values for purely material ones. Mahatma Gandhi has shown us how the acquisitive instinct inherent in man could be transmuted by the idea of trusteeship by those who ''have'' for the benefit of all those who ''have not'', so that instead of leading to exploitation and conflict - it would become a means and incentive for the amelioration and progress of society respectively.', 'Title: Gandhi''s Unfinished Task
Gandhi sought not only political freedom but a just social order of equality and brotherhood. This task is harder, since it may set our own classes against each other: people value property above life, so the rich must change their attitude and yield to the poor. Class conflict springs from possessiveness, which grows while material satisfaction remains the goal. Lasting equality therefore needs voluntary renunciation and spiritual values. Gandhi''s trusteeship, in which the wealthy hold riches for everyone''s good, turns greed into a force for social progress. (about 90 words)', null, '[{"point": "Suitable short title", "marks": 2}, {"point": "Gandhi''s aim was not only political freedom but a just social order (truth, non-violence, equality, brotherhood, freedom); this unfinished task is harder, as it may set our own classes against each other", "marks": 5}, {"point": "People value possessions above life; a new order needs a change of attitude, with the ''haves'' giving way to the ''have-nots''; possessiveness (acquisitive instinct) is the root of class conflict and grows with material goals", "marks": 5}, {"point": "Lasting equality needs voluntary renunciation and spiritual in place of material values; Gandhi''s trusteeship turns acquisitiveness into a means for the progress of society", "marks": 4}, {"point": "One paragraph, own words, within 100 words, correct language", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'precis-writing'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 B.Ed. Graduates Examination, Paper I (now Paper II) - English for B.Ed General Graduates", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'D1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'D1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Thought and content', 'Relevant, well-developed ideas with examples; answers the question.', 10.0, 1 from me_q where key = 'D1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Communicative competence and vocabulary', 'Clear organisation, coherence, apt and varied vocabulary.', 7.0, 2 from me_q where key = 'D1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Grammatical accuracy and variety', 'Accurate grammar, spelling, punctuation; varied sentences.', 3.0, 3 from me_q where key = 'D1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose the most suitable answer to complete the sentence: Pema is senior ______ me by two years.', null, 'Comparative adjectives from Latin (senior, junior, superior, inferior, prior) take ''to'', not ''than''.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'grammar-and-language'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2014, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'CN1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'to', true, 1), ('B', 'than', false, 2), ('C', 'over', false, 3), ('D', 'from', false, 4)) as v(label, body, ok, pos) where me_q.key = 'CN1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose the correct phrasal verb to complete the sentence: "The football match was (called off, called up) because of the heavy rain."', null, '''Call off'' = cancel; ''call up'' = telephone or summon for service; ''call on'' = visit; ''call out'' = shout or criticise.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'grammar-and-language'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (General Graduates, English): BCSE 2014, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'CN2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'called up', false, 1), ('B', 'called off', true, 2), ('C', 'called out', false, 3), ('D', 'called on', false, 4)) as v(label, body, ok, pos) where me_q.key = 'CN2';
commit;
