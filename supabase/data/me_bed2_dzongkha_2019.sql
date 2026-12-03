-- ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2019, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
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

The study of language and culture is no longer a useful subject in the 21st century. Bhutanese citizens should focus instead on becoming doctors, engineers or businessmen.

Do you agree or disagree with this statement?', 'Outline (800-word essay):
Introduction - Some say that in a technological age Bhutanese should study medicine, engineering or business instead of language and culture. I disagree: our country needs both, and language and culture are more useful than ever.
Value of language and culture - For a small country between two giants, our language and culture are the heart of our identity and sovereignty, and cultural preservation is a pillar of GNH. Language study builds clear communication, reading and critical thinking, which every profession needs. It also leads to real careers: teachers, translators, writers, journalists, lawyers, guides in our high-value tourism, and experts who preserve dzongs, festivals and texts.
The other side - It is true that Bhutan needs more doctors, engineers and businesspeople for health care, hydropower, digital growth and private-sector jobs, and young people need employment.
Balance - The choice is not either/or. A doctor must explain a diagnosis clearly in Dzongkha or English; an engineer writes reports; a businessman markets products using our culture (textiles, handicrafts, cuisine). A nation of professionals who have lost their language and values would be rich but rootless.
Conclusion - Language and culture remain essential in the 21st century; they should be studied alongside science and business, not replaced by them.', null, '[{"point": "Introduction and a clear stand (most answers will disagree, but a reasoned ''agree'' is accepted)", "marks": 4}, {"point": "Value of language and culture: identity and sovereignty of a small nation, GNH pillar of culture, communication and critical thinking, teaching, media, tourism and heritage jobs", "marks": 10}, {"point": "The other side: need for doctors, engineers and entrepreneurs; jobs and economy; science and technology", "marks": 8}, {"point": "Balance: both are needed; professionals also need language and values; language skills support every career", "marks": 5}, {"point": "Conclusion", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'essay-writing'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 30,
    3240, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, B.Ed. Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2019, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'E1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'E1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Thought and content', 'Relevant, well-developed ideas with examples; answers the question.', 15.0, 1 from me_q where key = 'E1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Communicative competence and vocabulary', 'Clear organisation, coherence, apt and varied vocabulary.', 10.5, 2 from me_q where key = 'E1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Grammatical accuracy and variety', 'Accurate grammar, spelling, punctuation; varied sentences.', 4.5, 3 from me_q where key = 'E1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'essay', 'Write an essay in about 800 words on the following topic. (Assessed on thought and content development 15, communicative competence and vocabulary 10, grammatical accuracy and variety 5.) (30 marks)

Tourism is a major contributor to the Bhutanese economy. What are some of the positive and negative effects that tourism has had on our country, and what are some measures that the government can take to develop the sector?', 'Outline (800-word essay):
Introduction - Tourism is one of Bhutan''s biggest earners of foreign currency and a major employer. Guided by ''high value, low volume'', it has brought many benefits and some problems.
Positive effects - It earns foreign exchange and government revenue through the Sustainable Development Fee; it creates jobs for guides, drivers, hotel and restaurant staff, farmers and weavers selling handicrafts; it presents our culture and environment to the world and strengthens our image; it has driven better roads, hotels and airports.
Negative effects - Popular sites and trekking routes face waste and wear; festivals and religious sites risk being treated as shows; most visitors go to Paro, Thimphu, Punakha and Bumthang, so the east and south gain little; jobs are seasonal; and the COVID-19 closure showed how dependent many families are on tourism.
Measures - Develop and market the east and south and new products (community homestays, birdwatching, spiritual and wellness tourism); promote off-season travel; train guides and hospitality workers; enforce waste management and visitor limits at sensitive sites; protect the sanctity of festivals and monuments; support local products so earnings stay in communities.
Conclusion - Managed carefully, tourism can keep growing as a sustainable pillar of our economy without costing us our culture and environment.', null, '[{"point": "Introduction: tourism''s place in the economy and the ''high value, low volume'' policy", "marks": 4}, {"point": "Positive effects: foreign exchange and revenue (SDF), jobs (guides, hotels, transport, handicrafts), promotion of culture and image, infrastructure", "marks": 8}, {"point": "Negative effects: waste and pressure on environment and sites, cultural dilution/ commercialisation, seasonal and regional concentration (west), dependence and vulnerability (COVID-19)", "marks": 8}, {"point": "Measures: spread tourism to the east and south, off-season products, quality services and training, waste management, protect culture, marketing", "marks": 7}, {"point": "Conclusion", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'essay-writing'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 30,
    3240, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, B.Ed. Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2019, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'E2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'E2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Thought and content', 'Relevant, well-developed ideas with examples; answers the question.', 15.0, 1 from me_q where key = 'E2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Communicative competence and vocabulary', 'Clear organisation, coherence, apt and varied vocabulary.', 10.5, 2 from me_q where key = 'E2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Grammatical accuracy and variety', 'Accurate grammar, spelling, punctuation; varied sentences.', 4.5, 3 from me_q where key = 'E2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'essay', 'Write an essay in about 800 words on the following topic. (Assessed on thought and content development 15, communicative competence and vocabulary 10, grammatical accuracy and variety 5.) (30 marks)

Bullying in schools can have a damaging impact on our youth and society. Who bears the responsibility for this issue, and what are some measures that can be taken to make our schools and public spaces safe from bullying?', 'Outline (800-word essay):
Introduction - Bullying - hitting, name-calling, excluding, threatening and now cyberbullying on social media - harms victims through fear, low self-esteem, poor results, depression and even self-harm; bullies who are not corrected often carry violence into adult life and society.
Responsibility - It is shared. Bullies are responsible for their actions, but many copy violence or neglect at home, so parents bear responsibility for values and supervision. Schools and teachers must notice and act rather than dismiss bullying as ''children''s play''. Bystanders who laugh or stay silent allow it to continue. Society, media and online platforms shape attitudes toward violence and respect.
Measures - Schools: a clear anti-bullying policy, safe and confidential reporting, quick fair action, guidance counsellors, supervision of hostels, toilets and grounds, values and social-emotional education, peer helpers. Parents: spend time with children, model respect, monitor online activity. Public spaces: lighting, community and police patrols, youth programmes. Online: digital-safety lessons and reporting harmful content.
Conclusion - Bullying can be reduced only when students, parents, teachers and the community take responsibility together, so every young person feels safe and respected.', null, '[{"point": "Introduction: forms of bullying (physical, verbal, social, cyber) and their damage to victims and society", "marks": 5}, {"point": "Responsibility shared: bullies themselves, parents/ home environment, schools and teachers, peers/ bystanders, society, media and online platforms", "marks": 9}, {"point": "Measures: clear anti-bullying policies and reporting, counsellors, teacher vigilance, values education, peer support, parent involvement, cyber-safety, community and police in public spaces", "marks": 12}, {"point": "Conclusion", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'essay-writing'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 30,
    3240, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, B.Ed. Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2019, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'E3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'E3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Thought and content', 'Relevant, well-developed ideas with examples; answers the question.', 15.0, 1 from me_q where key = 'E3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Communicative competence and vocabulary', 'Clear organisation, coherence, apt and varied vocabulary.', 10.5, 2 from me_q where key = 'E3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Grammatical accuracy and variety', 'Accurate grammar, spelling, punctuation; varied sentences.', 4.5, 3 from me_q where key = 'E3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Read the passage below and answer the questions that follow.

Creating a climate for caring

A climate in which caring relations can flourish should be a goal for all teachers and educational policymakers. In such a climate, we can best meet individual needs, impart knowledge, and encourage the development of moral people. Every teacher is a moral educator, and social/moral issues should be discussed in every class as they arise. A climate of care and trust is one in which most people will want to do the right thing, will want to be good. We need to spend time in our classrooms talking about the moral problems we all face - the temptation to cheat, to feel envy, fear, anger - and ways to manage them.

In discussing moral education today, as mentioned earlier, some psychologists put great emphasis on empathy. The idea is to encourage children to learn to ''read'' and respond appropriately to the feelings of others. There are at least two cautions for teachers to observe in teaching empathy. The first, noted before, is that the idea of empathy is too often interpreted with reference to the self. The person supposedly empathising projects herself into the other''s situation and asks how she would feel under those conditions. But the empathy of care ethics is other-oriented, not self-oriented. The second difficulty is that, often, not enough time is spent attending receptively to the other. We are too quick to assume that we know what the other is feeling. Our lack of empathic accuracy is partly a result of self- reference, but even when that mistake is avoided, we simply do not know the other well enough to make an accurate reading.

In talks with teachers about this approach, I am often asked how they can ''do this'' - establish a climate of care - ''on top of all the other demands''. My answer is that establishing such a climate is not ''on top'' of other things, it is underneath all we do as teachers. When that climate is established and maintained, everything else goes better.

The academic demands on teachers today are increasingly misdirected. Standardisation requires the same curriculum for all regardless of interests or aptitudes, with achievement measured quantitatively by test scores. Teacher quality, in turn, is judged by student test scores. Almost explicitly, the aim of education is to gain high test scores. What has happened to the idea that education should help people to find out what they are good at, what they would like to do in life, and how they might live their lives as individuals, friends, parents and citizens?

Change is needed, but it will be very difficult. All over the world, thoughtful educators now emphasise the need to place cooperation over competition. This does not mean to eliminate competition entirely; some competition is both necessary and healthy. At its best, it helps us to improve performances and turn out better products. In the 21st century, however, recognition of our global interdependence and a commitment to cooperation must replace the 20th-century emphasis on competition.

Care ethics endorses this new spirit of global cooperation and advises that we should rethink much of what we do in schools to prepare students for this new world. Academic achievement, for example, should not be evaluated entirely by how much higher one scores than others on a standardised test or by one''s rank as measured by grade-point average (GPA). Yet that is exactly the accepted measure of educational success today in the United States, and students often register for Advanced Placement courses to increase their GPA. It is appropriate that students receive college credit when they pass Advance Placement tests, but why should excellence in such courses gain more high school credit? Why is an ''A'' in calculus worth more than an ''A'' in metal shop? We do a disservice to both students when we put a higher value on the calculus grade than an equally well-earned grade in metal shop. The future welder or metal craftsman is warned that his contribution to the world of work is not highly valued, and the calculus student is confirmed in his belief that few people would study calculus without some extrinsic reward. To preserve and enhance our democracy, we must acknowledge our interdependence and teach our young people to appreciate it at both national and international levels. Suppose we stopped awarding extra points for Advanced Placement and Honors courses. Suppose, instead, we called them courses for the passionately interested? That would be a powerful first step in renewing integrity to the search for knowledge.

Two great educational aims are impeded by our continued mode of evaluating students'' achievement by where they stand with respect to their peers. The newly (and wisely) embraced aim of worldwide cooperation is impeded by the fierce competition encouraged in our schools. Most thoughtful people today recognise that nations must work together for global peace and prosperity, but the spirit of 20th- century competition still dominates in our schools. Second, this competitive spirit and the notion that economic motives should drive schooling undermine the richest aims of education: full, moral, happy lives; generous concern for the welfare of others; finding out what one is fitted to do occupationally. On this last, Dewey said, ''To find out what one is fitted to do and to secure an opportunity to do it is the key to happiness'' (1916, p. 308). We give students little help toward this key aim. Instead, we tell them simply to study what we order, go to college, and all will be well.

We need a system of evaluation that considers both assumed needs and expressed needs. There are some things that all students need to know and be able to do, but what are these ''things'', and where should they be addressed in the curriculum? Then there are things that individual students want to learn. Well-designed education should help them to discover what they might want to do and help them both to explore areas of interest and to evaluate their own aptitude in an area of choice. A truly useful form of evaluation would tell students and parents how their children are doing on the universal requirements and in the specialities they have chosen. A good system of education would also make it possible for students to try out specialities and change them from year to year. We should seek modes of evaluation that will encourage students to cooperate - to work together to achieve universal competence, to identify and respect a large range of talents, to provide help to students in finding out what they are suited to do. It is counter-productive to continue with modes of evaluation that rank all students from top to bottom on tasks forced on them, on which they have no choice and no opportunity to exercise their individual capabilities.

Nel Noddings, Stanford University, USA. Oxford Review of Education Vol. 38, No. 6, December 2012, pp. 771-781

Question I (15 x 1 = 15 marks). Write the letter of the correct answer, e.g. 16 (C).
1. The word counter-productive means (A) highly useful and measurable (B) an essential element (C) having the opposite of the desired effect (D) adequate
2. According to the passage, what do thoughtful educators consider more important than competition? (A) opportunity (B) religion (C) research (D) cooperation
3. The word empathy means (A) the ability to understand and share the feelings of another. (B) the same thing as sympathy. (C) taking an analytical approach to problems. (D) having control over another person.
4. As used in the passage, the word temptation means (A) being against certain actions (B) following rules (C) the desire to do something (D) possessing positive qualities
5. According to the author, an ''A'' grade in a calculus class should be (A) worth more than an ''A'' in metal shop class. (B) worth less than an ''A'' in metal shop class. (C) equally valuable as an ''A'' in metal shop class. (D) none of the above
6. The word impeded does NOT mean (A) obstructed (B) supported (C) prevented (D) blocked
7. "Empathic accuracy" can be best defined as (A) the accuracy with which a person can understand the thoughts and feelings of another person. (B) a measure of a student''s intelligence. (C) the relative importance of different school subjects. (D) the ability to ignore one''s own emotions.
8. An explicit statement is one that is (A) non-existent (B) false (C) shouted out (D) defined clearly
9. (New question) According to the passage, how is teacher quality judged today? (A) By student test scores. (B) By classroom observation. (C) By years of service. (D) By parents'' feedback.
10. "We need a system of evaluation that considers both assumed needs and expressed needs." In this statement, the author is highlighting (A) the importance of teaching the same curriculum to all students. (B) the importance of letting students study anything they want. (C) the importance of teaching a basic curriculum and also letting students explore other areas of interest. (D) none of the above
11. "...they have no choice and no opportunity to exercise their individual capabilities." In this statement, exercise means (A) to put to use (B) to engage physically (C) to think about (D) to be unique
12. The opposite of quantitative is (A) intangible (B) immeasurable (C) numerical (D) qualitative
13. Ethics can be defined as (A) corruptive practices (B) moral principles (C) legal contracts (D) emotional expressions
14. Which of the following statements can be reasonably inferred from the passage as a whole? (A) Psychologists care a lot about morality and ethics, but it is irrelevant in the area of education. (B) Empathy is hard to define, so teachers should worry less about the emotional and mental health of their students. (C) Academic achievement should not be the only focus of school education. (D) Although test scores are not accurate measures of intelligence, we should continue using them as the dominant method of evaluating student performances.
15. The word disservice means (A) refusal (B) exceptional (C) neutral (D) harmful (15 marks)', 'Answers: 1 C, 2 D, 3 A, 4 C, 5 C, 6 B, 7 A, 8 D, 9 A, 10 C, 11 A, 12 D, 13 B, 14 C, 15 D
5: ''We do a disservice to both students when we put a higher value on the calculus grade than an equally well-earned grade in metal shop.'' 9: ''Teacher quality, in turn, is judged by student test scores.'' 12: quantitative (measured in numbers) is the opposite of qualitative.', null, '[{"point": "1 C", "marks": 1}, {"point": "2 D", "marks": 1}, {"point": "3 A", "marks": 1}, {"point": "4 C", "marks": 1}, {"point": "5 C", "marks": 1}, {"point": "6 B", "marks": 1}, {"point": "7 A", "marks": 1}, {"point": "8 D", "marks": 1}, {"point": "9 A", "marks": 1}, {"point": "10 C", "marks": 1}, {"point": "11 A", "marks": 1}, {"point": "12 D", "marks": 1}, {"point": "13 B", "marks": 1}, {"point": "14 C", "marks": 1}, {"point": "15 D", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, B.Ed. Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2019, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-2-beddzo2019-cp', 1, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'B0', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'B0' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Thought and content', 'Relevant, well-developed ideas with examples; answers the question.', 8.0, 1 from me_q where key = 'B0';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Communicative competence and vocabulary', 'Clear organisation, coherence, apt and varied vocabulary.', 5.0, 2 from me_q where key = 'B0';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Grammatical accuracy and variety', 'Accurate grammar, spelling, punctuation; varied sentences.', 2.0, 3 from me_q where key = 'B0';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question II. 1) In an educational climate where caring relations can flourish, what are the three benefits that we can achieve? 2) According to the passage, what are the noble aims of education that are undermined by emphasizing competitiveness and economic motives? (Questions 1 and 2 are joined.) (5 marks)', '1) In a climate where caring relations flourish, teachers can best meet individual needs, impart knowledge, and encourage students to become moral people. 2) Competition and economic motives undermine the richest aims of education: living full, moral and happy lives; showing generous concern for the welfare of others; and finding out what one is fitted to do in work (Dewey''s ''key to happiness''). The competitive spirit also blocks the aim of worldwide cooperation.', null, '[{"point": "Benefits: meet individual needs; impart knowledge; encourage the development of moral people", "marks": 2.5}, {"point": "Aims undermined: full, moral, happy lives; generous concern for the welfare of others; finding out what one is fitted to do occupationally (also worldwide cooperation)", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, B.Ed. Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2019, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-2-beddzo2019-cp', 2, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'B1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'B1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Thought and content', 'Relevant, well-developed ideas with examples; answers the question.', 2.0, 1 from me_q where key = 'B1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Communicative competence and vocabulary', 'Clear organisation, coherence, apt and varied vocabulary.', 2.0, 2 from me_q where key = 'B1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Grammatical accuracy and variety', 'Accurate grammar, spelling, punctuation; varied sentences.', 1.0, 3 from me_q where key = 'B1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question II. 3) "We need a system of evaluation that considers both assumed needs and expressed needs." Based on your reading of the paragraph from which this quote is extracted, what is the definition of assumed needs and expressed needs? (re-marked from 4 to 5 marks) (5 marks)', 'Assumed needs are the things that educators and society assume every student needs to know and be able to do - the universal requirements of the curriculum, decided for students. Expressed needs are the things individual students themselves say they want to learn - their own interests and the specialities they choose to explore and test their aptitude in. A good evaluation system reports on both.', null, '[{"point": "Assumed needs: what all students are expected to know and be able to do - universal requirements/ common curriculum decided for them", "marks": 2.5}, {"point": "Expressed needs: what individual students themselves want to learn - their chosen interests and specialities", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, B.Ed. Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2019, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-2-beddzo2019-cp', 3, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'B2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'B2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Thought and content', 'Relevant, well-developed ideas with examples; answers the question.', 2.0, 1 from me_q where key = 'B2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Communicative competence and vocabulary', 'Clear organisation, coherence, apt and varied vocabulary.', 2.0, 2 from me_q where key = 'B2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Grammatical accuracy and variety', 'Accurate grammar, spelling, punctuation; varied sentences.', 1.0, 3 from me_q where key = 'B2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question II. 4) According to the passage, what are the two cautions that teachers must observe when teaching empathy? (re-marked from 4 to 5 marks) (5 marks)', 'First, empathy is too often understood in relation to the self: the person imagines herself in the other''s place and asks how she would feel, whereas the empathy of care ethics must be other-oriented, focused on what the other person actually feels. Second, we often do not spend enough time listening receptively to the other person; we are too quick to assume we know their feelings, and because we do not know them well enough our reading of their feelings is inaccurate.', null, '[{"point": "Caution 1: empathy is often wrongly self-oriented - projecting oneself into the other''s situation; care ethics needs other-oriented empathy", "marks": 2.5}, {"point": "Caution 2: not enough time is spent attending receptively to the other; we assume we know what they feel and lack empathic accuracy because we do not know them well enough", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, B.Ed. Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2019, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-2-beddzo2019-cp', 4, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'B3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'B3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Thought and content', 'Relevant, well-developed ideas with examples; answers the question.', 2.0, 1 from me_q where key = 'B3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Communicative competence and vocabulary', 'Clear organisation, coherence, apt and varied vocabulary.', 2.0, 2 from me_q where key = 'B3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Grammatical accuracy and variety', 'Accurate grammar, spelling, punctuation; varied sentences.', 1.0, 3 from me_q where key = 'B3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question II. 5) Do you agree that education systems should not place huge importance on test scores? Explain why or why not. (5 marks)', 'I agree. Test scores measure only a narrow part of what a student can do - mostly memory and exam skills - and ignore creativity, practical talents, values, care for others and the ability to cooperate, which the passage says are the richest aims of education. Ranking students by scores breeds fierce competition, stress and rote learning, and tells students with other talents (like the future welder in the passage) that they are less valued. Tests are still useful to check basic learning and give feedback, so they should be one part of a balanced assessment that also includes projects, portfolios and continuous assessment.', null, '[{"point": "Clear stand", "marks": 1}, {"point": "Reason 1 explained (e.g. scores measure only narrow skills; ignore talents, values, care, cooperation; encourage rote learning and unhealthy competition)", "marks": 2}, {"point": "Reason 2 or counterpoint with example (e.g. stress, ranking harms weak students; tests still useful for accountability/ feedback - balanced assessment)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, B.Ed. Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2019, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-2-beddzo2019-cp', 5, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'B4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'B4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Thought and content', 'Relevant, well-developed ideas with examples; answers the question.', 2.0, 1 from me_q where key = 'B4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Communicative competence and vocabulary', 'Clear organisation, coherence, apt and varied vocabulary.', 2.0, 2 from me_q where key = 'B4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Grammatical accuracy and variety', 'Accurate grammar, spelling, punctuation; varied sentences.', 1.0, 3 from me_q where key = 'B4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '"You ______ want to ride your bike to school", my mother suggested.', null, '''You might want to ...'' is a polite way of making a suggestion.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'language-and-grammar'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, B.Ed. Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2019, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C1-1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C1-1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'would', false, 1), ('B', 'might', true, 2), ('C', 'shall', false, 3), ('D', 'will', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C1-1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The young man''s parents would have preferred a more docile woman for their daughter-in-law than a know-it-all loudmouth. The antonym for the highlighted word ''docile'' is', null, 'Docile = obedient, easily controlled; amenable, compliant and controllable are synonyms; ''wilful'' is the opposite.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'language-and-grammar'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, B.Ed. Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2019, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C1-2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C1-2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'wilful', true, 1), ('B', 'amenable', false, 2), ('C', 'compliant', false, 3), ('D', 'controllable', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C1-2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Dorji has a sense of humour ______ his father.', null, '''Like'' is the preposition for similarity before a noun phrase: ''like his father''.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'language-and-grammar'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, B.Ed. Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2019, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C1-3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C1-3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'with', false, 1), ('B', 'as', false, 2), ('C', 'from', false, 3), ('D', 'like', true, 4)) as v(label, body, ok, pos) where me_q.key = 'C1-3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The cat was hungry and tired, so it ate all ______ food and fell asleep.', null, '''Its'' is the possessive; ''it''s'' = ''it is''; ''its'''' does not exist.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'language-and-grammar'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, B.Ed. Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2019, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C1-4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C1-4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'it''s', false, 1), ('B', 'it is', false, 2), ('C', 'its', true, 3), ('D', 'its''', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C1-4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Is it his, hers, yours, or ______?', null, 'The list needs a possessive pronoun: ''theirs''.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'language-and-grammar'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, B.Ed. Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2019, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C1-5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C1-5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'them', false, 1), ('B', 'theres', false, 2), ('C', 'they', false, 3), ('D', 'theirs', true, 4)) as v(label, body, ok, pos) where me_q.key = 'C1-5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose the correct phrasal verb to complete the sentence: The rich have to ______ to the poor.', null, '''reach out'' fits the meaning.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'language-and-grammar'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, B.Ed. Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2019, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C2-1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C2-1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'reach up', false, 1), ('B', 'reach towards', false, 2), ('C', 'reach out', true, 3), ('D', 'reach over', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C2-1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose the correct phrasal verb to complete the sentence: He has ambitions which ______ the mere production of cheap note pads.', null, '''go beyond'' fits the meaning.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'language-and-grammar'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, B.Ed. Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2019, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C2-2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C2-2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'go over', false, 1), ('B', 'go beyond', true, 2), ('C', 'go through', false, 3), ('D', 'go under', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C2-2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose the correct phrasal verb to complete the sentence: He was ______ at school because he was smaller than the other boys.', null, '''picked on'' fits the meaning.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'language-and-grammar'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, B.Ed. Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2019, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C2-3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C2-3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'picked off', false, 1), ('B', 'picked at', false, 2), ('C', 'picked on', true, 3), ('D', 'picked over', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C2-3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose the correct phrasal verb to complete the sentence: As he walked into the room, a group of students ______ to greet him.', null, '''came over'' fits the meaning.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'language-and-grammar'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, B.Ed. Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2019, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C2-4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C2-4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'came over', true, 1), ('B', 'came through', false, 2), ('C', 'came off', false, 3), ('D', 'came about', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C2-4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose the correct phrasal verb to complete the sentence: I saw the gun in his hand so I ______.', null, '''backed off'' fits the meaning.', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'language-and-grammar'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, B.Ed. Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2019, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C2-5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C2-5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'backed off', true, 1), ('B', 'backed from', false, 2), ('C', 'backed in', false, 3), ('D', 'backed onto', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C2-5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '""You have no right to judge others like that, when you are the one who is accused!" exclaimed the judge." How is the word ''judge'' used, first and then second time?', null, 'The first ''judge'' is an action (verb); the second names a thing (noun).', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'language-and-grammar'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, B.Ed. Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2019, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C3-2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C3-2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'verb both times', false, 1), ('B', 'verb, then noun', true, 2), ('C', 'noun, then verb', false, 3), ('D', 'noun both times', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C3-2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '"Sonam is an advocate for needy people and unfailingly advocates justice in their favour." How is the word ''advocate'' used, first and then second time?', null, 'The first ''advocate'' names a thing (noun); the second is an action (verb).', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'language-and-grammar'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, B.Ed. Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2019, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C3-3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C3-3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'noun, then verb', true, 1), ('B', 'verb, then noun', false, 2), ('C', 'noun both times', false, 3), ('D', 'verb both times', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C3-3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '"It took quite a lot for him to climb the most difficult climb." How is the word ''climb'' used, first and then second time?', null, 'The first ''climb'' is an action (verb); the second names a thing (noun).', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'language-and-grammar'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, B.Ed. Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2019, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C3-4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C3-4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'noun both times', false, 1), ('B', 'verb, then noun', true, 2), ('C', 'verb both times', false, 3), ('D', 'noun, then verb', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C3-4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '"To escort the girls on their camping trip, the school selected two female teachers as their escorts." How is the word ''escort'' used, first and then second time?', null, 'The first ''escort'' is an action (verb); the second names a thing (noun).', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'language-and-grammar'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, B.Ed. Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2019, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C3-5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C3-5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'noun both times', false, 1), ('B', 'verb both times', false, 2), ('C', 'verb, then noun', true, 3), ('D', 'noun, then verb', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C3-5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'descriptive', 'Read the information given below carefully and write a précis in not more than 100 words: in one paragraph, including the main points, with a short title. (20 marks)

No matter how orderly the school or good the "control", tension exists between students and teachers - just as it exists in any situation where interaction is an hourly activity. The students are in same-age groups, reinforcing both the best and worst of young adolescents. Teachers work with over 100 students each day, and all teachers, no matter how experienced, and talented, will experience bad days and encounter students who confound, puzzle and trouble them.

Some students consistently please us and others, just as consistently challenge and frustrate us. No matter how good our efforts, we will lose some along the way, some dramatically to death or prison; others will simply fade into oblivion and soon as the law permits them to leave school. Apathy and alienation are real and take varying forms.

Some students do absolutely nothing and bother no one. They do not open books or bring writing materials to class. No amount of teacher effort can encourage them to participate. Other students can be physically threatening and verbally abusive, despite the fact that a teacher has done nothing to provoke such a response. You will experience these students in both inner-city schools and in rural or suburban areas. Why? Because in many schools and classrooms, students have not been part of the teaching and learning process: teachers have centered instruction around themselves rather than around their students. Further, until recently, school curricula have focused on college-bound students. The tightly controlled classroom and curriculum appear to some students to be artificial, irrelevant, and exceedingly boring. Sitting in rows while one or two students recite what the teacher already knows or filling in worksheets or end-of-chapter questions sends at-risk students into their own world, into the role of the outsider.', 'Title: Why Some Students Turn Away
However well a school is run, tension between students and teachers is natural, because they interact all day. Every teacher, however skilled, has bad days and students who puzzle or frustrate them, and some students are lost to death, prison or dropping out. Apathy and alienation take many forms: some students simply do nothing, while others threaten or abuse teachers without cause, in city and rural schools alike. The main reason is that teaching has centred on teachers and college-bound students; rigid, irrelevant and boring lessons push at-risk students into the role of outsiders. (94 words)', null, '[{"point": "Suitable short title", "marks": 2}, {"point": "Tension between students and teachers is natural; every teacher, however good, has bad days and difficult students; some students are lost (dropout, prison, death)", "marks": 5}, {"point": "Apathy and alienation take forms from total passivity to threats and abuse, in city and rural schools alike", "marks": 4}, {"point": "Cause: teacher-centred instruction, curricula for college-bound students, tightly controlled, artificial and boring lessons push at-risk students into the role of outsiders", "marks": 5}, {"point": "One paragraph, own words, within 100 words, correct language", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'precis-writing'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, B.Ed. Paper I (now Paper II) - English for Dzongkha Graduates", "year": 2019, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'D1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'D1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Thought and content', 'Relevant, well-developed ideas with examples; answers the question.', 10.0, 1 from me_q where key = 'D1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Communicative competence and vocabulary', 'Clear organisation, coherence, apt and varied vocabulary.', 7.0, 2 from me_q where key = 'D1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Grammatical accuracy and variety', 'Accurate grammar, spelling, punctuation; varied sentences.', 3.0, 3 from me_q where key = 'D1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '"The coaches will train the athletes before they board the train to Phuentsholing." How is the word ''train'' used, first and then second time?', null, 'The first ''train'' is an action (verb); the second names a thing (noun).', '[]'::jsonb, (select id from public.subjects where slug = 'english-language'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'english-language') and t.slug = 'language-and-grammar'), (select id from public.exam_papers where code = 'me-bed-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper II (Dzongkha Graduates, English): BCSE 2019, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'CN1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'noun, then verb', false, 1), ('B', 'verb both times', false, 2), ('C', 'noun both times', false, 3), ('D', 'verb, then noun', true, 4)) as v(label, body, ok, pos) where me_q.key = 'CN1';
commit;
