-- ME Paper I (Technical): BCSE 2015, round 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'language-general-knowledge'), 'case-study', 'Case study' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'language-general-knowledge'), 'dzongkha-comprehension', 'Dzongkha comprehension' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'language-general-knowledge'), 'general-knowledge', 'General knowledge' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'language-general-knowledge'), 'topical-issues-hydropower-and-the-economy', 'Topical issues: hydropower and the economy' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'language-general-knowledge'), 'topical-issues-language-policy', 'Topical issues: language policy' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'language-general-knowledge'), 'topical-issues-maternity-leave', 'Topical issues: maternity leave' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'language-general-knowledge'), 'translation-english-to-dzongkha', 'Translation: English to Dzongkha' on conflict (subject_id, slug) do nothing;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'analytical', 'Read the following passage and answer ALL THREE questions.

The city of Nogales is cut in half by a fence. If you stand by it and look north, you''ll see Nogales, Arizona, located in Santa Cruz County. The income of the average household there is about $30,000 a year. Most teenagers are in school, and the majority of the adults are high school graduates. Despite all the arguments people make about how deficient the U.S. health care system is, the population is relatively healthy, with high life expectancy by global standards. Many of the residents are above age sixty-five and have access to Medicare. It''s just one of the many services the government provides that most take for granted, such as electricity, telephones, a sewage system, public health, a road network linking them to other cities in the area and to the rest of the United States, and, last but not least, law and order. The people of Nogales, Arizona, can go about their daily activities without fear for life or safety and not constantly afraid of theft, expropriation, or other things that might jeopardize their investments in their businesses and houses. Equally important, the residents of Nogales, Arizona, take it for granted that, with all its inefficiency and occasional corruption, the government is their agent. They can vote to replace their mayor, congressmen, and senators; they vote in the presidential elections that determine who will lead their country. Democracy is second nature to them.

Life south of the fence, just a few feet away, is rather different. While the residents of Nogales, Sonora, live in a relatively prosperous part of Mexico, the income of the average household there is about one-third that in Nogales, Arizona. Most adults in Nogales, Sonora, do not have a high school degree, and many teenagers are not in school. Mothers have to worry about high rates of infant mortality. Poor public health conditions mean it''s no surprise that the residents of Nogales, Sonora, do not live as long as their northern neighbors. They also don''t have access to many public amenities. Roads are in bad condition south of the fence. Law and order is in worse condition. Crime is high, and opening a business is a risky activity. Not only do you risk robbery, but getting all the permissions and greasing all the palms just to open is no easy endeavor. Residents of Nogales, Sonora, live with politicians'' corruption and ineptitude every day.

In contrast to their northern neighbors, democracy is a very recent experience for them. Until the political reforms of 2000, Nogales, Sonora, just like the rest of Mexico, was under the corrupt control of the Institutional Revolutionary Party, or Partido Revolucionario Institucional (PRI). How could the two halves of what is essentially the same city be so different? There is no difference in geography, climate, or the types of diseases prevalent in the area, since germs do not face any restrictions crossing back and forth between the United States and Mexico. Of course, health conditions are very different, but this has nothing to do with the disease environment; it is because the people south of the border live with inferior sanitary conditions and lack decent health care.

But perhaps the residents are very different. Could it be that the residents of Nogales, Arizona, are grandchildren of migrants from Europe, while those in the south are descendants of Aztecs? Not so. The backgrounds of people on both sides of the border are quite similar. After Mexico became independent from Spain in 1821, the area around "Los dos Nogales" was part of the Mexican state of Vieja California and remained so even after the Mexican-American War of 1846-1848. Indeed, it was only after the Gadsden Purchase of 1853 that the U.S. border was extended into this area. It was Lieutenant N. Michler who, while surveying the border, noted the presence of the "pretty little valley of Los Nogales." Here, on either side of the border, the two cities rose up. The inhabitants of Nogales, Arizona, and Nogales, Sonora, share ancestors, enjoy the same food and the same music, and, we would hazard to say, have the same "culture."

Of course, there is a very simple and obvious explanation for the differences between the two halves of Nogales that you''ve probably long since guessed: the very border that defines the two halves. Nogales, Arizona, is in the United States. Its inhabitants have access to the economic institutions of the United States, which enable them to choose their occupations freely, acquire schooling and skills, and encourage their employers to invest in the best technology, which leads to higher wages for them. They also have access to political institutions that allow them to take part in the democratic process, to elect their representatives, and replace them if they misbehave. In consequence, politicians provide the basic services (ranging from public health to roads to law and order) that the citizens demand. Those of Nogales, Sonora, are not so lucky. They live in a different world shaped by different institutions. These different institutions create very disparate incentives for the inhabitants of the two Nogaleses and for the entrepreneurs and businesses willing to invest there. These incentives created by the different institutions of the Nogaleses and the countries in which they are situated are the main reason for the differences in economic prosperity on the two sides of the border.

Why are the institutions of the United States so much more conducive to economic success than those of Mexico or, for that matter, the rest of Latin America? The answer to this question lies in the way the different societies formed during the early colonial period. An institutional divergence took place then, with implications lasting into the present day. To understand this divergence we must begin right at the foundation of the colonies in North and Latin America.

Question 1 (10 marks)
How do the two cities (the city of Nogales, Arizona and the city of Nogales, Sonora) differ despite the fact that these two cities are separated just by a fence?', 'Although only a fence separates them, the two halves of Nogales differ in almost every aspect of life.

1. Income: the average household in Nogales, Arizona earns about $30,000 a year; in Nogales, Sonora it earns only about one-third of that.
2. Education: in Arizona most teenagers are in school and most adults have finished high school; in Sonora most adults have no high-school degree and many teenagers are out of school.
3. Health: Arizona''s people are relatively healthy with high life expectancy, and the elderly have Medicare. In Sonora mothers worry about high infant mortality, sanitation and health care are poor, and people do not live as long.
4. Public services: Arizona has electricity, telephones, sewage, public health and good roads that residents take for granted; Sonora lacks many amenities and its roads are bad.
5. Law and order and business: people in Arizona live without fear for their safety or their investments. In Sonora crime is high, and opening a business means risking robbery and getting many permissions and paying bribes.
6. Government: for Arizona''s residents the government is their agent; they can vote out mayors, congressmen, senators and the president, and democracy is second nature. Sonora''s residents live daily with corrupt and inept politicians, and democracy came only after the political reforms of 2000 ended the PRI''s control.

In short, the north enjoys prosperity, security and accountable government; the south does not.', null, '[{"point": "Income and education: household income in Sonora about one-third of Arizona; most adults in Arizona are high-school graduates and teenagers in school, unlike Sonora", "marks": 3}, {"point": "Health and public services: Arizona - healthy, long-lived, Medicare, electricity, sewage, roads; Sonora - high infant mortality, shorter lives, poor roads and amenities", "marks": 3}, {"point": "Law and order and business: Arizona - safe, investments secure; Sonora - high crime, risky to open a business, permits and bribes", "marks": 2}, {"point": "Government: Arizona - democracy is second nature, government is the people''s agent; Sonora - corruption and ineptitude, democracy only since 2000 (PRI rule)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'case-study'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2015, round 1", "source": {"title": "BCSE 2015 Main Examination, Technical category, Paper I (Languages and GK)", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, 'me-technical-1-2015r1-cs', 1, null, null, null, null)
  returning id
)
insert into me_q select 'A1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'A1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and relevance', 'Answers exactly what is asked with correct, relevant points (and evidence from the passage where asked).', 4.0, 1 from me_q where key = 'A1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Analysis and examples', 'Explains reasons and effects, gives Bhutanese examples and practical suggestions.', 2.5, 2 from me_q where key = 'A1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language', 'Correct grammar, spelling and vocabulary (Dzongkha items: spelling and honorifics).', 2.0, 3 from me_q where key = 'A1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Logical order, paragraphs or points.', 1.5, 4 from me_q where key = 'A1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'analytical', 'Question 2 (10 marks)
How could the two halves (city of Nogales, Arizona in the north and the city of Nogales, Sonora in the south) of what is essentially the same city be so different? What are the reasons for the differences?', 'The authors first rule out the usual explanations.

1. Geography, climate and disease: the two halves share the same location and climate, and germs cross the border freely. Health differs only because the south has poorer sanitation and health care.
2. People and culture: the residents are not different peoples. Both sides share ancestors, food, music and, the authors suggest, culture. The area was Mexican until the Gadsden Purchase of 1853 extended the US border into it.

The real reason is the border itself, because it decides which institutions people live under:
3. Economic institutions: in the United States people can choose their occupations freely, get schooling and skills, and employers are encouraged to invest in the best technology, which raises wages. Property and investments are secure.
4. Political institutions: US citizens take part in democracy, elect their representatives and remove them if they misbehave, so politicians must provide public health, roads and law and order. In Mexico, corrupt one-party (PRI) rule lasted until 2000.
5. Incentives: these different institutions create very different incentives for residents, entrepreneurs and investors, which is the main cause of the gap in prosperity.

The authors trace these institutional differences back to how the colonies of North and Latin America were founded.', null, '[{"point": "Not geography, climate or disease: same location and germs cross freely; health differs only because of sanitation and care", "marks": 2}, {"point": "Not people or culture: shared ancestors, food, music and culture; area was Mexican until the Gadsden Purchase (1853)", "marks": 2}, {"point": "The real reason - the border and its institutions: US economic institutions (free choice of jobs, schooling and skills, investment in technology, higher wages)", "marks": 3}, {"point": "US political institutions (democracy, accountability, voting out leaders) so politicians provide services; different incentives for people and investors; roots in colonial history", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'case-study'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2015, round 1", "source": {"title": "BCSE 2015 Main Examination, Technical category, Paper I (Languages and GK)", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, 'me-technical-1-2015r1-cs', 2, null, null, null, null)
  returning id
)
insert into me_q select 'A2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'A2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and relevance', 'Answers exactly what is asked with correct, relevant points (and evidence from the passage where asked).', 4.0, 1 from me_q where key = 'A2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Analysis and examples', 'Explains reasons and effects, gives Bhutanese examples and practical suggestions.', 2.5, 2 from me_q where key = 'A2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language', 'Correct grammar, spelling and vocabulary (Dzongkha items: spelling and honorifics).', 2.0, 3 from me_q where key = 'A2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Logical order, paragraphs or points.', 1.5, 4 from me_q where key = 'A2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'analytical', 'Question 3 (10 marks)
In your opinion why are the institutions of the United States so much more conducive to economic success than institutions in Bhutan or, for that matter, the rest of the countries in the world?', 'In my opinion, US institutions favour economic success because they are inclusive: they give most people both the opportunity and the incentive to work, invest and innovate.

1. Secure property rights and the rule of law: people and firms know their land, houses, businesses and ideas (patents) are protected, and contracts are enforced by courts. This encourages long-term investment.
2. Open markets: it is relatively easy to start a business and compete; finance such as banks and venture capital is available, so new ideas reach the market.
3. Accountable politics: power is divided among the president, Congress, independent courts and states, and leaders can be voted out. A free press exposes wrongdoing. Politicians therefore have to provide roads, schools and law and order.
4. Education and innovation: universities, research and freedom of movement attract talent from all over the world.

Bhutan: Bhutan has many strengths - a stable democracy under the Constitution, low corruption by regional standards, free education and health care, and policies guided by GNH. But its economy depends heavily on hydropower and the government; the private sector is small; getting licences and permits can be slow; access to credit and markets is limited; and many young people prefer government jobs to entrepreneurship.

Conclusion: no country''s institutions are perfect, and the US also has inequality and political division. But Bhutan could learn by simplifying business rules, protecting property and contracts, strengthening courts and the media, and supporting innovation and private enterprise.', null, '[{"point": "Features of US institutions: secure property rights, rule of law and contract enforcement, free markets and easy entry for new businesses", "marks": 3}, {"point": "Political side: checks and balances, accountable elected leaders, free press, independent courts; rewards for innovation, education and finance (venture capital)", "marks": 3}, {"point": "Comparison with Bhutan: strengths (stable, low-corruption governance, Constitution, free education and health) and limits (small private sector, permits and red tape, access to credit, hydropower dependence)", "marks": 3}, {"point": "Own opinion/ conclusion with suggestions", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'case-study'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2015, round 1", "source": {"title": "BCSE 2015 Main Examination, Technical category, Paper I (Languages and GK)", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, 'me-technical-1-2015r1-cs', 3, null, null, null, null)
  returning id
)
insert into me_q select 'A3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'A3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and relevance', 'Answers exactly what is asked with correct, relevant points (and evidence from the passage where asked).', 4.0, 1 from me_q where key = 'A3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Analysis and examples', 'Explains reasons and effects, gives Bhutanese examples and practical suggestions.', 2.5, 2 from me_q where key = 'A3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language', 'Correct grammar, spelling and vocabulary (Dzongkha items: spelling and honorifics).', 2.0, 3 from me_q where key = 'A3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Logical order, paragraphs or points.', 1.5, 4 from me_q where key = 'A3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'Bhutan has over 20 distinct native languages, but only Dzongkha is taught formally in the school along with English as a second language. At the same time, the government expresses concern about other native languages being on the verge of extinction. Do you think it is time that Bhutan should consider reforming language education policy? Evaluate the pros and cons of including other native languages in the general education curriculum. (10 marks)', 'Bhutan''s many native languages - such as Tshangla (Sharchopkha), Lhotshamkha, Khengkha, Bumthangkha, Kurtoepkha, Lakha, Brokpa and Monpa - carry the culture of their communities, but several are spoken by only a few thousand people or fewer and are being lost as children switch to Dzongkha and English.

My view: Bhutan should reform its policy carefully - not by making every language a school subject, but by giving them a place in education and the community.

Pros of including native languages:
1. Preservation: teaching a language is one of the best ways to keep it alive, with its songs, stories, rituals and knowledge of nature.
2. Better learning: research shows children understand concepts faster when early lessons use their mother tongue, and then learn other languages more easily.
3. Identity and respect: it values every community and strengthens pride in diversity within the nation.

Cons:
1. National unity: Dzongkha, the national language, helps unite the country; too many school languages could weaken it.
2. Practical limits: most native languages have no standard script, textbooks or trained teachers; preparing them would be costly.
3. Load on students: the curriculum is already heavy with Dzongkha, English and other subjects.
4. Mixed classrooms: in towns, one class may have speakers of many languages, and families move often.

Conclusion and suggestions: keep Dzongkha and English as the main languages, but document and record endangered languages, allow local languages in early grades or as optional clubs and community classes, train local teachers, and use radio, video and apps. This balances unity with the protection of Bhutan''s linguistic heritage.', null, '[{"point": "Clear stand on reforming the policy", "marks": 2}, {"point": "Pros: preserves endangered languages, culture, oral literature and identity; children learn better in their mother tongue early on; respects diversity", "marks": 3}, {"point": "Cons: national unity and Dzongkha as national language; cost, lack of teachers, scripts and materials; heavier curriculum; many small languages; mobility of families", "marks": 3}, {"point": "Balanced conclusion/ practical suggestions (documentation, optional or early-grade use, community classes, Dzongkha Development Commission work)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'topical-issues-language-policy'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2015, round 1", "source": {"title": "BCSE 2015 Main Examination, Technical category, Paper I (Languages and GK)", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'B1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'B1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and relevance', 'Answers exactly what is asked with correct, relevant points (and evidence from the passage where asked).', 4.0, 1 from me_q where key = 'B1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Analysis and examples', 'Explains reasons and effects, gives Bhutanese examples and practical suggestions.', 2.5, 2 from me_q where key = 'B1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language', 'Correct grammar, spelling and vocabulary (Dzongkha items: spelling and honorifics).', 2.0, 3 from me_q where key = 'B1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Logical order, paragraphs or points.', 1.5, 4 from me_q where key = 'B1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Vodka, Galliano and orange juice are used to make which classic cocktail?', null, 'A Harvey Wallbanger is a screwdriver (vodka and orange juice) topped with the Italian liqueur Galliano.', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2015, round 1", "source": {"title": "BCSE 2015 Main Examination, Technical category, Paper I (Languages and GK)", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Boulevardier', false, 1), ('B', 'Bloody Mary', false, 2), ('C', 'Margarita', false, 3), ('D', 'Harvey Wallbanger', true, 4)) as v(label, body, ok, pos) where me_q.key = 'C1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which children''s classic book was written by Anna Sewell?', null, 'Anna Sewell wrote Black Beauty (1877), told from the point of view of a horse.', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2015, round 1", "source": {"title": "BCSE 2015 Main Examination, Technical category, Paper I (Languages and GK)", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Black Beauty', true, 1), ('B', 'Famous classics for girls', false, 2), ('C', 'A best loved library', false, 3), ('D', 'A treasury of classic stories', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which river forms the eastern section of the border between England and Scotland?', null, 'The River Tweed forms part of the eastern Anglo-Scottish border before reaching the sea at Berwick-upon-Tweed.', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2015, round 1", "source": {"title": "BCSE 2015 Main Examination, Technical category, Paper I (Languages and GK)", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Avon', false, 1), ('B', 'Tees', false, 2), ('C', 'Tweed', true, 3), ('D', 'Tyne', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'If cats are feline, what are sheep?', null, '''Ovine'' is the adjective for sheep, as ''feline'' is for cats (Bovidae is the family name, not the adjective).', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2015, round 1", "source": {"title": "BCSE 2015 Main Examination, Technical category, Paper I (Languages and GK)", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Ovine', true, 1), ('B', 'Amphibia', false, 2), ('C', 'Bovidae', false, 3), ('D', 'Arachnida', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'For which fruit is the US state of Georgia famous?', null, 'Georgia is known as ''the Peach State''.', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2015, round 1", "source": {"title": "BCSE 2015 Main Examination, Technical category, Paper I (Languages and GK)", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Kiwi', false, 1), ('B', 'Peach', true, 2), ('C', 'Grapes', false, 3), ('D', 'Blueberry', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which is the financial centre and main city of Switzerland?', null, 'Zurich is Switzerland''s largest city and financial centre; Bern is the federal city (seat of government).', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2015, round 1", "source": {"title": "BCSE 2015 Main Examination, Technical category, Paper I (Languages and GK)", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Bern', false, 1), ('B', 'Zurich', true, 2), ('C', 'Geneva', false, 3), ('D', 'Basel', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In which city was Martin Luther King assassinated in 1968?', null, 'Martin Luther King Jr. was shot on 4 April 1968 at the Lorraine Motel in Memphis, Tennessee.', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2015, round 1", "source": {"title": "BCSE 2015 Main Examination, Technical category, Paper I (Languages and GK)", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Memphis, Tennessee', true, 1), ('B', 'Bennett, Colorado', false, 2), ('C', 'Casa Grande, Arizona', false, 3), ('D', 'Alabaster, Alabama', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is the word used to describe an animal/plant that is both male and female?', null, 'An organism with both male and female reproductive organs (e.g. earthworms, many flowering plants) is a hermaphrodite.', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2015, round 1", "source": {"title": "BCSE 2015 Main Examination, Technical category, Paper I (Languages and GK)", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Androgynous', false, 1), ('B', 'Intersex', false, 2), ('C', 'Transgender', false, 3), ('D', 'Hermaphrodite', true, 4)) as v(label, body, ok, pos) where me_q.key = 'C9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Who won six consecutive Wimbledon singles titles in the 1980s?', null, 'Martina Navratilova won six Wimbledon singles titles in a row, 1982-1987 (William Renshaw''s six were in the 1880s).', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2015, round 1", "source": {"title": "BCSE 2015 Main Examination, Technical category, Paper I (Languages and GK)", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'John McEnroe', false, 1), ('B', 'Martina Navratilova', true, 2), ('C', 'William Renshaw', false, 3), ('D', 'Jimmy Connors', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In which country did the Mau Mau uprising (1952-60) occur?', null, 'The Mau Mau uprising was a revolt against British colonial rule in Kenya.', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2015, round 1", "source": {"title": "BCSE 2015 Main Examination, Technical category, Paper I (Languages and GK)", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C11' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Cuba', false, 1), ('B', 'Britain', false, 2), ('C', 'South Africa', false, 3), ('D', 'Kenya', true, 4)) as v(label, body, ok, pos) where me_q.key = 'C11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What does a numismatist study or collect?', null, 'Numismatics is the study and collection of coins, banknotes and medals (stamp collecting is philately).', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2015, round 1", "source": {"title": "BCSE 2015 Main Examination, Technical category, Paper I (Languages and GK)", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C12' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Stamps', false, 1), ('B', 'Teddy bears', false, 2), ('C', 'Coins', true, 3), ('D', 'Post cards', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which guitarist is known as Slow-hand?', null, '''Slowhand'' is the nickname of the English guitarist Eric Clapton.', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2015, round 1", "source": {"title": "BCSE 2015 Main Examination, Technical category, Paper I (Languages and GK)", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C13', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C13' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Augus Young', false, 1), ('B', 'Jimmy Page', false, 2), ('C', 'Eric Clapton', true, 3), ('D', 'Buddy Guy', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is infant whale commonly called?', null, 'A young whale is called a calf.', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2015, round 1", "source": {"title": "BCSE 2015 Main Examination, Technical category, Paper I (Languages and GK)", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C14', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C14' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Calf', true, 1), ('B', 'Fawn', false, 2), ('C', 'Pup', false, 3), ('D', 'Cub', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which term, usually applied to legal evidence, means ''at first sight''?', null, '''Prima facie'' is Latin for ''at first sight'' - evidence sufficient unless rebutted.', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2015, round 1", "source": {"title": "BCSE 2015 Main Examination, Technical category, Paper I (Languages and GK)", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C15', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C15' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Prima Facie', true, 1), ('B', 'Plaintiff', false, 2), ('C', 'Depositions', false, 3), ('D', 'Docket', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What do the British call the vegetables that Americans call zucchini?', null, 'Zucchini are called courgettes in British English (aubergine is the British word for eggplant).', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2015, round 1", "source": {"title": "BCSE 2015 Main Examination, Technical category, Paper I (Languages and GK)", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C16', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C16' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Marrow', false, 1), ('B', 'Courgettes', true, 2), ('C', 'Aubergine', false, 3), ('D', 'Pumpkin', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In which Dickens novel was Miss Havisham jilted on her wedding day?', null, 'Miss Havisham, jilted at the altar, appears in Great Expectations (1861).', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2015, round 1", "source": {"title": "BCSE 2015 Main Examination, Technical category, Paper I (Languages and GK)", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C17', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C17' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'A House to Let', false, 1), ('B', 'Great Expectations', true, 2), ('C', 'Mrs Lirriper', false, 3), ('D', 'The Magic Fishbone', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is an otter''s home called?', null, 'An otter''s den is called a holt (or couch).', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2015, round 1", "source": {"title": "BCSE 2015 Main Examination, Technical category, Paper I (Languages and GK)", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C18', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C18' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Den', false, 1), ('B', 'Coop', false, 2), ('C', 'Holt', true, 3), ('D', 'Nest', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The South Asian Association for Regional Cooperation (SAARC) was established on:', null, 'SAARC was founded in Dhaka on 8 December 1985 (SAARC Charter Day).', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2015, round 1", "source": {"title": "BCSE 2015 Main Examination, Technical category, Paper I (Languages and GK)", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C20', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C20' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '18 December 1975', false, 1), ('B', '8 December 1975', false, 2), ('C', '8 December 1985', true, 3), ('D', '18 December 1985', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C20';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '༉ ཁ་ཙ་གི་ཉི་མ་འབྲུག་ཨིན་པས།། ད་རེས་ཀྱི་ཉི་མ་དཔལ་ཨིན་པས།། འགྲུབ་སྦྱོར་དཔལ་གཉིས་ཕུན་སུམ་ཚོགས།། དེ་བཟུམ་གྱི་དུས་སྐབས་བཟང་པོ་སྒྲིག་པའི་དུས་ལུ་ རྗེ་འགྲོ་བའི་མགོན་པོ་གཙང་པ་རྒྱ་རས་ཀྱི་ཞལ་ལས། ལེགས་པའི་ཕྱོགས་སུ་རྟེན་འབྲེལ་བཟང་པོར་སྒྲིག། ཕུན་སུམ་ཚོགས་པ་རང་གིས་བྱེད་པས་ཆོག། གསུང་དོ་བཟུམ་འབད་ དྲིན་ཅན་གྱི་རྩ་བའི་བླ་མ། ཡི་དམ་དཔའ་བོ་མཁའ་འགྲོ། སྲུང་མ་དམ་ཅན་རྒྱ་མཚོ་ཚུ་གིས་བསྐོར་ཏེ་ འགྲོ་བ་ལྷ་དང་བཅས་པའི་སྐྱབས་མགོན་དམ་པ་ཚུ་ མཆོད་ཁྲི་པད་མའི་སྟེང་ལུ་ དཀྱིལ་འཁོར་གྱི་བཀྱག་མ་སྒྲིབ། མར་མེ་གི་མདངས་མ་ཉམས། སྤོས་ཀྱི་དྲི་མ་ཡལ། ཁྲ་ཆེམ་ཆེ་བཞུགས་པའི་སྐུ་མདུན་ལུ་ དམ་ཚིག་གསེར་གྱི་བརྒྱུད་པ་ལུ་ གཡའ་ཡི་དྲི་མས་མ་གོས་པར་བླ་སློབ་དང་། རྒན་རབས་གོ་ཤེས་ཉན་ཤེས། གཟི་བརྗིད་ཆེ་ཏོག་ཏོ། བསོད་སྡེ་ཅན། ཚིག་ལུ་མནོན་ཡོད་མི་ཚུ་གིས་གྲལ་གྱི་མདུན་མགུ་མནན།

ན་ཚོད་རན་མི། འཇིག་རྟེན་གྱི་བྱ་བ་གཱ་ནི་ལུ་ཡང་སྦྱང་བ་ཐོབ་ཐོབ། སོ་ནམས་དང་བཟོ་རིགས་བཅུ་གསུམ་གྱི་ལཱ་ལུ་ངོམ་ནི་མེད་པར་ སྙིང་རུས་བསྐྱེད་མི་སྐལ་ལྡན་ཕོ་མོ་ཚུ་གིས་གཡས་གྲལ་བཅད། འཇིག་རྟེན་འདོད་དགུའི་གཏམ་ལུ་ཡེངས། ལང་ཚོ་དར་ལུ་བབས། མཛེས་འདོད་ཀྱི་སྒེག་ཆོས་ཅན། མིག་གི་རྣམ་འགྱུར་དང་ཁའི་སླབ་ཐངས་ཡང་སྐྱེངས་མི་ རིགས་རུས་ཡོན་ཏན་ སྟོབས་མངའ་ཐང་གི་འདྲེགས་ཏེ་སྤྱོད་མི་ ཕོ་གསར་མོ་གསར་ཚུ་གིས་གཡོན་གྲལ་བཅད།

ལུས་ལ་ན་ཚ་མེད། སེམས་ལུ་སྡུག་བསྔལ་མེད། ཨོག་ཁང་ཕྱུགས་ཀྱི་གང་། བར་ཐོག་འབྲུ་གིས་གང་། སྟེང་ཐོག་མི་གིས་གང་། མི་བརྒྱུད་ཆུ་ལས་རིང་། མི་ཚེས་ཉི་ཟླ་མཉམ། ཕྱུག་མཛོད་རྣམ་ཐོས་སྲས་དང་མཉམ་སྟེ། སྣང་བ་གུ་ཡངས། དགའ་བ་དང་སྐྱིད་པ་འབད་འཛོམས་ཏེ་ཡོད་པའི་སྐབས་འདི་ལུ་ རྟེན་འབྲེལ་ཕུན་སུམ་ཚོགས་པའི་ལོ་རྒྱུས་ཟུར་ཙམ་ཞུ་ནི་འདི་གིས་ ཕོ་བཟང་གེ་སར་རྒྱལ་པོའི་སྤྲུལ་པ་ མིང་པོ་ "ལྷག་ལས་དབང་པོ་" དང་ མོ་བཟང་སེང་ལྕམ་འབྲུག་མོའི་སྤྲུལ་པ་ ངོ་མིང་ "ཡིད་འོང་དཔལ་འཁྱིལ་" གཉིས་མཐུན་ལམ་ རྒྱུ་ནོར་ལོངས་སྤྱོད། བུ་བརྒྱུད། བྱ་བ་ལམ་འགྲོ། ཆོས་དང་འཇིག་རྟེན་ལ་སོགས་ཀྱི་བྱ་བ་གཱ་ནི་རང་བཙམ་ཟུང་གོང་ནས་གོང་དུ་འཕེལ་བའི་ཐབས་རྟེན་འབྲེལ་ཞུ་བ་ལགས་སོ།།

ཡིག་རྒྱུགས་འདི་ལྷག་སྟེ་ འོག་གི་དྲི་བའི་ལན་ ཀ་ ཁ་ ག་ གསུམ་གྱི་ལན་ག་ར་བྲིས། (སྐུགས་ ༡༥)

ཀ༽ དྲི་བའི་ལན་འབྲི་ནི། (སྐུགས་ ༨)
༡ འགྲོ་བ་ལྷ་དང་བཅས་པའི་སྐྱབས་མགོན་དམ་པ་ཚུ་ ཟེརཝ་ད་ ག་དང་ག་ར་ཚུདཔ་སྨོ? (༢)
༢ གྲལ་གྱི་མདུན་མགོ་མནན་མི་ག་དང་ག་ར་ཨིན་ན? (༢)
༣ གཡས་གྲལ་བཅད་མི་དང་ གཡོན་གྲལ་བཅད་མི་གི་བར་ན་ ཁྱད་པར་ག་ཅི་འདུག? (༢)
༤ ཆོས་དང་འཇིག་རྟེན་གྱི་ལཱ་ལེགས་ཤོམ་འགྱོ་བཅུག་ཟེར་ སྨོན་ལམ་འདི་ག་ལུ་བཏབ་མས? (༢)

(Marks: 12 - set to the latest RCSC layout; the 2015 paper gave 8.)', '༡ སྐྱབས་མགོན་དམ་པ་ཚུ་ ཟེརཝ་ད་ དྲིན་ཅན་གྱི་ རྩ་བའི་བླ་མ་དང་ ཡི་དམ་ དཔའ་བོ་མཁའ་འགྲོ་ དེ་ལས་ སྲུང་མ་དམ་ཅན་ རྒྱ་མཚོ་ཚུ་ ཚུདཔ་ཨིན།
༢ གྲལ་གྱི་ མདུན་མགོ་ མནན་མི་ཚུ་ བླ་སློབ་དང་ རྒན་རབས་ གོ་ཤེས་ཉན་ཤེས་ཅན་ གཟི་བརྗིད་ཆེ་ཏོག་ཏོ་ བསོད་སྡེ་ཅན་ ཚིག་ལུ་ མནོན་ཡོད་མི་ཚུ་ ཨིན།
༣ གཡས་གྲལ་བཅད་མི་ཚུ་ ན་ཚོད་རན་ཏེ་ འཇིག་རྟེན་གྱི་ ལཱ་ལུ་ སྦྱང་བ་ཐོབ་ཡོད་མི་ སོ་ནམས་དང་ བཟོ་རིགས་ཀྱི་ ལཱ་ལུ་ སྙིང་རུས་བསྐྱེད་མི་ སྐལ་ལྡན་ ཕོ་མོ་ཚུ་ཨིན། གཡོན་གྲལ་བཅད་མི་ཚུ་ ལང་ཚོ་ དར་ལུ་བབས་ཏེ་ འདོད་དགུའི་ གཏམ་ལུ་ཡེངས་མི་ མཛེས་འདོད་ཀྱི་ སྒེག་ཆོས་ཅན་ རིགས་རུས་ཡོན་ཏན་དང་ སྟོབས་ལུ་ འདྲེགས་མི་ ཕོ་གསར་ མོ་གསར་ཚུ་ཨིན། (རྒན་ཤོས་ ཉམས་མྱོང་ཅན་ དང་ གཞོན་ནུ་ ལང་ཚོ་ཅན་གྱི་ ཁྱད་པར།)
༤ སྨོན་ལམ་འདི་ ཕོ་བཟང་ གེ་སར་རྒྱལ་པོའི་ སྤྲུལ་པ་ ལྷག་ལས་དབང་པོ་ དང་ མོ་བཟང་ སེང་ལྕམ་འབྲུག་མོའི་ སྤྲུལ་པ་ ཡིད་འོང་དཔལ་འཁྱིལ་ གཉིས་ལུ་ བཏབ་ཨིན།', null, '[{"point": "༡ དྲིན་ཅན་གྱི་རྩ་བའི་བླ་མ། ཡི་དམ། དཔའ་བོ་མཁའ་འགྲོ། སྲུང་མ་དམ་ཅན་རྒྱ་མཚོ་ཚུ།", "marks": 3.0}, {"point": "༢ བླ་སློབ་དང་ རྒན་རབས་གོ་ཤེས་ཉན་ཤེས་ གཟི་བརྗིད་ཆེ་ བསོད་སྡེ་ཅན་ ཚིག་ལུ་མནོན་ཡོད་མི་ཚུ།", "marks": 3.0}, {"point": "༣ གཡས་གྲལ - ན་ཚོད་རན་ འཇིག་རྟེན་གྱི་ལཱ་ལུ་སྦྱང་བ་ཐོབ་ སྙིང་རུས་ཅན་གྱི་ སྐལ་ལྡན་ཕོ་མོ། གཡོན་གྲལ - ལང་ཚོ་དར་བབས་ འདོད་དགུའི་གཏམ་ལུ་ཡེངས་ མཛེས་འདོད་སྒེག་ཆོས་ཅན་ རིགས་རུས་ཡོན་ཏན་ལུ་འདྲེགས་མི་ ཕོ་གསར་མོ་གསར།", "marks": 3.0}, {"point": "༤ ཕོ་བཟང་ ལྷག་ལས་དབང་པོ་ དང་ མོ་བཟང་ ཡིད་འོང་དཔལ་འཁྱིལ་ (ཆུང་མ་བསྡེབ་མི་ཟུང་) གཉིས་ལུ།", "marks": 3.0}]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'dzongkha-comprehension'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 12,
    1296, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check it before publishing.", "Typed from the page image (the PDF text layer drops all stacked letters) - compare with the RCSC PDF. Readings to confirm: བསོད་སྡེ་ཅན། ཚིག་ལུ་མནོན་ཡོད་མི། རང་བཙམ་ཟུང་།"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2015, round 1", "source": {"title": "BCSE 2015 Main Examination, Technical category, Paper I (Languages and GK)", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, 'me-technical-1-2015r1-dz', 1, null, null, null, null)
  returning id
)
insert into me_q select 'D1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'D1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and relevance', 'Answers exactly what is asked with correct, relevant points (and evidence from the passage where asked).', 4.5, 1 from me_q where key = 'D1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Analysis and examples', 'Explains reasons and effects, gives Bhutanese examples and practical suggestions.', 3.0, 2 from me_q where key = 'D1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language', 'Correct grammar, spelling and vocabulary (Dzongkha items: spelling and honorifics).', 2.5, 3 from me_q where key = 'D1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Logical order, paragraphs or points.', 2.0, 4 from me_q where key = 'D1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'ཁ༽ འོག་གི་མིང་ཚིག་ཚུ་ བརྗོད་ཚིག་བཟོ་ནི། ཡིག་རྒྱུགས་ནང་ལས་འབྲི་མི་ཆོག། (སྐུགས་ ༦x༠.༥=༣)
༡- གཟི་བརྗིད། ༢- མངའ་ཐང་། ༣- རྣམ་འགྱུར། ༤- རྟེན་འབྲེལ། ༥- དཀྱིལ་འཁོར། ༦- ཕྱུག་མཛོད།

(Marks: 4 - set to the latest RCSC layout; the 2015 paper gave 3.)', '༡ ཚེས་བཅུའི་ཉིནམ་ རྫོང་ཆེན་འདི་ གཟི་བརྗིད་ཆེ་ཏོག་ཏོ་སྦེ་ མཐོང་ཡི།
༢ རྒྱལ་པོ་གི་ མངའ་ཐང་ ཆེ་ཏོག་ཏོ་ཡོདཔ་ལས་ མི་སེར་ཚུ་ སྐྱིད་ཏོག་ཏོ་སྦེ་ སྡོདཔ་ཨིན།
༣ ཁོ་གི་ མིག་གི་ རྣམ་འགྱུར་ལས་ ཁོ་ དགའ་ཏོག་ཏོ་ ཡོདཔ་ ཤེས་ཚུགས།
༤ ལོ་གསརཔ་གི་ ཉིནམ་ རྟེན་འབྲེལ་གྱི་དོན་ལུ་ དཀར་ཕུད་ ཕུལ་ཡི།
༥ བླ་མ་གིས་ ལྷ་ཁང་ནང་ དཀྱིལ་འཁོར་ བཞེངས་ཏེ་ སྒྲུབ་མཆོད་ གནང་ཡི།
༦ ལཱ་ཤུལ་ ལེགས་ཤོམ་ ཐོན་མི་ ཚོང་པ་དེ་ ཕྱུག་མཛོད་ཅན་ཅིག་ ལུ་ འགྱུར་ཡི།', null, '[{"point": "ཚིག་ ༦ ལུ་ བརྗོད་ཚིག་ ཀྲིག་ཀྲི་ (ཚིག་རེ་ལུ་ ༠.༥) - ཡིག་རྒྱུགས་ནང་ལས་ འདྲ་བཤུས་མེན་པ།", "marks": 4.0}]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'dzongkha-comprehension'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check it before publishing.", "Typed from the page image (the PDF text layer drops all stacked letters) - compare with the RCSC PDF. Readings to confirm: བསོད་སྡེ་ཅན། ཚིག་ལུ་མནོན་ཡོད་མི། རང་བཙམ་ཟུང་།"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2015, round 1", "source": {"title": "BCSE 2015 Main Examination, Technical category, Paper I (Languages and GK)", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, 'me-technical-1-2015r1-dz', 2, null, null, null, null)
  returning id
)
insert into me_q select 'D2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'D2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and relevance', 'Answers exactly what is asked with correct, relevant points (and evidence from the passage where asked).', 1.5, 1 from me_q where key = 'D2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Analysis and examples', 'Explains reasons and effects, gives Bhutanese examples and practical suggestions.', 1.0, 2 from me_q where key = 'D2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language', 'Correct grammar, spelling and vocabulary (Dzongkha items: spelling and honorifics).', 1.0, 3 from me_q where key = 'D2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Logical order, paragraphs or points.', 0.5, 4 from me_q where key = 'D2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'ག༽ འོག་གི་མིང་ཚིག་ཚུ་གི་ གོ་དོན་ཆ་འདྲཝ་ཚུ་ ཡིག་རྒྱུགས་ནང་ལས་འཚོལ་ཏེ་བྲིས། (སྐུགས་ ༦x༠.༥=༣)
༡- གདོང་ཁར། ༢- བསོད་ནམས་ཅན། ༣- རྒྱུ་ནོར། ༤- བརྩོན་འགྲུས། ༥- ཚོས་གཞི་མ་ཡལ། ༦- ངག་གི་བཤད་པ།

(Marks: 4 - set to the latest RCSC layout; the 2015 paper gave 3.)', 'གདོང་ཁར = མདུན་ (སྐུ་མདུན་ལུ)། བསོད་ནམས་ཅན = བསོད་སྡེ་ཅན། རྒྱུ་ནོར = ལོངས་སྤྱོད (to confirm)། བརྩོན་འགྲུས = སྙིང་རུས (DDC Dictionary p.312, p.747)། ཚོས་གཞི་མ་ཡལ = མདངས་མ་ཉམས། ངག་གི་བཤད་པ = ཁའི་སླབ་ཐངས (DDC Dictionary p.1035)།', null, '[{"point": "གདོང་ཁར → མདུན་ (སྐུ་མདུན་ / མདུན་མགུ)། བསོད་ནམས་ཅན → བསོད་སྡེ་ཅན། རྒྱུ་ནོར → ལོངས་སྤྱོད (to confirm)། བརྩོན་འགྲུས → སྙིང་རུས། ཚོས་གཞི་མ་ཡལ → མདངས་མ་ཉམས། ངག་གི་བཤད་པ → ཁའི་སླབ་ཐངས (ཚིག་རེ་ལུ་ ༠.༥)", "marks": 4.0}]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'dzongkha-comprehension'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check it before publishing.", "Typed from the page image (the PDF text layer drops all stacked letters) - compare with the RCSC PDF. Readings to confirm: བསོད་སྡེ་ཅན། ཚིག་ལུ་མནོན་ཡོད་མི། རང་བཙམ་ཟུང་།", "Item ༣ (རྒྱུ་ནོར): the passage uses རྒྱུ་ནོར་ལོངས་སྤྱོད་ itself; ལོངས་སྤྱོད་ (DDC Dictionary p.181) is accepted - a Dzongkha teacher should confirm the expected word."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2015, round 1", "source": {"title": "BCSE 2015 Main Examination, Technical category, Paper I (Languages and GK)", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, 'me-technical-1-2015r1-dz', 3, null, null, null, null)
  returning id
)
insert into me_q select 'D3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'D3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and relevance', 'Answers exactly what is asked with correct, relevant points (and evidence from the passage where asked).', 1.5, 1 from me_q where key = 'D3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Analysis and examples', 'Explains reasons and effects, gives Bhutanese examples and practical suggestions.', 1.0, 2 from me_q where key = 'D3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language', 'Correct grammar, spelling and vocabulary (Dzongkha items: spelling and honorifics).', 1.0, 3 from me_q where key = 'D3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Logical order, paragraphs or points.', 0.5, 4 from me_q where key = 'D3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'translation', 'དྲི་བ་གཉིས་པ། སྐད་སྒྱུར། (སྐུགས་ ༡༥)
འོག་གི་དབྱིན་སྐད་ནང་ཡོད་པའི་མིང་ཚིག་ཚུ་ རེ་རེ་བཞིན་དུ་ རྫོང་ཁའི་ཐོག་ལུ་ སྐད་སྒྱུར་འབད་དེ་བྲིས། (༡x༡༥=༡༥)
1- Emergency
2- Eminent jurist
3- Encroachment
4- Ensure
5- Entitled
6- Election commission
7- Election campaign
8- Election commissioner
9- Election petition
10- Election schedule
11- Electoral law
12- Election
13- Efficient
14- Efficiency
15- Effectiveness', '1 Emergency = གློ་བུར་ཉེན་འཚུབ། (ཡང་ན་ ཚབས་རྡོལ།) (p.131, p.757)
2 Eminent jurist = ཁྱད་ལྡན་ཁྲིམས་ཀྱི་མཁས་མཆོག (p.76)
3 Encroachment = ཚུལ་མིན་བདག་བཟུང་། (ཡང་ན་ ཧམ་འཛུལ།) (p.764, p.1065)
4 Ensure = ངེས་བརྟན་བཟོ་བ། (p.206)
5 Entitled = ཐོབ་བདེན་བདེན། (p.368)
6 Election commission = བཙག་འཐུ་ལྷན་ཚོགས།
7 Election campaign = བཙག་འཐུའི་བརྡ་སྐུལ་ཁྱབ་སྤེལ། (campaign p.471)
8 Election commissioner = བཙག་འཐུའི་ལྷན་འཛིན། (commissioner p.1077)
9 Election petition = བཙག་འཐུའི་ཞུ་ཡིག (petition p.814)
10 Election schedule = བཙག་འཐུའི་གཏན་འབེབས་ལས་རིམ། (schedule p.321)
11 Electoral law = བཙག་འཐུའི་ཁྲིམས། (p.724)
12 Election = བཙག་འཐུ།
13 Efficient = འཇོན་ཚད་ལྡན་པ། (ཡང་ན་ འཇོན་ཏོག་ཏོ།) (p.274)
14 Efficiency = འཇོན་ཚད། (p.274)
15 Effectiveness = ཕན་ནུས། (ཡང་ན་ དོན་སྨིན།) (p.560, p.408)', null, '[{"point": "Terms 1-5 (Emergency, Eminent jurist, Encroachment, Ensure, Entitled) correctly rendered, 1 each", "marks": 5}, {"point": "Terms 6-12 (election terms) correctly rendered, 1 each", "marks": 7}, {"point": "Terms 13-15 (Efficient, Efficiency, Effectiveness) correctly rendered with correct spelling, 1 each", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'translation-english-to-dzongkha'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check it before publishing.", "Terms checked in the DDC Dzongkha-English Dictionary (2013); pages in the model answer."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2015, round 1", "source": {"title": "BCSE 2015 Main Examination, Technical category, Paper I (Languages and GK)", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'T1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'T1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and relevance', 'Answers exactly what is asked with correct, relevant points (and evidence from the passage where asked).', 6.0, 1 from me_q where key = 'T1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Analysis and examples', 'Explains reasons and effects, gives Bhutanese examples and practical suggestions.', 4.0, 2 from me_q where key = 'T1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language', 'Correct grammar, spelling and vocabulary (Dzongkha items: spelling and honorifics).', 3.0, 3 from me_q where key = 'T1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Logical order, paragraphs or points.', 2.0, 4 from me_q where key = 'T1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'Since 2008 Bhutan has emphasised that mothers should exclusively breastfeed their babies for the first six months. In March 2016 the Royal Civil Service Commission extended maternity leave for civil servants from three months to six months (and paternity leave from five to ten working days). Evaluate the benefits and the costs of this change for families, employers and the country. Should the same leave be given to women working in the private sector? (10 marks)', 'In March 2016 the RCSC extended maternity leave for civil servants from three to six months and paternity leave from five to ten working days. The aim was to let mothers exclusively breastfeed for six months, as WHO recommends; at the time only about half of Bhutanese babies were exclusively breastfed.

Benefits:
1. Child health: breast milk gives complete nutrition and immunity, reducing infections, diarrhoea and stunting; healthy children learn better and become productive adults.
2. Mother''s health and bonding: mothers recover fully after delivery and bond with their babies, lowering stress and postnatal depression.
3. Family and society: longer paternity leave lets fathers share care. In the long run healthier children reduce health costs and build human capital, in line with GNH.
4. Gender equality: women need not choose between career and child, which helps keep skilled women in the workforce.

Costs:
1. Offices, schools and hospitals lose staff for longer, so colleagues carry extra work or substitutes must be hired.
2. The government bears the cost of paid leave.
3. Some employers may hesitate to hire young women.

Private sector: I believe women in the private sector deserve similar protection, because every Bhutanese baby has the same needs. However, small firms cannot bear six months'' pay alone. The government could share the cost through a social insurance fund, offer tax incentives, or allow a mix of paid and unpaid leave and flexible or part-time work after three months, with crèches and feeding breaks at the workplace.

Conclusion: the benefits for children and the nation outweigh the costs, provided workloads are planned and the cost is shared fairly.', null, '[{"point": "Context: extension from 1 March 2016 to support six months'' exclusive breastfeeding (low exclusive-breastfeeding rate)", "marks": 2}, {"point": "Benefits: child health and nutrition (immunity, less stunting and illness), mother''s health and bonding, family wellbeing, long-term human capital, gender support, GNH", "marks": 3}, {"point": "Costs: absence and workload for offices and schools, cost of substitutes, possible bias against hiring women, especially in private firms", "marks": 3}, {"point": "Clear opinion on the private sector with reasons and practical suggestions", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'topical-issues-maternity-leave'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["NEW: replaces 2015 Section II Q3, which asked whether leave should be extended to six months - done from 1 March 2016. Source: RCSC press release (NCWC), https://www.ncwc.gov.bt/notifications/135"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2015, round 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'B3', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and relevance', 'Answers exactly what is asked with correct, relevant points (and evidence from the passage where asked).', 4.0, 1 from me_q where key = 'B3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Analysis and examples', 'Explains reasons and effects, gives Bhutanese examples and practical suggestions.', 2.5, 2 from me_q where key = 'B3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language', 'Correct grammar, spelling and vocabulary (Dzongkha items: spelling and honorifics).', 2.0, 3 from me_q where key = 'B3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Logical order, paragraphs or points.', 1.5, 4 from me_q where key = 'B3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'Hydropower is considered one of the backbones of Bhutan''s economy. Successive governments have invested a huge share of the country''s resources in building new hydropower projects, and most of the electricity generated is exported to India. However, concerns are being expressed within Bhutan: whether the economy depends too much on one source (hydropower) and one market; whether hydropower creates the kind and number of jobs Bhutan needs; and whether projects put large areas of land and natural habitat at risk. Should the Bhutan government shift its economic sustenance to other sectors? (10 marks)', 'I believe Bhutan should not abandon hydropower but should steadily diversify so that it is no longer the only pillar of the economy.

Why hydropower matters: it is Bhutan''s largest export and a major source of government revenue; it pays for free education and health care; it is clean, renewable energy that helps Bhutan remain carbon-negative; and it gives domestic industries cheap electricity.

The concerns are real:
1. Dependence on one source and one market: most surplus power is sold to India, so prices and demand depend on one buyer, and output falls in the dry winter months when rivers are low.
2. Debt and delays: projects are financed largely by loans, so hydropower makes up a large part of Bhutan''s external debt; geological problems and cost overruns (as at Punatsangchhu) delay returns.
3. Jobs: construction employs many foreign workers, and once a plant runs it needs only a small skilled staff, while youth unemployment remains high.
4. Environment and society: dams and tunnels affect rivers, forests, fish and farmland, and climate change may alter river flows.

Other sectors to develop: high-value organic agriculture and agro-processing; sustainable high-value tourism; cottage and small industries and handicrafts; responsible mining; ICT and digital services; and new green ventures such as solar power and the planned Gelephu Mindfulness City.

Conclusion: hydropower should fund this diversification. Revenue can be invested in skills, entrepreneurship, infrastructure and other sectors that create jobs, so that the economy becomes more resilient.', null, '[{"point": "Stand: diversify rather than abandon hydropower; why hydropower matters (revenue, exports, clean energy, cheap power for industry)", "marks": 3}, {"point": "Concerns: over-dependence on one source and market, large debts and project delays/ cost overruns, few long-term jobs for Bhutanese, environmental and social impacts, dry-season shortages", "marks": 4}, {"point": "Other sectors with examples: agriculture, tourism, cottage and small industries, mining, ICT/ digital, solar and green industries; conclusion", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'topical-issues-hydropower-and-the-economy'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["NEW: the 2015 Section II Q4 without its dated details (''the present PDP government'', the 2015 export share). Facts in the answer are general - check figures if added."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2015, round 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'B4', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and relevance', 'Answers exactly what is asked with correct, relevant points (and evidence from the passage where asked).', 4.0, 1 from me_q where key = 'B4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Analysis and examples', 'Explains reasons and effects, gives Bhutanese examples and practical suggestions.', 2.5, 2 from me_q where key = 'B4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language', 'Correct grammar, spelling and vocabulary (Dzongkha items: spelling and honorifics).', 2.0, 3 from me_q where key = 'B4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Logical order, paragraphs or points.', 1.5, 4 from me_q where key = 'B4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is a young kangaroo called?', null, 'A baby kangaroo (and of other marsupials such as koalas and wallabies) is called a joey.', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2015, round 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Foal', false, 1), ('B', 'Kit', false, 2), ('C', 'Cub', false, 3), ('D', 'Joey', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is a group of lions called?', null, 'Lions live in social groups called prides.', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2015, round 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'A school', false, 1), ('B', 'A pack', false, 2), ('C', 'A herd', false, 3), ('D', 'A pride', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
commit;
