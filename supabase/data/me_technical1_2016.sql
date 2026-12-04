-- ME Paper I (Technical): BCSE 2016, older years round 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'language-general-knowledge'), 'case-study', 'Case study' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'language-general-knowledge'), 'dzongkha-comprehension', 'Dzongkha comprehension' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'language-general-knowledge'), 'general-knowledge', 'General knowledge' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'language-general-knowledge'), 'topical-issues-law-and-culture', 'Topical issues: law and culture' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'language-general-knowledge'), 'topical-issues-rule-of-law', 'Topical issues: rule of law' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'language-general-knowledge'), 'topical-issues-women-in-politics', 'Topical issues: women in politics' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'language-general-knowledge'), 'topical-issues-youth-and-substance-abuse', 'Topical issues: youth and substance abuse' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'language-general-knowledge'), 'translation-english-to-dzongkha', 'Translation: English to Dzongkha' on conflict (subject_id, slug) do nothing;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'analytical', 'Read the following passage (an excerpt from the book ''Why Nations Fail'') and answer ALL THREE questions.

The making of prosperity and poverty
By Daron Acemoglu and James A. Robinson

In the summer of 1945, as the Second World War was drawing to a close, the Japanese colony in Korea began to collapse. Within a month of Japan''s August 15 unconditional surrender, Korea was divided at the 38th parallel into two spheres of influence. The South was administered by the United States. The North, by Russia. The uneasy peace of the cold war was shattered in June 1950 when the North Korean army invaded the South. Though initially the North Koreans made large inroads, capturing the capital city, Seoul, by the autumn, they were in full retreat. It was then that Hwang Pyŏng-Wŏn and his brother were separated. Hwang Pyŏng-Wŏn managed to hide and avoid being drafted into the North Korean army. He stayed in the South and worked as a pharmacist. His brother, a doctor working in Seoul treating wounded soldiers from the South Korean army, was taken north as the North Korean army retreated. Dragged apart in 1950, they met again in 2000 in Seoul for the first time in fifty years, after the two governments finally agreed to initiate a limited program of family reunification.

As a doctor, Hwang Pyŏng-Wŏn''s brother had ended up working for the air force, a good job in a military dictatorship. But even those with privileges in North Korea don''t do that well. When the brothers met, Hwang Pyŏng-Wŏn asked about how life was north of the 38th parallel. He had a car, but his brother didn''t. "Do you have a telephone?" he asked his brother. "No," said his brother. "My daughter, who works at the Foreign Ministry, has a phone, but if you don''t know the code you can''t call." Hwang Pyŏng-Wŏn recalled how all the people from the North at the reunion were asking for money, so he offered some to his brother. But his brother said, "If I go back with money the government will say, ''Give that money to us,'' so keep it." Hwang Pyŏng-Wŏn noticed his brother''s coat was threadbare: "Take off that coat and leave it, and when you go back wear this one," he suggested. "I can''t do that," his brother replied. "This is just borrowed from the government to come here." Hwang Pyŏng-Wŏn recalled how when they parted, his brother was ill at ease and always nervous as though someone were listening. He was poorer than Hwang Pyŏng-Wŏn imagined. His brother said he lived well, but Hwang Pyŏng-Wŏn thought he looked awful and was thin as a rake.

The people of South Korea have living standards similar to those of Portugal and Spain. To the north, in the so called Democratic People''s Republic of Korea, or North Korea, living standards are akin to those of a sub-Saharan African country, about one-tenth of average living standards in South Korea. The health of North Koreans is in an even worse state; the average North Korean can expect to live ten years less than his cousins south of the 38th parallel. North Korea is almost completely dark due to lack of electricity; South Korea is blazing with light.

These striking differences are not ancient. In fact, they did not exist prior to the end of the Second World War. But after 1945, the different governments in the North and the South adopted very different ways of organizing their economies. South Korea was led, and its early economic and political institutions were shaped, by the Harvard- and Princeton-educated, staunchly anticommunist Syngman Rhee, with significant support from the United States. Rhee was elected president in 1948. Forged in the midst of the Korean War and against the threat of communism spreading to the south of the 38th parallel, South Korea was no democracy. Both Rhee and his equally famous successor, General Park Chung-Hee, secured their places in history as authoritarian presidents. But both governed a market economy where private property was recognized, and after 1961, Park effectively threw the weight of the state behind rapid economic growth, channeling credit and subsidies to firms that were successful.

The situation north of the 38th parallel was different. Kim Il-Sung, a leader of anti-Japanese communist partisans during the Second World War, established himself as dictator by 1947 and, with the help of the Soviet Union, introduced a rigid form of centrally planned economy as part of the so-called Juche system. Private property was outlawed, and markets were banned. Freedoms were curtailed not only in the marketplace, but in every sphere of North Koreans'' lives - except for those who happened to be part of the very small ruling elite around Kim Il-Sung and, later, his son and successor Kim Jong-Il.

It should not surprise us that the economic fortunes of South and North Korea diverged sharply. Kim Il-Sung''s command economy and the Juche system soon proved to be a disaster. Detailed statistics are not available from North Korea, which is a secretive state, to say the least. Nonetheless, available evidence confirms what we know from the all-too-often recurring famines: not only did industrial production fail to take off, but North Korea in fact experienced a collapse in agricultural productivity. Lack of private property meant that few people had incentives to invest or to exert effort to increase or even maintain productivity. The stifling, repressive regime was inimical to innovation and the adoption of new technologies. But Kim Il-Sung, Kim Jong-Il, and their cronies had no intention of reforming the system, or introducing private property, markets, private contracts, or changing economic and political institutions. North Korea continues to stagnate economically.

Meanwhile, in the South, economic institutions encouraged investment and trade. South Korean politicians invested in education, achieving high rates of literacy and schooling. South Korean companies were quick to take advantage of the relatively educated population, the policies encouraging investment and industrialization, exports, and the transfer of technology. South Korea quickly became one of East Asia''s "Miracle Economies," one of the most rapidly growing nations in the world.

By the late 1990s, in just about half a century, South Korean growth and North Korean stagnation led to a tenfold gap between the two halves of this once-united country - imagine what a difference a couple of centuries could make. The economic disaster of North Korea, which led to the starvation of millions, when placed against the South Korean economic success, is striking: neither culture nor geography nor ignorance can explain the divergent paths of North and South Korea. We have to look at institutions for an answer.

Question 1 (10 marks)
Describe the physical, professional, and economic differences between Hwang Pyŏng-Wŏn and his brother? What caused the differences?', 'Physical differences: when they met in 2000, Hwang Pyŏng-Wŏn found his brother "thin as a rake" and thought he looked awful. The brother wore a threadbare coat and was nervous and ill at ease, as if someone were listening. Hwang, living in the South, was healthy and at ease.

Professional differences: Hwang stayed in the South and worked as a pharmacist. His brother, a doctor, was taken north in 1950 and ended up working for the air force - a good job in a military dictatorship. Yet even with this privileged position he did not live well.

Economic differences: Hwang owned a car and could offer money and a coat to his brother. The brother had no car and no telephone (only his daughter at the Foreign Ministry had one, which could not be called without a code). He could not accept money because the government would take it, and even the coat he wore was borrowed from the government for the visit. He was poorer than Hwang imagined.

Cause: the brothers were from the same family, culture and background; the only difference was the side of the 38th parallel on which they lived. South Korea built a market economy with private property, investment and education, while North Korea under Kim Il-Sung banned private property and markets, ran a centrally planned Juche system and curtailed freedoms. These different economic and political institutions caused the differences in their health, careers and wealth.', null, '[{"point": "Physical: brother thin as a rake, looked awful, threadbare coat, nervous and ill at ease; Hwang healthy and confident", "marks": 2}, {"point": "Professional: Hwang a pharmacist in the South; brother a doctor taken north, working for the air force (a privileged job) but still poor", "marks": 2}, {"point": "Economic: Hwang had a car and money to give; brother no car, no phone, coat borrowed from the government, could not keep money", "marks": 3}, {"point": "Cause: not ability or culture but the different institutions after 1950 - South''s market economy and private property vs North''s repressive, centrally planned Juche system", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'case-study'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2016, older years round 1", "source": {"title": "BCSE 2016 Main Examination, Technical category, Paper I (Languages and GK)", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, 'me-technical-1-2016r1-cs', 1, null, null, null, null)
  returning id
)
insert into me_q select 'A1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'A1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and relevance', 'Answers exactly what is asked with correct, relevant points (and evidence from the passage where asked).', 4.0, 1 from me_q where key = 'A1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Analysis and examples', 'Explains reasons and effects, gives Bhutanese examples and practical suggestions.', 2.5, 2 from me_q where key = 'A1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language', 'Correct grammar, spelling and vocabulary (Dzongkha items: spelling and honorifics).', 2.0, 3 from me_q where key = 'A1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Logical order, paragraphs or points.', 1.5, 4 from me_q where key = 'A1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'analytical', 'Question 2 (10 marks)
How do North and South Korea differ in terms of political system, and trade and industry?', 'Political system: North Korea became a communist dictatorship. Kim Il-Sung made himself dictator by 1947 with the help of the Soviet Union, and power passed to his son Kim Jong-Il. Freedoms were curtailed in every sphere of life except for a very small ruling elite, and the state is secretive. South Korea was also not a democracy at first: Syngman Rhee and General Park Chung-Hee were authoritarian presidents. However, they were strongly anticommunist, supported by the United States, and allowed private property and a market economy.

Trade and industry: the North adopted a rigid, centrally planned economy under the Juche system. Private property was outlawed and markets were banned, so people had no incentive to invest or work harder, and the repressive regime blocked innovation and new technology. Industry failed to take off, agricultural productivity collapsed, famines recurred and the economy continues to stagnate.

The South encouraged investment and trade. After 1961 Park channelled credit and subsidies to successful firms; the government invested in education; companies took advantage of an educated workforce, exports and the transfer of technology. South Korea became one of East Asia''s "Miracle Economies", and by the late 1990s its living standards were about ten times those of the North.', null, '[{"point": "Political system: North - dictatorship of Kim Il-Sung/ Kim Jong-Il, communist, Soviet-backed, freedoms curtailed in every sphere, small ruling elite, secretive; South - authoritarian at first (Rhee, Park) but anticommunist, US-backed, governing a market economy", "marks": 4}, {"point": "Trade and industry: North - centrally planned Juche economy, private property outlawed, markets banned, industry failed to take off, agriculture collapsed, famines, stagnation", "marks": 3}, {"point": "South - private property, credit and subsidies to successful firms, investment, education, exports, technology transfer; ''Miracle Economy'', tenfold gap by the late 1990s", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'case-study'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2016, older years round 1", "source": {"title": "BCSE 2016 Main Examination, Technical category, Paper I (Languages and GK)", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, 'me-technical-1-2016r1-cs', 2, null, null, null, null)
  returning id
)
insert into me_q select 'A2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'A2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and relevance', 'Answers exactly what is asked with correct, relevant points (and evidence from the passage where asked).', 4.0, 1 from me_q where key = 'A2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Analysis and examples', 'Explains reasons and effects, gives Bhutanese examples and practical suggestions.', 2.5, 2 from me_q where key = 'A2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language', 'Correct grammar, spelling and vocabulary (Dzongkha items: spelling and honorifics).', 2.0, 3 from me_q where key = 'A2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Logical order, paragraphs or points.', 1.5, 4 from me_q where key = 'A2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'analytical', 'Question 3 (10 marks)
The author ends the essay by saying, "neither culture nor geography nor ignorance can explain the divergent paths of North and South Korea. We have to look at institutions for an answer".
Why do you think is the author mentioning ''culture, geography, and ignorance'' as factors of the differences between North and South Korea? What do ''institutions'' refer to?', 'The author mentions culture, geography and ignorance because these are the most common explanations people give for why some nations are rich and others poor: that some cultures value hard work more, that some places have a better climate or resources, or that leaders of poor countries simply do not know the right policies. He raises them in order to reject them.

Korea is a natural experiment that shows these explanations do not work. Before 1945 North and South Korea were one country with the same people, language, culture, history and similar geography, and the differences in living standards "did not exist". Nor were the North''s rulers ignorant - they knew that private property and markets bring growth but chose not to reform because the system served the ruling elite. Yet within half a century the South became ten times richer.

''Institutions'' refers to the rules, both formal and informal, that shape how a society works. Economic institutions include property rights, markets, contracts, and the incentives they give people to invest, work and innovate. Political institutions decide who holds power and how it is used. The South built institutions that protected private property, rewarded effort and invested in education; the North built extractive institutions - no private property, banned markets and a repressive dictatorship. This difference in institutions, not culture, geography or ignorance, explains the divergent paths of the two Koreas.', null, '[{"point": "Why mentioned: these are the common explanations for rich and poor nations (culture hypothesis, geography hypothesis, ignorance of leaders); the author rejects them", "marks": 2}, {"point": "Korea as evidence: same people, culture, history, language and geography before 1945, and leaders knew what worked - yet tenfold gap; so these factors cannot explain it", "marks": 4}, {"point": "Institutions: the rules that shape economic and political life - economic (property rights, markets, contracts, incentives) and political (who holds power and how) - inclusive in the South, extractive in the North", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'case-study'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2016, older years round 1", "source": {"title": "BCSE 2016 Main Examination, Technical category, Paper I (Languages and GK)", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, 'me-technical-1-2016r1-cs', 3, null, null, null, null)
  returning id
)
insert into me_q select 'A3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'A3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and relevance', 'Answers exactly what is asked with correct, relevant points (and evidence from the passage where asked).', 4.0, 1 from me_q where key = 'A3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Analysis and examples', 'Explains reasons and effects, gives Bhutanese examples and practical suggestions.', 2.5, 2 from me_q where key = 'A3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language', 'Correct grammar, spelling and vocabulary (Dzongkha items: spelling and honorifics).', 2.0, 3 from me_q where key = 'A3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Logical order, paragraphs or points.', 1.5, 4 from me_q where key = 'A3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'According to the first woman minister of Bhutan, Aum Dorji Choden - Works and human settlement minister - the focus of women in politics at the moment is on capacity building and creating a conducive environment for women to enhance their participation rather than introduction of a quota system (Kuensel, January 12, 2015).
In your opinion, which strategy will encourage more women participation in politics, the quota system or the capacity building and creating conducive environment? Why? (10 marks)', 'In my opinion, capacity building and a conducive environment will bring more lasting participation of women in Bhutanese politics, although a temporary quota could speed up the change.

Why capacity building and a conducive environment: women in Bhutan are held back less by law than by practical and social barriers - household and childcare duties, lack of confidence and experience in public speaking and campaigning, limited finances, and the belief that leadership is a man''s role. Training in leadership and campaigning, mentoring by women leaders, support for childcare, and awareness campaigns that change attitudes in families and communities address these root causes. Women who win in open competition are accepted as leaders on merit, and their success encourages others.

The case for a quota: it increases the number of women quickly - many countries have raised women''s representation this way - and creates visible role models. However, it may produce token representatives, raise questions about merit, and sits uneasily with the Constitution''s principle that all citizens are equal and should be elected freely.

Conclusion: Bhutan should focus on capacity building and an enabling environment, as Aum Dorji Choden suggested, and political parties can voluntarily field more women candidates. If numbers still remain low, a temporary quota at the local government level could be considered.', null, '[{"point": "Clear stance (either, or a reasoned combination)", "marks": 2}, {"point": "Arguments for capacity building/ conducive environment: confidence, leadership and campaign skills, changing attitudes, family and childcare support, merit and acceptance, sustainable; examples", "marks": 4}, {"point": "Arguments on quota: quick increase in numbers, role models (used in other countries); but tokenism, questions of merit, constitutional equality; Bhutanese context (low share of women in Parliament and local government)", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'topical-issues-women-in-politics'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2016, older years round 1", "source": {"title": "BCSE 2016 Main Examination, Technical category, Paper I (Languages and GK)", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'B1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'B1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and relevance', 'Answers exactly what is asked with correct, relevant points (and evidence from the passage where asked).', 4.0, 1 from me_q where key = 'B1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Analysis and examples', 'Explains reasons and effects, gives Bhutanese examples and practical suggestions.', 2.5, 2 from me_q where key = 'B1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language', 'Correct grammar, spelling and vocabulary (Dzongkha items: spelling and honorifics).', 2.0, 3 from me_q where key = 'B1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Logical order, paragraphs or points.', 1.5, 4 from me_q where key = 'B1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'According to the Penal Code of Bhutan (2004), a defendant shall be guilty of the offence against the Ku, Sung, Thuk-Ten, or Zung, if the defendant removes a Zung from a Chorten or religious statue. The offence against the Ku, Sung, Thuk-Ten, or Zung shall be a felony of the first degree (a minimum sentence term of fifteen years imprisonment and a maximum of life imprisonment).
Do you think the sentence for Chorten vandalism is too harsh? Why? (10 marks)', 'I think the sentence is not too harsh for deliberate vandalism of chortens, although the law should allow some proportion in special cases.

Why the sentence is justified:
1. Chortens, statues and the zung (relics, scriptures and sacred objects placed inside) are not ordinary property. They are objects of faith for the community and part of Bhutan''s living heritage, many of them centuries old. Once destroyed or looted they can never truly be replaced.
2. Vandalism of chortens has been a serious and recurring problem, often driven by people hoping to sell the relics or find valuables. A heavy penalty acts as a strong deterrent.
3. Protecting religion and culture is one of the pillars of Gross National Happiness, and an attack on sacred objects hurts the whole community.

Why some think it is too harsh: a minimum of fifteen years is more than the penalty for some crimes against people, and offenders are sometimes young, poor or under the influence of drugs. Long imprisonment may not reform them.

Balance: the law should remain strict for organised and repeated looting, but courts could consider age, circumstances and restitution, and focus on rehabilitation. At the same time communities should protect remote chortens, and schools should teach respect for heritage, so that fewer such crimes happen.', null, '[{"point": "Clear stance", "marks": 2}, {"point": "Arguments that it is justified: sacred objects are irreplaceable national and spiritual heritage; vandalism rising (many chortens looted); deterrence; protects culture and faith central to GNH", "marks": 4}, {"point": "Arguments that it is too harsh/ balance: proportionality compared with crimes against persons (e.g. homicide); poverty, drug abuse and young offenders; rehabilitation; suggestions (graded penalties, protection, awareness)", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'topical-issues-law-and-culture'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2016, older years round 1", "source": {"title": "BCSE 2016 Main Examination, Technical category, Paper I (Languages and GK)", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'B2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'B2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and relevance', 'Answers exactly what is asked with correct, relevant points (and evidence from the passage where asked).', 4.0, 1 from me_q where key = 'B2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Analysis and examples', 'Explains reasons and effects, gives Bhutanese examples and practical suggestions.', 2.5, 2 from me_q where key = 'B2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language', 'Correct grammar, spelling and vocabulary (Dzongkha items: spelling and honorifics).', 2.0, 3 from me_q where key = 'B2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Logical order, paragraphs or points.', 1.5, 4 from me_q where key = 'B2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'According to a UNICEF report (2001-2010), adolescents and youth in Bhutan are increasingly experimenting with risky behaviours such as drug and alcohol abuse and unprotected sexual practices. About 84 per cent of the drug users are adolescents and youth between 13 to 24 years old; more than 43 per cent of them are students. Substance abuse causes long-term impacts on the wellbeing and the future of adolescents and youth. Alcohol, tobacco, marijuana/cannabis, pharmaceutical drugs and solvents are some of the commonly abused substances. The statistics is given below.

[Chart: No. of substance abusers in Bhutan (2001-2010), total offenders (source: BNCA) - 2001: 59; 2002: 79; 2003: 84; 2004: 99; 2005: 182; 2006: 192; 2007: 286; 2008: 418; 2009: 589; 2010: 579.]

In your opinion, is the government doing enough to curb the drug related youth problems? Suggest some strategies to curb the problem. (10 marks)', 'The chart shows that the number of substance abusers caught in Bhutan rose from 59 in 2001 to 589 in 2009 - almost ten times - and stayed high (579) in 2010. Since most users are aged 13 to 24 and many are students, this is a serious threat to the country''s future.

The government has taken many steps: the Narcotic Drugs, Psychotropic Substances and Substance Abuse Act, the Bhutan Narcotics Control Agency (now Authority), police raids, counselling in schools, drop-in centres and treatment and rehabilitation services. However, I do not think it has done enough. Drugs still enter easily across the porous southern border, there are few rehabilitation centres and trained counsellors, unemployment and idleness push youth towards drugs, and offenders are often punished rather than treated, which leads to relapse and stigma.

Strategies:
1. Prevention: life-skills and drug education from primary school, trained counsellors in every school, and parent education so that families notice early signs.
2. Engagement: sports, arts, volunteering (such as De-suung) and youth centres, together with skills training and jobs, to give young people purpose.
3. Enforcement: stronger checks at the border and strict action against dealers and suppliers rather than only users.
4. Treatment: more rehabilitation and detox facilities in all regions, and treating addiction as a health problem, with support to return to school or work.
5. Community: involve local leaders, religious figures and recovering addicts in awareness campaigns.

Only a combined effort of government, schools, families and communities can reverse the trend.', null, '[{"point": "Stance with evidence from the chart (offenders rose about ten times, 59 in 2001 to 589 in 2009 and 579 in 2010) and other facts", "marks": 3}, {"point": "Government efforts noted: Narcotic Drugs, Psychotropic Substances and Substance Abuse Act, BNCA, police, school counselling, treatment and rehab centres, Tobacco Control Act; gaps (enforcement at borders, few rehab and counselling services, unemployment, stigma)", "marks": 3}, {"point": "Strategies: prevention in schools and families, youth engagement and jobs, border control and enforcement against dealers, treatment and rehabilitation instead of only punishment, community and religious support", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'topical-issues-youth-and-substance-abuse'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2016, older years round 1", "source": {"title": "BCSE 2016 Main Examination, Technical category, Paper I (Languages and GK)", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, null, null, null, null, null, '/papers/me/tech1-2016-substance-abusers.png')
  returning id
)
insert into me_q select 'B3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'B3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and relevance', 'Answers exactly what is asked with correct, relevant points (and evidence from the passage where asked).', 4.0, 1 from me_q where key = 'B3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Analysis and examples', 'Explains reasons and effects, gives Bhutanese examples and practical suggestions.', 2.5, 2 from me_q where key = 'B3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language', 'Correct grammar, spelling and vocabulary (Dzongkha items: spelling and honorifics).', 2.0, 3 from me_q where key = 'B3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Logical order, paragraphs or points.', 1.5, 4 from me_q where key = 'B3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'The Article 7 of the Constitution of Bhutan state: "All persons are equal before the law and are entitled to equal and effective protection of the law and shall not be discriminated against on the grounds of race, sex, language, religion, politics or other status".
In your opinion, how are Bhutanese citizens treated before law? (10 marks)', 'In my opinion, Bhutanese citizens are generally treated equally before the law, although there are still practical gaps.

Equality in practice:
1. The Constitution (Article 7(15)) guarantees equality before the law, and the judiciary is independent of the executive and Parliament.
2. Powerful people are not above the law: former ministers, senior officials and business people have been investigated by the Anti-Corruption Commission and convicted by the courts.
3. There are courts in every dzongkhag and many dungkhags, and the judiciary has introduced e-litigation and mediation to make justice accessible. Bhutan also performs well in international rule-of-law and governance indicators.

Gaps:
1. Poor and rural people may find it hard to travel to courts, pay for lawyers or understand legal procedures, so equal rights do not always mean equal access.
2. In a small, close-knit society, people suspect that connections and influence can affect decisions, even when this is not proven.
3. Cases can take a long time, and legal awareness among ordinary citizens is still low.

Conclusion: the principle of equality before the law is well established in Bhutan. To make it real for everyone, legal aid, legal awareness programmes, mobile courts and transparency in decisions should be expanded.', null, '[{"point": "Clear opinion", "marks": 2}, {"point": "Evidence of equality: constitutional guarantee (Art. 7(15)), independent judiciary, high officials prosecuted (ACC cases), free legal aid, courts in every dzongkhag, e-litigation, Bhutan''s good rule-of-law ranking", "marks": 4}, {"point": "Gaps: cost and distance for rural and poor people, lack of legal awareness, influence of connections, delays; suggestions (legal aid, awareness, mobile courts)", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'topical-issues-rule-of-law'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2016, older years round 1", "source": {"title": "BCSE 2016 Main Examination, Technical category, Paper I (Languages and GK)", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'B4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'B4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and relevance', 'Answers exactly what is asked with correct, relevant points (and evidence from the passage where asked).', 4.0, 1 from me_q where key = 'B4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Analysis and examples', 'Explains reasons and effects, gives Bhutanese examples and practical suggestions.', 2.5, 2 from me_q where key = 'B4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language', 'Correct grammar, spelling and vocabulary (Dzongkha items: spelling and honorifics).', 2.0, 3 from me_q where key = 'B4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Logical order, paragraphs or points.', 1.5, 4 from me_q where key = 'B4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Pollination by birds is called_________.', null, 'Ornithophily is pollination by birds; anemophily is by wind, entomophily by insects, autogamy is self-pollination.', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2016, older years round 1", "source": {"title": "BCSE 2016 Main Examination, Technical category, Paper I (Languages and GK)", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'autogamy', false, 1), ('B', 'entomophily', false, 2), ('C', 'ornithophily', true, 3), ('D', 'anemophily', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'How many men have walked on the moon?', null, 'Twelve astronauts walked on the Moon during Apollo 11, 12, 14, 15, 16 and 17 (1969-1972); still twelve as of 2026.', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2016, older years round 1", "source": {"title": "BCSE 2016 Main Examination, Technical category, Paper I (Languages and GK)", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '10', false, 1), ('B', '11', false, 2), ('C', '12', true, 3), ('D', '14', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which terrestrial animal is the fastest-running animal?', null, 'The cheetah is the fastest land animal, reaching about 100-120 km per hour in short bursts.', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2016, older years round 1", "source": {"title": "BCSE 2016 Main Examination, Technical category, Paper I (Languages and GK)", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'cheetah', true, 1), ('B', 'jaguar', false, 2), ('C', 'man', false, 3), ('D', 'lion', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which sea is the saltiest natural lake and is also at the lowest elevation on the face of the earth?', null, 'The Dead Sea is a salt lake whose shore is the lowest land on Earth (about 430 m below sea level) and is one of the saltiest lakes (a few small lakes such as Don Juan Pond are saltier); it is the only correct option.', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2016, older years round 1", "source": {"title": "BCSE 2016 Main Examination, Technical category, Paper I (Languages and GK)", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'the Red Sea', false, 1), ('B', 'the Black Sea', false, 2), ('C', 'the Dead Sea', true, 3), ('D', 'the Salton Sea', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which prefix is often used with scientific terms to indicate that something is the same, equal or constant?', null, '''Iso-'' (Greek isos, equal) means the same or equal, as in isotope, isobar and isothermal.', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2016, older years round 1", "source": {"title": "BCSE 2016 Main Examination, Technical category, Paper I (Languages and GK)", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'iso', true, 1), ('B', 'mega', false, 2), ('C', 'meta', false, 3), ('D', 'quasi', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The per capita birth rate of a population is known as its________.', null, 'Natality is the birth rate of a population; mortality is the death rate.', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2016, older years round 1", "source": {"title": "BCSE 2016 Main Examination, Technical category, Paper I (Languages and GK)", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'population density', false, 1), ('B', 'carrying capacity', false, 2), ('C', 'mortality', false, 3), ('D', 'natality', true, 4)) as v(label, body, ok, pos) where me_q.key = 'C7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'International Picnic day is observed on______.', null, 'International Picnic Day is observed on 18 June.', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2016, older years round 1", "source": {"title": "BCSE 2016 Main Examination, Technical category, Paper I (Languages and GK)", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'June 18', true, 1), ('B', 'June 17', false, 2), ('C', 'June 19', false, 3), ('D', 'June 20', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'When is the World Blood Donor day celebrated?', null, 'WHO''s World Blood Donor Day is on 14 June, the birthday of Karl Landsteiner, who discovered the ABO blood groups.', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2016, older years round 1", "source": {"title": "BCSE 2016 Main Examination, Technical category, Paper I (Languages and GK)", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C11' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'June 14', true, 1), ('B', 'June 15', false, 2), ('C', 'June 10', false, 3), ('D', 'June 12', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'How many countries are there in Asia?', null, 'Asia is usually counted as having 48 countries (UN member states wholly or partly in Asia); some lists differ slightly, but 48 is the only option near the accepted count.', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2016, older years round 1", "source": {"title": "BCSE 2016 Main Examination, Technical category, Paper I (Languages and GK)", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C13', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C13' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '40 countries', false, 1), ('B', '48 countries', true, 2), ('C', '44 countries', false, 3), ('D', '84 countries', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which is the tallest mountain range in the world?', null, 'The Himalayas contain the world''s highest peaks, including Mount Everest (8,849 m).', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2016, older years round 1", "source": {"title": "BCSE 2016 Main Examination, Technical category, Paper I (Languages and GK)", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C16', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C16' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'the Karakoram', false, 1), ('B', 'the Himalayas', true, 2), ('C', 'the Pacific Ring of Fire', false, 3), ('D', 'the High Tatras', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'According to the UN Happiness report 2016, which included 157 countries, Bhutan is ranked the ______ happiest country around the world.', null, 'In the World Happiness Report 2016 (157 countries), Bhutan was ranked 84th.', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2016, older years round 1", "source": {"title": "BCSE 2016 Main Examination, Technical category, Paper I (Languages and GK)", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C18', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C18' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '1st', false, 1), ('B', '34th', false, 2), ('C', '10th', false, 3), ('D', '84th', true, 4)) as v(label, body, ok, pos) where me_q.key = 'C18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '༉ ང་བཅས་རའི་འབྲུག་རྒྱལ་ཁབ་ཀྱི་ གནས་སྟངས་ངོ་མ་ལུ་བལྟ་བ་ཅིན་ རྒྱལ་ཁབ་དང་མི་དམངས་ལུ་ གནོད་སྐྱོན་འདི་ ཏམ་ཁུ་ལས་ལྷག་སྟེ་ སྨྱོ་ཆང་འདི་ཤུགས་ཆེཝ་སྦེ་ཡོདཔ་ཨིན། དཔེ་གཏམ་ལས་ཡང་ ཉེས་པ་གསུམ་གྱི་རྩ་བ་ཆང་ཟེར་ སླབ་དོ་བཟུམ་ ཆང་ལུ་བརྟེན་ཏེ་ ནད་གཞི་སྣ་ཚོགས་དང་ཤི་རྐྱེན་ འཐབ་འཛིང་དང་རྡུང་རྫོབ་ སྲོག་གཅོད་དང་ངག་འཆོལ་ བཟའ་ཚང་ཡ་བྲལ་དང་དབུལ་ཕོངས་ལ་སོགས་པའི་ གནོད་ཉེན་སྣ་ཚོགས་འབྱུངམ་ཨིན་པས། ཆང་ལས་བརྟེན་ཏེ་ གསོ་བ་ལྷན་ཁག་ལུ་ཟད་འགྲོ་ལྕི་མི་དེ་ཡང་ ཆང་དང་འབྲེལ་བའི་ནད་གཞི་ཚུ་ སྨན་བཅོས་འབད་ནི་དང་ ནདཔ་ལཱ་ཁག་ཚུ་ ཕྱིའི་རྒྱལ་ཁབ་ཀྱི་སྨན་ཁང་སྦོམ་ཚུ་ནང་ སྨན་བཅོས་འབད་བར་གཏངམ་ད་ ཟད་འགྲོ་སྦོམ་གནས་དོ་ཡོདཔ་ལས་བརྟེན་ རྒྱལ་ཁབ་འདི་ནང་ ཏམ་ཁུ་ལས་ལྷག་སྟེ་ ཆང་བཀག་དམ་འབད་ནི་གི་དུས་ཚོད་ ན་ཐན་རང་རན་མཆིས་ནུག

དེ་གི་མ་ཚད་པར་ གཞུང་དང་ཕམ་གྱིས་ཟད་འགྲོ་མང་ཧས་རྫོགསཔ་ཅིག་བཏང་སྟེ་ རྒྱལ་ཁབ་དང་ཕམ་ལུ་ ཕྱག་ཕྱིད་ཞུ་རནམ་ད་ ན་གཞོན་མང་ཤོས་རང་ སྨྱོ་ཆང་ལུ་ཤུགས་ཐལ་ཏེ་ མི་ཚེ་དོན་མེད་ཀྱི་ངང་ལུ་ཆུད་ཟད་གཏང་མི་འདི་ རྒྱལ་ཁབ་དང་བཟའ་ཚང་གཉིས་ཆ་རང་ལུ་ གྱོང་རྒུད་སྦོམ་ཕོགས་དོ་ཡོད་ཨིན། མི་ལ་ལོ་ཅིག་གིས་ ཆང་འདི་ཆང་ཕུད་དང་བདུད་བརྩི་ཟེར་ དཀོན་མཆོག་ལུ་མཆོད་པའི་རྫས་ཀྱི་གངས་སུ་བརྩིས་མི་དེ་ཡང་ འཇིག་རྟེན་པའི་ལམ་སྲོལ་ཅིག་ཨིནམ་མ་གཏོགས་ཆོས་ནང་ལས་ཨིན་ཅིན་མིན་ཅི་ ཆང་དགོཔ་སྦེ་མིན་འདུག དེ་ཨིན་དགོ་པའི་ཁུངས་དེ་ སངས་རྒྱས་ཀྱིས་ ཆང་འཐུང་ངའི་ཉན་ཐོས་མིན། ང་ཡང་འདིའི་སྟོན་པ་མིན། ཟེར་གསུངས་ཏེ་ཡོད།

པདྨ་བདུད་འདུལ་གྱིས་ཡང་ ཆང་གིས་རྙེད་དཀའི་དལ་འབྱོར་འཕུང་། ཉོན་མོངས་རྒྱས་ཤིང་མི་དགེ་སྤྱོད། ཆང་གིས་དགེ་བའི་དཔུང་ཚོགས་འཇོམས། རང་གི་ཚེ་དང་བཀྲག་མདངས་འཕྲོག ཆང་གིས་ངག་འཆལ་འཁྲུལ་གཏམ་སྨྲ། བཅོས་མེད་ནད་ཀྱིས་མང་པོ་འཆི། འཐབ་རྩོད་འཁྲུགས་གཞི་མང་པོ་འོང་། སྡང་སེམས་ཁོང་ཁྲོ་མེ་ལྟར་འབར། ཆང་གིས་ཁྲལ་དང་ངོ་ཚ་བོར། སྡོམ་རལ་དམ་ཉམས་ལོག་ཡེམས་སྤྱོད། ཆང་གིས་དོན་མེད་ཕྲག་དོག་བྱེད། མ་རིག་གཏི་མུག་གོང་དུ་འཕེལ། ངུ་འབོད་ལྕགས་མཁར་ནང་དུ་སྐྱེ། ཆང་གི་མི་བསླུ་གང་ཡང་མེད། དེ་ཕྱིར་སྨྱོ་ཆང་སྤངས་ཞིག་ཨང་། ཟེར་གསུངས་གནང་ནུག

རྒྱུ་མཚན་དེ་ལས་བརྟེན་ཏེ་ ཚེ་འདི་ཕྱི་གཉིས་ཀར་ བདག་གཞན་ཀུན་ལ་གནོད་པའི་དུག་རྫས་ཆང་འདི་ རང་གི་ཚེ་སྲོག་གཅོད་པའི་འཆི་བདག་ འཐབ་འཛིང་འཁྲུགས་པ་སློང་བའི་འཕུང་རྫས་ མི་རྣམས་ཀུན་གྱིས་སྨད་པའི་གཞི་ བཅོས་མིན་འཚབས་ཆེན་སློང་བའི་ནད་གཞི་ དགེ་བའི་བསོད་ནམས་བཅོམ་པའི་དག་ཆེན་ རྒྱུ་ནོར་ལོངས་སྤྱོད་བརླག་པའི་ཨར་ཆེན་ ཕ་སྤུན་ཀུན་ལ་སྡུག་པའི་ངལ་འགོ་ ཚུལ་ཁྲིམས་དམ་ཉམས་རལ་བའི་བསླུ་བྲིད་ ཁྲལ་དང་ངོ་ཚ་དབེན་པའི་སྨྱོ་རྫས་ དུག་ལྔ་ཉོན་མོངས་འབར་བའི་མེ་ཆེན་ ངུ་འབོད་དམྱལ་བར་འཁྲིད་པའི་ཤིན་བྱེད་ ཐར་པའི་ལམ་སྣ་བཀག་པའི་གདོན་བགེགས་ མི་རྣམས་ཀུན་ལ་གནོད་པའི་བཙན་དུག་ཨིནམ་ཤེས་ཞིནམ་ལས་ ཆང་གི་རིགས་ལུ་ བདུད་སྤྱོད་ཀྱི་དབང་དུ་མ་ཤོར་བར་ རང་སེམས་དྲན་པ་དང་ཤེས་བཞིན་གྱིས་སྒོ་ལས་ རྫས་ངན་ཆང་གི་གནོད་པ་དང་ཉེས་པ་ཚུ་ ཧ་གོ་ཞིནམ་ལས་ གཞུང་དང་མི་སེར་སྤྱི་རུབ་ཀྱི་ཐོག་ལས་ ཉེས་ཚོགས་ཀུན་གྱི་གཞི་ ཆང་འདི་བཀག་ཐབས་མདད་གནང་པ་ཅིན་ འཕྲལ་ཕུགས་གཉིས་ལུ་ཕན་རླབས་ཆེ་བའི་དགའ་སྐྱིད་ཀྱི་གཞི་ ང་བཅས་རའི་ཆོས་ལྡན་རྒྱལ་ཁབ་ནང་ ཏམ་ཁུ་བཟུམ་སྦེ་རང་ སྨྱོ་རྫས་ཆང་ཡང་བཀག་དམ་དང་ མར་ཕབ་ཀྱི་ལམ་ལུགས་འགོ་བཙུགས་པ་ཅིན་ ཕན་ཐོགས་སྦོམ་འོང་ནི་ཨིནམ་མ་ཚད་ ནང་པ་ཆོས་དང་ལྡན་པའི་ རྒྱལ་ཡོངས་དགའ་སྐྱིད་དཔལ་འཛོམས་གྱི་རྒྱལ་ཁབ་ཟེར་ མིང་དང་དོན་མཐུན་པའི་ དཔེ་སྟོན་གྱི་རྒྱལ་ཁབ་ཅིག་ལུ་ འགྱུར་ནི་ལུ་ཐེ་ཚོམ་མེདཔ་ཨིན།

ལྟག་གི་ཡིག་རྒྱུགས་ལྷག་ཞིན་ན་ དྲི་བ་ཀ་ ཁ་ ག་གསུམ་གྱི་ལན་བྲིས།

ཀ༽ འོག་གི་དྲི་བ་ཚུ་གི་ལན་བྲིས། (སྐུགས་ ༩)
༡) ཆང་གི་གནོད་པ་བཞི་དེ་ཅིག་ ངོས་འཛིན་འབད་དེ་བྲིས། (༢)
༢) རང་གི་ཚེ་དང་བཀྲག་མདངས་འཕྲོག ཆང་གིས་ཁྲལ་དང་ངོ་ཚ་བོར། ཟེར་བའི་འགྲེལ་པ་ རྫོང་ཁ་ནང་རྐྱབས། (༢)
༣) ང་བཅས་འབྲུག་མི་ཚུ་གིས་ ཆང་འདི་ ག་ཅི་འབད་འཐུངམ་ཨིན་ན? (༢.༥)
༤) ཆང་སྤང་པ་ཅིན་ ཕན་ཐོགས་ག་བཟུམ་ཅིག་རང་ འབྱུང་ནི་ཨིན་མས? (༢.༥)

(Marks: 12 - set to the latest RCSC layout; the 2016 paper gave 9.)', '༡ ཆང་ལུ་བརྟེན་ཏེ་ ནད་གཞི་ སྣ་ཚོགས་དང་ ཤི་རྐྱེན། འཐབ་འཛིང་དང་ རྡུང་རྫོབ། སྲོག་གཅོད་དང་ ངག་འཆོལ། བཟའ་ཚང་ ཡ་བྲལ་དང་ དབུལ་ཕོངས་ཚུ་ འབྱུངམ་ཨིན།
༢ ཆང་ཐུང་པ་ཅིན་ རང་གི་ ཚེ་ཚད་ ཐུང་སུ་ འགྱོཝ་དང་ གཟུགས་ཀྱི་ བཀྲག་མདངས་ མེདཔ་ ཐལཝ་ཨིན། ཆང་གིས་ མི་འདི་ ཁྲེལ་དང་ ངོ་ཚ་ མེད་མི་ བཟོཝ་ལས་ མི་ཚོགས་ནང་ ཡ་རབས་ མེད་པའི་ སྤྱོད་ལམ་ ངན་པ་ སྟོནམ་ཨིན།
༣ ང་བཅས་ཀྱི་ ལམ་སྲོལ་ནང་ ཆང་འདི་ ཆང་ཕུད་དང་ བདུད་རྩི་ཟེར་ དཀོན་མཆོག་ལུ་ མཆོད་པའི་ རྫས་སྦེ་ བརྩི་མི་དང་ མགྲོན་པོ་ བསུ་བའི་ སྐབས་ ལོ་གསར་དང་ ཚེས་བཅུ་ ཚུ་ནང་ ཆང་ ཐུང་ནི་ ལམ་སྲོལ་སྦེ་ ཐལ་ཡོདཔ་ལས་ ཐུངམ་ཨིན། ཨིན་རུང་ ཆོས་ནང་ལས་ ཆང་ དགོཔ་ མེད།
༤ ཆང་ སྤང་པ་ཅིན་ འཕྲོད་བསྟེན་ ལེགས་ཤོམ་ འོང་ནི། གསོ་བའི་ ཟད་འགྲོ་ ཉུང་སུ་ འགྱོ་ནི། འཐབ་འཛིང་དང་ ཉེས་པ་ ཉུང་སུ་ འགྱོ་ནི། བཟའ་ཚང་ མཐུན་ཏོག་ཏོ་ སྡོད་ནི། ན་གཞོན་ཚུ་གི་ མི་ཚེ་ དོན་ཡོད་ཅན་ འགྱོ་ནི་ དེ་ལས་ ང་བཅས་ཀྱི་ རྒྱལ་ཁབ་འདི་ ཆོས་ལྡན་ རྒྱལ་ཡོངས་དགའ་སྐྱིད་དཔལ་འཛོམས་ཀྱི་ དཔེ་སྟོན་ རྒྱལ་ཁབ་ཅིག་ འགྱུར་ནི་ཨིན།', null, '[{"point": "༡ ཆང་གི་ གནོད་པ་ ༤ (ནད་གཞི་དང་ ཤི་རྐྱེན། འཐབ་འཛིང་དང་ རྡུང་རྫོབ། སྲོག་གཅོད་དང་ ངག་འཆོལ། བཟའ་ཚང་ ཡ་བྲལ་དང་ དབུལ་ཕོངས། ཟད་འགྲོ་ ལྕི་བ།) ཚིག་རེ་ལུ་ ༠.༥", "marks": 2.5}, {"point": "༢ ཆང་གིས་ རང་གི་ ཚེ་ཚད་དང་ གཟུགས་ཀྱི་ བཀྲག་མདངས་ (ཞལ་ཁྲག) འཕྲོགཔ་ཨིན། ཆང་ཐུང་མི་ཚུ་གིས་ ཁྲེལ་དང་ ངོ་ཚ་ (ཡ་རབས་) བཀོ་བཞགཔ་ཨིན།", "marks": 2.5}, {"point": "༣ ཆང་འདི་ ཆང་ཕུད་/བདུད་རྩི་ ཟེར་ དཀོན་མཆོག་ལུ་ མཆོད་རྫས་སྦེ་ བརྩི་མི་ འཇིག་རྟེན་པའི་ ལམ་སྲོལ་ལས་བརྟེན་ (ཆོས་ནང་ལས་ ཆང་ དགོཔ་ མེད) - རང་གི་ བསམ་འཆར་ཡང་ བཏུབ།", "marks": 3.5}, {"point": "༤ འཕྲལ་ཕུགས་ ཕན་ཐོགས་ (འཕྲོད་བསྟེན་ ལེགས། ཟད་འགྲོ་ ཉུང་། བཟའ་ཚང་ མཐུན་ཏོག་ཏོ། ན་གཞོན་གྱི་ མི་ཚེ་ དོན་ཡོད། ཆོས་ལྡན་ རྒྱལ་ཡོངས་དགའ་སྐྱིད་ཀྱི་ དཔེ་སྟོན་ རྒྱལ་ཁབ་)", "marks": 3.5}]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'dzongkha-comprehension'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 12,
    1296, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check it before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2016, older years round 1", "source": {"title": "BCSE 2016 Main Examination, Technical category, Paper I (Languages and GK)", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, 'me-technical-1-2016r1-dz', 1, null, null, null, null)
  returning id
)
insert into me_q select 'D1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'D1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and relevance', 'Answers exactly what is asked with correct, relevant points (and evidence from the passage where asked).', 4.5, 1 from me_q where key = 'D1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Analysis and examples', 'Explains reasons and effects, gives Bhutanese examples and practical suggestions.', 3.0, 2 from me_q where key = 'D1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language', 'Correct grammar, spelling and vocabulary (Dzongkha items: spelling and honorifics).', 2.5, 3 from me_q where key = 'D1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Logical order, paragraphs or points.', 2.0, 4 from me_q where key = 'D1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'ཁ༽ འོག་གི་མིང་ཚིག་ཚུ་གིས་བརྗོད་ཚིག་བཟོ། (ཡིག་རྒྱུགས་ནང་གི་ལག་ལེན་འཐབ་མི་ཆོག) (སྐུགས་ ༦x༠.༥=༣)
༡) ཉེས་པ།  ༢) གྱོང་རྒུད།  ༣) ཉན་ཐོས།  ༤) དལ་འབྱོར།  ༥) འཐབ་རྩོད།  ༦) ཚུལ་ཁྲིམས།

(Marks: 4 - set to the latest RCSC layout; the 2016 paper gave 3.)', '༡ ཁོ་གིས་ རང་གི་ ཉེས་པ་ ངོས་ལེན་ འབད་ཡི།
༢ ཆུ་ལོག་ཐོག་ལས་ ཞིང་པ་ཚུ་ལུ་ གྱོང་རྒུད་ ཆེན་པོ་ ཕོག་ཡི།
༣ ཉན་ཐོས་ཀྱི་ ཐེག་པ་ནང་ རང་གཅིག་ ཐར་པ་ ཐོབ་ནི་ལུ་ དམིགས་ཏེ་ ཆོས་ སྒྲུབ་ཨིན།
༤ དལ་འབྱོར་གྱི་ མི་ལུས་ རིན་པོ་ཆེ་ ཐོབ་ཡོདཔ་ལས་ དགེ་བ་ བསྒྲུབ་དགོ།
༥ ས་ཞིང་གི་ དོན་ལུ་ ཁྱིམ་མཚེས་ གཉིས་ཀྱི་ བར་ན་ འཐབ་རྩོད་ བྱུང་ཡི།
༦ དགེ་སློང་ཚུ་གིས་ ཚུལ་ཁྲིམས་ གཙང་ཏོག་ཏོ་ བསྲུང་དགོ།', null, '[{"point": "ཚིག་ ༦ ལུ་ རྗོད་ཚིག་ ཀྲིག་ཀྲི་ (ཚིག་རེ་ལུ་ ༠.༥) - ཡིག་རྒྱུགས་ནང་ལས་ འདྲ་བཤུས་མེན་པ།", "marks": 4.0}]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'dzongkha-comprehension'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check it before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2016, older years round 1", "source": {"title": "BCSE 2016 Main Examination, Technical category, Paper I (Languages and GK)", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, 'me-technical-1-2016r1-dz', 2, null, null, null, null)
  returning id
)
insert into me_q select 'D2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'D2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and relevance', 'Answers exactly what is asked with correct, relevant points (and evidence from the passage where asked).', 1.5, 1 from me_q where key = 'D2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Analysis and examples', 'Explains reasons and effects, gives Bhutanese examples and practical suggestions.', 1.0, 2 from me_q where key = 'D2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language', 'Correct grammar, spelling and vocabulary (Dzongkha items: spelling and honorifics).', 1.0, 3 from me_q where key = 'D2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Logical order, paragraphs or points.', 0.5, 4 from me_q where key = 'D2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'ག༽ འོག་གི་མིང་ཚིག་ཚུ་གི་ རྣམ་གྲངས་ཡིག་རྒྱུགས་ནང་ལས་འཚོལ་ཏེ་བྲིས། (སྐུགས་ ༦x༠.༥=༣)
༡) ཁ་འབྱེལ།  ༢) འཕྲོ་བརླག  ༣) ལུགས་སྲོལ།  ༤) ཞེ་སྡང་།  ༥) ཆ་མཉམ།  ༦) གོ་འཕང་།

(Marks: 4 - set to the latest RCSC layout; the 2016 paper gave 3.)', 'ཁ་འབྱེལ = ངག་འཆོལ (to confirm)། འཕྲོ་བརླག = ཆུད་ཟད (ཡང་ན་ བརླག)། ལུགས་སྲོལ = ལམ་སྲོལ། ཞེ་སྡང = སྡང་སེམས (ཡང་ན་ ཁོང་ཁྲོ)། ཆ་མཉམ = གཉིས་ཆ་རང་ (to confirm)། གོ་འཕང = མིང་ (to confirm)།', null, '[{"point": "ཁ་འབྱེལ → ངག་འཆོལ / ངག་འཆལ (to confirm)། འཕྲོ་བརླག → ཆུད་ཟད / བརླག། ལུགས་སྲོལ → ལམ་སྲོལ། ཞེ་སྡང → སྡང་སེམས / ཁོང་ཁྲོ། ཆ་མཉམ → གཉིས་ཆ་རང་ (to confirm)། གོ་འཕང → མིང་ (to confirm) (ཚིག་རེ་ལུ་ ༠.༥)", "marks": 4.0}]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'dzongkha-comprehension'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check it before publishing.", "Synonyms: a Dzongkha teacher should confirm the expected words, especially for ཁ་འབྱེལ, ཆ་མཉམ and གོ་འཕང (Claude''s readings)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2016, older years round 1", "source": {"title": "BCSE 2016 Main Examination, Technical category, Paper I (Languages and GK)", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, 'me-technical-1-2016r1-dz', 3, null, null, null, null)
  returning id
)
insert into me_q select 'D3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'D3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and relevance', 'Answers exactly what is asked with correct, relevant points (and evidence from the passage where asked).', 1.5, 1 from me_q where key = 'D3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Analysis and examples', 'Explains reasons and effects, gives Bhutanese examples and practical suggestions.', 1.0, 2 from me_q where key = 'D3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language', 'Correct grammar, spelling and vocabulary (Dzongkha items: spelling and honorifics).', 1.0, 3 from me_q where key = 'D3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Logical order, paragraphs or points.', 0.5, 4 from me_q where key = 'D3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'translation', 'འོག་གི་ཨིང་སྐད་ནང་ཡོད་པའི་ ཡིག་རྒྱུགས་འདི་ རྫོང་ཁ་ནང་ སྐད་བསྒྱུར་འབད། (གནད་དོན་ཕོག་མ་ཕོག་དང་ སྡེབ་སྦྱོར་ གོ་རིམ་ཚུ་ལུ་ བལྟ་སྟེ་ སྐུགས་བྱིན་ནི།) (སྐུགས་ ༡༥)

The youth and adolescence he might have enjoyed were soon overshadowed by the leadership he had to exercise. The only form of recreation from his unremitting duties of state was a range of athletic activities, from soccer to archery. The people of Bhutan and the world at large watched His Majesty take over the reins of the country with complete poise and confidence. There was a huge upsurge of national affection and admiration for the young King for the way he rose up to new challenges despite his youth. Since the accession of His Majesty the King, people''s expectation for him to take royal consorts grew steadily, and they hoped for an early royal marriage so that the line of succession could be ensured. So in 1979, the Royal Wedding ceremony took place in the palace of Great Bliss. (An excerpt from Of Rainbows and Clouds)', 'སྐུ་ན་ གཞོན་གཞོན་ གཟིགས་རྩེད་ གནང་ཚུགས་པའི་ དུས་ཚོད་འདི་ མགྱོགས་དྲགས་རང་ རྒྱལ་ཁབ་ཀྱི་ ཕྱག་ཁུར་ བཞེས་དགོ་པའི་ འགན་ཁུར་གྱིས་ ཁེབ་སོ་ཡོདཔ་ཨིན། རྒྱལ་ཁབ་ཀྱི་ ཕྱག་ལཱ་ བར་མཚམས་མེད་པའི་ནང་ལས་ ཐུགས་ངལ་གསོ་ནིའི་ ཐབས་ཅིག་ཨིན་མི་འདི་ རྐང་རིལ་ལས་ མདའ་རྩེད་ཚུན་ཚོད་ཀྱི་ ལུས་རྩལ་གྱི་ རྩེད་མོ་ ཁ་ཐུག་ཚུ་ ཨིན་མས།

འབྲུག་གི་ མི་སེར་དང་ འཛམ་གླིང་ ཡོངས་ཀྱིས་ མི་དབང་མངའ་བདག་རིན་པོ་ཆེ་མཆོག་གིས་ ཐུགས་བརྟན་ཏོག་ཏོ་དང་ ཡིད་ཆེས་ཆ་ཚང་གི་ཐོག་ལས་ རྒྱལ་ཁབ་ཀྱི་ ཕྱག་ཁུར་ བཞེས་གནང་མི་འདི་ མཐོང་ཡི། སྐུ་ན་ གཞོན་ཡང་ གདོང་ལེན་ གསརཔ་ཚུ་ལུ་ བརྩོན་ཤུགས་དང་ལྡནམ་སྦེ་ ཞལ་འཐུག་ གནང་མི་ལུ་བརྟེན་ཏེ་ རྒྱལ་པོ་ གཞོན་ནུ་ལུ་ རྒྱལ་ཡོངས་ནང་ དད་གུས་དང་ ཡིད་རངས་ ཧ་ཅང་ སྦོམ་ སྐྱེས་ཡི།

མི་དབང་མངའ་བདག་རིན་པོ་ཆེ་ མངའ་གསོལ་ གནང་ཞིནམ་ལས་ཚུར་ མི་སེར་ཚུ་གིས་ རྒྱལ་བརྒྱུད་ མ་ཆད་པར་ གནས་ནིའི་དོན་ལུ་ བཙུན་མོ་ བཞེས་ནི་དང་ བཞེས་སྟོན་ མགྱོགས་པར་ གནང་ནིའི་ རེ་བ་ རིམ་གྱིས་ ཡར་སེང་ འགྱོ་ཡི། དེ་འབདཝ་ལས་ སྤྱི་ལོ་ ༡༩༧༩ ལུ་ བདེ་ཆེན་ཕོ་བྲང་ནང་ རྒྱལ་ཡོངས་ བཞེས་སྟོན་གྱི་ མཛད་སྒོ་ གནང་ཡི། (''Of Rainbows and Clouds'' ལས་ ཕྱུང་བ།)', null, '[{"point": "གནད་དོན་ཕོག་མ་ཕོག་ - དོན་ཚན་ཆ་ཚང་ མ་ལུས་པར་ (ན་ཚོད་ གཞོན་དུས་ལས་ རྒྱལ་ཁབ་ཀྱི་ འགན་ཁུར། སྐུ་རྩེད། མི་སེར་གྱི་ དད་གུས། རྒྱལ་བརྒྱུད་ ཀྱི་ དོན་ལུ་ བཞེས་སྟོན་གྱི་ རེ་བ། སྤྱི་ལོ་ ༡༩༧༩ ལུ་ བདེ་ཆེན་ཕོ་བྲང་ནང་ བཞེས་སྟོན།)", "marks": 7}, {"point": "ཞེ་ས་ (སྐུ། ཕྱག་ལཱ། བཞེས་སྟོན། ཡུམ་) ཀྲིག་ཀྲི་ ལག་ལེན།", "marks": 3}, {"point": "གོ་རིམ་དང་ སྡེབ་སྦྱོར་ བརྡ་སྤྲོད།", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'translation-english-to-dzongkha'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check it before publishing.", "Honorific language for His Majesty must be checked by a Dzongkha teacher."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2016, older years round 1", "source": {"title": "BCSE 2016 Main Examination, Technical category, Paper I (Languages and GK)", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'T1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'T1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and relevance', 'Answers exactly what is asked with correct, relevant points (and evidence from the passage where asked).', 6.0, 1 from me_q where key = 'T1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Analysis and examples', 'Explains reasons and effects, gives Bhutanese examples and practical suggestions.', 4.0, 2 from me_q where key = 'T1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language', 'Correct grammar, spelling and vocabulary (Dzongkha items: spelling and honorifics).', 3.0, 3 from me_q where key = 'T1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Logical order, paragraphs or points.', 2.0, 4 from me_q where key = 'T1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Rusting of iron takes place when iron is exposed to', null, 'Rust (hydrated iron oxide) forms when iron reacts with oxygen in the presence of water; painting, oiling and galvanising prevent it.', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2016, older years round 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'dry air only', false, 1), ('B', 'carbon dioxide only', false, 2), ('C', 'oxygen and water (moisture)', true, 3), ('D', 'nitrogen only', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The annual Global Gender Gap Report is published by', null, 'The World Economic Forum has published the Global Gender Gap Report every year since 2006.', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2016, older years round 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Transparency International', false, 1), ('B', 'the World Bank', false, 2), ('C', 'the World Economic Forum', true, 3), ('D', 'UNICEF', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The 2016 Summer Olympic Games were held in', null, 'Rio de Janeiro, Brazil, hosted the 2016 Summer Olympics - the first Games held in South America.', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2016, older years round 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Tokyo', false, 1), ('B', 'Rio de Janeiro', true, 2), ('C', 'Beijing', false, 3), ('D', 'London', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which is the largest and deepest ocean in the world?', null, 'The Pacific Ocean is the largest and deepest; the Mariana Trench (about 11,000 m) lies in it.', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2016, older years round 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'N4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Indian Ocean', false, 1), ('B', 'Pacific Ocean', true, 2), ('C', 'Arctic Ocean', false, 3), ('D', 'Atlantic Ocean', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The Constitution of the Kingdom of Bhutan was adopted on', null, 'The Constitution was adopted and signed on 18 July 2008 at the first session of the first Parliament.', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2016, older years round 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'N5', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '18 July 2008', true, 1), ('B', '17 December 2007', false, 2), ('C', '21 September 2008', false, 3), ('D', '6 November 2008', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which is the largest country in the world by area?', null, 'Russia (about 17.1 million sq km) is the largest country by area.', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2016, older years round 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'N6', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'China', false, 1), ('B', 'Canada', false, 2), ('C', 'United States', false, 3), ('D', 'Russia', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The Bhutanese word ''Tshechu'', the name of the annual religious festivals, literally means', null, 'Tshechu means ''tenth day'': the festivals honour Guru Rinpoche and are held around the tenth day of a lunar month.', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2016, older years round 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'N7', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'first day', false, 1), ('B', 'new year', false, 2), ('C', 'full moon', false, 3), ('D', 'tenth day', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Under the Constitution of Bhutan, the minimum age for a citizen to vote is', null, 'Article 23 of the Constitution: every citizen above 18 years of age, registered on the electoral roll, has the right to vote.', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2016, older years round 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'N8', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '21 years', false, 1), ('B', '18 years', true, 2), ('C', '16 years', false, 3), ('D', '25 years', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N8';
commit;
