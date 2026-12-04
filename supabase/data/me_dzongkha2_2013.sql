-- ME Paper II (Dzongkha category): BCSE 2013, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language-current-affairs'), 'comprehension', 'Comprehension' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language-current-affairs'), 'current-affairs-bhutan', 'Current affairs: Bhutan' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language-current-affairs'), 'current-affairs-art-and-literature', 'Current affairs: art and literature' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language-current-affairs'), 'current-affairs-economy', 'Current affairs: economy' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language-current-affairs'), 'current-affairs-international-organisations', 'Current affairs: international organisations' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language-current-affairs'), 'current-affairs-science', 'Current affairs: science' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language-current-affairs'), 'current-affairs-world', 'Current affairs: world' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language-current-affairs'), 'essay-governance', 'Essay: governance' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language-current-affairs'), 'essay-social-issues', 'Essay: social issues' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language-current-affairs'), 'letter-writing-formal-letters', 'Letter writing: formal letters' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language-current-affairs'), 'letter-writing-informal-letters', 'Letter writing: informal letters' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'english-language-current-affairs'), 'translation-dzongkha-to-english', 'Translation: Dzongkha to English' on conflict (subject_id, slug) do nothing;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'essay', 'Write an essay of 300-350 words on the following topic.
(You will be awarded marks for your knowledge on the subject, analytical ability, orderly and coherent presentation of ideas, appropriate use of style, and accuracy of spelling, punctuation and grammar.)

Recently a Bhutanese woman was detained by the Thai Police for a certain drug-related issue. Do you think that the woman was desperate for money or do you think she was just greedy and wanted more money out of this illegal drug business? Give your opinions and state your own reasons for people getting into such dangerous transactions. (25 marks)', 'Introduction: The arrest of a Bhutanese woman by the Thai police on a drug-related charge shocked many of us. Was she desperate or simply greedy? We do not know her personal story, but in my view most people who carry drugs act from a mixture of need and the lure of easy money, and many are used by criminals who are far greedier than they are.
Desperation: Some people take such risks because they are poor, in debt or unemployed. A single mother with children to feed, or a young person who cannot find work, may agree to carry a parcel when promised more money than a year''s salary. Drug gangs deliberately look for such vulnerable people and often lie to them about what they are carrying.
Greed and other reasons: Others are not desperate at all. They want expensive phones, cars and clothes quickly, and see friends living a rich life. Peer pressure, addiction to drugs or gambling, and ignorance of how harsh drug laws are abroad - some countries punish trafficking with life imprisonment or death - also lead people into these deals.
Consequences: Whatever the reason, the price is terrible: years in a foreign prison, separation from family, shame for relatives and damage to Bhutan''s good name.
Prevention: Bhutanese travelling abroad must be warned never to carry parcels for strangers. Creating jobs, helping families in debt, treating addiction and teaching young people about the law and about values such as contentment would reduce both desperation and greed.
Conclusion: The woman may have been desperate, greedy or deceived. Our task is not only to judge her, but to make sure that fewer Bhutanese are tempted or tricked into such dangerous transactions.', null, '[{"point": "Introduction: the case and a clear stand (desperation, greed or both)", "marks": 4}, {"point": "Reasons of need: poverty, debt, unemployment, family responsibilities, being tricked or used as a courier", "marks": 6}, {"point": "Reasons of greed/ other: easy money, consumerism and peer pressure, addiction, ignorance of the law and the risks, criminal networks targeting the vulnerable", "marks": 6}, {"point": "Consequences and prevention: long prison terms abroad, shame to family and nation; awareness, jobs, caution with strangers'' parcels, support services", "marks": 6}, {"point": "Conclusion; organisation, style and accuracy", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'essay-social-issues'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 25,
    2700, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["''Recently'' refers to a 2013 news case; the essay asks for opinions and reasons, which remain valid."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Dzongkha category, Paper II", "year": 2013, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'E1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'E1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and analysis', 'Relevant, well-developed points that answer exactly what is asked.', 10.0, 1 from me_q where key = 'E1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Orderly, coherent presentation; correct format for letters; paragraphs.', 6.0, 2 from me_q where key = 'E1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language accuracy', 'Grammar, spelling, punctuation and appropriate vocabulary.', 9.0, 3 from me_q where key = 'E1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'essay', 'Write an essay of 300-350 words on the following topic.
(You will be awarded marks for your knowledge on the subject, analytical ability, orderly and coherent presentation of ideas, appropriate use of style, and accuracy of spelling, punctuation and grammar.)

Domestic violence is something that most Bhutanese men consider a normal "family matter". What are your personal views on domestic violence in Bhutan? (25 marks)', 'Introduction: Domestic violence means any physical, sexual, emotional or economic abuse by one family member against another. Many Bhutanese, especially men, still say it is a "family matter" that outsiders should not touch. In my view this belief is wrong and dangerous: domestic violence is a crime and a concern for the whole society.
Why it is hidden: In our culture, family problems are kept within the home to protect the family''s name. Many women depend on their husbands for money and fear losing their children or home if they complain. Alcohol often triggers violence, and some people wrongly think a husband has the right to "discipline" his wife. Victims may not know where to go for help.
Effects: The violence causes injuries, depression and sometimes death. Children who grow up watching it are frightened, do poorly in school and may repeat the pattern as adults. Families break up, and the community loses productive members. A society that calls itself happy cannot ignore suffering inside homes.
What should be done: Bhutan''s Domestic Violence Prevention Act of 2013 makes clear that it is an offence. Victims can turn to the police, the National Commission for Women and Children and RENEW, which offer protection, shelter and counselling. Still, more is needed: awareness in every gewog, training for local leaders, controlling alcohol abuse, and above all, men speaking out against violence. Schools should teach respect and peaceful ways of solving conflicts.
Conclusion: What happens behind closed doors affects us all. Domestic violence is never a normal family matter; it is a violation of human dignity that families, communities and the state must stop together.', null, '[{"point": "Introduction: what domestic violence is (physical, emotional, sexual, economic) and a clear personal view (it is a crime and a public concern, not a private matter)", "marks": 4}, {"point": "Why it is treated as a ''family matter'': tradition, shame, economic dependence of women, alcohol, fear, lack of awareness", "marks": 6}, {"point": "Effects on victims, children and society", "marks": 5}, {"point": "What is being/ should be done: Domestic Violence Prevention Act 2013, police and NCWC, RENEW, counselling, community and men''s role, alcohol control, education", "marks": 7}, {"point": "Conclusion; organisation, style and accuracy", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'essay-social-issues'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 25,
    2700, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Dzongkha category, Paper II", "year": 2013, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'E2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'E2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and analysis', 'Relevant, well-developed points that answer exactly what is asked.', 10.0, 1 from me_q where key = 'E2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Orderly, coherent presentation; correct format for letters; paragraphs.', 6.0, 2 from me_q where key = 'E2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language accuracy', 'Grammar, spelling, punctuation and appropriate vocabulary.', 9.0, 3 from me_q where key = 'E2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'Write a letter of at least 150 words on the following situation. Marks will be awarded for correct layout, appropriate language and content.

Imagine you are sitting under a tree, and as the cool breeze brushes your face and you relax, you start missing your parents so much that you decide to write a letter to them immediately. Do so, stating your feelings of the moment. (20 marks)', 'Sherubtse College
Kanglung, Trashigang
14 October 2013

Dear Apa and Ama,

I am writing this letter sitting under the big walnut tree behind our college library. A cool breeze is blowing from the hills, the leaves are rustling, and for the first time in weeks I feel completely relaxed. And suddenly I miss you both so much that I cannot wait to write.

The breeze reminds me of evenings at home, when we sat outside after the day''s work in the fields and Apa told stories while Ama served hot tea and zaw. I remember how you both woke up before dawn so that I could go to school with a full stomach and clean clothes. Only now, living far away, do I understand how much you gave up for me.

I am well and studying hard. My examinations start next month, and I am trying my best so that your sacrifices are not wasted.

Please take care of your health. Apa, do not carry heavy loads, and Ama, do take your medicine regularly. I will come home as soon as the semester ends.

With all my love,
Your loving son,
Dorji', null, '[{"point": "Informal letter layout (address, date, salutation to parents, closing)", "marks": 4}, {"point": "Setting described: under the tree, the breeze, the moment that brought them to mind", "marks": 4}, {"point": "Feelings expressed sincerely: missing them, memories, gratitude for their love and sacrifices", "marks": 8}, {"point": "Personal news, care for their health, promise to visit; warm tone; at least 150 words", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'letter-writing-informal-letters'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Dzongkha category, Paper II", "year": 2013, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'L1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'L1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and analysis', 'Relevant, well-developed points that answer exactly what is asked.', 8.0, 1 from me_q where key = 'L1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Orderly, coherent presentation; correct format for letters; paragraphs.', 5.0, 2 from me_q where key = 'L1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language accuracy', 'Grammar, spelling, punctuation and appropriate vocabulary.', 7.0, 3 from me_q where key = 'L1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'Write a letter of at least 150 words on the following situation. Marks will be awarded for correct layout, appropriate language and content.

You are a Dzongkha language teacher at Yotongla Higher Secondary School in Mongar. One day you discover that one particular way of teaching helps students to pick up Dzongkha very fast, so you decide to share this good news with the Secretary of the Dzongkha Development Commission in Thimphu. Write a letter describing your method of teaching and the joy you have in sharing this good news with the Secretary. (20 marks)', 'Tashi Dema
Dzongkha Teacher
Yotongla Higher Secondary School
Mongar
20 October 2013

The Secretary
Dzongkha Development Commission
Thimphu

Subject: Sharing an effective method of teaching Dzongkha

Respected Dasho,

It gives me great joy to share with you a teaching method that has helped my students learn Dzongkha much faster.

Many of my students speak Sharchopkha at home and find Dzongkha difficult. This year I began teaching through stories and role play. Each week, students listen to a short folk story in Dzongkha, learn ten new words from it with pictures, and then act out the story in small groups. They also keep a "word diary" and must use three new words every day in conversation with friends and teachers.

The results have surprised me. Within three months, students who hardly spoke Dzongkha now take part in dramas, their written answers have improved, and their test scores rose by about 15 percent. Most importantly, they now enjoy the language and are proud to speak it.

I would be honoured to share my lesson plans or to demonstrate the method at a workshop if the Commission finds it useful for other schools.

Thank you for your time and for your tireless work for our national language.

Yours sincerely,
(Signature)
Tashi Dema', null, '[{"point": "Formal letter layout with subject line", "marks": 4}, {"point": "The teaching method described clearly (steps, materials, how students take part)", "marks": 7}, {"point": "Evidence that it works (results, students'' interest)", "marks": 4}, {"point": "Joy in sharing; offer to demonstrate/ share materials; respectful tone; at least 150 words", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'letter-writing-formal-letters'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Dzongkha category, Paper II", "year": 2013, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'L2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'L2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and analysis', 'Relevant, well-developed points that answer exactly what is asked.', 8.0, 1 from me_q where key = 'L2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Orderly, coherent presentation; correct format for letters; paragraphs.', 5.0, 2 from me_q where key = 'L2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language accuracy', 'Grammar, spelling, punctuation and appropriate vocabulary.', 7.0, 3 from me_q where key = 'L2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Read the passage below and then answer ALL the questions that follow.
(Marks will be awarded for your ability to understand, analyze and express thoughts clearly)

The passage is adapted from ''The End of Overeating'' by David Kessler (2009).

Years of research had educated me about how sugar, fat, and salt change the brain. I understood some of the parallels between hyper-palatable foods and drugs of abuse, and about the links among sensory stimulation, cues, and memory. I''d met enough people like Rinzin and Meto to understand how even the thought of food could cause them to lose control.

But I wasn''t fully prepared for the discoveries I made about irresistibility and whoosh, the Monster Thick burger and Baked! Cheetos Flamin'' Hot, about indulgence and purple cows. Without necessarily understanding the underlying science, the food industry has discovered what sells.

I was sitting at Karma''s Grill & Bar in Paro, near the Paro International Airport, waiting for a late-night flight. At a nearby table a couple in their early forties was deep into a meal. The woman was overweight, with about 180 pounds on her five-foot-four-inch frame. The egg rolls she had ordered were listed as a starter course, but the enormous platter in front of her had been heaped with food. The dish was described on the menu as "smoked chicken, black beans, corn, jalapeño Jack cheese, red peppers, and spinach wrapped inside a crispy flour tortilla," and it was served with a creamy avocado-ranch dipping sauce. Despite its name, the dish looked more like the packed lunch of a rich Paro family at Tsechu time than an egg roll, an only-in-Bhutan fusion approach.

I watched as the woman attacked her food with vigor and speed. She held the egg roll in one hand, dunked it into the sauce, and brought it to her mouth while using the fork in her other hand to scoop up more sauce. Occasionally she reached over and speared some of her companion''s French fries. The woman ate steadily, working her way around the plate with scant pause for conversation or rest. When she finally paused, only a little lettuce was left.

Had she known someone was watching her, I''m sure she would have eaten differently. Had she been asked to describe what she had just eaten, she probably would have substantially underestimated her consumption. And she would probably have been surprised to learn what the ingredients in her meal really were.

The woman might have been interested in how my industry source, who had called sugar, fat, and salt the three points of the compass, described her entree. Deep-frying the tortilla drives down its water content from 40 percent to about 5 percent and replaces the rest with fat. "The tortilla is really going to absorb a lot of fat," he said. "It looks like an egg roll is supposed to look, which is crispy and brown on the outside."

The food consultant read through other ingredients on the label, keeping up a running commentary as he did. "Cooked white meat chicken, binder added, smoke flavor. People like smoky flavor - it''s the caveman in them."

"There''s green stuff in there," he said, noting the spinach. "That makes me feel like I''m eating something healthy."

"Shredded Monterey Jack cheese.... The increase in per-capita consumption of cheese is off the chart."

The hot peppers, he said, "add a little spice, but not too much to kill everything else off." He believed the chicken had been chopped and formed much like a meat loaf, with binders added, which makes those calories easy to swallow. Ingredients that hold moisture, including autolyzed yeast extract, sodium phosphate, and soy protein concentrate, further soften the food. I noticed that salt appeared eight times on the label and that sweeteners were there five times, in the form of corn-syrup solids, molasses, honey, brown sugar, and sugar.

"This is highly processed?" I asked. "Absolutely, yes. All of this has been processed such that you can wolf it down fast...chopped up and made ultra palatable.... very appealing looking, very high pleasure in the food, very high caloric density. Rules out all that stuff you have to chew."

By eliminating the need to chew, modern food processing techniques allow us to eat faster. "When you''re eating these things, you''ve had 500, 600, 800, 900 calories before you know it," said the consultant. "Literally before you know it." Refined food simply melts in the mouth.

Question A (5 x 1 = 5 marks)
Answer the following questions by writing the correct option against each question number, for example 6 (a).
1. It can be inferred from the author''s description of the woman eating that
a) the woman prefers to eat at Karma''s Grill & Bar and not at other restaurants.  b) the woman truly enjoys the foods that she chooses to eat.  c) the woman''s efficiency at cleaning her plate adds to her dining experience.  d) the author is disgusted by the woman''s consumption.
2. According to the food consultant, deep-frying the tortilla
a) adds sugar and salt to it.  b) lowers its water content from about 40 percent to about 5 percent and replaces the rest with fat.  c) makes it healthier and easier to digest.  d) keeps its water but makes it crispy and brown.
3. The following are all ingredients in the egg rolls, EXCEPT
a) salt  b) binders  c) dark meat chicken  d) spinach
4. Which of the following statements best describes the main idea of the passage?
a) If you eat too much food too quickly, you will gain weight and become unhealthy.  b) Refined food is irresistible and easy to eat, and this masks how unhealthy it is.  c) Karma''s Grill & Bar is one of the restaurants in Bhutan serving unhealthy food to consumers today.  d) Food consultants and authors are making Americans aware of their unhealthy eating habits.
5. In the passage, the word "vigor" most nearly means
a) pleasure  b) flamboyance  c) lethargy  d) energy', '1 (b)  2 (b)  3 (c)  4 (b)  5 (d)
1: she "attacked her food with vigor and speed", even took her companion''s fries and left only lettuce - she clearly enjoys this food; nothing suggests a preference for one restaurant or the author''s disgust.
2: "Deep-frying the tortilla drives down its water content from 40 percent to about 5 percent and replaces the rest with fat."
3: the label says "cooked white meat chicken", not dark meat; salt, binders and spinach are all listed.
4: the whole passage shows how processing makes food tasty and quick to eat while hiding its fat, salt, sugar and calories.
5: vigor = energy, force.', null, '[{"point": "1 (b)", "marks": 1}, {"point": "2 (b)", "marks": 1}, {"point": "3 (c)", "marks": 1}, {"point": "4 (b)", "marks": 1}, {"point": "5 (d)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Item 2 is new: the real item 2 had two defensible answers."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Dzongkha category, Paper II", "year": 2013, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, 'me-dzongkha-2-2013b1-s3-cp', 1, null, null, null, null)
  returning id
)
insert into me_q select 'S3A', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'S3A' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and analysis', 'Relevant, well-developed points that answer exactly what is asked.', 2.0, 1 from me_q where key = 'S3A';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Orderly, coherent presentation; correct format for letters; paragraphs.', 1.0, 2 from me_q where key = 'S3A';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language accuracy', 'Grammar, spelling, punctuation and appropriate vocabulary.', 2.0, 3 from me_q where key = 'S3A';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question B (5 marks)
What may be some disadvantages of eating deep-fried food?', 'Deep-fried food soaks up a great deal of oil. As the passage explains, frying the tortilla drives its water content down from 40 percent to about 5 percent and replaces the rest with fat, so a small portion carries a large number of calories. Because fried food is crispy, tasty and easy to swallow, people eat more of it than they realise.
Eating it often can lead to weight gain and obesity, raise cholesterol and blood pressure, and increase the risk of heart disease, stroke and type 2 diabetes. Oil that is heated again and again forms harmful compounds, and greasy food can also cause indigestion and acidity. It usually replaces healthier foods such as vegetables, fruit and whole grains.', null, '[{"point": "From the passage: deep-frying replaces water with fat, so the food absorbs a lot of fat and becomes very high in calories, easy to overeat", "marks": 2}, {"point": "Health effects (any three): weight gain/ obesity, heart disease and high cholesterol, high blood pressure, diabetes, digestive problems, harmful compounds from reused oil", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Dzongkha category, Paper II", "year": 2013, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, 'me-dzongkha-2-2013b1-s3-cp', 2, null, null, null, null)
  returning id
)
insert into me_q select 'S3B', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'S3B' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and analysis', 'Relevant, well-developed points that answer exactly what is asked.', 2.0, 1 from me_q where key = 'S3B';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Orderly, coherent presentation; correct format for letters; paragraphs.', 1.0, 2 from me_q where key = 'S3B';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language accuracy', 'Grammar, spelling, punctuation and appropriate vocabulary.', 2.0, 3 from me_q where key = 'S3B';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question C (5 marks)
"...because refined food is irresistible and easy to eat, it masks how unhealthy it is, leaving people unaware of the poor food choices they''re making." 
With reference to the above sentence and the passage, what makes refined food "irresistible and easy to eat"?', 'Refined food is irresistible because it is designed for maximum pleasure. The food industry combines sugar, fat and salt - which the consultant calls "the three points of the compass" - and adds flavours people love, such as smoke ("the caveman in them"), cheese and just enough spice. In the egg rolls, salt appeared eight times on the label and sweeteners five times. The food is also made to look appealing: crispy and brown, like an egg roll is "supposed to look".
It is easy to eat because it is highly processed. The chicken is chopped and formed with binders, and moisture-holding ingredients soften everything, so there is almost nothing to chew. Such food "simply melts in the mouth" and can be "wolfed down fast".', null, '[{"point": "Irresistible: carefully combined sugar, fat and salt (''the three points of the compass''), smoky flavour, a little spice, cheese - very high pleasure; appealing look (crispy, brown)", "marks": 3}, {"point": "Easy to eat: chopped, formed and softened (binders, moisture-holding ingredients) so it needs little chewing and ''melts in the mouth''; can be wolfed down fast", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Dzongkha category, Paper II", "year": 2013, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, 'me-dzongkha-2-2013b1-s3-cp', 3, null, null, null, null)
  returning id
)
insert into me_q select 'S3C', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'S3C' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and analysis', 'Relevant, well-developed points that answer exactly what is asked.', 2.0, 1 from me_q where key = 'S3C';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Orderly, coherent presentation; correct format for letters; paragraphs.', 1.0, 2 from me_q where key = 'S3C';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language accuracy', 'Grammar, spelling, punctuation and appropriate vocabulary.', 2.0, 3 from me_q where key = 'S3C';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question D (5 marks)
"...because refined food is irresistible and easy to eat, it masks how unhealthy it is, leaving people unaware of the poor food choices they''re making." 
How does refined food mask its unhealthy quality and leave people unaware of the poor food choices they are making?', 'Refined food hides how unhealthy it is in several ways. First, its harmful parts are invisible: the fat soaked into the fried tortilla, the salt and sugar listed many times under different names, and the binders and additives are not seen by the eater, and the woman would have been "surprised to learn what the ingredients in her meal really were".
Second, it often contains something that looks healthy, such as spinach, chicken or vegetables. As the consultant said, the "green stuff" makes people feel they are eating something healthy.
Third, because processing removes the need to chew, the food is eaten very quickly; a person can swallow 500 to 900 calories "before you know it". The body has no time to feel full, and people, like the woman, underestimate how much they have eaten. So they keep making poor food choices without realising it.', null, '[{"point": "Hidden ingredients: fat absorbed by frying, many forms of salt and sugar, binders and additives that eaters do not see or know about", "marks": 2}, {"point": "Healthy-looking features (spinach - ''green stuff'', chicken, vegetables) give a false sense of eating well", "marks": 1}, {"point": "Speed: no chewing, so hundreds of calories are eaten ''before you know it''; people underestimate how much they ate (the woman)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Dzongkha category, Paper II", "year": 2013, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, 'me-dzongkha-2-2013b1-s3-cp', 4, null, null, null, null)
  returning id
)
insert into me_q select 'S3D', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'S3D' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and analysis', 'Relevant, well-developed points that answer exactly what is asked.', 2.0, 1 from me_q where key = 'S3D';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Orderly, coherent presentation; correct format for letters; paragraphs.', 1.0, 2 from me_q where key = 'S3D';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language accuracy', 'Grammar, spelling, punctuation and appropriate vocabulary.', 2.0, 3 from me_q where key = 'S3D';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'translation', 'Read the following passage carefully and translate it into English.
(Marks will be awarded for clarity in expression, accuracy in translation, and correctness of spelling, grammar and punctuation) (25 marks)

རྒྱ་གར་ལུ་ མཐར་འཁྱོལ་ཅན་གྱི་གཟིགས་སྐོར།

བློན་ཆེན་ཚེ་རིང་སྟོབས་རྒྱས་ཀྱིས་ ཕྱིའི་རྒྱལ་ཁབ་ཚུ་གི་གྲས་ལས་ དང་པ་ར་ རྒྱ་གར་ལུ་ གཟིགས་སྐོར་གནང་མི་དེ་ མཐར་འཁྱོལ་བྱུང་ཡི་ཟེར་ ཁ་ཙ་ ཕྱི་འབྲེལ་བློན་པོ་ རིག་འཛིན་རྡོ་རྗེ་གིས་ ཁ་ཙ་ སྤ་རོ་གནམ་གྲུ་ཐང་ནང་ ལོག་ཕེབས་ད་ བཤད་པ་ཨིན་པས། ད་ལྟོའི་ གཞུང་གསརཔ་གིས་ གཞུང་སྐྱོང་ནི་ འགོ་བཙུགསཔ་ཅིག་ དང་པ་ར་ ལོ་ལྔའི་འཆར་གཞི་༡༡ པ་ལག་ལེན་འཐབ་ནི་གི་དོན་ལུ་ མ་དངུལ་འཚོལ་ནི་གི་ འགན་ཁུར་འབག་ནི་ལུ་ གཙོ་རིམ་བཟུང་ཡི་ཟེར་ བློན་པོ་རིག་འཛིན་རྡོ་རྗེ་གིས་ བཤད་པའི་ཁར་ རྒྱ་གར་ལུ་ གཟིགས་སྐོར་འབད་མིའི་ དམིགས་ཡུལ་གཙོ་བོ་ར་ ད་ལྟོ་ཡོད་མི་ རྒྱ་འབྲུག་རྒྱལ་ཁབ་གཉིས་ཀྱི་ མཐུན་འབྲེལ་དམ་ཟབ་བཟོ་ནི་དང་ གཉིས་པ་འབདཝ་ད་ འཆར་གཞི་༡༡ པ་ལག་ལེན་གྱི་དོན་ལུ་ མ་དངུལ་ཚུ་ འཚོལ་སྒྲུབ་འབད་ནི་དེ་ཨིནམ་ལས་ དམིགས་ཡུལ་གཉིས་ཆ་ར་ ཧིལ་བུ་སྦེ་ གྲུབ་ཚུགས་ཅི་ཟེར་ སླབ་ཨིན་པས། ཕྱི་འབྲེལ་བློན་པོ་གིས་ འབད་བ་ཅིན་ གཟིགས་སྐོར་ལས་རིམ་དེ་ དོན་སྙིང་ཅན་དང་ མཐར་འཁྱོལ་བྱུང་མི་དེ་ཡང་ མི་དབང་མངའ་བདག་རིན་པོ་ཆེ་མཆོག་གི་ སྐུ་བསོད་དཔལ་ཐང་དང་ འབྲུག་པའི་མི་སེར་གྱི་ སྨོན་འདུན་དང་རེ་འདོད་ དེ་ལས་ ཞི་གཡོགཔ་ཚུ་གི་ རྒྱབ་སྐྱོར་ལུ་བརྟེན་ཨིན་ཟེར་ ཨིན་པས། དམིགས་ཡུལ་དེ་ཚུ་ གྲུབ་ཚུགས་མི་དེ་ རྒྱ་གར་གཞུང་གི་ ཁ་ཐུག་ལས་ འབྲུག་གི་ལོ་ལྔའི་འཆར་གཞི་༡༡ པ་ལག་ལེན་གྱི་དོན་ལུ་ མ་དངུལ་གྲོགས་རམ་དང་ རྒྱབ་སྐྱོར་ཧིལ་བུ་ཡོད་པའི་ ཁས་ལེན་འབད་ནི་དེ་གིས་ཨིན་ཟེར་ བློན་པོ་རིག་འཛིན་རྡོ་རྗེ་གིས་ སླབ་ཨིན་པས།
རྒྱ་གར་གྱི་སྲིད་བློན་ ཌོག་ཏར་སྨན་མོ་ཧན་སིང་གི་ མགྲོན་བརྡ་ཐོག་ལུ་ བློན་ཆེན་ཚེ་རིང་སྟོབས་རྒྱས་ཀྱིས་ རྒྱ་གར་ལུ་ ཉིན་གྲངས་༦ གི་རིང་ གཞུང་དོན་གཟིགས་སྐོར་གནང་སྟེ་ ཁ་ཙ་ རྒྱལ་ས་ལྟེ་བ་ལུ་ ལོག་ཕེབས་ཅི། གཟིགས་སྐོར་གྱི་སྐབས་ལུ་ རྒྱ་གཞུང་གིས་ འབྲུག་གི་འཆར་གཞི་༡༡ པའི་དོན་ལུ་ མ་དངུལ་གྲོགས་རམ་ རུ་པི་དུང་ཕྱུར་༤༥ དང་ དཔལ་འབྱོར་ཡར་སྐྱེད་འཆར་གཞིའི་ མ་དངུལ་རུ་པི་དུང་ཕྱུར་༥ དེ་ལས་ འཆར་གཞི་༡༠ པའི་ལས་སྣ་ལུས་མི་ཚུ་གི་དོན་ལུ་ རུ་པི་དུང་ཕྱུར་༤ བྱིན་ནི་སྦེ་ ཁས་བླངས་འབད་ཡོད་པའི་གནས་ཚུལ།', 'A successful visit to India

Lyonchhoen Tshering Tobgay''s visit to India, his first visit to any foreign country, was a success, Foreign Minister Rinzin Dorji said yesterday on his return at Paro airport. Lyonpo Rinzin Dorji said that since the new government began to govern, its first priority has been to take on the responsibility of finding funds to implement the Eleventh Five-Year Plan. He added that the main aims of the visit to India were, first, to strengthen the existing close friendship between Bhutan and India and, second, to secure funds for implementing the Eleventh Plan, and that both aims were fully achieved. According to the Foreign Minister, the visit was meaningful and successful thanks to the merit and blessings of His Majesty the King, the prayers and hopes of the Bhutanese people, and the support of the civil servants. The aims could be achieved because the Government of India committed full financial assistance and support for the implementation of Bhutan''s Eleventh Five-Year Plan, Lyonpo Rinzin Dorji said.

At the invitation of the Prime Minister of India, Dr Manmohan Singh, Lyonchhoen Tshering Tobgay made a six-day official visit to India and returned to the capital yesterday. During the visit, the Government of India committed Rs 45 billion in financial assistance for Bhutan''s Eleventh Plan, Rs 5 billion for the Economic Stimulus Plan, and Rs 4 billion for the remaining activities of the Tenth Plan.', null, '[{"point": "Accuracy: the meaning of every sentence kept, with no additions or omissions (the Prime Minister''s first visit abroad, to India, was successful; its aims and results)", "marks": 10}, {"point": "Completeness: all details (Foreign Minister Rinzin Dorji speaking at Paro airport on return; new government''s first priority = funds for the 11th Five Year Plan; two aims - strengthen Bhutan-India friendship and secure 11th Plan funds - both fully achieved; credit to His Majesty''s merit, the people''s prayers and civil servants'' support; India''s commitment of full support; six-day official visit at the invitation of Dr Manmohan Singh; Rs 45 for the 11th Plan, Rs 5 for the Economic Stimulus Plan, Rs 4 for remaining 10th Plan activities)", "marks": 6}, {"point": "Clarity and natural English expression", "marks": 5}, {"point": "Correct spelling, grammar and punctuation", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'translation-dzongkha-to-english'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 25,
    2700, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha text: please have a fluent Dzongkha reader check it before publishing.", "Typed from a scan - compare with the RCSC PDF (no text layer): check every syllable, the spelling of the Indian Prime Minister''s name and the number word དུང་ཕྱུར (DDC: 100 million; the real figures were Rs 45 and 5 billion)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Dzongkha category, Paper II", "year": 2013, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'T1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'T1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and analysis', 'Relevant, well-developed points that answer exactly what is asked.', 10.0, 1 from me_q where key = 'T1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Orderly, coherent presentation; correct format for letters; paragraphs.', 6.0, 2 from me_q where key = 'T1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language accuracy', 'Grammar, spelling, punctuation and appropriate vocabulary.', 9.0, 3 from me_q where key = 'T1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '''Folketing'' is the parliament of', null, 'The Folketing is Denmark''s unicameral parliament (Sweden: Riksdag; Finland: Eduskunta; Norway: Storting).', '[]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'current-affairs-world'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Dzongkha category, Paper II", "year": 2013, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'V2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'V2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Sweden', false, 1), ('B', 'Denmark', true, 2), ('C', 'Norway', false, 3), ('D', 'Finland', false, 4)) as v(label, body, ok, pos) where me_q.key = 'V2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Who painted ''The Potato Eaters''?', null, 'The Potato Eaters (1885) is an early masterpiece by the Dutch painter Vincent van Gogh.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'current-affairs-art-and-literature'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Dzongkha category, Paper II", "year": 2013, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'V3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'V3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Michelangelo', false, 1), ('B', 'Leonardo da Vinci', false, 2), ('C', 'Vincent van Gogh', true, 3), ('D', 'J.K. Rowling', false, 4)) as v(label, body, ok, pos) where me_q.key = 'V3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Rhodesia is now known as', null, 'Rhodesia (formerly Southern Rhodesia) became Zimbabwe at independence in 1980; Northern Rhodesia had become Zambia in 1964.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'current-affairs-world'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Dzongkha category, Paper II", "year": 2013, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'V4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'V4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Zambia', false, 1), ('B', 'Ghana', false, 2), ('C', 'Kenya', false, 3), ('D', 'Zimbabwe', true, 4)) as v(label, body, ok, pos) where me_q.key = 'V4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'International Literacy Day is celebrated on', null, 'UNESCO proclaimed 8 September International Literacy Day in 1966; it has been celebrated since 1967.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'current-affairs-world'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Dzongkha category, Paper II", "year": 2013, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'V6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'V6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '8 September', true, 1), ('B', '8 November', false, 2), ('C', '8 December', false, 3), ('D', '8 June', false, 4)) as v(label, body, ok, pos) where me_q.key = 'V6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The luminous outer layer of the Sun, seen as a glowing ring around it during a total solar eclipse, is called the', null, 'The corona is the Sun''s outer atmosphere, visible as a pearly halo during a total eclipse.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'current-affairs-science'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Dzongkha category, Paper II", "year": 2013, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'V9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'V9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Corona', true, 1), ('B', 'Asteroid', false, 2), ('C', 'Nebula', false, 3), ('D', 'Comet', false, 4)) as v(label, body, ok, pos) where me_q.key = 'V9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following countries uses the American (US) dollar as its currency?', null, 'The US dollar is the currency of the USA; Canada uses the Canadian dollar and Hong Kong the Hong Kong dollar.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'current-affairs-economy'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Dzongkha category, Paper II", "year": 2013, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'V10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'V10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Hong Kong', false, 1), ('B', 'USA and Canada', false, 2), ('C', 'Canada', false, 3), ('D', 'USA', true, 4)) as v(label, body, ok, pos) where me_q.key = 'V10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'essay', 'Write an essay of 300-350 words on the following topic.
(You will be awarded marks for your knowledge on the subject, analytical ability, orderly and coherent presentation of ideas, appropriate use of style, and accuracy of spelling, punctuation and grammar.)

During every election campaign, political parties in Bhutan make many pledges to the people. Do you think parties keep the promises they make once they form the government? Support your views with reasons and examples, and suggest how voters can hold them to account. (25 marks)', 'Introduction: Election pledges are the promises on which voters choose a government. In Bhutan''s young democracy, every party presents a manifesto full of pledges on jobs, roads, health and the economy. In my view, governments keep some pledges well, but many are only partly kept, and voters must learn to judge promises carefully.
Why pledges are kept: A government knows it will face the people again in five years. The media, the opposition and the National Council question ministers, and citizens compare results with manifestos on social media. Pledges that fit the Five Year Plan and the budget - for example building farm roads, improving schools or raising salaries - are often delivered.
Why pledges are broken: Some promises are made to win votes without a clear plan for funding them. Bhutan''s revenue is limited, debt is high and the Constitution and the Election Commission set rules that a party cannot change. Circumstances also change: the COVID-19 pandemic, for example, forced every government to put many plans on hold. Sometimes a pledge is simply forgotten once power is won.
Holding parties to account: Voters should read manifestos critically and ask candidates in common forums how each promise will be paid for. After the election, they can follow parliamentary debates, news reports and the annual budget to see whether promises are being kept. Civil society and the media can publish "pledge trackers". Above all, citizens must use their vote wisely, rewarding honest performance rather than attractive words.
Conclusion: Pledges are kept when voters remember them. An informed, alert electorate is the best guarantee that parties promise only what they can deliver - and deliver what they promise.', null, '[{"point": "Introduction: the role of pledges in a democracy and a clear, balanced stand", "marks": 4}, {"point": "Reasons pledges are kept: public scrutiny, media, next election, Five Year Plan alignment; examples of the kind of pledges delivered", "marks": 6}, {"point": "Reasons pledges are not kept: unrealistic or costly promises, limited revenue, debt, ECB rules and constitutional limits, changing circumstances (e.g. pandemic)", "marks": 6}, {"point": "How voters can hold parties to account: study manifestos, question candidates, follow media and Parliament, use the vote, civil society", "marks": 6}, {"point": "Conclusion; organisation, style and accuracy", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'essay-governance'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 25,
    2700, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2013, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'E4', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and analysis', 'Relevant, well-developed points that answer exactly what is asked.', 10.0, 1 from me_q where key = 'E4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Orderly, coherent presentation; correct format for letters; paragraphs.', 6.0, 2 from me_q where key = 'E4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language accuracy', 'Grammar, spelling, punctuation and appropriate vocabulary.', 9.0, 3 from me_q where key = 'E4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'Write a letter of at least 150 words on the following situation. Marks will be awarded for correct layout, appropriate language and content.

You strongly believe that every dzongkhag in Bhutan should have a well-stocked public library open to all citizens. State this strong opinion in a letter to the Prime Minister. (20 marks)', 'Kinley Wangmo
Trongsa
5 November 2013

The Honourable Prime Minister
Office of the Prime Minister and Cabinet
Gyalyong Tshogkhang, Thimphu

Subject: A public library in every dzongkhag

Your Excellency,

I am writing to urge the Government to establish a well-stocked public library in every dzongkhag of our country.

At present, most public reading facilities are in Thimphu, and people in other dzongkhags depend on small school libraries that are closed to the public and during holidays. Many young people who leave school have nowhere to read, and adults who wish to learn something new have no access to books.

A public library would build a reading culture, which is the foundation of an educated, thoughtful society. It would help job seekers prepare for examinations, give farmers and small business owners useful information, and offer children a safe place to learn after school. With computers and internet, it could also help rural people use online services. Libraries could also promote Dzongkha by offering a wide range of Dzongkha books and newspapers.

Such libraries need not be costly. Existing community centres could be used, private companies and development partners could donate books, and mobile libraries could serve remote gewogs.

I respectfully request Your Excellency to consider this proposal in the Government''s plans.

Yours faithfully,
(Signature)
Kinley Wangmo', null, '[{"point": "Formal letter layout with subject line and correct form of address", "marks": 4}, {"point": "Clear statement of the opinion and the present situation", "marks": 4}, {"point": "Persuasive reasons (reading culture, lifelong learning, youth, rural access, Dzongkha books, internet access, informed citizens)", "marks": 8}, {"point": "Practical suggestions (use existing buildings, partnerships, mobile libraries) and a polite close; at least 150 words", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'letter-writing-formal-letters'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 20,
    2160, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2013, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'L4', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and analysis', 'Relevant, well-developed points that answer exactly what is asked.', 8.0, 1 from me_q where key = 'L4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Orderly, coherent presentation; correct format for letters; paragraphs.', 5.0, 2 from me_q where key = 'L4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language accuracy', 'Grammar, spelling, punctuation and appropriate vocabulary.', 7.0, 3 from me_q where key = 'L4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'According to NASA, which planet has the coldest atmosphere in the solar system, with temperatures as low as about -224 degrees Celsius?', null, 'Uranus has the lowest recorded atmospheric temperature of any planet (about -224 C), colder even than more distant Neptune.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'current-affairs-science'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: NASA Science, Uranus facts, https://science.nasa.gov/uranus/facts/"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2013, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'V11', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Mercury', false, 1), ('B', 'Uranus', true, 2), ('C', 'Mars', false, 3), ('D', 'Jupiter', false, 4)) as v(label, body, ok, pos) where me_q.key = 'V11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The G20 was set up in 1999, after the Asian financial crisis, originally as a forum for', null, 'The G20 began in 1999 as a meeting of finance ministers and central bank governors; leaders'' summits began in 2008.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'current-affairs-international-organisations'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: G20, About G20, https://g20.org/about-g20/"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2013, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'V12', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'the least developed countries', false, 1), ('B', 'finance ministers and central bank governors', true, 2), ('C', 'the world''s largest oil-producing countries', false, 3), ('D', 'heads of United Nations agencies', false, 4)) as v(label, body, ok, pos) where me_q.key = 'V12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The Durand Line is the international border between', null, 'The Durand Line (1893) separates Afghanistan and Pakistan; the India-Pakistan Line of Control is in Kashmir, and the India-China line is the McMahon Line/ LAC.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'current-affairs-world'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: Encyclopaedia Britannica, Durand Line, https://www.britannica.com/event/Durand-Line"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2013, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'V13', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Afghanistan and Pakistan', true, 1), ('B', 'India and China', false, 2), ('C', 'India and Pakistan', false, 3), ('D', 'Afghanistan and Iran', false, 4)) as v(label, body, ok, pos) where me_q.key = 'V13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Television and the internet were officially introduced in Bhutan in', null, 'Television and the internet were introduced on 2 June 1999, during the Silver Jubilee of His Majesty the Fourth Druk Gyalpo''s reign; BBS television began then.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language-current-affairs'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language-current-affairs') and t.slug = 'current-affairs-bhutan'), (select id from public.exam_papers where code = 'me-dzongkha-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: Bhutan Broadcasting Service, https://www.bbs.bt/ (history); UNESCO/ Kuensel reports on the 1999 introduction"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Dzongkha category): BCSE 2013, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'V14', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '2008', false, 1), ('B', '2003', false, 2), ('C', '1999', true, 3), ('D', '1989', false, 4)) as v(label, body, ok, pos) where me_q.key = 'V14';
commit;
