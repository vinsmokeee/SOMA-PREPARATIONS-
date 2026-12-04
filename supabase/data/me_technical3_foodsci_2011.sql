-- ME Paper III (Technical, Food Science): BCSE 2011, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'food-science', 'Food Science' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'food-science') is null then raise exception 'unknown specialisation food-science'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following will minimise deterioration of fats and oils during storage?', null, 'Antioxidants slow the oxidation of fats and oils, the main cause of rancidity in storage.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Food Science", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'M1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Emulsifiers', false, 1), ('B', 'Preservatives', false, 2), ('C', 'Antioxidants', true, 3), ('D', 'Anti-caking agents', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Why are quality assurance systems used in food production?', null, 'Quality assurance systems make sure every batch meets the same specifications - consistent, safe products.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Food Science", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'M2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'To increase production', false, 1), ('B', 'To achieve consistency of products', true, 2), ('C', 'To promote a product', false, 3), ('D', 'To increase market share', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which one of the following carbohydrates would need to be malted during the fermentation process of making beer?', null, 'Yeast cannot ferment starch directly; malting (germination) produces amylases that break the barley starch into fermentable sugars.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Food Science", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'M3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'A monosaccharide such as glucose', false, 1), ('B', 'A disaccharide such as maltose', false, 2), ('C', 'A yeast to start the fermentation process', false, 3), ('D', 'A polysaccharide such as starch', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is most affected by high levels of ethylene?', null, 'Ethylene is the ripening hormone of climacteric fruit; high levels speed ripening and senescence.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Food Science", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'M4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Colour change of meat', false, 1), ('B', 'Microbial spoilage of bread', false, 2), ('C', 'Ripening of fruit', true, 3), ('D', 'Rancidity of cheese', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the foods below is the best choice when one attempts carbohydrate loading before endurance events?', null, 'Carbohydrate loading needs high-carbohydrate, low-fat, low-fibre foods such as rice or pasta; chips and fries are high in fat, bran cereal high in fibre.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Food Science", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'M5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'French fries', false, 1), ('B', 'Rice', true, 2), ('C', 'All-bran (high fibre) cereal', false, 3), ('D', 'Potato chips', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '_______________ is the original source of all our energy.', null, 'Sunlight is captured by plants in photosynthesis; all food energy comes ultimately from the sun.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Food Science", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'M7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Sunlight', true, 1), ('B', 'Carbon dioxide', false, 2), ('C', 'Oxygen', false, 3), ('D', 'Plants', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following best describes the role of food additives?', null, 'Additives are used to improve or maintain quality - safety, keeping quality, texture, colour, flavour and nutrition; using them to disguise inferior ingredients is not allowed.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Food Science", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'M9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'To enhance food quality', true, 1), ('B', 'To disguise inferior ingredients', false, 2), ('C', 'To reduce the wastage of raw materials', false, 3), ('D', 'To reduce risk of food allergies', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is NOT an intrinsic factor in food spoilage?', null, 'Temperature is an extrinsic (environmental) factor; pH, moisture (water activity) and nutrients are intrinsic properties of the food.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Food Science", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'M10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'pH', false, 1), ('B', 'Moisture content', false, 2), ('C', 'Available nutrients', false, 3), ('D', 'Temperature', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The mineral that is part of the green pigment chlorophyll is', null, 'Magnesium is the central atom of the chlorophyll molecule.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Food Science", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'M12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M12' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Selenium', false, 1), ('B', 'Iron', false, 2), ('C', 'Magnesium', true, 3), ('D', 'Calcium', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following terms describes organisms that thrive in cold?', null, 'Psychrophiles grow best at low temperatures (about 0-20 C); mesophiles prefer moderate and thermophiles high temperatures.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Food Science", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'M13', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M13' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Thermophiles', false, 1), ('B', 'Aerophiles', false, 2), ('C', 'Psychrophiles', true, 3), ('D', 'Mesophiles', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Plant oils are excellent sources of __________ and liver is an excellent source of __________.', null, 'Vegetable oils are rich in vitamin E (tocopherols); liver stores vitamin A (retinol).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Food Science", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'M14', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M14' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Vitamin E; Vitamin A', true, 1), ('B', 'Vitamin K; Vitamin A', false, 2), ('C', 'Vitamin E; Vitamin D', false, 3), ('D', 'Vitamin D; Vitamin K', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Sodium nitrite is responsible for', null, 'Nitrite inhibits Clostridium botulinum, slows spoilage and rancidity, and forms nitrosomyoglobin, the stable pink-red colour of cured meat.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Food Science", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'M15', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M15' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Reducing rate of spoilage', false, 1), ('B', 'Maintenance of red colour in meat', false, 2), ('C', 'Protecting against botulism', false, 3), ('D', 'All of the above', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '______________ method is used for protein determination.', null, 'The Kjeldahl method measures nitrogen, converted to protein with a factor (usually 6.25); Gerber and Soxhlet measure fat, phenol-sulphuric acid measures carbohydrate.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Food Science", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'M17', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M17' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Kjeldahl method', true, 1), ('B', 'Soxhlet method', false, 2), ('C', 'Gerber method', false, 3), ('D', 'Phenol-sulphuric acid method', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '________________ is used for measuring flour quality.', null, 'The farinograph (water absorption, dough development), extensigraph and alveograph (dough extensibility and resistance) are all used to measure flour quality.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Food Science", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'M18', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M18' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Extensigraph', false, 1), ('B', 'Alveograph', false, 2), ('C', 'All of the above', true, 3), ('D', 'Farinograph', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'When glucose is split in glycolysis, it eventually forms two molecules of', null, 'Glycolysis splits one glucose (6C) into two pyruvate (3C) molecules, with a net gain of 2 ATP and 2 NADH.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Food Science", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'M19', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M19' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Glycerol', false, 1), ('B', 'Acetate', false, 2), ('C', 'Pyruvate', true, 3), ('D', 'Water', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Yoghurt is tolerated better than milk by lactase-deficient people because', null, 'The live yoghurt bacteria carry beta-galactosidase (lactase), which helps digest lactose in the gut; fermentation removes only part of the lactose.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key b; option d (lactose broken down during processing) is partly true - fermentation removes only about a quarter of the lactose. Check the key."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Food Science", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'M20', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M20' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The lactose is broken down during processing', false, 1), ('B', 'It has a thicker consistency', false, 2), ('C', 'Yoghurt has no lactose', false, 3), ('D', 'Lactase from bacteria in yoghurt helps digest the lactose', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M20';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Hydrogenation of fat does NOT', null, 'Hydrogenation adds hydrogen to double bonds, making fat more saturated - harder, more stable to oxidation and longer-keeping.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Food Science", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'M22', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M22' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Reduce the tendency for oxidation', false, 1), ('B', 'Make it more unsaturated', true, 2), ('C', 'Increase shelf life', false, 3), ('D', 'Make it harder', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M22';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '_______________ is the most commonly used method of thermal analysis in food science.', null, 'Differential scanning calorimetry measures heat flow during transitions (melting of fats, starch gelatinisation, protein denaturation, glass transition).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Food Science", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'M23', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M23' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Differential scanning calorimetry', true, 1), ('B', 'Gas chromatography', false, 2), ('C', 'Mass spectrometry', false, 3), ('D', 'Tristimulus colorimetry', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M23';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Peptide bonds are formed', null, 'A peptide bond forms by a condensation reaction between the carboxyl group of one amino acid and the amino group of the next, releasing water.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Food Science", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'M24', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M24' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'By excluding hydrogen atoms', false, 1), ('B', 'When developing tertiary structure', false, 2), ('C', 'By excluding water molecules', true, 3), ('D', 'By making esters', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M24';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which is NOT true about kwashiorkor?', null, 'Kwashiorkor usually affects young children after weaning (about 1-4 years), not very young infants; protein deficiency, oedema and infection risk are true.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Food Science", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'M25', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M25' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Protein needs are generally not met', false, 1), ('B', 'The affected person is usually a very young infant', true, 2), ('C', 'The child appears plump due to oedema', false, 3), ('D', 'The child is at a high risk of infections', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M25';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A biological method of food preservation is', null, 'Fermentation uses micro-organisms (lactic acid bacteria, yeasts) to preserve food; drying, freezing and salting are physical/ chemical methods.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Food Science", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'M26', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M26' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Drying', false, 1), ('B', 'Fermentation', true, 2), ('C', 'Freezing', false, 3), ('D', 'Adding salt', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M26';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '__________________ is NOT an attribute of human milk.', null, 'Human milk is low in minerals (about a third of cow''s milk) and high in lactose, with bifidus factor and antibodies.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Food Science", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'M27', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M27' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'High mineral content', true, 1), ('B', 'Presence of bifidus factor', false, 2), ('C', 'Antibody content', false, 3), ('D', 'High lactose content', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M27';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'How many kilocalories would be provided by a 5 ounce glass of wine given the following information: alcohol - 13 grams, carbohydrate - 3 grams, fat - 0 grams, and protein - 0 grams?', null, 'Alcohol gives 7 kcal/g and carbohydrate 4 kcal/g: 13 x 7 + 3 x 4 = 91 + 12 = 103 kcal.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Food Science", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'M28', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M28' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '64 kcal', false, 1), ('B', '129 kcal', false, 2), ('C', '91 kcal', false, 3), ('D', '103 kcal', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M28';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Solanine is', null, 'Solanine is a glycoalkaloid toxin found in green, sprouted or damaged potatoes; high doses cause stomach and nerve symptoms.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Food Science", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'M30', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M30' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'A naturally occurring toxin found in green potatoes', true, 1), ('B', 'A naturally occurring toxin found in shellfish', false, 2), ('C', 'A toxin that grows on peanuts and corn products', false, 3), ('D', 'Not known to be harmful to humans', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M30';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on the Pearson square.

a) What is the Pearson square? (1 mark)', 'a) The Pearson square is a simple graphical method for calculating the proportions in which two ingredients with different compositions (for example fat content) must be mixed to obtain a product with a desired intermediate composition. It is widely used for standardising milk and cream and blending juices or feeds.', null, '[{"point": "Pearson square: a simple graphical method to calculate the proportions of two ingredients of different composition (e.g. fat %) needed to give a mixture of a desired composition", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Food Science", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-foodsci2011-s1', 1, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'S1a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'S1a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S1a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on the Pearson square.

b) Construct a Pearson square diagram for producing light cream containing 10% fat from a mixture of homogenised milk (3.5% fat) and cream (20% fat). (3 marks)', 'b) Draw a square. Write the fat content of the cream (20) at the top left corner and of the milk (3.5) at the bottom left corner, and the desired fat content (10) in the centre. Subtract along the diagonals, ignoring signs:
- top right: 10 - 3.5 = 6.5 parts of cream;
- bottom right: 20 - 10 = 10 parts of milk.
Total = 16.5 parts. Cream = 6.5/16.5 = 39.4%; milk = 10/16.5 = 60.6%. For 100 kg of light cream: 39.4 kg of cream (20% fat) + 60.6 kg of homogenised milk (3.5% fat).
Check: 39.4 x 0.20 + 60.6 x 0.035 = 7.88 + 2.12 = 10.0 kg fat in 100 kg = 10%.', null, '[{"point": "Square: 20 (cream) top left, 3.5 (milk) bottom left, 10 in centre; diagonal differences: cream 10 - 3.5 = 6.5 parts, milk 20 - 10 = 10 parts; total 16.5 parts; cream 6.5/16.5 = 39.4%, milk 10/16.5 = 60.6% (e.g. 39.4 kg cream + 60.6 kg milk per 100 kg); check 0.394 x 20 + 0.606 x 3.5 = 10%", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Food Science", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-foodsci2011-s1', 2, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'S1b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'S1b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S1b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on modified atmosphere packaging.

a) Name the three gases commonly used in Modified Atmosphere Packaging (MAP) and state the main role of each. (1 mark)', 'a) The usual MAP gases are carbon dioxide (antimicrobial: slows bacteria and moulds), nitrogen (inert: replaces oxygen, prevents rancidity and stops the pack collapsing as CO2 dissolves) and oxygen (kept low for most foods; high for red meat to keep it red, or a little to avoid anaerobic conditions). MAP itself is the enclosure of a food in a package in which the atmosphere around the food is changed from that of air (78% N2, 21% O2, 0.03% CO2) to a mixture chosen for that food - usually more carbon dioxide and nitrogen and less (or, for red meat, more) oxygen - and sealed in a gas-barrier film. The modified atmosphere slows respiration of produce, the growth of spoilage micro-organisms and oxidation, and so extends shelf life, normally together with chilling.', null, '[{"point": "Carbon dioxide - inhibits bacteria and moulds; nitrogen - inert filler that displaces oxygen and prevents pack collapse; oxygen - kept low (or high for red meat colour/ to prevent anaerobic growth in fish and produce respiration). (2011 part a ''What is MAP?'' repeats a live question - recorded as an appearance; this part was reworded by the main session.)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Food Science", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-foodsci2011-s2', 1, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'S2a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'S2a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S2a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on modified atmosphere packaging.

b) Mention three potential advantages and three limitations of MAP. (3 marks)', 'b) Advantages: (1) longer shelf life, often two to five times, reducing waste and losses; (2) fewer or no chemical preservatives are needed; (3) fresh appearance, colour, texture and flavour are kept; also wider distribution over longer distances, fewer deliveries and centralised packing.
Limitations: (1) cost - gases, gas-mixing and packing machines, and expensive barrier films; (2) each product needs its own gas mixture, and chilling is still essential - the benefit is lost with temperature abuse or once the pack is opened; (3) safety risk - low oxygen may allow anaerobic pathogens such as Clostridium botulinum to grow if the food is abused, while it suppresses visible spoilage; also pack collapse, drip and discolouration, larger pack volume and the need for quality control of gas levels and seals.', null, '[{"point": "Advantages (any three, 0.5 each): longer shelf life (up to 2-5 times), fewer or no chemical preservatives, fresh appearance and quality kept, less waste, wider distribution/ fewer deliveries, centralised packing; limitations (any three, 0.5 each): extra cost of gases, equipment and barrier films, different gas mix for each product, temperature control still essential, benefit lost once opened, pack collapse/ drip/ discolouration, risk of anaerobic pathogens (C. botulinum) if abused, larger pack volume, needs skilled QC", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Food Science", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-foodsci2011-s2', 2, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'S2b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'S2b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S2b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S2b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S2b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'List five main differences between freeze drying and conventional hot air drying.', '1. Principle: in freeze drying the food is first frozen and the ice is removed by sublimation (ice to vapour) under high vacuum at low temperature; in conventional hot air drying liquid water is evaporated by heated air (about 50-90 C) at atmospheric pressure.
2. Quality: freeze drying uses little heat, so flavour, aroma, colour and heat-sensitive nutrients (vitamin C) are retained very well; hot air drying causes more browning and losses of volatiles and vitamins.
3. Structure and rehydration: freeze-dried food keeps its shape and has a porous structure with no shrinkage or case hardening, so it rehydrates rapidly and almost completely; hot-air-dried food shrinks, may case harden and rehydrates slowly and incompletely.
4. Cost and time: freeze drying is slow, batch-wise and has high capital and energy costs (refrigeration, vacuum), so it is used for high-value products (instant coffee, fruit pieces for cereals, military and space foods, starter cultures); hot air drying is cheap, simple and of high capacity, used for bulk products (vegetables, fruits, spices).
5. Storage: freeze-dried foods are very porous, fragile and hygroscopic, so they need packing with good moisture and oxygen barriers (often nitrogen-flushed); hot-air-dried foods are denser and less fragile.', null, '[{"point": "Principle and conditions: freeze drying - frozen food, water removed by sublimation under vacuum at low temperature; hot air - liquid water evaporated by heated air at atmospheric pressure", "marks": 0.8}, {"point": "Product quality: freeze dried keeps flavour, aroma, colour, nutrients (vitamins) - little heat damage; hot air - browning, loss of volatiles and heat-sensitive nutrients", "marks": 0.8}, {"point": "Structure and rehydration: freeze dried - porous, no shrinkage or case hardening, rapid and near-complete rehydration; hot air - shrinkage, case hardening, slow/ poor rehydration", "marks": 0.8}, {"point": "Cost and time: freeze drying - high capital and energy cost, slow batch process, used for high-value foods (instant coffee, strawberries, astronaut/ military food, cultures); hot air - cheap, simple, high capacity, used for bulk foods", "marks": 0.8}, {"point": "Moisture and storage: freeze dried - very low moisture but porous, hygroscopic and fragile - needs moisture/ oxygen barrier packing (nitrogen); hot air - denser product, less fragile", "marks": 0.8}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Food Science", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'S3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'S3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 2.5, 1 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on water activity.

a) What is water activity (aw)? (1 mark)', 'a) Water activity is the ratio of the vapour pressure of water in a food (p) to the vapour pressure of pure water (p0) at the same temperature: aw = p/p0. It equals the equilibrium relative humidity divided by 100 and ranges from 0 to 1 (pure water = 1). It measures how much water is available for microbial growth and chemical and enzyme reactions, rather than the total moisture content.', null, '[{"point": "aw = vapour pressure of water in the food / vapour pressure of pure water at the same temperature (= ERH/100); measures water available for microbes and reactions; 0 to 1", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Food Science", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-foodsci2011-s4', 1, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'S4a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'S4a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S4a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on water activity.

b) What are the critical aw values for inhibiting the growth of most bacteria, most yeasts, most moulds (fungi) and almost all microbial activity? (3 marks)', 'b) Approximate minimum aw for growth:
- Most bacteria: about 0.91 (most spoilage bacteria cannot grow below 0.90; Staphylococcus aureus down to about 0.86).
- Most yeasts: about 0.88.
- Most moulds: about 0.80.
- Almost all microbial activity stops below about 0.60 (halophilic bacteria stop at about 0.75, xerophilic moulds at about 0.65 and osmophilic yeasts at about 0.61).', null, '[{"point": "Most bacteria about 0.91 (0.90); most yeasts about 0.88 (0.87); most moulds about 0.80; almost no microbial growth below about 0.60 (halophilic bacteria 0.75, xerophilic moulds and osmophilic yeasts 0.61-0.65) - 0.75 marks each", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Food Science", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-foodsci2011-s4', 2, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'S4b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'S4b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S4b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S4b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S4b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
The company Vaalia has launched a new variety of low fat yoghurt. The pack (see the figure) reads: ''Vaalia Low Fat with omega-3 DHA - Enriched with Omega-3 DHA to support healthy brain function - Rich Strawberry & Vanilla yoghurt, 4 x 150 g NET'', with a logo ''3 active cultures for wellbeing''.

1. Any food manufacturer can make a nutrient content claim about its product, but there are restrictions on making a health claim under national or international food law. Explain what is meant by the term ''health claim''. (5 marks)', 'A health claim is any statement, suggestion or implication on a food label, in advertising or in other promotion that a relationship exists between a food, or a constituent of that food, and health (Codex Alimentarius Guidelines for Use of Nutrition and Health Claims). It differs from a nutrient content claim, which only describes the level of a nutrient (for example ''low fat'' or ''source of omega-3'').
Health claims include: nutrient function claims (the physiological role of a nutrient in growth and normal functions, e.g. ''calcium helps build strong bones''); other or enhanced function claims (specific beneficial effects, e.g. ''DHA supports healthy brain function'', as on the Vaalia pack); and reduction of disease risk claims (e.g. a diet low in saturated fat may reduce the risk of heart disease).
Because they can mislead consumers, health claims are restricted: they must be based on sound scientific evidence, be permitted or pre-approved by the food authority, the food must meet set compositional conditions (e.g. a minimum amount of DHA per serve and acceptable nutrient profile), the claim must not be false or misleading and must not claim to cure or treat disease.', null, '[{"point": "Health claim: any statement/ representation on a label or in advertising that states, suggests or implies a relationship between a food or a constituent of it and health (Codex)", "marks": 2}, {"point": "Distinguished from a nutrient content claim (describes the level of a nutrient, e.g. ''low fat'', ''high in omega-3''); types: nutrient function, other function/ enhanced function, reduction of disease risk claims", "marks": 2}, {"point": "Restrictions: must be scientifically substantiated, approved/ permitted by the food authority, not misleading, product must meet conditions; e.g. ''omega-3 DHA to support healthy brain function'' on the pack", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Food Science", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-foodsci2011-case1', 1, null, null, (select id from public.specialisations where code = 'food-science'), '/papers/me/tech3-foodsci-2011-yoghurt.png')
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
The company Vaalia has launched a new variety of low fat yoghurt. The pack (see the figure) reads: ''Vaalia Low Fat with omega-3 DHA - Enriched with Omega-3 DHA to support healthy brain function - Rich Strawberry & Vanilla yoghurt, 4 x 150 g NET'', with a logo ''3 active cultures for wellbeing''.

2. This new Vaalia yoghurt has been developed to meet market demand for functional foods. (i) Explain the meaning of the term ''functional foods''. (ii) Explain why this low fat yoghurt with omega-3 is considered a functional food. (5 + 5 = 10 marks) (10 marks)', '(i) Functional foods are foods that look like and are eaten as ordinary foods as part of a normal diet but which, because of physiologically active components that are naturally present, added or enriched, give health benefits beyond basic nutrition - for example improving a body function or reducing the risk of disease. Examples are probiotic yoghurts, omega-3 enriched eggs and spreads, plant-sterol margarines, iodised salt and high-fibre cereals.
(ii) The Vaalia low fat yoghurt is a functional food because: (1) it is enriched with omega-3 DHA (docosahexaenoic acid), a long-chain fatty acid important for the structure and function of the brain and eyes and for heart health - the pack claims it ''supports healthy brain function''; (2) it contains three live active cultures (probiotics such as Lactobacillus acidophilus, Bifidobacterium and Lactobacillus casei types) that support gut health and help digestion of lactose; (3) it is low in fat, helping people reduce saturated fat and energy intake, while still giving the protein and calcium of yoghurt. These benefits go beyond the basic nutrition of ordinary yoghurt.', null, '[{"point": "(i) Functional foods: foods (conventional in appearance, eaten as part of the normal diet) that give health benefits beyond basic nutrition, through added, enriched or naturally present bioactive components, e.g. probiotics, omega-3, plant sterols, fibre", "marks": 5}, {"point": "(ii) Why functional: enriched with omega-3 DHA (claimed to support brain function, heart health); live active cultures (probiotics - gut health, lactose digestion); low fat (less saturated fat/ energy) plus calcium and protein of yoghurt - benefits beyond basic nutrition", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Food Science", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-foodsci2011-case1', 2, null, null, (select id from public.specialisations where code = 'food-science'), '/papers/me/tech3-foodsci-2011-yoghurt.png')
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
The company Vaalia has launched a new variety of low fat yoghurt. The pack (see the figure) reads: ''Vaalia Low Fat with omega-3 DHA - Enriched with Omega-3 DHA to support healthy brain function - Rich Strawberry & Vanilla yoghurt, 4 x 150 g NET'', with a logo ''3 active cultures for wellbeing''.

3. (i) Identify one target market for yoghurt with omega-3. (ii) Explain why this product will meet the demands of the identified target market. (5 + 5 = 10 marks) (10 marks)', '(i) Target market: parents buying for school-age children (families with young children).
(ii) The product meets their demands because: DHA omega-3 is promoted for brain and eye development and function, which parents want for children''s learning, and many children do not eat oily fish, so this is an easy way to get omega-3; it is low in fat, which parents concerned about childhood obesity prefer, while still giving protein and calcium for growing bones and teeth; live cultures support digestion; the sweet ''rich strawberry and vanilla'' flavour appeals to children; and the convenient 4 x 150 g single-serve tubs fit lunch boxes and after-school snacks. (Other acceptable targets: health-conscious adults or older people wanting brain and heart health and weight control; pregnant and breastfeeding women needing DHA for the baby''s brain development.)', null, '[{"point": "(i) One target market clearly identified, e.g. health-conscious adults/ parents buying for school-age children/ pregnant women/ older people/ people managing weight or heart health", "marks": 5}, {"point": "(ii) Reasons linked to that market: DHA for brain development (children) or brain/ heart health (adults, elderly); low fat suits weight/ cholesterol control; convenient 150 g single-serve tubs for lunch boxes/ snacks; appealing strawberry-vanilla flavour; probiotics and calcium; easy way to get omega-3 without eating fish", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Food Science", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-foodsci2011-case1', 3, null, null, (select id from public.specialisations where code = 'food-science'), '/papers/me/tech3-foodsci-2011-yoghurt.png')
  returning id
)
insert into me_q select 'C1Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C1Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
The company Vaalia has launched a new variety of low fat yoghurt. The pack (see the figure) reads: ''Vaalia Low Fat with omega-3 DHA - Enriched with Omega-3 DHA to support healthy brain function - Rich Strawberry & Vanilla yoghurt, 4 x 150 g NET'', with a logo ''3 active cultures for wellbeing''.

4. The development of prototypes and product evaluation were two key steps in the development of this yoghurt with omega-3. Explain the importance of (i) developing prototypes and (ii) product evaluation in the process of product development. Use an example to support your answer. (10 + 10 = 20 marks) (20 marks)', '(i) Developing prototypes: after ideas are screened and a design brief and specifications are agreed, the developers make small-scale trial versions (prototypes) of the product. This is important because it turns the idea into a real product that can be tested; different formulations and processing conditions can be tried and compared; problems can be found and solved early, before costly large-scale production; and ingredient costs and manufacturing feasibility can be checked. Example: for the Vaalia yoghurt, prototypes would try different forms and levels of DHA (microencapsulated fish oil versus algal oil) to give the amount needed for the claim without a fishy taste, different fat levels and stabilisers for a creamy texture in a low-fat product, different strawberry and vanilla fruit preparations, and the three cultures, and test whether DHA stays stable during fermentation and storage.
(ii) Product evaluation: the prototypes are evaluated against the design specifications. Sensory evaluation by trained panels and consumer tests (hedonic scales, preference and difference tests, triangle tests) shows whether the product is acceptable and which version is preferred; objective tests measure pH, acidity, viscosity, DHA content, culture counts and shelf life; and the product is checked for safety, cost, packaging and compliance with food laws (health claim conditions, labelling). Evaluation gives feedback so the product can be modified and re-tested; it reduces the risk of launching a product that fails in the market and saves money. Example: if a consumer panel detects a fishy aftertaste after two weeks of storage, the developers might change to microencapsulated DHA, add an antioxidant or adjust the flavouring, then test again before launch.', null, '[{"point": "(i) Prototype: a trial/ sample version made from the design brief and specifications; lets developers test formulations, ingredients and processing (e.g. form and level of DHA - microencapsulated fish oil vs algal oil, fat level, fruit preparation, cultures), solve problems (fishy flavour, oxidation, texture), compare versions, check costs and feasibility before large-scale production", "marks": 10}, {"point": "(ii) Product evaluation: sensory evaluation (consumer acceptance, preference, difference tests - taste panels), objective tests (pH, viscosity, DHA content, microbiological counts, shelf life), checking against the brief/ specifications and regulations (claims, labelling); feedback leads to modification; reduces risk of failure/ saves money; example given", "marks": 10}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Food Science", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-foodsci2011-case1', 4, null, null, (select id from public.specialisations where code = 'food-science'), '/papers/me/tech3-foodsci-2011-yoghurt.png')
  returning id
)
insert into me_q select 'C1Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C1Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 12.0, 1 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.0, 2 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.0, 3 from me_q where key = 'C1Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
The company Vaalia has launched a new variety of low fat yoghurt. The pack (see the figure) reads: ''Vaalia Low Fat with omega-3 DHA - Enriched with Omega-3 DHA to support healthy brain function - Rich Strawberry & Vanilla yoghurt, 4 x 150 g NET'', with a logo ''3 active cultures for wellbeing''.

5. Vaalia has recently produced a pomegranate and raspberry version of its yoghurt with omega-3. Identify this type of product development. (5 marks)', 'This is a line extension (a type of product modification/ variation): a new flavour variant - pomegranate and raspberry - is added to an existing product line (Vaalia low fat yoghurt with omega-3). The base yoghurt, cultures, DHA enrichment, brand, process and packaging stay the same and only the flavour changes. Such development is low in cost and risk, makes use of the existing brand reputation and customers, gives consumers more variety and gains more shelf space in shops. It is different from a completely new (innovative) product, a reformulation of the existing product or a repackaging.', null, '[{"point": "Line extension (extension of an existing product line - a new flavour variant of an existing product)", "marks": 3}, {"point": "Explanation: same base product, brand, process and claims, only the flavour changes - low cost and risk, uses existing brand loyalty, gives variety/ more shelf space (contrast: new-to-the-world/ innovative product, reformulation, repackaging)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Food Science", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-foodsci2011-case1', 5, null, null, (select id from public.specialisations where code = 'food-science'), '/papers/me/tech3-foodsci-2011-yoghurt.png')
  returning id
)
insert into me_q select 'C1Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C1Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
Using the given psychrometric chart (10-120 C, based on a barometric pressure of 101.325 kPa; see the figure), answer the following. Absolute humidity (moisture content) is read in kg of water per kg of dry air.

1. Find (i) the absolute humidity and (ii) the wet-bulb temperature of air which has 50% relative humidity (RH) and a dry-bulb temperature of 60 C. (5 + 5 = 10 marks) (10 marks)', 'Locate the point where the vertical 60 C dry-bulb line meets the 50% relative humidity curve.
(i) Read horizontally to the right-hand moisture content scale: absolute humidity is about 0.068 kg water per kg dry air.
(ii) From the same point follow the sloping wet-bulb (adiabatic saturation) line up to the left until it meets the 100% saturation curve; read the wet-bulb temperature there: about 47 C.
(Calculated with the psychrometric equations at 101.325 kPa: 0.0679 kg/kg and 47.3 C.)', null, '[{"point": "(i) Locate 60 C dry bulb on the 50% RH curve; read horizontally to the moisture-content scale: about 0.068 kg water/kg dry air (accept 0.065-0.070)", "marks": 5}, {"point": "(ii) From the same point follow the wet-bulb line up to the saturation curve: about 47 C (accept 46-48 C)", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Check part 3: ''dew point of air cooled adiabatically'' answered as the temperature where the wet-bulb line meets saturation (36 C, as in the textbook problem); the true dew point at constant moisture is about 32 C. Chart readings are approximate (poor photocopy) - values were calculated with the psychrometric equations at 101.325 kPa."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Food Science", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-foodsci2011-case2', 1, null, null, (select id from public.specialisations where code = 'food-science'), '/papers/me/tech3-foodsci-2011-psychrometric.png')
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
Using the given psychrometric chart (10-120 C, based on a barometric pressure of 101.325 kPa; see the figure), answer the following. Absolute humidity (moisture content) is read in kg of water per kg of dry air.

2. Find the RH of air having a wet-bulb temperature of 45 C and a dry-bulb temperature of 75 C. (5 marks)', 'Start at 45 C on the saturation curve and follow the 45 C wet-bulb line down to the right until it crosses the vertical 75 C dry-bulb line. The relative humidity curve passing through this point is the 20% curve, so RH is about 20% (moisture content about 0.054 kg/kg). (Calculated value: 20.0%.)', null, '[{"point": "Follow the 45 C wet-bulb line from the saturation curve down until it meets the 75 C dry-bulb line; read the RH curve through that point: about 20% (accept 18-22%)", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Check part 3: ''dew point of air cooled adiabatically'' answered as the temperature where the wet-bulb line meets saturation (36 C, as in the textbook problem); the true dew point at constant moisture is about 32 C. Chart readings are approximate (poor photocopy) - values were calculated with the psychrometric equations at 101.325 kPa."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Food Science", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-foodsci2011-case2', 2, null, null, (select id from public.specialisations where code = 'food-science'), '/papers/me/tech3-foodsci-2011-psychrometric.png')
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
Using the given psychrometric chart (10-120 C, based on a barometric pressure of 101.325 kPa; see the figure), answer the following. Absolute humidity (moisture content) is read in kg of water per kg of dry air.

3. Find the dew point of air cooled adiabatically from a dry-bulb temperature of 55 C and 30% RH. (5 marks)', 'Locate the point where the 55 C dry-bulb line meets the 30% RH curve. When air is cooled adiabatically (by evaporating water into it, with no heat exchange with the surroundings) its state moves along the constant wet-bulb line, picking up moisture. Follow this wet-bulb line up to the 100% saturation curve: the air becomes saturated at about 36 C, which is the required temperature (the adiabatic saturation temperature).
(Note: if the same air were cooled without adding moisture, i.e. along a horizontal line of constant moisture content, about 0.031 kg/kg, it would reach saturation at its true dew point of about 32 C. Calculated values: 36.0 C and 31.9 C.)', null, '[{"point": "Locate 55 C dry bulb on the 30% RH curve; follow the wet-bulb (adiabatic cooling) line up to the saturation (100% RH) curve and read the temperature: about 36 C (accept 35-37 C)", "marks": 4}, {"point": "States that on adiabatic cooling moisture content rises along the constant wet-bulb line; (note: cooling at constant moisture content would reach saturation at about 32 C)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Check part 3: ''dew point of air cooled adiabatically'' answered as the temperature where the wet-bulb line meets saturation (36 C, as in the textbook problem); the true dew point at constant moisture is about 32 C. Chart readings are approximate (poor photocopy) - values were calculated with the psychrometric equations at 101.325 kPa."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Food Science", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-foodsci2011-case2', 3, null, null, (select id from public.specialisations where code = 'food-science'), '/papers/me/tech3-foodsci-2011-psychrometric.png')
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
Using the given psychrometric chart (10-120 C, based on a barometric pressure of 101.325 kPa; see the figure), answer the following. Absolute humidity (moisture content) is read in kg of water per kg of dry air.

4. Air with a wet-bulb temperature of 39 C is heated from a dry-bulb temperature of 50 C to a dry-bulb temperature of 86 C. (i) Find the change in its RH. (ii) Give a reason why the heated air is less humid. (5 + 10 = 15 marks) (15 marks)', '(i) Find the point where the 39 C wet-bulb line meets the 50 C dry-bulb line: RH is about 50% and the moisture content about 0.041 kg/kg. Heating without adding or removing water moves the point horizontally to the right (constant moisture content) to the 86 C dry-bulb line, where RH is about 10%. So RH falls from about 50% to about 10%. (Calculated: 51% to 10.5%.)
(ii) Heating adds only sensible heat; the amount of water vapour in the air (absolute humidity and vapour pressure) does not change. However, the saturation vapour pressure of water - the maximum amount of water vapour the air could hold - increases steeply with temperature (from about 12.3 kPa at 50 C to about 60 kPa at 86 C). Relative humidity is the ratio of the actual vapour pressure to the saturation vapour pressure at that temperature, so it falls sharply: the heated air is further from saturation and therefore ''less humid''. This is why air is heated before it is passed over food in a dryer: hot, low-RH air has a large capacity to take up moisture (large wet-bulb depression) and also supplies the latent heat for evaporation, so drying is faster.', null, '[{"point": "(i) Initial point (39 C wet bulb, 50 C dry bulb): RH about 50%, moisture content about 0.041 kg/kg; heating follows a horizontal line (constant moisture content) to 86 C: RH about 10%; RH falls from about 50% to about 10%", "marks": 5}, {"point": "(ii) Heating adds sensible heat only - no water is added or removed, so absolute humidity stays the same; but the saturation vapour pressure (water-holding capacity) of air rises steeply with temperature, so the ratio of actual to saturation vapour pressure (RH) falls", "marks": 6}, {"point": "(ii) Application: this is why air is heated before it enters a dryer - low-RH hot air has a large vapour pressure deficit/ wet-bulb depression, so it can take up more moisture from the food and dry it faster", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Check part 3: ''dew point of air cooled adiabatically'' answered as the temperature where the wet-bulb line meets saturation (36 C, as in the textbook problem); the true dew point at constant moisture is about 32 C. Chart readings are approximate (poor photocopy) - values were calculated with the psychrometric equations at 101.325 kPa."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Food Science", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-foodsci2011-case2', 4, null, null, (select id from public.specialisations where code = 'food-science'), '/papers/me/tech3-foodsci-2011-psychrometric.png')
  returning id
)
insert into me_q select 'C2Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C2Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C2Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
Using the given psychrometric chart (10-120 C, based on a barometric pressure of 101.325 kPa; see the figure), answer the following. Absolute humidity (moisture content) is read in kg of water per kg of dry air.

5. Air with a wet-bulb temperature of 35 C is cooled adiabatically from a dry-bulb temperature of 70 C to 40 C. (i) Find the change in its RH. (ii) Give a reason why the cooled air is more humid. (5 + 10 = 15 marks) (15 marks)', '(i) Find the point where the 35 C wet-bulb line meets the 70 C dry-bulb line: RH is about 10% and the moisture content about 0.021 kg/kg. Adiabatic cooling moves the point up along the same 35 C wet-bulb line to the 40 C dry-bulb line, where RH is about 70% (moisture content about 0.034 kg/kg). So RH rises from about 10% to about 70%. (Calculated: 10.8% to 72%.)
(ii) In adiabatic cooling no heat enters or leaves the system: the air cools because its sensible heat is used to evaporate water (for example from the wet food in a dryer, or in an evaporative cooler). The evaporated water enters the air as vapour, so the absolute humidity rises (from about 0.021 to 0.034 kg/kg) while the wet-bulb temperature and enthalpy stay almost constant. At the same time the lower temperature reduces the saturation vapour pressure (the air''s capacity to hold water). Both effects - more water vapour and lower capacity - raise the relative humidity, so the air is more humid. In a dryer this means the air leaving the food is cooler and more humid and can pick up less moisture, which is why air is reheated or replaced with fresh hot air in multi-stage dryers.', null, '[{"point": "(i) Initial point (35 C wet bulb, 70 C dry bulb): RH about 10%, moisture about 0.021 kg/kg; adiabatic cooling follows the 35 C wet-bulb line to 40 C dry bulb: RH about 70% (accept 68-74%), moisture about 0.034 kg/kg; RH rises from about 10% to about 70%", "marks": 5}, {"point": "(ii) Adiabatic cooling = air gives its sensible heat to evaporate water (e.g. from the wet food in a dryer); the water evaporated enters the air, so its moisture content rises while enthalpy/ wet-bulb temperature stay constant", "marks": 6}, {"point": "(ii) Lower temperature also lowers the saturation vapour pressure, so RH rises for both reasons; in a dryer the exhaust air becomes humid and its drying capacity falls - air may need reheating", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Check part 3: ''dew point of air cooled adiabatically'' answered as the temperature where the wet-bulb line meets saturation (36 C, as in the textbook problem); the true dew point at constant moisture is about 32 C. Chart readings are approximate (poor photocopy) - values were calculated with the psychrometric equations at 101.325 kPa."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Food Science", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-foodsci2011-case2', 5, null, null, (select id from public.specialisations where code = 'food-science'), '/papers/me/tech3-foodsci-2011-psychrometric.png')
  returning id
)
insert into me_q select 'C2Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C2Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C2Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is a chemical (non-microbial) cause of food deterioration?', null, 'Oxidative rancidity is a chemical reaction of oxygen with unsaturated fats; the other three are caused by micro-organisms.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2011, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Slime formation on meat by Pseudomonas', false, 1), ('B', 'Mould growth on bread', false, 2), ('C', 'Souring of milk by lactic acid bacteria', false, 3), ('D', 'Oxidative rancidity of fats', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Aflatoxins are produced mainly by the moulds', null, 'Aflatoxins are carcinogenic mycotoxins of Aspergillus flavus and A. parasiticus, found in groundnuts, maize and other crops stored warm and damp.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2011, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Saccharomyces cerevisiae and Candida species', false, 1), ('B', 'Aspergillus flavus and Aspergillus parasiticus', true, 2), ('C', 'Penicillium roqueforti and Penicillium camemberti', false, 3), ('D', 'Rhizopus stolonifer and Mucor species', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'When apples are size-graded with a sizing ring or a mechanical sizer, the size measured is usually the', null, 'Fruit standards such as the UNECE and Codex apple standards express size as the maximum diameter of the equatorial section (or as weight).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2011, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Diameter of the core', false, 1), ('B', 'Maximum diameter of the equatorial section of the fruit', true, 2), ('C', 'Thickness of the skin', false, 3), ('D', 'Length from stalk to calyx', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on canning.

a) What is meant by ''commercial sterility'' of canned foods? (1 mark)', 'a) Commercial sterility is the condition achieved by heat processing a sealed container of food so that it is free of pathogenic micro-organisms (in particular Clostridium botulinum) and of any micro-organisms that could grow in the food under normal, non-refrigerated storage and distribution. It is not absolute sterility: a few very heat-resistant dormant spores (for example of thermophiles) may survive but cannot grow in the product under normal conditions.', null, '[{"point": "Commercial sterility: the condition reached by heat treatment in which the food is free of micro-organisms able to grow under normal non-refrigerated storage and of pathogens (C. botulinum); a few heat-resistant dormant spores may survive but cannot grow", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2011, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-foodsci2011-s5', 1, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'S5a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S5a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on canning.

b) Explain why low-acid canned foods (pH above 4.6) need a much more severe heat process than acid foods such as canned fruits. (3 marks)', 'b) The key organism is Clostridium botulinum, whose heat-resistant spores can germinate in sealed cans (no oxygen) and produce a deadly toxin. Its spores cannot germinate and grow at pH 4.6 or below. In acid foods such as fruits and tomatoes, only vegetative bacteria, yeasts and moulds need to be destroyed, and these are killed by a mild process at about 100 C (boiling water or steam at atmospheric pressure). In low-acid foods (pH above 4.6: meat, fish, most vegetables, milk) C. botulinum can grow, so the process must destroy its spores - the ''botulinum cook'', a 12D process (reducing the spore population by a factor of 10^12), which needs temperatures of about 115-121 C in a pressurised retort for an adequate time (F0 of at least about 3 minutes).', null, '[{"point": "Clostridium botulinum spores cannot germinate and produce toxin at pH 4.6 or below, so acid foods need only a mild process (about 100 C, boiling water) to kill vegetative cells, yeasts and moulds; above pH 4.6 the spores can grow and form deadly toxin, so low-acid foods (meat, fish, vegetables, milk) must get a ''botulinum cook'' (12D) at about 121 C under pressure (retort)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2011, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-foodsci2011-s5', 2, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'S5b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S5b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S5b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S5b';
commit;
