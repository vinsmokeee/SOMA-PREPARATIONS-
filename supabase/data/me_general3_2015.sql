-- ME Paper III (General): BCSE 2015, batch 2: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'bhutan-institutions-development'), 'gnh-and-development-planning', 'GNH and development planning' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'bhutan-institutions-development'), 'poverty-and-rural-urban-migration', 'Poverty and rural-urban migration' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'bhutan-institutions-development'), 'self-reliance-and-the-five-year-plans', 'Self-reliance and the Five Year Plans' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'bhutan-institutions-development'), 'the-indian-rupee-shortage', 'The Indian rupee shortage' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'bhutan-institutions-development'), 'tourism', 'Tourism' on conflict (subject_id, slug) do nothing;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'analytical', '"Gross National Happiness is more important than Gross National Product". His Majesty the Fourth Druk Gyalpo Jigme Singye Wangchuck

a) Bhutan''s development is guided by the philosophy of Gross National Happiness (GNH). In your opinion, how is GNH different from other development paradigms? (10 marks)', 'a) Most development paradigms measure progress mainly by material output. The growth paradigm uses GDP and income per person; the basic-needs approach focuses on food, shelter and services; the human development approach adds health and education (HDI). All of these are useful, but they focus on what can be produced and consumed.
GNH is different in several ways:
1. Goal: the purpose of development is the happiness and wellbeing of people; economic growth is only a means, not the end.
2. Holistic: it balances material and spiritual needs through four pillars - sustainable and equitable socio-economic development, conservation of the environment, preservation and promotion of culture, and good governance - and nine domains, including psychological wellbeing, time use, community vitality and cultural diversity, which GDP ignores.
3. Measurement and policy: Bhutan measures wellbeing through the GNH Index and screens policies and projects with GNH tools before approval.
4. Sustainability and the collective: it considers future generations and the community, not only individual consumption today.
5. It accepts limits: for example, keeping forest cover and limiting tourism numbers even if that means less income.', null, '[{"point": "Other paradigms: GDP/ growth-centred (income, consumption), basic needs, human development (HDI) - mainly material and measurable", "marks": 3}, {"point": "GNH differs: holistic wellbeing and happiness as the goal; growth only a means; four pillars and nine domains (psychological wellbeing, health, education, time use, culture, good governance, community vitality, ecology, living standards); balance of material and spiritual; GNH Index and policy screening; collective and future generations", "marks": 7}]'::jsonb, (select id from public.subjects where slug = 'bhutan-institutions-development'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'bhutan-institutions-development') and t.slug = 'gnh-and-development-planning'), (select id from public.exam_papers where code = 'me-general-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (General): BCSE 2015, batch 2", "source": {"title": "BCSE 2015 Main Examination, General category, Paper III", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-general-3-2015b2-b1', 1, null, null, null, null)
  returning id
)
insert into me_q select 'B1a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'B1a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Knowledge of the subject', 'Accurate facts, institutions, policies and examples relevant to Bhutan.', 4.0, 1 from me_q where key = 'B1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Analytical skills', 'Explains causes, effects and links; weighs both sides; answers exactly what is asked in each part.', 3.0, 2 from me_q where key = 'B1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Originality', 'Own reasoned view and practical suggestions, not only memorised points.', 1.5, 3 from me_q where key = 'B1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Preciseness and structure', 'Clear introduction, organised points under each sub-part, concise conclusion.', 1.5, 4 from me_q where key = 'B1a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'analytical', '"Gross National Happiness is more important than Gross National Product". His Majesty the Fourth Druk Gyalpo Jigme Singye Wangchuck

b) Sustainable and equitable socio-economic development is one of the four pillars of GNH. Elucidate with examples how is this pillar integrated in the overall socio-economic development planning? (10 marks)', 'b) This pillar means that the economy should grow in a way that can be sustained over time and that its benefits are shared fairly among people and regions.
How it is integrated into planning:
1. Five Year Plans set objectives and national key result areas for growth, jobs, poverty reduction and reduced inequality, and every plan and project is screened with GNH tools.
2. Equitable distribution: the resource allocation formula gives local governments capital grants according to population, area, poverty and other factors, so poorer and remote gewogs receive more; decentralisation lets communities choose their own priorities.
3. Social services for all: free basic health care and education ensure that everyone can share in development.
4. Rural infrastructure: farm roads, rural electrification, water supply and mobile coverage reach remote villages.
5. Targeted poverty programmes for the poorest households and kidu for the vulnerable.
6. Employment and enterprise programmes, support for cottage and small industries and priority sector lending.
7. Sustainability: environmental impact assessments, the constitutional 60 percent forest cover, and prudent debt management so that growth does not harm future generations.', null, '[{"point": "Meaning of the pillar: growth that lasts and is shared fairly (equity among people and regions)", "marks": 2}, {"point": "Integration: FYP objectives and NKRAs, GNH policy/ project screening tools, resource allocation formula for LGs (poverty, area, population), decentralisation, targeted poverty programmes, free health and education, rural infrastructure (farm roads, electricity), CSI and employment programmes, environmental safeguards (EIA, forest cover)", "marks": 8}]'::jsonb, (select id from public.subjects where slug = 'bhutan-institutions-development'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'bhutan-institutions-development') and t.slug = 'gnh-and-development-planning'), (select id from public.exam_papers where code = 'me-general-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (General): BCSE 2015, batch 2", "source": {"title": "BCSE 2015 Main Examination, General category, Paper III", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-general-3-2015b2-b1', 2, null, null, null, null)
  returning id
)
insert into me_q select 'B1b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'B1b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Knowledge of the subject', 'Accurate facts, institutions, policies and examples relevant to Bhutan.', 4.0, 1 from me_q where key = 'B1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Analytical skills', 'Explains causes, effects and links; weighs both sides; answers exactly what is asked in each part.', 3.0, 2 from me_q where key = 'B1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Originality', 'Own reasoned view and practical suggestions, not only memorised points.', 1.5, 3 from me_q where key = 'B1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Preciseness and structure', 'Clear introduction, organised points under each sub-part, concise conclusion.', 1.5, 4 from me_q where key = 'B1b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'analytical', 'The overarching goal of the 11th Five Year Plan is to achieve "self-reliance and inclusive green socio-economic development".

a) What do you understand by ''self-reliance'', ''inclusive development'' and ''green development''? Explain clearly with relevant examples. (10 marks)', 'a) Self-reliance means the ability of a nation to meet its development needs with its own resources and to take its own decisions without depending on others. The 11th Plan defined it in practical terms as at least being able to meet recurrent (current) expenditure from domestic revenue. Examples: revenue from hydropower exports and taxes paying for salaries and services; domestic production of food reducing imports.
Inclusive development means growth whose benefits reach every section of society - the poor, rural people, women, youth, persons with disabilities and remote regions - so that no one is left behind. Examples: farm roads and electricity to remote villages, free health and education, targeted support for the poorest households, and capital grants to every gewog.
Green development means growth that conserves the environment and uses resources sustainably, keeping emissions and waste low. Examples: clean hydropower, the constitutional 60 percent forest cover, Bhutan''s carbon-neutral commitment, organic farming, electric vehicles and ''high value, low volume'' tourism.', null, '[{"point": "Self-reliance: ability to meet national development needs from own resources, at minimum domestic revenue covering recurrent expenditure; example - hydropower and tax revenue, less aid dependence", "marks": 4}, {"point": "Inclusive development: benefits reach all - poor, rural, women, youth, disabled; examples - targeted poverty programmes, rural roads, free services, LG grants", "marks": 3}, {"point": "Green development: growth with low environmental impact; examples - clean hydropower, forest cover, carbon neutrality, organic farming, electric vehicles, high-value low-volume tourism", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'bhutan-institutions-development'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'bhutan-institutions-development') and t.slug = 'self-reliance-and-the-five-year-plans'), (select id from public.exam_papers where code = 'me-general-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Kept as history: the 11th Five Year Plan ran 2013-2018; the concepts asked are still taught."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (General): BCSE 2015, batch 2", "source": {"title": "BCSE 2015 Main Examination, General category, Paper III", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-general-3-2015b2-b2', 1, null, null, null, null)
  returning id
)
insert into me_q select 'B2a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'B2a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Knowledge of the subject', 'Accurate facts, institutions, policies and examples relevant to Bhutan.', 4.0, 1 from me_q where key = 'B2a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Analytical skills', 'Explains causes, effects and links; weighs both sides; answers exactly what is asked in each part.', 3.0, 2 from me_q where key = 'B2a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Originality', 'Own reasoned view and practical suggestions, not only memorised points.', 1.5, 3 from me_q where key = 'B2a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Preciseness and structure', 'Clear introduction, organised points under each sub-part, concise conclusion.', 1.5, 4 from me_q where key = 'B2a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'analytical', 'The overarching goal of the 11th Five Year Plan is to achieve "self-reliance and inclusive green socio-economic development".

b) In your opinion, what circumstances motivated Bhutan to accord high importance to pursue the self-reliance objective? (10 marks)', 'b) Several circumstances made self-reliance a high priority:
1. Aid dependence: since 1961 Bhutan''s plans had been financed largely by grants from India and other partners; a nation that depends on others for its budget is vulnerable.
2. Declining aid: as Bhutan''s income rose and it approached graduation from the LDC category, grants and concessional loans were expected to fall.
3. Rising debt: large loans for hydropower projects increased public debt, and repayments would need domestic revenue.
4. The rupee shortage of 2012 and the persistent trade deficit showed how dependent the economy was on imports and outside money.
5. Sovereignty and security: for a small, landlocked country, economic independence is part of political independence.
6. Dignity and GNH: self-reliance allows Bhutan to follow its own development path and values; His Majesty has spoken of the need for Bhutan to stand on its own feet.
7. Responsibility to future generations, so that they do not inherit debt and dependence.', null, '[{"point": "Circumstances: heavy dependence on grants and loans (India and other partners), aid expected to decline as income rose and LDC graduation approached, rising public debt from hydropower loans, the 2012 rupee shortage and trade deficit", "marks": 6}, {"point": "Also: sovereignty and security (small landlocked country), dignity and freedom to follow own GNH path, sustainability for future generations; Royal vision of standing on our own feet", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'bhutan-institutions-development'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'bhutan-institutions-development') and t.slug = 'self-reliance-and-the-five-year-plans'), (select id from public.exam_papers where code = 'me-general-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Kept as history: the 11th Five Year Plan ran 2013-2018; the concepts asked are still taught."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (General): BCSE 2015, batch 2", "source": {"title": "BCSE 2015 Main Examination, General category, Paper III", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-general-3-2015b2-b2', 2, null, null, null, null)
  returning id
)
insert into me_q select 'B2b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'B2b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Knowledge of the subject', 'Accurate facts, institutions, policies and examples relevant to Bhutan.', 4.0, 1 from me_q where key = 'B2b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Analytical skills', 'Explains causes, effects and links; weighs both sides; answers exactly what is asked in each part.', 3.0, 2 from me_q where key = 'B2b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Originality', 'Own reasoned view and practical suggestions, not only memorised points.', 1.5, 3 from me_q where key = 'B2b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Preciseness and structure', 'Clear introduction, organised points under each sub-part, concise conclusion.', 1.5, 4 from me_q where key = 'B2b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'analytical', 'Although the situation of Indian Rupee (INR) reserve has significantly improved lately the shortage of INR in the last three years has especially impacted the growth of private sector.

a) What, in your opinion, were the main causes of the INR shortfall in Bhutan? (10 marks)', 'a) Bhutan''s ngultrum is pegged one-to-one to the Indian rupee, and India is its main trading partner. The rupee shortage of 2012-2014 had several causes:
1. Structural trade deficit: Bhutan imports most of its food, fuel, vehicles, construction materials and consumer goods from India, while its exports apart from electricity are small, so more rupees leave than come in.
2. Credit boom: bank lending grew very fast, much of it for housing, vehicles and trade; this credit was spent largely on imports from India. Excessive monetary growth increased demand for rupees.
3. Hydropower construction: large projects imported equipment and services from India before they began earning revenue.
4. Government spending: high public expenditure, much of it import-intensive, added to the demand.
5. Reserve management: Bhutan''s reserves held a large share in US dollars and other currencies, while rupee inflows depended on Indian grants, loans and electricity sales; converting dollars to rupees was costly.
6. An inflation gap with India also affected competitiveness.', null, '[{"point": "Structural: most imports from India, small export base, persistent trade deficit with India; ngultrum pegged to INR", "marks": 3}, {"point": "Credit boom: rapid growth of bank credit for housing, vehicles and trade, fuelling imports; excessive monetary growth", "marks": 3}, {"point": "Hydropower construction imports and government spending; hydropower revenue lagging; inflation differential; reserve management (INR reserves mostly from India, USD not easily converted)", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'bhutan-institutions-development'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'bhutan-institutions-development') and t.slug = 'the-indian-rupee-shortage'), (select id from public.exam_papers where code = 'me-general-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Sources: ADB, Bhutan''s Indian Rupee Shortage: Macroeconomic Causes and Cures https://www.adb.org/publications/bhutan-indian-rupee-shortage-macroeconomic-causes-and-cures ; IDSA https://idsa.in/publisher/issuebrief/the-rupee-crunch-and-india-bhutan-economic-engagement"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (General): BCSE 2015, batch 2", "source": {"title": "BCSE 2015 Main Examination, General category, Paper III", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-general-3-2015b2-b5', 1, null, null, null, null)
  returning id
)
insert into me_q select 'B5a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'B5a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Knowledge of the subject', 'Accurate facts, institutions, policies and examples relevant to Bhutan.', 4.0, 1 from me_q where key = 'B5a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Analytical skills', 'Explains causes, effects and links; weighs both sides; answers exactly what is asked in each part.', 3.0, 2 from me_q where key = 'B5a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Originality', 'Own reasoned view and practical suggestions, not only memorised points.', 1.5, 3 from me_q where key = 'B5a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Preciseness and structure', 'Clear introduction, organised points under each sub-part, concise conclusion.', 1.5, 4 from me_q where key = 'B5a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'analytical', 'Although the situation of Indian Rupee (INR) reserve has significantly improved lately the shortage of INR in the last three years has especially impacted the growth of private sector.

b) In retrospect, what monetary, fiscal and other measures could have reduced the shortage of INR in the country? (10 marks)', 'b) In retrospect, these measures could have reduced the shortage:
Monetary measures: the Royal Monetary Authority could have tightened credit growth earlier, set prudential limits on lending for vehicles, housing and trade before the crisis, managed liquidity actively and kept a larger buffer of rupee reserves. (In 2012 banks suspended housing and vehicle loans, but only after reserves had fallen sharply.)
Fiscal measures: the government could have restrained import-intensive spending, raised taxes on vehicles, fuel and luxury imports, and arranged rupee credit lines with India in advance rather than in an emergency.
Other measures: promote import substitution (food, construction materials, CSIs) and exports other than electricity; encourage tourism and other foreign-exchange earners; improve data on balance of payments and coordinate RMA and Ministry of Finance policy; and set up an early-warning system so that falling reserves are noticed in time. Careful, timely and targeted action would have avoided the sudden import bans and credit freeze that hurt the private sector.', null, '[{"point": "Monetary: tighter credit and prudential limits earlier, control of credit to import-heavy consumption, managing liquidity, better reserve management", "marks": 4}, {"point": "Fiscal: restraint in government spending, especially import-intensive; taxes on vehicles and luxury imports; borrowing arrangements (INR line of credit)", "marks": 3}, {"point": "Other: import substitution and export promotion (CSIs, agriculture), better data and coordination between RMA and MoF, early warning", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'bhutan-institutions-development'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'bhutan-institutions-development') and t.slug = 'the-indian-rupee-shortage'), (select id from public.exam_papers where code = 'me-general-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Sources: ADB, Bhutan''s Indian Rupee Shortage: Macroeconomic Causes and Cures https://www.adb.org/publications/bhutan-indian-rupee-shortage-macroeconomic-causes-and-cures ; IDSA https://idsa.in/publisher/issuebrief/the-rupee-crunch-and-india-bhutan-economic-engagement"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (General): BCSE 2015, batch 2", "source": {"title": "BCSE 2015 Main Examination, General category, Paper III", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-general-3-2015b2-b5', 2, null, null, null, null)
  returning id
)
insert into me_q select 'B5b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'B5b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Knowledge of the subject', 'Accurate facts, institutions, policies and examples relevant to Bhutan.', 4.0, 1 from me_q where key = 'B5b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Analytical skills', 'Explains causes, effects and links; weighs both sides; answers exactly what is asked in each part.', 3.0, 2 from me_q where key = 'B5b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Originality', 'Own reasoned view and practical suggestions, not only memorised points.', 1.5, 3 from me_q where key = 'B5b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Preciseness and structure', 'Clear introduction, organised points under each sub-part, concise conclusion.', 1.5, 4 from me_q where key = 'B5b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'analytical', 'During the fourth SAARC ministers'' meeting on poverty alleviation in Thimphu, the Prime Minister of Bhutan declared that the government has identified 3,154 poorest households in the country. Poverty is a multidimensional issue requiring concerted efforts from many actors.

a) Explain why poverty is described as multidimensional, and discuss three kinds of support that can help the poorest rural households move out of poverty. (10 marks)', 'a) Poverty is multidimensional because it is not only a lack of income. Poor households also suffer deprivations in health, nutrition, education, housing, safe water and sanitation, assets, access to roads and markets, and a voice in decisions. Bhutan therefore measures poverty both by an income (consumption) poverty line and by a Multidimensional Poverty Index. According to the NSB Poverty Analysis Report 2022, 12.4 percent of the population lived below the national poverty line in 2022, with poverty much higher in rural areas. Because the causes are many, the remedies must come from many actors - government, local governments, CSOs, the private sector and communities.
Three kinds of support for the poorest rural households:
1. Livelihood support: land (including land kidu), seeds, livestock, irrigation, fencing against wildlife, skills training and small credit so families can earn more from farming and small businesses.
2. Access to services and infrastructure: farm roads, safe housing, drinking water, electricity, and free health care and education, with scholarships so children of poor families complete school and break the cycle of poverty.
3. Social protection and community support: kidu and allowances for elderly, disabled and destitute people, insurance against crop and livestock losses, and partnership with CSOs such as Tarayana Foundation that work directly with poor villages.', null, '[{"point": "Multidimensional: poverty is more than low income - also deprivation in health, education, housing, water and sanitation, assets, access to services and voice; measured by income poverty line and Multidimensional Poverty Index; Bhutan''s poverty rate 12.4% in 2022 (NSB PAR 2022), higher in rural areas", "marks": 4}, {"point": "Three kinds of support, e.g.: livelihoods (land, inputs, irrigation, livestock, skills and credit); access to services (roads, housing, water, health and education, scholarships); social protection (kidu, allowances for elderly/ disabled) and community/ CSO partnerships; explained", "marks": 6}]'::jsonb, (select id from public.subjects where slug = 'bhutan-institutions-development'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'bhutan-institutions-development') and t.slug = 'poverty-and-rural-urban-migration'), (select id from public.exam_papers where code = 'me-general-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Part a) is new: the real a) (three targeted poverty intervention programmes ''being implemented'' in 2015) is out of date. Source for poverty figures: NSB, Poverty Analysis Report 2022 (12.4% in 2022) https://www.nsb.gov.bt/2022-poverty-analysis-report-bhutan"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (General): BCSE 2015, batch 2", "source": {"title": "BCSE 2015 Main Examination, General category, Paper III", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-general-3-2015b2-b6', 1, null, null, null, null)
  returning id
)
insert into me_q select 'B6a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'B6a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Knowledge of the subject', 'Accurate facts, institutions, policies and examples relevant to Bhutan.', 4.0, 1 from me_q where key = 'B6a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Analytical skills', 'Explains causes, effects and links; weighs both sides; answers exactly what is asked in each part.', 3.0, 2 from me_q where key = 'B6a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Originality', 'Own reasoned view and practical suggestions, not only memorised points.', 1.5, 3 from me_q where key = 'B6a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Preciseness and structure', 'Clear introduction, organised points under each sub-part, concise conclusion.', 1.5, 4 from me_q where key = 'B6a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'analytical', 'During the fourth SAARC ministers'' meeting on poverty alleviation in Thimphu, the Prime Minister of Bhutan declared that the government has identified 3,154 poorest households in the country. Poverty is a multidimensional issue requiring concerted efforts from many actors.

b) Unchecked rural-urban migration has led to ancestral farmlands fallow and homes empty (goongtong) in some parts of our country. Suggest three practical measures to reverse rural-urban migration in the country. (10 marks)', 'b) Three practical measures to reverse rural-urban migration:
1. Make farming profitable and attractive: irrigation, farm mechanisation and labour-saving tools, protection from wildlife, crop insurance, cooperatives, cold storage and assured markets, so that young people can earn a good living on the land. Fallow land could be leased to youth groups and cooperatives.
2. Bring services and infrastructure to villages: good roads, reliable internet, water, quality schools and health facilities - the lack of these is a major reason people leave.
3. Create non-farm jobs in rural areas: cottage and small industries, agro-processing, rural tourism and homestays, and decentralised government offices and institutions, with start-up incentives and credit for youth who settle or return to their villages.
Together these measures would make rural life a choice rather than something to escape.', null, '[{"point": "Measure 1 explained (e.g. making farming profitable - irrigation, mechanisation, markets, wildlife protection, insurance)", "marks": 3}, {"point": "Measure 2 explained (e.g. rural services and infrastructure - roads, internet, schools, health, water)", "marks": 3}, {"point": "Measure 3 explained (e.g. non-farm rural jobs - CSIs, agro-processing, rural tourism, decentralised offices, incentives for youth; land leasing of fallow land)", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'bhutan-institutions-development'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'bhutan-institutions-development') and t.slug = 'poverty-and-rural-urban-migration'), (select id from public.exam_papers where code = 'me-general-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Part a) is new: the real a) (three targeted poverty intervention programmes ''being implemented'' in 2015) is out of date. Source for poverty figures: NSB, Poverty Analysis Report 2022 (12.4% in 2022) https://www.nsb.gov.bt/2022-poverty-analysis-report-bhutan"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (General): BCSE 2015, batch 2", "source": {"title": "BCSE 2015 Main Examination, General category, Paper III", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-general-3-2015b2-b6', 2, null, null, null, null)
  returning id
)
insert into me_q select 'B6b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'B6b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Knowledge of the subject', 'Accurate facts, institutions, policies and examples relevant to Bhutan.', 4.0, 1 from me_q where key = 'B6b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Analytical skills', 'Explains causes, effects and links; weighs both sides; answers exactly what is asked in each part.', 3.0, 2 from me_q where key = 'B6b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Originality', 'Own reasoned view and practical suggestions, not only memorised points.', 1.5, 3 from me_q where key = 'B6b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Preciseness and structure', 'Clear introduction, organised points under each sub-part, concise conclusion.', 1.5, 4 from me_q where key = 'B6b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'analytical', 'Hydropower and Tourism are two of the Five Jewels of our economy.

a) Explain how tourism benefits local communities and other sectors of Bhutan''s economy, with examples. (10 marks)', 'a) Tourism benefits Bhutan in many ways:
1. Foreign exchange and revenue: tourists pay in foreign currency, and the Sustainable Development Fee and taxes add to government revenue, which funds free health care, education and conservation.
2. Jobs and incomes: tourism employs guides, drivers, hotel and restaurant workers, cooks and tour operators, many of them young people. Rural households earn from homestays and farm stays, pack animals on treks and selling local products.
3. Links with other sectors: hotels buy vegetables, dairy and meat from farmers; tourists buy handicrafts, textiles and souvenirs, supporting weavers and artisans; transport, aviation and construction grow with tourism.
4. Culture and environment: because tourists come to see festivals, dzongs and nature, tourism gives communities a reason and resources to preserve their culture and environment. Examples include the tshechus of Paro and Bumthang, homestays in Haa and Phobjikha, and trekking routes such as the Snowman and Druk Path.
To be fair, the benefits should reach rural communities, not only a few operators in the main towns.', null, '[{"point": "Foreign exchange and government revenue (Sustainable Development Fee), funding for social services", "marks": 2}, {"point": "Jobs and incomes: guides, hotels, drivers, cooks; homestays and farm stays for rural households", "marks": 3}, {"point": "Linkages: agriculture (food supply), handicrafts and textiles, transport and aviation, construction, cultural events and festivals; preservation of culture and environment as assets", "marks": 3}, {"point": "Examples and note on fair sharing of benefits", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'bhutan-institutions-development'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'bhutan-institutions-development') and t.slug = 'tourism'), (select id from public.exam_papers where code = 'me-general-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Part a) is new: the real a) (should Bhutan keep building hydropower projects?) was left out as a repeat of BCSE 2022 Part B (pros and cons of dependence on hydropower)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (General): BCSE 2015, batch 2", "source": {"title": "BCSE 2015 Main Examination, General category, Paper III", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-general-3-2015b2-b7', 1, null, null, null, null)
  returning id
)
insert into me_q select 'B7a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'B7a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Knowledge of the subject', 'Accurate facts, institutions, policies and examples relevant to Bhutan.', 4.0, 1 from me_q where key = 'B7a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Analytical skills', 'Explains causes, effects and links; weighs both sides; answers exactly what is asked in each part.', 3.0, 2 from me_q where key = 'B7a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Originality', 'Own reasoned view and practical suggestions, not only memorised points.', 1.5, 3 from me_q where key = 'B7a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Preciseness and structure', 'Clear introduction, organised points under each sub-part, concise conclusion.', 1.5, 4 from me_q where key = 'B7a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'analytical', 'Hydropower and Tourism are two of the Five Jewels of our economy.

b) Tourism is the second largest revenue earner for the country in 2014. It also generates significant employment. However, it is evident that most of the visitors are largely concentrated in the western part of Bhutan. Suggest appropriate strategies to promote tourism beyond the western region in the country. (10 marks)', 'b) Visitors concentrate in the west because the only international airport is at Paro, the main roads and hotels are in Paro, Thimphu and Punakha, travel to the east takes many days, and marketing focuses on western sites.
Strategies to spread tourism:
1. Infrastructure: improve domestic air services to Bumthang, Yonphula and Gelephu, upgrade roads, and develop quality accommodation in central, eastern and southern dzongkhags.
2. Entry points: promote travel through Samdrup Jongkhar and Gelephu so tourists can start or end in the east and south.
3. New products: eastern festivals, textiles of Khoma and Radhi, birding in Zhemgang and the south, trekking, cultural and spiritual trails, community-based ecotourism and heritage routes.
4. Incentives: lower fees, discounts or longer stays for visits to eastern and southern dzongkhags, and incentives for operators who develop products there.
5. Community-based tourism: homestays and local guiding so that villagers benefit directly.
6. Marketing and training: promote these regions abroad and train local people in hospitality and guiding.
These steps would spread benefits more evenly and reduce pressure on western sites.', null, '[{"point": "Reasons for concentration: airport at Paro, roads and travel time, facilities, marketing of western sites, itineraries", "marks": 2}, {"point": "Strategies: infrastructure (domestic airports - Yonphula, Bumthang, Gelephu; roads, hotels), new products (festivals, trekking, birding, cultural trails, Trans Bhutan Trail), entry via Samdrup Jongkhar/ Gelephu, incentives (lower fees/ discounts for east and south), community-based tourism and homestays, marketing, training local people", "marks": 8}]'::jsonb, (select id from public.subjects where slug = 'bhutan-institutions-development'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'bhutan-institutions-development') and t.slug = 'tourism'), (select id from public.exam_papers where code = 'me-general-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Part a) is new: the real a) (should Bhutan keep building hydropower projects?) was left out as a repeat of BCSE 2022 Part B (pros and cons of dependence on hydropower)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (General): BCSE 2015, batch 2", "source": {"title": "BCSE 2015 Main Examination, General category, Paper III", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-general-3-2015b2-b7', 2, null, null, null, null)
  returning id
)
insert into me_q select 'B7b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'B7b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Knowledge of the subject', 'Accurate facts, institutions, policies and examples relevant to Bhutan.', 4.0, 1 from me_q where key = 'B7b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Analytical skills', 'Explains causes, effects and links; weighs both sides; answers exactly what is asked in each part.', 3.0, 2 from me_q where key = 'B7b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Originality', 'Own reasoned view and practical suggestions, not only memorised points.', 1.5, 3 from me_q where key = 'B7b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Preciseness and structure', 'Clear introduction, organised points under each sub-part, concise conclusion.', 1.5, 4 from me_q where key = 'B7b';
commit;
