-- ME Paper I (Technical): BCSE 2010, older years round 2: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'language-general-knowledge'), 'case-study', 'Case study' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'language-general-knowledge'), 'dzongkha-comprehension', 'Dzongkha comprehension' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'language-general-knowledge'), 'general-knowledge', 'General knowledge' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'language-general-knowledge'), 'topical-issues-waste-management', 'Topical issues: waste management' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'language-general-knowledge'), 'translation-english-to-dzongkha', 'Translation: English to Dzongkha' on conflict (subject_id, slug) do nothing;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'analytical', 'Read the following passage and answer ALL THREE questions.

For almost a generation, psychologists around the world have been engaged in a spirited debate over a question that most of us would consider to have been settled years ago. The question is this: is there such a thing as innate talent? The obvious answer is yes. Not every aspiring sportsman ends up playing at the professional level. Only some do-the innately talented ones. Achievement is talent plus preparation. The closer psychologists look at careers of the gifted, the smaller the role innate talent seems to play and the bigger the role preparation seems to play.

Exhibit A in the talent argument is a study done in the early 1990s by psychologist K. Anders Ericson and two colleagues at Berlin''s elite Academy of Music. With the help of the Academy''s professors, they divided the school''s violinists into three groups. In the first group were the stars, the students with the potential to become world-class soloists. In the second were those judged to be merely "good." In the third were students who were unlikely to ever play professionally and who intended to be music teachers in the public school system. All of the violinists were then asked the same question: over the course of your entire career, ever since you first picked up the violin, how many hours have you practiced?

Everyone from all three groups started playing at roughly the same age, around five years old. In those first few years, everyone practiced roughly the same amount, about two or three hours a week. But when the students were around the age of eight, real differences started to emerge. The students who would end up the best in their class began to practice more than everyone else: six hours a week by age nine, eight hours a week by age twelve, sixteen hours a week by age fourteen, and up and up, until by the age of twenty they were practicing-that is, purposefully and single-mindedly playing their instruments with the intent to get better-well over thirty hours a week. In fact, by the age of twenty, the elite performers had each totaled ten thousand hours of practice. By contrast, the merely good students had totaled eight thousand hours, and the future music teachers had totaled just over four thousand hours.

Ericsson and his colleagues then compared amateur pianists with professional pianists. The same pattern emerged. The amateurs never practiced more than about three hours a week over the course of their childhood, and by the age of twenty they had totaled two thousand hours of practice. The professionals, on the other hand, steadily increased their practice time every year, until by the age of twenty they, like the violinists, had reached ten thousand hours.

The striking thing about Ericsson''s study is that he and his colleagues couldn''t find any "naturals," musicians who floated effortlessly to the top while practicing a fraction of the time their peers did. Nor could they find any "grinds," people who worked harder than everyone else, yet just didn''t have what it takes to break the top ranks. Their research suggests that once a musician has enough ability to get into a top music school, the thing that distinguishes one performer from another is how hard he or she works. That''s it. And what''s more, the people at the very top don''t work just harder or even much harder than everyone else. They work much, much harder.

"The emerging picture from such studies is that ten thousand hours of practice is required to achieve the level of mastery associated with being a world-class expert-in anything," writes the neurologist Daniel Levitin. "In study after study, of composers, basketball players, fiction writers, ice skaters, concert pianists, chess players, master criminals, and what have you, this number comes up again and again. Of course, this does not address why some people get more out of their practice sessions than others do. But no one has yet found a case in which true world-class expertise was accomplished in less time. It seems that it takes the brain this long to assimilate all that it needs to know to achieve true mastery."

(The Outliers: The Story of Success, by Malcolm Gladwell)

Question 1 (10 marks)
If you were asked to give an appropriate title for the above extract from Malcolm Gladwell''s book "The Outliers," what would it be and why?', 'Title: "The Ten-Thousand-Hour Rule" (or "Practice, Not Talent, Makes the Expert").

Why:
1. The passage opens by questioning the common belief in innate talent and argues that, the closer psychologists look at gifted people, the smaller the role of talent and the bigger the role of preparation. The title should show this shift from ''talent'' to ''practice''.
2. Its main evidence is Ericsson''s study at Berlin''s Academy of Music: the stars, the ''good'' students and the future music teachers started at the same age, but by twenty the best had practised about 10,000 hours, the good ones 8,000 and the teachers just over 4,000. The same pattern held for amateur and professional pianists.
3. No ''naturals'' (who reached the top with little practice) and no ''grinds'' (who practised hard but failed) were found.
4. Daniel Levitin confirms that ten thousand hours is the figure that appears ''again and again'' for world-class mastery in any field.

Because the number 10,000 hours sums up the whole argument and is memorable, "The Ten-Thousand-Hour Rule" is an appropriate title.', null, '[{"point": "An apt, short title that captures the central idea (e.g. ''The 10,000-Hour Rule'', ''Practice, Not Talent, Makes the Expert'', ''Is There Such a Thing as Innate Talent?'')", "marks": 3}, {"point": "Reason 1: the passage questions innate talent and shows that preparation/ practice explains success (Ericsson''s violinists and pianists)", "marks": 3}, {"point": "Reason 2: the recurring figure of ten thousand hours (Levitin: in every field) is the key finding the title should signal", "marks": 2}, {"point": "Clear, well-organised justification linked to the passage", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'case-study'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2010, older years round 2", "source": {"title": "BCSE 2010 Main Examination, Technical category, Paper I (English Language & GK; Dzongkha)", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, 'me-technical-1-2010r2-cs', 1, null, null, null, null)
  returning id
)
insert into me_q select 'A1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'A1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and relevance', 'Answers exactly what is asked with correct, relevant points (and evidence from the passage where asked).', 4.0, 1 from me_q where key = 'A1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Analysis and examples', 'Explains reasons and effects, gives Bhutanese examples and practical suggestions.', 2.5, 2 from me_q where key = 'A1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language', 'Correct grammar, spelling and vocabulary (Dzongkha items: spelling and honorifics).', 2.0, 3 from me_q where key = 'A1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Logical order, paragraphs or points.', 1.5, 4 from me_q where key = 'A1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'analytical', 'Question 2 (10 marks)
What was the most significant finding about Ericsson''s study about achieving excellence in performance?', 'The most significant finding of Ericsson''s study is that excellence is decided mainly by the amount of purposeful practice, not by innate talent.

1. All the violinists began at about five and practised about the same in the early years. From about age eight the future stars practised more and more - over thirty hours a week by twenty.
2. By age twenty the elite performers had each practised about 10,000 hours, the ''good'' students about 8,000 and the future music teachers just over 4,000. Professional pianists had also reached 10,000 hours, while amateurs had only about 2,000.
3. The researchers could find no ''naturals'' who reached the top with little practice and no ''grinds'' who practised the most but failed to reach the top.
4. Therefore, once a musician has enough ability to get into a top school, the only thing that distinguishes one performer from another is how hard he or she works - and those at the very top work ''much, much harder''.

Levitin adds that about 10,000 hours of practice seems to be needed for world-class mastery in any field.', null, '[{"point": "Main finding: once a person has enough ability to enter a top school, what separates performers is how hard (how much) they practise - the best work much, much harder", "marks": 4}, {"point": "Evidence: by age 20 elite violinists ~10,000 hours, good ~8,000, future teachers ~4,000; professional pianists 10,000 vs amateurs 2,000", "marks": 3}, {"point": "No ''naturals'' and no ''grinds'' were found; about 10,000 hours of purposeful practice is needed for world-class mastery", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'case-study'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2010, older years round 2", "source": {"title": "BCSE 2010 Main Examination, Technical category, Paper I (English Language & GK; Dzongkha)", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, 'me-technical-1-2010r2-cs', 2, null, null, null, null)
  returning id
)
insert into me_q select 'A2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'A2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and relevance', 'Answers exactly what is asked with correct, relevant points (and evidence from the passage where asked).', 4.0, 1 from me_q where key = 'A2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Analysis and examples', 'Explains reasons and effects, gives Bhutanese examples and practical suggestions.', 2.5, 2 from me_q where key = 'A2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language', 'Correct grammar, spelling and vocabulary (Dzongkha items: spelling and honorifics).', 2.0, 3 from me_q where key = 'A2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Logical order, paragraphs or points.', 1.5, 4 from me_q where key = 'A2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'analytical', 'Question 3 (10 marks)
How does the above corroborate the adage, "Genius is one percent inspiration, ninety-nine percent perspiration"?', 'The adage, usually credited to Thomas Edison, means that great achievement comes mostly from sustained hard work (''perspiration'') and only a little from natural gift or a flash of inspiration.

The passage supports this strongly:
1. It argues that the closer we look at gifted people, the smaller the role of innate talent and the bigger the role of preparation.
2. In Ericsson''s study, all the violinists started equally, but the stars practised far more - about 10,000 hours by twenty, compared with 8,000 and 4,000 for the others. Professional pianists also had 10,000 hours, amateurs only 2,000.
3. No ''naturals'' rose to the top without practice: the ''one percent'' of talent only gets a person into a good school; after that, effort decides who becomes excellent.
4. The people at the very top ''work much, much harder'' - the ninety-nine percent of perspiration.
5. Levitin shows the same figure of 10,000 hours for composers, athletes, writers and chess players: no one has reached world-class mastery in less time.

So the extract corroborates the adage: talent may open the door, but long, purposeful practice is what makes a genius. For example, Bhutan''s best archers and athletes reach the top through years of daily training.', null, '[{"point": "Meaning of the adage (Thomas Edison): genius comes mostly from hard work and effort, only a little from natural gift or inspiration", "marks": 3}, {"point": "Link to the passage: success explained by preparation, not talent; elite violinists/ pianists had 10,000 hours; no naturals; top performers work much, much harder", "marks": 4}, {"point": "Levitin''s evidence across fields, the brain needs this long to master; brief own example or conclusion", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'case-study'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2010, older years round 2", "source": {"title": "BCSE 2010 Main Examination, Technical category, Paper I (English Language & GK; Dzongkha)", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, 'me-technical-1-2010r2-cs', 3, null, null, null, null)
  returning id
)
insert into me_q select 'A3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'A3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and relevance', 'Answers exactly what is asked with correct, relevant points (and evidence from the passage where asked).', 4.0, 1 from me_q where key = 'A3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Analysis and examples', 'Explains reasons and effects, gives Bhutanese examples and practical suggestions.', 2.5, 2 from me_q where key = 'A3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language', 'Correct grammar, spelling and vocabulary (Dzongkha items: spelling and honorifics).', 2.0, 3 from me_q where key = 'A3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Logical order, paragraphs or points.', 1.5, 4 from me_q where key = 'A3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'Thimphu has been growing steadily both in size and population over the years. With the resultant growth in development and urbanization, litter and garbage is becoming a big concern.

If you were appointed as the Head of the Thimphu City Corporation (TCC), what arrangements would you put in place to both control the litter and improve the collection and disposal of garbage? (10 marks)', 'As Head of the Thimphu City Corporation, I would act on three fronts: preventing litter, collecting waste better and disposing of it safely.

1. Controlling litter
- Place enough covered bins in markets, bus stops, parks and along streets, and empty them daily.
- Enforce the rules on littering strictly, with on-the-spot fines and city wardens, and publicise the penalties.
- Run awareness campaigns with schools, the media, monks and community leaders; hold regular ''clean Thimphu'' days with residents, offices and volunteers.
- Make shopkeepers responsible for keeping the area in front of their shops clean.

2. Improving collection
- Introduce segregation at source: households and businesses keep wet (food) waste, dry recyclables and hazardous waste separate.
- Run regular, timed door-to-door collection in every zone, including new settlements, with more trucks and trained staff.
- Contract private firms where they are more efficient, and set up a hotline or app for residents to report missed collections or illegal dumping.

3. Better disposal
- Follow ''reduce, reuse, recycle'': support recycling businesses and buy-back of plastics, paper and metal; discourage plastic bags.
- Compost wet waste at community or city composting plants.
- Manage the landfill properly so that only what cannot be recycled reaches it, and treat hospital and other hazardous waste separately.

4. Funding and monitoring
- Charge a modest waste fee, monitor each zone''s cleanliness and reward clean neighbourhoods.

With these arrangements, Thimphu can stay clean even as it grows, in keeping with Bhutan''s commitment to the environment and GNH.', null, '[{"point": "Controlling litter: enough bins in public places, clear rules and fines enforced (Waste Prevention and Management Act), awareness through schools, media, religious and community leaders, clean-up campaigns", "marks": 3}, {"point": "Collection: regular, timed door-to-door collection, segregation at source (wet/ dry/ hazardous), more trucks and staff, collection points in new areas, private contractors, a phone/ app for complaints", "marks": 3}, {"point": "Disposal: reduce-reuse-recycle, composting of wet waste, recycling partners, a properly managed landfill (Memelakha), safe handling of hazardous/ medical waste", "marks": 3}, {"point": "Practical, well-organised plan (funding, monitoring, partnerships)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'topical-issues-waste-management'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2010, older years round 2", "source": {"title": "BCSE 2010 Main Examination, Technical category, Paper I (English Language & GK; Dzongkha)", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'B3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'B3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and relevance', 'Answers exactly what is asked with correct, relevant points (and evidence from the passage where asked).', 4.0, 1 from me_q where key = 'B3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Analysis and examples', 'Explains reasons and effects, gives Bhutanese examples and practical suggestions.', 2.5, 2 from me_q where key = 'B3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language', 'Correct grammar, spelling and vocabulary (Dzongkha items: spelling and honorifics).', 2.0, 3 from me_q where key = 'B3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Logical order, paragraphs or points.', 1.5, 4 from me_q where key = 'B3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Where in Bhutan is the Nehru-Wangchuck, Indo-Bhutan Cultural Centre which was opened on September 21, 2010 located?', null, 'The Nehru-Wangchuck Cultural Centre, opened in 2010, is in Thimphu.', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2010, older years round 2", "source": {"title": "BCSE 2010 Main Examination, Technical category, Paper I (English Language & GK; Dzongkha)", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Thimphu', true, 1), ('B', 'Paro', false, 2), ('C', 'Phuentsholing', false, 3), ('D', 'Bumthang', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Who among the following received ''The Order of the Druk Gyalpo,'' the highest medal of honour in the land?', null, 'The Order of the Druk Gyalpo was first conferred in 2008 on the Royal Grandmother Ashi Kesang Choden Wangchuck and Je Thrizur Tenzin Dendup.', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2010, older years round 2", "source": {"title": "BCSE 2010 Main Examination, Technical category, Paper I (English Language & GK; Dzongkha)", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Dasho Kunzang Wangdi', false, 1), ('B', 'Lyonchhoen Jigmi Y. Thinley', false, 2), ('C', 'Her Majesty Ashi Kesang Choden Wangchuck & His Holiness Je Thrizur Tenzin Dhendup', true, 3), ('D', 'Dasho Karma Ura', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In which city was the Sixteenth SAARC Summit held from 24 to 29 April 2010?', null, 'The 16th SAARC Summit was held in Thimphu in April 2010 - the first summit hosted by Bhutan.', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2010, older years round 2", "source": {"title": "BCSE 2010 Main Examination, Technical category, Paper I (English Language & GK; Dzongkha)", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Male', false, 1), ('B', 'Thimphu', true, 2), ('C', 'Islamabad', false, 3), ('D', 'New Delhi', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Who was the first Secretary General of the United Nations Organization?', null, 'Trygve Lie of Norway was the first UN Secretary-General (1946-1952).', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2010, older years round 2", "source": {"title": "BCSE 2010 Main Examination, Technical category, Paper I (English Language & GK; Dzongkha)", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'U. Thant', false, 1), ('B', 'Trygve Lie', true, 2), ('C', 'Kurt Waldheim', false, 3), ('D', 'Dag Hammarskjold', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Who among the following was awarded the Nobel Prize for Peace in 2010?', null, 'The 2010 Nobel Peace Prize went to Liu Xiaobo of China for his non-violent struggle for human rights.', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2010, older years round 2", "source": {"title": "BCSE 2010 Main Examination, Technical category, Paper I (English Language & GK; Dzongkha)", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Margaret Thatcher', false, 1), ('B', 'A.P.J. Abdul Kalam', false, 2), ('C', 'Desmond Tutu', false, 3), ('D', 'Liu Xiaobo', true, 4)) as v(label, body, ok, pos) where me_q.key = 'C6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which article of our Constitution makes the pursuit of Gross National Happiness (GNH), a principle of state policy?', null, 'Article 9 (Principles of State Policy), section 2: the State shall promote conditions that will enable the pursuit of GNH.', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2010, older years round 2", "source": {"title": "BCSE 2010 Main Examination, Technical category, Paper I (English Language & GK; Dzongkha)", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Article 7', false, 1), ('B', 'Article 5', false, 2), ('C', 'Article 9', true, 3), ('D', 'Article 8', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The 2010 Commonwealth Games, officially known as the XIX Commonwealth Games in which about 6,081 athletes from 71 commonwealth nations competed in, was held in:', null, 'The XIX Commonwealth Games were held in New Delhi, India, in October 2010.', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2010, older years round 2", "source": {"title": "BCSE 2010 Main Examination, Technical category, Paper I (English Language & GK; Dzongkha)", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'New Delhi', true, 1), ('B', 'Durban', false, 2), ('C', 'Cardiff', false, 3), ('D', 'Sydney', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In which year was the General Agreement on Tariffs and Trade (GATT) absorbed into the World Trade Organization (WTO)?', null, 'The WTO replaced GATT as the organisation on 1 January 1995 (GATT''s rules continue inside the WTO).', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2010, older years round 2", "source": {"title": "BCSE 2010 Main Examination, Technical category, Paper I (English Language & GK; Dzongkha)", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C11' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '1992', false, 1), ('B', '1995', true, 2), ('C', '1991', false, 3), ('D', '2000', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is the full form of CTBT?', null, 'CTBT is the Comprehensive Nuclear-Test-Ban Treaty (1996).', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2010, older years round 2", "source": {"title": "BCSE 2010 Main Examination, Technical category, Paper I (English Language & GK; Dzongkha)", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C12' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Comprehensive Technological Ban Treaty', false, 1), ('B', 'Computer Test Ban Treaty', false, 2), ('C', 'Computerization and Technological Ban Treaty', false, 3), ('D', 'Comprehensive (Nuclear) Test Ban Treaty', true, 4)) as v(label, body, ok, pos) where me_q.key = 'C12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The scale that measures the intensity of earthquakes is called the:', null, 'The Richter scale is the earthquake scale among the options (strictly, it measures magnitude; intensity is measured on the Mercalli scale). Beaufort measures wind; vernier and diagonal scales measure length.', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Real stem says ''intensity''; the Richter scale strictly measures magnitude. Kept because only option b is defensible."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2010, older years round 2", "source": {"title": "BCSE 2010 Main Examination, Technical category, Paper I (English Language & GK; Dzongkha)", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C13', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C13' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Richter Scale', true, 1), ('B', 'Vernier Scale', false, 2), ('C', 'Beaufort Scale', false, 3), ('D', 'Diagonal Scale', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In which Dzongkhag did His Majesty the King hold the first public consultation on the Draft Constitution of the Kingdom of Bhutan?', null, 'His Majesty the Fourth Druk Gyalpo began the public consultations on the draft Constitution in Thimphu in October 2005.', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2010, older years round 2", "source": {"title": "BCSE 2010 Main Examination, Technical category, Paper I (English Language & GK; Dzongkha)", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C15', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C15' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Thimphu', true, 1), ('B', 'Bumthang', false, 2), ('C', 'Samdrupjongkhar', false, 3), ('D', 'Trongsa', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The book "Gulliver''s Travels" was written by:', null, 'Gulliver''s Travels (1726) is a satire by the Irish writer Jonathan Swift.', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2010, older years round 2", "source": {"title": "BCSE 2010 Main Examination, Technical category, Paper I (English Language & GK; Dzongkha)", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C16', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C16' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Charles Dickens', false, 1), ('B', 'Jonathan Swift', true, 2), ('C', 'Alexander Dumas', false, 3), ('D', 'Charles Lamb', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The 2012 Olympic Games is scheduled to be held in:', null, 'The 2012 Summer Olympic Games were held in London (Beijing hosted 2008, Tokyo 2020).', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Real 2010 wording (''is scheduled''); the Games have since taken place in London."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2010, older years round 2", "source": {"title": "BCSE 2010 Main Examination, Technical category, Paper I (English Language & GK; Dzongkha)", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C18', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C18' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Beijing', false, 1), ('B', 'Tokyo', false, 2), ('C', 'London', true, 3), ('D', 'New Delhi', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is not associated with the United Nations Organisation (UNO)?', null, 'ILO, WHO and WIPO are UN specialised agencies; ASEAN is a regional association of South-East Asian nations.', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2010, older years round 2", "source": {"title": "BCSE 2010 Main Examination, Technical category, Paper I (English Language & GK; Dzongkha)", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C19', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C19' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'WHO', false, 1), ('B', 'ASEAN', true, 2), ('C', 'WIPO', false, 3), ('D', 'ILO', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'translation', 'འོག་ལུ་ ཨིང་སྐད་ནང་ཡོད་མི་ གསལ་བསྒྲགས་འདི་ ལེགས་ཤོམ་འབད་ རྫོང་ཁ་ནང་ སྐད་སྒྱུར་འབད། (སྐུགས་ ༡༥)

MINISTRY OF HOME AND CULTURAL AFFAIRS
Appeal Announcement

An earthquake measuring 6.3 on the Richter scale hit Bhutan at 2.55 pm on 21st September 2009, causing extensive damages to life and property.

Upon Royal Command, the Hon''ble Prime Minister and high-level government team left for the affected dzongkhags on 23rd September, to assess the damage and also console and condole the victims. The team comprises the Home Minister, Gyalpoi Zimpon and Cabinet Secretary.

Relief works are being carried out aggressively by Dzongkhag administrations and local governments assisted by the Royal Bhutan Army and Regional Offices of the Gyalpoi Zimpon who were deployed immediately after the disaster by His Majesty to construct temporary shelters, repair infrastructure and provide essentials to the affected.

Citizens of all walks of life have expressed their solidarity with the victims. Many have shown desire to make contributions to assist in the relief work.

For contributions in kind or cash to People''s Welfare Fund (kidu fund) please contact zimpon wogma Pema Chewang at mobile number [mobile number]. The office of the Gyalpoi Zimpon will ensure timely and effective distribution of such contributions in consultation with the relevant agencies.

The Royal Government would like to convey our heartfelt gratitude to all who have expressed their concern and have come to our aid in this hour of need.

(Bhutan Today)', 'ནང་སྲིད་དང་ སྤྱི་ལས་ ལྷན་ཁག
རོགས་རམ་ ཞུ་བའི་ གསལ་བསྒྲགས།

སྤྱི་ལོ་ ༢༠༠༩ སྤྱི་ཟླ་ ༩ པའི་ སྤྱི་ཚེས་ ༢༡ ཕྱི་ཆ་ ཆུ་ཚོད་ ༢:༥༥ ལུ་ རིག་ཊར་ ཚད་གཞི་ ༦.༣ ཡོད་པའི་ ས་ཡོམ་ཅིག་ འབྲུག་ལུ་ བྱུང་སྟེ་ མི་ཚེ་དང་ རྒྱུ་དངོས་ལུ་ གནོད་སྐྱོན་ ཚབས་ཆེན་ བྱུང་ཡོད།

མི་དབང་མངའ་བདག་རིན་པོ་ཆེའི་ བཀའ་རྒྱ་བཞིན་ བློན་ཆེན་མཆོག་དང་ གཞུང་གི་ སྡེ་ཚན་ མཐོ་རིམ་ཅིག་ སྤྱི་ཚེས་ ༢༣ ལུ་ གནོད་སྐྱོན་ཕོག་པའི་ རྫོང་ཁག་ཚུ་ནང་ གནོད་སྐྱོན་ བརྟག་ཞིབ་འབད་ནི་དང་ གནོད་སྐྱོན་ཕོག་མི་ཚུ་ལུ་ སེམས་གསོ་དང་ ཐུགས་བསམ་ ཞུ་ནིའི་དོན་ལུ་ ཕེབས་ཡི། སྡེ་ཚན་འདི་ནང་ ནང་སྲིད་བློན་པོ་ རྒྱལ་པོའི་གཟིམ་དཔོན་ དེ་ལས་ ལྷན་རྒྱས་དྲུང་ཆེན་ཚུ་ ཡོད།

མི་དབང་མངའ་བདག་རིན་པོ་ཆེ་གིས་ ས་ཡོམ་བྱུང་ཞིནམ་ལས་ འཕྲལ་ར་ བཏང་གནང་མི་ རྒྱལ་གཞུང་དམག་སྡེ་དང་ རྒྱལ་པོའི་གཟིམ་དཔོན་གྱི་ ལུང་ཕྱོགས་ཡིག་ཚང་ཚུ་གི་ རྒྱབ་སྐྱོར་ཐོག་ལས་ རྫོང་ཁག་བདག་སྐྱོང་དང་ ས་གནས་གཞུང་ཚུ་གིས་ གནས་སྐབས་ཀྱི་ སྡོད་ཁྱིམ་ བརྩིགས་ནི་ གཞི་རྟེན་མཐུན་རྐྱེན་ ལེགས་བཅོས་འབད་ནི་ དེ་ལས་ གནོད་སྐྱོན་ཕོག་མི་ཚུ་ལུ་ དགོས་མཁོ་ཅན་གྱི་ ཅ་ཆས་ བྱིན་ནིའི་ སྐྱོབ་རོགས་ཀྱི་ ལཱ་ཚུ་ ཤུགས་ཅན་སྦེ་ འབད་དོ་ཡོད།

སྤྱི་ཚོགས་ཀྱི་ གནས་རིམ་ ག་ར་ལས་ མི་སེར་ཚུ་གིས་ གནོད་སྐྱོན་ཕོག་མི་ཚུ་ལུ་ སེམས་ཤུགས་དང་ མཐུན་སྒྲིལ་ སྟོན་ཡོདཔ་མ་ཚད་ མི་མང་རབ་ཅིག་གིས་ སྐྱོབ་རོགས་ཀྱི་ ལཱ་ལུ་ རོགས་རམ་ ཞུ་ནིའི་ འདོད་པ་ སྟོན་ཡི།

མི་སེར་སྐྱིད་སྡུག་ དངུལ་འཛིན་ (སྐྱིད་སྡུག་) ལུ་ དངོས་པོ་ ཡང་ན་ དངུལ་ཐོག་ལས་ རོགས་རམ་ ཞུ་ནིའི་དོན་ལུ་ གཟིམ་དཔོན་འོགམ་ པདྨ་ཚེ་དབང་ལུ་ ཁ་པར་ཨང་ [mobile number] ནང་ འབྲེལ་བ་འཐབ་གནང་། རྒྱལ་པོའི་གཟིམ་དཔོན་ ཡིག་ཚང་གིས་ རོགས་རམ་དེ་ཚུ་ འབྲེལ་ཡོད་ ལས་སྡེ་ཚུ་དང་ གྲོས་བསྡུར་འབད་དེ་ དུས་ཚོད་ཁར་ ལེགས་ཤོམ་སྦེ་ བགོ་བཤའ་ རྐྱབ་ནི་ཨིན།

དཀའ་ངལ་གྱི་ དུས་སྐབས་འདི་ནང་ སེམས་ཁར་བཞག་སྟེ་ རོགས་རམ་ ཞུ་མི་ ག་ར་ལུ་ རྒྱལ་གཞུང་གིས་ སེམས་ཁོང་ལས་ བཀའ་དྲིན་ཆེ་ཟེར་ ཞུ་ནི་ཨིན།

(Bhutan Today)', null, '[{"point": "གོ་དོན་ཚངམ་ - དོན་ཚན་ཆ་ཚང་ (ས་ཡོམ་ ༦.༣ ཚེས་ ༢༡/༩/༢༠༠༩ ཆུ་ཚོད་ ༢:༥༥། བློན་ཆེན་དང་ སྡེ་ཚན་ ༢༣ ལུ་ ཕེབས། སྡེ་ཚན་གྱི་ འཐུས་མི། སྐྱོབ་རོགས་ཀྱི་ ལཱ། རོགས་རམ་ སྐྱིད་སྡུག་ དངུལ་འཛིན། བཀའ་དྲིན་ཞུ་ནི།)", "marks": 8}, {"point": "མིང་ ཚེས་གྲངས་ ཨང་གྲངས་ ཀྲིག་ཀྲི། ཞེ་ས་ (ཕེབས། བཀའ་རྒྱ།) བཀོད་རིས།", "marks": 3}, {"point": "ཡིག་སྦྱོར་དང་ བརྡ་སྤྲོད།", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'translation-english-to-dzongkha'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check it before publishing.", "Typed from a scan - compare with the RCSC PDF. (Instruction line only; the English notice is printed and was read with certainty.)", "The mobile number in the notice is replaced by [mobile number] (personal data).", "Official Dzongkha names in the model answer (Ministry of Home and Cultural Affairs, People''s Welfare Fund) should be confirmed."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2010, older years round 2", "source": {"title": "BCSE 2010 Main Examination, Technical category, Paper I (English Language & GK; Dzongkha)", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'T1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'T1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and relevance', 'Answers exactly what is asked with correct, relevant points (and evidence from the passage where asked).', 6.0, 1 from me_q where key = 'T1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Analysis and examples', 'Explains reasons and effects, gives Bhutanese examples and practical suggestions.', 4.0, 2 from me_q where key = 'T1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language', 'Correct grammar, spelling and vocabulary (Dzongkha items: spelling and honorifics).', 3.0, 3 from me_q where key = 'T1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Logical order, paragraphs or points.', 2.0, 4 from me_q where key = 'T1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In which year was archery declared the national sport of Bhutan?', null, 'Archery was declared the national sport in 1971, the year Bhutan joined the United Nations. Source: Bhutan Olympic Committee, https://bhutanolympiccommittee.org/?p=42', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2010, older years round 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '1971', true, 1), ('B', '1991', false, 2), ('C', '1981', false, 3), ('D', '1961', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'How is the Speaker of Bhutan''s National Assembly chosen under the Constitution?', null, 'The National Assembly elects its Speaker and Deputy Speaker from among its own members (Constitution, Article 12).', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2010, older years round 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Elected by a joint sitting of Parliament', false, 1), ('B', 'Appointed by the Druk Gyalpo on the advice of the Prime Minister', false, 2), ('C', 'Nominated by the ruling party', false, 3), ('D', 'Elected by the members of the National Assembly from among themselves', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Bhutan and India established formal diplomatic relations in', null, 'Formal diplomatic relations were established in January 1968 (the Treaty of Friendship dates from 1949; Bhutan joined the UN in 1971). Source: Royal Bhutanese Embassy, New Delhi, https://www.mfa.gov.bt/rbedelhi/about-us/about-the-embassy/', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2010, older years round 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '1971', false, 1), ('B', '1961', false, 2), ('C', '1968', true, 3), ('D', '1949', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Under the Disaster Management Act of Bhutan 2013, the National Disaster Management Authority is chaired by the', null, 'The Act makes the Prime Minister the ex-officio chairperson of the National Disaster Management Authority (the Home Minister is vice chairperson). Source: Disaster Management Act of Bhutan 2013, https://leap.unep.org/en/countries/bt/national-legislation/disaster-management-act-bhutan-2013', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2010, older years round 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'N4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Gyalpoi Zimpon', false, 1), ('B', 'Cabinet Secretary', false, 2), ('C', 'Home Minister', false, 3), ('D', 'Prime Minister', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '༉ ཆིབས་གྲལ་འདི་ འབྲུག་གི་ལམ་སྲོལ་ནང་ མི་ཆེ་མཐོ་དང་ སྐུ་མགྲོན་གལ་ཅན་ཚུ་ལུ་ ཕེབས་བསུ་ཞུ་ནིའི་དོན་ལུ་ འབད་སྲོལ་ཡོད་པའི་ ལམ་སྲོལ་ལོ་རྒྱུས་རིང་ཡོད་པའི་ མཛད་སྒོ་ཅིག་ཨིན། ད་རེས་ནངས་པ་ཡང་ འབྲུག་གི་རྫོང་ཁག་ག་ར་ནང་ ལམ་སྲོལ་འདི་ ཉམས་སྲུང་འབད་དེ་ཡོད།

ཆིབས་གྲལ་འདི་ མི་དབང་མངའ་བདག་རིན་པོ་ཆེ་དང་ རྗེ་མཁན་པོ་ དེ་ལས་ རྒྱལ་ཁབ་གཞན་ལས་ཕེབས་པའི་ སྐུ་མགྲོན་གལ་ཅན་ཚུ་ རྫོང་ ཡང་ན་ མཛད་སྒོའི་ས་ཁོངས་ནང་ ཕེབས་པའི་སྐབས་ལུ་ འབདཝ་ཨིན། རབ་གནས་དང་ མཛད་སྒོ་ཆེ་ཤོས་ཚུ་གི་སྐབས་ལུ་ཡང་ འབད་སྲོལ་ཡོད།

ཆིབས་གྲལ་གྱི་འགོ་ལུ་ སྤོས་ཐོགས་མི་ཚུ་ཡོདཔ་ཨིན། དེ་གི་ཤུལ་ལས་ རྒྱ་གླིང་དང་ དུང་གི་སྒྲ་ ལེགས་ཤོམ་སྦེ་ སྒྲོག་དོ་ཡོདཔ་ཨིན། ཆིབས་གྲལ་ནང་ཞུགས་མི་ཚུ་གིས་ གོ་དང་དཀྲ་ ལེགས་ཤོམ་སྦེ་གྱོན་ཏེ་ བཀབ་ནེ་ བཀབ་སྟེ་ གྲལ་ཐིག་ ཀྲིག་ཀྲི་སྦེ་ འགྱོཝ་ཨིན། སྤོས་ཀྱི་དྲི་མ་དང་ རོལ་མོའི་སྒྲ་གིས་ གདོན་བགེགས་ཚུ་བསལ་ཏེ་ རྟེན་འབྲེལ་བཟང་པོ་ སྒྲིག་ཨིན་ཟེར་ ཡིད་ཆེས་ཡོད།

དེ་མ་ཚད་ ཆིབས་གྲལ་འདི་གིས་ མི་ཆེ་མཐོ་ལུ་ གུས་ཞབས་དང་ དགའ་བསུ་ སྟོན་ཚུགསཔ་མ་ཚད་ ང་བཅས་རའི་ ངོས་འཛིན་དང་ ལམ་སྲོལ་ཁྱད་པར་ཅན་འདི་ རྒྱལ་ཁབ་གཞན་གྱི་མི་ཚུ་ལུ་ ངོ་སྤྲོད་འབད་ཚུགས། ད་རེས་ནངས་པ་ ཆིབས་གྲལ་ནང་ཞུགས་མི་ ན་གཞོན་ཚུ་གིས་ ལམ་སྲོལ་འདི་གི་ དོན་དག་ ཧ་གོ་སྟེ་ ཉམས་སྲུང་འབད་དགོཔ་ཨིན།

ལྟག་གི་ཡིག་རྒྱུགས་ལྷག་ཞིནམ་ལས་ འོག་གི་དྲི་བ་ཚུ་གི་ལན་བྲིས། (སྐུགས་ ༢༠)

༡- ཆིབས་གྲལ་འདི་ ག་ཅི་ཨིན་ན་དང་ ག་གི་སྐབས་ལུ་ འབད་སྲོལ་ཡོདཔ་ཨིན་ན? (༤)', 'ཆིབས་གྲལ་འདི་ མི་ཆེ་མཐོ་དང་ སྐུ་མགྲོན་གལ་ཅན་ཚུ་ལུ་ ཕེབས་བསུ་ཞུ་ནིའི་ མཛད་སྒོ་ཅིག་ཨིན། མི་དབང་མངའ་བདག་རིན་པོ་ཆེ་དང་ རྗེ་མཁན་པོ་ རྒྱལ་ཁབ་གཞན་ལས་ ཕེབས་པའི་ སྐུ་མགྲོན་ཚུ་ རྫོང་ ཡང་ན་ མཛད་སྒོའི་ས་ཁོངས་ནང་ ཕེབས་པའི་སྐབས་ དེ་ལས་ རབ་གནས་དང་ མཛད་སྒོ་ཆེ་ཤོས་ཚུ་གི་སྐབས་ལུ་ འབད་སྲོལ་ཡོད།', null, '[{"point": "ཆིབས་གྲལ་ - མི་ཆེ་མཐོ་དང་ སྐུ་མགྲོན་གལ་ཅན་ཚུ་ལུ་ ཕེབས་བསུ་ཞུ་ནིའི་ མཛད་སྒོ།", "marks": 2}, {"point": "མི་དབང་མངའ་བདག་རིན་པོ་ཆེ་ རྗེ་མཁན་པོ་ སྐུ་མགྲོན་ཚུ་ ཕེབས་པའི་སྐབས་ དེ་ལས་ རབ་གནས་དང་ མཛད་སྒོ་ཆེ་ཤོས་ཀྱི་སྐབས།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'dzongkha-comprehension'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 4,
    432, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check it before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2010, older years round 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-1-2010r2-dz', 1, null, null, null, null)
  returning id
)
insert into me_q select 'D1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and relevance', 'Answers exactly what is asked with correct, relevant points (and evidence from the passage where asked).', 1.5, 1 from me_q where key = 'D1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Analysis and examples', 'Explains reasons and effects, gives Bhutanese examples and practical suggestions.', 1.0, 2 from me_q where key = 'D1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language', 'Correct grammar, spelling and vocabulary (Dzongkha items: spelling and honorifics).', 1.0, 3 from me_q where key = 'D1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Logical order, paragraphs or points.', 0.5, 4 from me_q where key = 'D1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '༢- ཆིབས་གྲལ་གྱི་འགོ་ལུ་ སྤོས་ཐོགས་ཏེ་ རོལ་མོ་བཏང་དགོ་པའི་ དགོས་པ་ག་ཅི་སྨོ? (༤)', 'སྤོས་ཀྱི་དྲི་མ་དང་ རྒྱ་གླིང་དང་ དུང་གི་ སྒྲ་གིས་ གདོན་བགེགས་ཚུ་ བསལ་ཏེ་ རྟེན་འབྲེལ་བཟང་པོ་ སྒྲིག་ཨིན་ཟེར་ ཡིད་ཆེས་ཡོད། དེ་མ་ཚད་ ཕེབས་མི་ མི་ཆེ་མཐོ་ལུ་ གུས་ཞབས་དང་ དགའ་བསུ་ སྟོན་ནིའི་དོན་ལུ་ཨིན།', null, '[{"point": "སྤོས་ཀྱི་དྲི་མ་དང་ རོལ་མོའི་སྒྲ་གིས་ གདོན་བགེགས་ཚུ་ བསལ་ནི།", "marks": 2}, {"point": "རྟེན་འབྲེལ་བཟང་པོ་ སྒྲིག་ནི་ (གུས་ཞབས་དང་ དགའ་བསུ་ སྟོན་ནི)།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'dzongkha-comprehension'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 4,
    432, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check it before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2010, older years round 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-1-2010r2-dz', 2, null, null, null, null)
  returning id
)
insert into me_q select 'D2', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and relevance', 'Answers exactly what is asked with correct, relevant points (and evidence from the passage where asked).', 1.5, 1 from me_q where key = 'D2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Analysis and examples', 'Explains reasons and effects, gives Bhutanese examples and practical suggestions.', 1.0, 2 from me_q where key = 'D2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language', 'Correct grammar, spelling and vocabulary (Dzongkha items: spelling and honorifics).', 1.0, 3 from me_q where key = 'D2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Logical order, paragraphs or points.', 0.5, 4 from me_q where key = 'D2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '༣- ཆིབས་གྲལ་ནང་ཞུགས་མི་ཚུ་གིས་ ག་དེ་སྦེ་ གྱོན་ཏེ་ ག་དེ་སྦེ་ འགྱོཝ་ཨིན་ན? (༤)', 'ཆིབས་གྲལ་ནང་ཞུགས་མི་ཚུ་གིས་ གོ་དང་དཀྲ་ ལེགས་ཤོམ་སྦེ་ གྱོན་ཏེ་ བཀབ་ནེ་ བཀབ་སྟེ་ གྲལ་ཐིག་ ཀྲིག་ཀྲི་སྦེ་ འགྱོཝ་ཨིན། འགོ་ལུ་ སྤོས་ཐོགས་མི་ཚུ་ དེ་གི་ཤུལ་ལས་ རྒྱ་གླིང་དང་ དུང་གི་སྒྲ་ ཡོདཔ་ཨིན།', null, '[{"point": "གོ་དང་དཀྲ་ ལེགས་ཤོམ་སྦེ་ གྱོན་ཏེ་ བཀབ་ནེ་ བཀབ་དགོ།", "marks": 2}, {"point": "གྲལ་ཐིག་ ཀྲིག་ཀྲི་སྦེ་ འགྱོཝ་ཨིན། (འགོ་ལུ་ སྤོས་ཐོགས་མི་ ཤུལ་ལས་ རྒྱ་གླིང་དང་ དུང་)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'dzongkha-comprehension'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 4,
    432, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check it before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2010, older years round 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-1-2010r2-dz', 3, null, null, null, null)
  returning id
)
insert into me_q select 'D3', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and relevance', 'Answers exactly what is asked with correct, relevant points (and evidence from the passage where asked).', 1.5, 1 from me_q where key = 'D3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Analysis and examples', 'Explains reasons and effects, gives Bhutanese examples and practical suggestions.', 1.0, 2 from me_q where key = 'D3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language', 'Correct grammar, spelling and vocabulary (Dzongkha items: spelling and honorifics).', 1.0, 3 from me_q where key = 'D3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Logical order, paragraphs or points.', 0.5, 4 from me_q where key = 'D3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '༤- ད་རེས་ནངས་པའི་ དུས་ཚོད་ནང་ ཆིབས་གྲལ་གྱི་ལམ་སྲོལ་འདི་ དགོས་པ་ཡོད་མེད་ཀྱི་ ཁྱོད་རའི་ བསམ་འཆར་བྲིས། (༤)', 'ངེ་གི་བསམ་འཆར་ལུ་ ད་རེས་ནངས་པ་ཡང་ ཆིབས་གྲལ་གྱི་ ལམ་སྲོལ་འདི་ དགོས་པ་ཡོད། དེ་འབདཝ་ད་ འ་ནི་གིས་ མི་ཆེ་མཐོ་དང་ སྐུ་མགྲོན་ཚུ་ལུ་ གུས་ཞབས་དང་ དགའ་བསུ་ སྟོན་ཚུགས། དེ་མ་ཚད་ འབྲུག་གི་ ངོས་འཛིན་དང་ ལམ་སྲོལ་ཁྱད་པར་ཅན་འདི་ རྒྱལ་ཁབ་གཞན་གྱི་ མི་ཚུ་ལུ་ ངོ་སྤྲོད་འབད་ཚུགས། ཨིན་རུང་ ཟད་འགྲོ་དང་ དུས་ཚོད་ མང་དྲགས་མ་སོང་པར་ འབད་དགོ།', null, '[{"point": "བསམ་འཆར་ གསལ་ཏོག་ཏོ།", "marks": 1}, {"point": "རྒྱུ་མཚན་ ཉུང་མཐའ་ གཉིས་ (གུས་ཞབས། རྟེན་འབྲེལ། ངོས་འཛིན། སྐུ་མགྲོན་ལུ་ ལམ་སྲོལ་ ངོ་སྤྲོད།) ཡང་ན་ (ཟད་འགྲོ། དུས་ཚོད།)", "marks": 2}, {"point": "ཡིག་སྡེབ་དང་ བརྡ་སྤྲོད་ ཀྲིག་ཀྲི།", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'dzongkha-comprehension'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 4,
    432, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check it before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2010, older years round 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-1-2010r2-dz', 4, null, null, null, null)
  returning id
)
insert into me_q select 'D4', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and relevance', 'Answers exactly what is asked with correct, relevant points (and evidence from the passage where asked).', 1.5, 1 from me_q where key = 'D4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Analysis and examples', 'Explains reasons and effects, gives Bhutanese examples and practical suggestions.', 1.0, 2 from me_q where key = 'D4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language', 'Correct grammar, spelling and vocabulary (Dzongkha items: spelling and honorifics).', 1.0, 3 from me_q where key = 'D4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Logical order, paragraphs or points.', 0.5, 4 from me_q where key = 'D4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '༥- ཆིབས་གྲལ་གྱི་ལམ་སྲོལ་འདི་གིས་ ང་བཅས་ར་གི་ ལམ་སྲོལ་ ཉམས་སྲུང་འབད་ནི་ལུ་ ཕན་པ་ཡོད་མེད་ཀྱི་ ཞིབ་དཔྱད་ཐུང་ཀུ་ཅིག་བྲིས། (༤)', 'ཆིབས་གྲལ་གྱི་ ལམ་སྲོལ་འདི་གིས་ ང་བཅས་ར་གི་ ལམ་སྲོལ་ ཉམས་སྲུང་འབད་ནི་ལུ་ ཕན་པ་ ཡོད། ཆིབས་གྲལ་ནང་ ཞུགས་མི་ ན་གཞོན་ཚུ་གིས་ གོ་དཀྲ་དང་ བཀབ་ནེ་ གྱོན་ཐངས་ རོལ་མོ་དང་ གུས་ཞབས་ཀྱི་ ལམ་སྲོལ་ཚུ་ ལག་ལེན་ཐོག་ལས་ སྦྱོང་ཚུགས། ཨིན་རུང་ ལམ་སྲོལ་འདི་གི་ དོན་དག་ ཧ་གོ་སྟེ་ མ་འབད་བ་ཅིན་ སྟོན་ཚུལ་རྐྱངམ་ཅིག་ ཨིན་འགྱོཝ་ཨིན། དེ་འབདཝ་ལས་ ཕམ་དང་ སློབ་དཔོན་ཚུ་གིས་ དོན་དག་ སློབ་སྟོན་འབད་དགོ།', null, '[{"point": "ཕན་པ་ཡོད་མེད་ཀྱི་ ཁ་ཐུག་ གསལ་ཏོག་ཏོ།", "marks": 1}, {"point": "རྒྱུ་མཚན་ (ན་གཞོན་ཚུ་ ཆིབས་གྲལ་ནང་ཞུགས་ཏེ་ སྦྱོང་ཚུགས། གོ་དཀྲ་ བཀབ་ནེ་ རོལ་མོའི་ ལམ་སྲོལ་ཚུ་ ཉམས་སྲུང་། དོན་དག་ ཧ་གོ་དགོ།)", "marks": 2}, {"point": "ཡིག་སྡེབ་དང་ བརྡ་སྤྲོད་ ཀྲིག་ཀྲི།", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'dzongkha-comprehension'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 4,
    432, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check it before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2010, older years round 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-1-2010r2-dz', 5, null, null, null, null)
  returning id
)
insert into me_q select 'D5', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and relevance', 'Answers exactly what is asked with correct, relevant points (and evidence from the passage where asked).', 1.5, 1 from me_q where key = 'D5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Analysis and examples', 'Explains reasons and effects, gives Bhutanese examples and practical suggestions.', 1.0, 2 from me_q where key = 'D5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language', 'Correct grammar, spelling and vocabulary (Dzongkha items: spelling and honorifics).', 1.0, 3 from me_q where key = 'D5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Logical order, paragraphs or points.', 0.5, 4 from me_q where key = 'D5';
commit;
