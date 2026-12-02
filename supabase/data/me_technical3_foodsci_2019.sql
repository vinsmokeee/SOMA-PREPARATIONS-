-- ME Paper III (Technical, Food Science): BCSE 2019, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'food-science', 'Food Science' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'food-science') is null then raise exception 'unknown specialisation food-science'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Tocopherol is the chemical name of vitamin _____________.', null, 'Tocopherols are the chemical form of vitamin E.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Food Technology", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'M2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'vitamin C', false, 1), ('B', 'vitamin E', true, 2), ('C', 'vitamin A', false, 3), ('D', 'vitamin D', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In the liver, alcohol is converted into:', null, 'Alcohol dehydrogenase in the liver converts ethanol to acetaldehyde, which is then oxidised to acetate.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Food Technology", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'M3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Acetaldehyde', true, 1), ('B', 'Caffeine', false, 2), ('C', 'Acetone', false, 3), ('D', 'All of the above.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Bacteria that can live with or without oxygen are called', null, 'Facultative anaerobes grow with oxygen (aerobic respiration) or without it (fermentation).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Food Technology", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'M4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Obligate anaerobes', false, 1), ('B', 'Hilotrophic anaerobes', false, 2), ('C', 'Autotrophic anaerobes', false, 3), ('D', 'Facultative anaerobes', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Saturated fatty acids', null, 'Saturated fatty acids raise blood (LDL) cholesterol.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Food Technology", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'M5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'elevate blood cholesterol.', true, 1), ('B', 'has no effect.', false, 2), ('C', 'None of the above.', false, 3), ('D', 'minimize the level of blood cholesterol.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Cow milk is yellow in color due to the presence of', null, 'Cow milk fat is yellowish because of beta-carotene from green fodder (buffalo milk is whiter).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Food Technology", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Beta carotene', true, 1), ('B', 'Riboflavin', false, 2), ('C', 'None of the above.', false, 3), ('D', 'Xanthophenol', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Refractometer is used for the analysis of', null, 'A refractometer measures the refractive index, read as total soluble solids (TSS, °Brix).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Food Technology", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'M8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Fat', false, 1), ('B', 'Ash content', false, 2), ('C', 'TSS', true, 3), ('D', 'Moisture', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Proteases are used for degradation of', null, 'Proteases hydrolyse the peptide bonds of proteins and polypeptides.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Food Technology", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'M9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Fats', false, 1), ('B', 'Nucleic acid', false, 2), ('C', 'Carbohydrates', false, 3), ('D', 'Polypeptides', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Bacterial growth occur maximum at temperature of', null, 'Most food-borne pathogens are mesophiles that grow fastest near body temperature, 37 °C.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Food Technology", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'M10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '20°C', false, 1), ('B', '5°C', false, 2), ('C', '100°C', false, 3), ('D', '37°C', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A food additive causing the classical symptoms of the Chinese Restaurant Syndrome is', null, 'Monosodium glutamate (MSG) was linked with the ''Chinese restaurant syndrome'' (headache, flushing, sweating).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Food Technology", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'M11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M11' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Monosodium glutamate', true, 1), ('B', 'Anticaking agents', false, 2), ('C', 'Buffering agents', false, 3), ('D', 'Sequestrants', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Reduction of trimethylamine oxide to trimethylamine is an indicator of', null, 'Bacteria in fish reduce trimethylamine oxide to trimethylamine, giving the ''fishy'' smell of spoilage.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Food Technology", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'M12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M12' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Poultry spoilage', false, 1), ('B', 'Fish spoilage', true, 2), ('C', 'Egg spoilage', false, 3), ('D', 'Meat spoilage', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is polyunsaturated fatty acid?', null, 'Arachidonic acid (20:4) has four double bonds; palmitic and butyric acids are saturated.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Food Technology", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'M13', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M13' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Butyric acid', false, 1), ('B', 'None of the above.', false, 2), ('C', 'Palmitic acid', false, 3), ('D', 'Arachidonic acid', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Papain and bromelain are used in', null, 'Papain (papaya) and bromelain (pineapple) are proteases used to tenderise meat.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Food Technology", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'M14', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M14' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Beverages industry', false, 1), ('B', 'Meat industry', true, 2), ('C', 'Milk industry', false, 3), ('D', 'Bakery', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The first enzyme to be purified and crystallized was', null, 'James Sumner crystallised urease in 1926, the first enzyme to be crystallised.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Food Technology", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'M15', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M15' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Insulin', false, 1), ('B', 'Urease', true, 2), ('C', 'Zymase', false, 3), ('D', 'Diastase', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Tempeh is a highly popular soybean preparation in', null, 'Tempeh is a fermented soybean cake from Indonesia (Java), made with Rhizopus mould.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Food Technology", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'M17', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M17' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'China', false, 1), ('B', 'Japan', false, 2), ('C', 'Indonesia', true, 3), ('D', 'Africa', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Ketose like fructose is distinguished from other sugar by', null, 'Seliwanoff''s test (resorcinol and HCl) gives a quick red colour with ketoses such as fructose.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Food Technology", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'M18', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M18' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Barfoed''s test', false, 1), ('B', 'Bial''s test', false, 2), ('C', 'Seliwanoff''s test', true, 3), ('D', 'Benedict''s test', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Commercial food producers are legally obliged to produce food that is', null, 'Food law requires food to be safe to eat and correctly labelled; availability and convenience are not legal duties.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Food Technology", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'M20', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M20' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'safe to consume and convenient.', false, 1), ('B', 'safe to consume and labelled correctly.', true, 2), ('C', 'labelled correctly and consistently available.', false, 3), ('D', 'consistently available and convenient.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M20';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The measure of the availability of water molecules to enter into microbial, enzymatic or chemical reactions is', null, 'Water activity (aw) measures the water available for microbial growth and chemical and enzymatic reactions.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Food Technology", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'M21', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M21' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Water activity', true, 1), ('B', 'Bound water', false, 2), ('C', 'Moisture content', false, 3), ('D', 'Relative humidity', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which condition is common to meats that are frozen before rigor mortis is established?', null, 'Meat chilled or frozen before rigor sets in contracts strongly (cold shortening; thaw rigor on thawing) and becomes tough.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Food Technology", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'M22', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M22' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Dark Firm Dry (DFD)', false, 1), ('B', 'Pale Soft Exudative (PSE)', false, 2), ('C', 'Cold shortening', true, 3), ('D', 'Pre-rigor', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M22';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The virus most often linked to food handlers is', null, 'Hepatitis A virus is commonly spread to food by infected food handlers (faecal-oral route).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Food Technology", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'M23', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M23' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Hepatitis C', false, 1), ('B', 'Hepatitis A', true, 2), ('C', 'Claviceps', false, 3), ('D', 'Salmonella', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M23';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In a product like bread, why is calcium propionate used?', null, 'Calcium propionate is an antimicrobial (mould inhibitor) used in bread.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Food Technology", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'M24', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M24' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Antioxidant', false, 1), ('B', 'Emulsifier', false, 2), ('C', 'Antimicrobial agent', true, 3), ('D', 'Dough strengthener', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M24';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The principle behind the application of several treatments to prevent bacterial growth is', null, 'Combining several mild preservation factors (aw, pH, temperature, preservatives) is the hurdle effect.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Food Technology", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'M25', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M25' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'the inhibitory effect.', false, 1), ('B', 'the antimicrobial principle.', false, 2), ('C', 'the inhibitory principles.', false, 3), ('D', 'the hurdle effect.', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M25';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A phospholipid in egg yolk that is very effective emulsifying agent is', null, 'Lecithin (phosphatidylcholine) in egg yolk is a strong natural emulsifier, e.g. in mayonnaise.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Food Technology", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'M26', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M26' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Lecithin', true, 1), ('B', 'Calcium propionate', false, 2), ('C', 'Glyceryl monostearate', false, 3), ('D', 'Ethanol amine', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M26';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The pungent principle in chili is an alkaloid called', null, 'Capsaicin is the pungent principle of chilli.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Food Technology", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'M27', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M27' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Curcumin', false, 1), ('B', 'Capsaicin', true, 2), ('C', 'Eugenol', false, 3), ('D', 'Piperine', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M27';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Nutritive value of proteins of legumes is improved by', null, 'Heat processing destroys trypsin inhibitors and other anti-nutrients in legumes, improving protein digestibility.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Food Technology", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'M28', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M28' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Diet planning', false, 1), ('B', 'Eating raw', false, 2), ('C', 'Heat processing', true, 3), ('D', 'None of the above.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M28';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which drug is present in cola drinks?', null, 'Cola drinks contain caffeine (from the cola nut or added).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Food Technology", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'M29', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M29' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Opiate', false, 1), ('B', 'Cocaine', false, 2), ('C', 'Valium', false, 3), ('D', 'Caffeine', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M29';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A free trade agreement allows trade', null, 'A free trade agreement removes trade barriers such as tariffs, quotas, subsidies and embargoes between the partners.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Food Technology", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'M30', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M30' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'without tariffs or taxes added to the cost of exported goods only.', false, 1), ('B', 'without the use of barriers such as tariffs, subsidies and embargoes.', true, 2), ('C', 'to secure income and support sustainable farming practices.', false, 3), ('D', 'with farmers in developing countries offering a fair price for crops.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M30';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on pack-house operations for fruits and vegetables.

a) What are pack-house operations in the post-harvest handling and management of fruits and vegetables? (1 mark)', 'a) Pack-house operations are the handling steps carried out in a pack house (packing shed) between harvest and dispatch, in which fruits and vegetables are cleaned, selected, treated and packed so that they reach the market in good condition with minimum loss and maximum shelf life.', null, '[{"point": "Pack-house operations: the series of handling steps done at a pack house between harvest and dispatch to prepare produce for market - to keep quality, reduce losses and extend shelf life", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Food Technology", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-foodsci2019-s1', 1, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'S1a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'S1a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S1a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on pack-house operations for fruits and vegetables.

b) Explain any six major operations in the pack house. (3 marks)', 'b) Six major operations: (1) Receiving and pre-cooling - produce is unloaded gently in shade and the field heat is removed quickly by hydro-cooling, forced-air cooling or room cooling, slowing respiration and decay. (2) Washing and cleaning - soil, dust, latex and residues are removed with clean (often chlorinated) water, followed by drying. (3) Sorting - damaged, diseased, deformed, over-ripe and immature produce is removed so it does not spread rot. (4) Grading - produce is separated into uniform classes by size, weight, colour and quality according to market or national standards, which fetches better prices. (5) Treatment - waxing or edible coating to reduce moisture loss, approved fungicide or hot-water treatment against decay, curing (e.g. potato, onion) or ethylene ripening/ degreening (e.g. banana, citrus) where needed. (6) Packing, labelling and storage - packing in clean, ventilated, strong containers (crates, corrugated boxes) of standard size with cushioning, labelling with variety, grade, weight and origin, then palletising, cold storage and dispatch in refrigerated transport.', null, '[{"point": "Any six explained (0.5 each): receiving/ dumping (gentle, in shade or water); pre-cooling (removing field heat - hydro-cooling, forced air); washing/ cleaning and disinfection (chlorinated water); trimming/ curing; sorting (removing damaged, diseased, immature produce); grading (by size, colour, weight, quality standards); waxing/ coating and fungicide treatment; ripening/ degreening (ethylene) where needed; packing in suitable containers/ packaging; labelling; palletising, cold storage and dispatch", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Food Technology", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-foodsci2019-s1', 2, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'S1b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'S1b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S1b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on the sensory attributes of food.

a) What are the sensory attributes of a food product? (1 mark)', 'a) The sensory attributes of a food product are its appearance, flavour (taste and aroma or odour), texture (including mouthfeel and consistency) and sound (for example the crunch of a chip), which are perceived by the senses of sight, taste, smell, touch and hearing.', null, '[{"point": "Sensory attributes: appearance, flavour (taste and aroma/ odour), texture (and mouthfeel) and sound, perceived by sight, taste, smell, touch and hearing", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Food Technology", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-foodsci2019-s2', 1, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'S2a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'S2a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S2a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on the sensory attributes of food.

b) Explain in detail the appearance of food as a sensory attribute. (3 marks)', 'b) Appearance is the first attribute a consumer perceives, usually before tasting, and it often decides whether the food is bought or eaten and what flavour is expected. It includes: colour - its hue, intensity and uniformity, which indicate ripeness, freshness, degree of cooking and spoilage (e.g. browning of cut apples, greying of meat); size and shape - uniformity and correct form (e.g. graded fruit, evenly cut fries); surface characteristics - gloss or dullness, smoothness, roughness, wrinkles; transparency, clarity or turbidity of liquids (clear juice, cloudy beer); consistency and viscosity seen when the food is poured or spread; and defects such as bruises, spots, cracks, mould or foreign matter. Appearance strongly influences other sensory judgements - a wrongly coloured drink may be identified as the wrong flavour - so it is controlled in product development and quality control, using trained panels under standard lighting and instruments such as colorimeters (L*, a*, b* values).', null, '[{"point": "Appearance: first attribute perceived, decides acceptance/ expectation; includes colour (hue, intensity, uniformity - indicates ripeness, freshness, doneness, defects), size and shape, surface texture/ gloss, translucency/ clarity or turbidity, consistency/ viscosity, defects (bruises, spots, foreign matter); measured visually by panel or with colorimeters (L*a*b*); affects perceived flavour", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Food Technology", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-foodsci2019-s2', 2, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'S2b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'S2b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S2b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S2b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S2b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on microorganisms in food.

a) Explain the importance of microorganisms in food. (1 mark)', 'a) Microorganisms are important in food in three ways. Beneficial: bacteria, yeasts and moulds are used to make fermented foods such as curd, cheese, yoghurt, bread, beer, wine, vinegar, soy sauce and pickles, and as probiotics; they also produce enzymes, vitamins, amino acids and other food ingredients. Harmful: they cause spoilage, changing the colour, flavour and texture of food and causing economic loss, and pathogens cause food-borne infections and intoxications. They are also used as indicators of hygiene and food safety.', null, '[{"point": "Importance: beneficial - fermentation (curd, cheese, bread, alcohol, vinegar, pickles), probiotics, production of enzymes, vitamins, additives; harmful - spoilage and food-borne disease (infection, intoxication); used as indicators of hygiene", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Food Technology", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-foodsci2019-s3', 1, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'S3a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'S3a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S3a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on microorganisms in food.

b) What are the factors affecting microbial behaviour in food? (3 marks)', 'b) Microbial growth and survival in food depend on: intrinsic factors (properties of the food) - pH (most bacteria prefer near neutral; acid foods favour moulds and yeasts), water activity (most bacteria need aw above about 0.91), oxidation-reduction (redox) potential, nutrient content, natural antimicrobial substances (lysozyme in eggs, essential oils in spices) and biological structures such as shells, skins and rinds; extrinsic factors (the storage environment) - temperature (psychrotrophs, mesophiles, thermophiles; the danger zone 5-63 °C), relative humidity of storage, and the gaseous atmosphere (oxygen, carbon dioxide, modified atmospheres); and implicit factors - the growth rate of the organisms and interactions between the microorganisms present (competition, antagonism, synergism), together with processing factors such as heating, slicing and preservatives.', null, '[{"point": "Intrinsic factors: pH, water activity (aw), oxidation-reduction potential, nutrient content, antimicrobial constituents, biological structure (1.5); extrinsic factors: temperature of storage, relative humidity, gaseous atmosphere (O₂, CO₂), presence and activity of other microorganisms; implicit/ processing factors (1.5)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Food Technology", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-foodsci2019-s3', 2, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'S3b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'S3b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S3b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S3b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S3b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on food irradiation.

a) What is food irradiation? (1 mark)', 'a) Food irradiation is a non-thermal preservation process in which food is exposed to a controlled dose of ionising radiation - gamma rays from cobalt-60 (or caesium-137), high-energy electron beams or X-rays. The radiation damages the DNA of microorganisms, insects and parasites and slows physiological processes such as sprouting and ripening, while the food does not become radioactive and its temperature hardly rises. Doses are measured in kilograys (kGy): low (below 1 kGy), medium (1-10 kGy) and high (above 10 kGy).', null, '[{"point": "Food irradiation: exposing food to controlled doses of ionising radiation (gamma rays from Co-60/ Cs-137, electron beams or X-rays) to destroy or inactivate microorganisms and insects, inhibit sprouting and delay ripening, without making the food radioactive; dose measured in kGy", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Food Technology", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-foodsci2019-s4', 1, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'S4a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'S4a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S4a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on food irradiation.

b) Give six examples of foods irradiated, each with its purpose. (3 marks)', 'b) Examples: (1) potatoes, (2) onions and garlic - low doses inhibit sprouting during storage; (3) cereals, pulses and flour - disinfestation of insects in storage; (4) mangoes and papayas - quarantine treatment against fruit flies and delay of ripening for export; (5) spices, herbs and dried vegetable seasonings - medium doses reduce bacteria and moulds without heat that would destroy flavour; (6) poultry, meat and seafood such as shrimps and frozen fish - destroy pathogens like Salmonella, Campylobacter, E. coli O157:H7 and Listeria and extend shelf life; also strawberries and mushrooms for longer shelf life, and high-dose sterilised meals for immunocompromised hospital patients and astronauts.', null, '[{"point": "Any six with purpose (0.5 each): potatoes, onions, garlic - inhibit sprouting (low dose < 0.15 kGy); grains, pulses, flour, dried fruit - insect disinfestation; mangoes, papayas, other fruit - quarantine (fruit fly) and delay of ripening; spices, herbs and seasonings - reduce microbial load (decontamination); meat, poultry, seafood (shrimp, frozen fish) - destroy pathogens such as Salmonella, E. coli O157:H7 and Listeria; strawberries, mushrooms - extend shelf life; sterilised meals for hospital patients and astronauts", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Food Technology", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-foodsci2019-s4', 2, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'S4b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'S4b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S4b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S4b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S4b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
Humankind has always been interested in food. The science of functional foods is the convergence of two major events in our lives - diet and health. The association between food and disease is widely recognized as the bedrock of preventive nutrition. The concept of ''functional foods'' is often cited as a newly emerging field.

1. Explain the concept of functional food and recent developments worldwide. (10 marks)', 'Functional foods are foods or food ingredients that, beyond supplying basic nutrients, provide a scientifically demonstrated benefit to one or more body functions, improving health and well-being or reducing the risk of disease, and are eaten as part of a normal diet (not as pills or capsules, which are supplements or nutraceuticals). They may be conventional foods naturally rich in bioactive compounds (oats, tomatoes, green tea, fish), modified foods - fortified, enriched or enhanced (iodised salt, omega-3 eggs, calcium-fortified juice) - or specially designed products (probiotic yoghurt, plant-sterol spreads). The concept started in Japan in the 1980s, where the government introduced the FOSHU (Foods for Specified Health Uses) approval system in 1991. It spread to Europe, where the FUFOSE project defined functional foods and EFSA now evaluates health claims, and to the USA and other countries, where health and structure-function claims are regulated. Recent developments worldwide: rapid growth of a large global market; probiotic and prebiotic products for gut health and immunity; omega-3, vitamin D and plant-sterol enriched foods for heart and bone health; low-glycaemic, high-fibre and reduced-sugar foods for diabetes and obesity; sports, energy and cognitive-health drinks; bioactive peptides from milk and fish; plant-based and clean-label products; microencapsulation to protect sensitive ingredients; and personalised nutrition based on nutrigenomics and the microbiome - together with stricter, evidence-based rules on health claims.', null, '[{"point": "Concept: foods or food ingredients that give a health benefit beyond basic nutrition (reduce disease risk, improve body function); conventional foods, fortified/ enriched/ enhanced foods; consumed as part of the normal diet; difference from nutraceuticals/ supplements", "marks": 4}, {"point": "Origin: Japan in the 1980s - FOSHU (Foods for Specified Health Uses, 1991) regulation; spread to Europe (FUFOSE, EFSA health claims) and USA (FDA health claims)", "marks": 2}, {"point": "Recent developments: probiotics and prebiotics, omega-3 enriched foods, plant sterol spreads, fortified cereals, sports and energy drinks, gut-health and immunity products, personalised nutrition/ nutrigenomics, bioactive peptides, encapsulation technologies, clean-label plant-based foods; fast-growing global market; stricter regulation of health claims", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Food Technology", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-foodsci2019-case1', 1, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
Humankind has always been interested in food. The science of functional foods is the convergence of two major events in our lives - diet and health. The association between food and disease is widely recognized as the bedrock of preventive nutrition. The concept of ''functional foods'' is often cited as a newly emerging field.

2. Explain the opportunities in the development of functional food products. (10 marks)', 'Opportunities in developing functional foods include: (1) A growing market - lifestyle diseases such as diabetes, hypertension, heart disease and obesity are rising, populations are ageing and consumers are increasingly health conscious and willing to pay more for foods with proven benefits, so the global functional food market is growing fast. (2) Raw materials - many traditional and indigenous foods are naturally rich in bioactive compounds and can be developed into functional products, for example in Bhutan buckwheat, red rice, millets, seabuckthorn, cordyceps, turmeric, chillies and medicinal plants; processing by-products such as fruit peels, bran and whey can be turned into fibre, polyphenol and peptide ingredients. (3) Technology - new ingredients (probiotic strains, prebiotic fibres, omega-3 oils, bioactive peptides, plant sterols), fortification and microencapsulation, biotechnology, and many product formats such as beverages, dairy, bakery, cereals and snacks. (4) Research and validation - clinical studies, biomarkers and nutrigenomics open the way to personalised nutrition and scientifically supported health claims. (5) Business and public health - value addition increases farmers'' and processors'' incomes, creates jobs, start-ups and export products with ''natural/ organic'' branding, and fortified foods can address micronutrient deficiencies in the population, through cooperation between industry, research institutions and regulators.', null, '[{"point": "Market and consumer opportunities: rising lifestyle diseases (diabetes, heart disease, obesity), ageing populations, health-conscious consumers willing to pay premium prices; growing global market", "marks": 3}, {"point": "Raw material opportunities: traditional and indigenous foods rich in bioactives (e.g. buckwheat, red rice, quinoa, cordyceps, seabuckthorn, turmeric, millets), by-products of processing as sources of fibre, polyphenols and peptides", "marks": 3}, {"point": "Technology and research opportunities: new ingredients (probiotics, prebiotics, omega-3, peptides), encapsulation, fortification, biotechnology, clinical testing; product formats (beverages, bakery, dairy, snacks)", "marks": 2}, {"point": "Business and public health: value addition, rural income and exports, start-ups and branding (organic/ natural), public health nutrition (fortified foods for deficiencies), collaboration of industry, research and government; supportive regulation", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Food Technology", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-foodsci2019-case1', 2, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
Humankind has always been interested in food. The science of functional foods is the convergence of two major events in our lives - diet and health. The association between food and disease is widely recognized as the bedrock of preventive nutrition. The concept of ''functional foods'' is often cited as a newly emerging field.

3. Explain any five roles and health benefits of different functional food components. (10 marks)', '(1) Probiotics - live beneficial bacteria such as Lactobacillus and Bifidobacterium in curd, yoghurt and fermented milks; they improve the balance of gut microflora, aid digestion and lactose tolerance, strengthen immunity and help prevent and treat diarrhoea. (2) Prebiotics and dietary fibre - inulin, fructo-oligosaccharides, beta-glucan in oats and barley, whole grains and legumes; they feed the beneficial gut bacteria, improve bowel regularity, lower blood cholesterol and slow sugar absorption, helping to control diabetes and weight. (3) Omega-3 fatty acids - EPA and DHA from fish and fish oil, alpha-linolenic acid from flaxseed and walnuts; they lower triglycerides and the risk of heart disease, are anti-inflammatory and are needed for brain and eye development. (4) Carotenoids - lycopene in tomatoes, beta-carotene in carrots and pumpkins, lutein and zeaxanthin in green leafy vegetables; they are antioxidants that neutralise free radicals, protect the eyes (macular degeneration) and may reduce the risk of some cancers; beta-carotene is also provitamin A. (5) Flavonoids and other polyphenols - catechins in green tea, anthocyanins in berries and red rice, quercetin in onions, polyphenols in cocoa; they are antioxidants and anti-inflammatory and improve blood vessel function and heart health. (6) Plant sterols and stanols - added to spreads and milk; they block cholesterol absorption and lower LDL cholesterol. Others include glucosinolates in cabbage and broccoli (anticancer), bioactive milk peptides (lower blood pressure) and soy isoflavones (bone health and menopausal symptoms).', null, '[{"point": "Any five components with source and benefit (2 each): probiotics (curd, yoghurt - gut health, immunity, prevent diarrhoea); prebiotics/ dietary fibre (inulin, oats beta-glucan, whole grains - feed gut bacteria, lower cholesterol, bowel regularity, blood sugar control); omega-3 fatty acids (fish, flaxseed - heart health, brain/ eye development, anti-inflammatory); carotenoids (lycopene in tomato, beta-carotene, lutein - antioxidant, eye health, cancer risk); flavonoids/ polyphenols (tea, cocoa, berries - antioxidant, heart health); plant sterols/ stanols (fortified spreads - lower LDL cholesterol); glucosinolates (broccoli, cabbage - anticancer); bioactive peptides (milk, fish - lower blood pressure); vitamins and minerals in fortified foods; isoflavones (soy - bone health, menopause symptoms)", "marks": 10}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Food Technology", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-foodsci2019-case1', 3, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'C1Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C1Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
Humankind has always been interested in food. The science of functional foods is the convergence of two major events in our lives - diet and health. The association between food and disease is widely recognized as the bedrock of preventive nutrition. The concept of ''functional foods'' is often cited as a newly emerging field.

4. Describe in detail with examples under each category of functional food and their benefits:
(i) Fermented functional food (5 marks)
(ii) Functional whole food (5 marks) (10 marks)', '(i) Fermented functional foods are foods transformed by the action of microorganisms (lactic acid bacteria, yeasts, moulds). Examples: yoghurt, curd (dahi), kefir and cheese; fermented vegetables such as kimchi and sauerkraut; fermented soybean products such as miso, tempeh and natto; fermented cereal and legume foods such as idli and dosa; kombucha; and Bhutanese products such as datshi and fermented cheese (zoedey). Benefits: they supply live probiotic bacteria that improve gut health and immunity; fermentation breaks down lactose and complex compounds, making food easier to digest (useful for lactose-intolerant people); it increases some vitamins (B12, folate, vitamin K2) and reduces anti-nutrients such as phytates, improving mineral absorption; it produces bioactive peptides that can lower blood pressure; and the acids formed preserve the food. (ii) Functional whole foods are natural, unmodified foods that contain significant amounts of bioactive compounds. Examples and benefits: oats and barley - beta-glucan fibre lowers blood cholesterol; tomatoes - lycopene, an antioxidant linked to lower prostate cancer risk; garlic - allicin and sulphur compounds that lower blood pressure and cholesterol and are antimicrobial; green tea - catechins (antioxidant, heart health); fatty fish such as salmon - omega-3 fatty acids for heart and brain health; nuts - healthy fats, fibre and vitamin E; berries - anthocyanins; broccoli and cabbage - sulforaphane (anticancer); turmeric - curcumin (anti-inflammatory); buckwheat - rutin, which strengthens blood vessels; soybeans - isoflavones and protein; and whole grains and legumes - fibre that helps control blood sugar and weight.', null, '[{"point": "(i) Fermented functional foods: produced by microbial fermentation; examples yoghurt, curd/ dahi, kefir, cheese, kimchi, sauerkraut, miso, tempeh, natto, kombucha, idli/ dosa, Bhutanese fermented foods (datshi, zoedey, fermented soybean); benefits - probiotics for gut health and immunity, better digestibility (lactose broken down), increased vitamins (B12, K2, folate), removal of anti-nutrients (phytates), bioactive peptides (lower blood pressure), longer shelf life", "marks": 5}, {"point": "(ii) Functional whole foods: unmodified natural foods with bioactives; examples oats/ barley (beta-glucan - lower cholesterol), tomatoes (lycopene), garlic (allicin - blood pressure, antimicrobial), green tea (catechins), fatty fish (omega-3), nuts, berries (anthocyanins), broccoli (sulforaphane), turmeric (curcumin), whole grains/ buckwheat (rutin), soybean (isoflavones), legumes; benefits - heart health, antioxidant, anticancer, blood sugar control, digestion", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Food Technology", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-foodsci2019-case1', 4, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'C1Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C1Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
Humankind has always been interested in food. The science of functional foods is the convergence of two major events in our lives - diet and health. The association between food and disease is widely recognized as the bedrock of preventive nutrition. The concept of ''functional foods'' is often cited as a newly emerging field.

5. Answer the following on functional food from animal products.
(i) Describe functional food from animal products. (3 marks)
(ii) Explain the roles and health benefits of functional food from meat with examples. (5 marks)
(iii) Draw future prospects and limitations of functional food. (2 marks) (10 marks)', '(i) Functional foods from animal products include milk and dairy products - probiotic yoghurt and fermented milks, milk with added vitamin D, calcium or omega-3, whey proteins and bioactive milk peptides, and milk fat with conjugated linoleic acid (CLA); eggs enriched with omega-3 fatty acids, lutein, vitamin E or selenium by changing the hens'' feed; and fish and seafood rich in omega-3 fatty acids EPA and DHA. (ii) Meat as a functional food: meat naturally contains bioactive compounds - conjugated linoleic acid (especially in ruminant meat), which may have anticancer effects and reduce body fat; the dipeptides carnosine and anserine, which are antioxidants; L-carnitine, which helps fat metabolism; coenzyme Q10; and well-absorbed haem iron, zinc and vitamin B12 that prevent anaemia. Meat can be made more functional (a) by changing the animal''s diet, for example feeding linseed or fish oil to raise omega-3 levels, or vitamin E and selenium; and (b) by reformulating meat products - reducing fat, salt and nitrite, replacing animal fat with vegetable oils rich in unsaturated fatty acids, adding dietary fibre, plant sterols or natural antioxidants from herbs and spices, and using probiotic cultures in fermented sausages. Benefits include better heart health, lower intake of saturated fat and salt, and prevention of iron and B12 deficiency. (iii) Future prospects: demand is growing because of lifestyle diseases and ageing populations, and new ingredients, encapsulation, biotechnology and personalised nutrition will bring new products. Limitations: health benefits must be proven by clinical studies and claims are strictly regulated; products can be expensive; added ingredients may affect taste, colour and shelf life (e.g. oxidation of omega-3); consumers may distrust claims; and functional foods cannot replace a balanced diet.', null, '[{"point": "(i) Animal-product functional foods: milk and dairy (probiotic yoghurt, fermented milk, CLA, whey/ bioactive peptides, calcium, vitamin D-fortified milk), eggs (omega-3, lutein, selenium-enriched by feeding hens), fish and seafood (omega-3 EPA/ DHA), meat (CLA, carnosine, enriched products)", "marks": 3}, {"point": "(ii) Functional meat: naturally contains bioactives - conjugated linoleic acid (anticancer, body fat), carnosine and anserine (antioxidant), L-carnitine (fat metabolism), haem iron, zinc, B12, CoQ10; modified by animal diet (omega-3, vitamin E, selenium) or reformulation (reduced fat/ salt, added fibre, plant sterols, probiotics in fermented sausages, natural antioxidants); benefits - less anaemia, heart health, reduced intake of fat and salt", "marks": 5}, {"point": "(iii) Prospects: growing demand, personalised nutrition, new ingredients and technologies; limitations: need for scientific proof and regulation of claims, high cost, stability and taste of ingredients, consumer scepticism, risk of overconsumption", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Food Technology", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-foodsci2019-case1', 5, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'C1Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C1Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
Sensory evaluation is a scientific discipline that analyses and measures human response to the composition and nature of food and drinks. It does not just deal with "likes and dislikes", "OK or not OK" but the process scientifically elicits, measures, analyses and interprets psychological and/or physiological responses to physical stimuli produced by a food product.

1. Answer the following on sensory evaluation.
(i) What do you understand by the term ''Sensory Evaluation'' of a food product? (2 marks)
(ii) Why is it important? (3 marks)
(iii) Explain the steps in developing a sensory analysis test/ study. (8 marks) (13 marks)', '(i) Sensory evaluation is the scientific discipline used to evoke, measure, analyse and interpret reactions to those characteristics of foods and materials as they are perceived by the senses of sight, smell, taste, touch and hearing (Institute of Food Technologists). It uses people as measuring instruments under controlled conditions and statistical analysis. (ii) It is important because: it guides new product development and reformulation; it is used in quality control to keep products consistent and to detect off-flavours and taints; it is used to determine shelf life; it measures consumer acceptance and preference before launch and compares products with competitors; it shows whether a cheaper ingredient or new process can be used without a detectable difference; and it helps relate instrumental measurements to what people actually perceive. (iii) Steps in developing a sensory test: (1) define the objective - what question must be answered (is there a difference, what is the difference, which is preferred); (2) choose the appropriate test - discrimination, descriptive or affective; (3) select panelists - screened and trained panels for analytical tests (about 8-12 for descriptive, 20-40 for difference tests), and untrained consumers (50-100 or more) for acceptance tests; train them as needed; (4) prepare samples - same size, quantity and temperature, served in identical containers, coded with random three-digit numbers and presented in a randomised or balanced order; (5) control the test environment - individual booths, neutral colours and standard lighting, free from noise and odours, water or crackers to cleanse the palate, suitable time of day; (6) design the score sheet with clear instructions and scales (e.g. 9-point hedonic scale); (7) conduct the test; (8) analyse the results with suitable statistics (binomial tables, t-test, ANOVA) and (9) interpret, report and make decisions.', null, '[{"point": "(i) Definition: a scientific discipline used to evoke, measure, analyse and interpret reactions to the characteristics of foods as perceived by the senses of sight, smell, taste, touch and hearing (IFT)", "marks": 2}, {"point": "(ii) Importance: product development and reformulation, quality control and consistency, shelf-life studies, consumer acceptance and preference/ market research, comparing with competitors, cost reduction (ingredient change without detectable difference), linking with instrumental measurements, detection of off-flavours/ taints", "marks": 3}, {"point": "(iii) Steps: define the objective/ problem; choose the test method (discrimination, descriptive, affective); select and train panelists (number, screening); prepare samples uniformly (size, temperature, coding with 3-digit random numbers, randomised/ balanced order); set test conditions (sensory booths, lighting, no odours, palate cleansers); design the score sheet/ questionnaire and scales; conduct the test; analyse data statistically (ANOVA, t-test, binomial tables); interpret and report results and decide", "marks": 8}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 13,
    1404, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Food Technology", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-foodsci2019-case2', 1, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 8.0, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 3.0, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
Sensory evaluation is a scientific discipline that analyses and measures human response to the composition and nature of food and drinks. It does not just deal with "likes and dislikes", "OK or not OK" but the process scientifically elicits, measures, analyses and interprets psychological and/or physiological responses to physical stimuli produced by a food product.

2. Answer the following on the senses.
(i) Name the sense organs responsible for sensory analysis of a food product. (2 marks)
(ii) Explain how each sense organ perceives different characteristics of food. (10 marks) (12 marks)', '(i) The sense organs used in sensory analysis are the eyes (sight), the nose (smell), the tongue and mouth (taste), the skin, mouth and muscles (touch, including the trigeminal sense) and the ears (hearing). (ii) Sight: light reflected or transmitted by the food stimulates the rods and cones of the retina, so we perceive appearance - colour, size, shape, surface gloss, clarity or turbidity and defects; this gives the first impression and creates expectations about flavour and quality. Smell: volatile aroma compounds reach the olfactory receptors high in the nasal cavity either directly through the nostrils when we sniff (orthonasal) or from the back of the mouth while eating (retronasal); smell can detect very low concentrations, distinguishes thousands of odours and accounts for most of what we call ''flavour'', but it fatigues and adapts quickly. Taste: water-soluble substances dissolved in saliva stimulate the taste buds in the papillae of the tongue, palate and throat, which detect the basic tastes sweet, sour, salty, bitter and umami; taste combines with smell and mouth sensations to give flavour. Touch: pressure and movement receptors in the lips, tongue, teeth, jaw muscles and fingers perceive texture - hardness, firmness, chewiness, crispness, smoothness, stickiness, viscosity and mouthfeel - and thermal receptors perceive temperature; the trigeminal nerve senses chemical irritation such as the burn of chilli (capsaicin), the cooling of menthol and the tingle of carbonation. Hearing: the ears perceive the sounds produced when food is bitten and chewed - the crispness of fresh apples and chips, the crunch of crackers, the fizz of carbonated drinks - which signal freshness and texture.', null, '[{"point": "(i) Eyes (sight), nose (smell/ olfaction), tongue and mouth (taste/ gustation), skin, fingers and mouth (touch/ kinaesthesis, trigeminal sense), ears (hearing)", "marks": 2}, {"point": "(ii) Sight: light receptors (rods and cones) in the retina perceive appearance - colour, size, shape, gloss, clarity, defects; first impression and expectation", "marks": 2}, {"point": "(ii) Smell: volatile compounds reach olfactory receptors in the nasal cavity directly (orthonasal) or from the mouth (retronasal); aroma and most of what is called flavour; very sensitive, adapts quickly", "marks": 2}, {"point": "(ii) Taste: taste buds on papillae of the tongue detect water-soluble compounds - sweet, sour, salty, bitter, umami; with smell and trigeminal sensations gives flavour", "marks": 2}, {"point": "(ii) Touch/ somesthesis: receptors in the mouth, teeth, lips, fingers and muscles perceive texture - hardness, chewiness, crispness, viscosity, mouthfeel, temperature; trigeminal nerve perceives pungency/ chemical irritation (chilli heat, cooling of menthol, carbonation)", "marks": 2}, {"point": "(ii) Hearing: ears perceive sounds during biting and chewing - crispness, crunchiness, crackling, fizz; signals freshness", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 12,
    1296, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Food Technology", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-foodsci2019-case2', 2, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 7.0, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 3.0, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
Sensory evaluation is a scientific discipline that analyses and measures human response to the composition and nature of food and drinks. It does not just deal with "likes and dislikes", "OK or not OK" but the process scientifically elicits, measures, analyses and interprets psychological and/or physiological responses to physical stimuli produced by a food product.

3. Describe physiological, psychological and cultural factors affecting sensory evaluation of a food product. (9 marks)', 'Physiological factors: the senses adapt and tire with repeated exposure, so later samples are perceived less intensely; health conditions such as colds, allergies, illness and medicines reduce sensitivity; sensitivity declines with age; hunger or fullness changes liking; smoking and strongly flavoured food before testing dull the senses; people differ in sensitivity (some are very sensitive to bitter compounds, some cannot smell certain odours); and tastes interact - sweetness can suppress sourness, salt can enhance sweetness. Psychological factors: expectation error (knowing what a sample is changes the judgement), stimulus error (being influenced by irrelevant cues such as container or colour), logical error and halo effect (rating one attribute because of another), suggestion from other panelists, habituation (giving the same score to a series of samples), contrast and convergence effects (a sample seems better after a poor one), order or positional bias (first sample rated differently), central tendency (avoiding the ends of the scale), and low motivation. They are reduced by coding samples with random three-digit numbers, randomising the order, testing in separate booths and training panelists. Cultural factors: food habits and traditions, familiarity with a product, religious beliefs and food taboos, regional cuisine, socioeconomic status and education, advertising and brand image, and family and peer influence all shape what people expect and like - for example Bhutanese consumers are used to very hot chilli and cheese dishes such as ema datshi, so their liking for pungency differs from that of other populations. Consumer tests must therefore use panels representative of the target market.', null, '[{"point": "Physiological: adaptation and fatigue of senses, health (cold, illness, medicines), age, hunger/ satiety, smoking, individual sensitivity (e.g. PROP tasters, anosmia), time of day, interactions of tastes (enhancement, suppression)", "marks": 3}, {"point": "Psychological: expectation error, stimulus error, logical error, halo effect, suggestion, error of habituation, contrast and convergence effects, positional/ order bias (first-sample), central tendency error, motivation, mutual suggestion; reduce by random coding, randomisation, isolated booths, training", "marks": 3}, {"point": "Cultural/ social: food habits, traditions and familiarity (e.g. preference for chilli, datshi in Bhutan), religion and taboos, regional cuisines, socioeconomic status, education, advertising and brand, family and peer influence; important in consumer tests and choosing panels", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 9,
    972, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Food Technology", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-foodsci2019-case2', 3, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.5, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
Sensory evaluation is a scientific discipline that analyses and measures human response to the composition and nature of food and drinks. It does not just deal with "likes and dislikes", "OK or not OK" but the process scientifically elicits, measures, analyses and interprets psychological and/or physiological responses to physical stimuli produced by a food product.

4. Describe the sensory evaluation methods listed below (4 marks each):
(i) Discriminatory testing
(ii) Difference testing
(iii) Descriptive testing
(iv) Affective testing (16 marks)', '(i) Discriminatory (discrimination) testing is the class of analytical sensory tests that determine whether panelists can perceive a difference between products, or in what direction a specific attribute differs. A small screened or trained panel is used, and the results are analysed statistically (binomial or chi-square tables). Examples are paired comparison (which sample is sweeter?), ranking of samples by intensity of an attribute, and threshold tests. They are used in quality control, ingredient substitution and process changes. (ii) Difference testing (overall difference tests) asks only whether there is any perceptible difference between two products. In the triangle test three coded samples are given, two identical and one different, and the panelist picks the odd one (chance probability one in three). In the duo-trio test a reference sample is given with two coded samples and the panelist picks the one matching the reference (chance one in two). The paired difference (''same or different'') and two-out-of-five tests are also used. These tests do not tell the size or nature of the difference. (iii) Descriptive testing uses a highly trained panel (usually 8-12 people) to identify the sensory attributes of a product (appearance, aroma, flavour, texture, aftertaste) and rate their intensities on scales, giving a detailed ''sensory profile''. Methods include the Flavour Profile and Texture Profile methods, Quantitative Descriptive Analysis (QDA, with line scales and results shown as spider plots) and the Spectrum method. It is used in product development, matching a competitor''s product, shelf-life studies and relating sensory to instrumental data. (iv) Affective testing measures consumers'' liking, preference or acceptance of products, using a large group of untrained consumers (often 50-100 or more) representing the target market. Preference tests ask which sample is preferred (paired preference, ranking for preference); acceptance tests rate how much each product is liked, usually on the 9-point hedonic scale (from ''dislike extremely'' to ''like extremely''), facial hedonic scales for children, or just-about-right scales. Results guide marketing and product launch decisions.', null, '[{"point": "(i) Discriminatory (discrimination) tests: analytical tests to find whether panelists can detect a difference between samples or rank them by an attribute; trained/ screened panel; e.g. paired comparison, ranking, threshold tests; used in quality control and ingredient substitution; analysed by binomial or chi-square tables", "marks": 4}, {"point": "(ii) Difference tests (overall difference): triangle test (3 samples, 2 alike, pick the odd one - chance 1/3), duo-trio test (reference + 2 samples, pick the one matching reference - chance 1/2), paired difference test, two-out-of-five; answer only ''is there a difference'', not its size or nature", "marks": 4}, {"point": "(iii) Descriptive tests: trained panel (8-12) identifies and rates the intensity of the sensory attributes of a product; methods - flavour profile, texture profile, Quantitative Descriptive Analysis (QDA, line scales, spider plots), Spectrum method; used for product development, matching competitors, shelf-life", "marks": 4}, {"point": "(iv) Affective tests: untrained consumers (50-100 or more) measure liking or preference/ acceptance; preference tests (paired preference, ranking) and acceptance tests (9-point hedonic scale, facial hedonic for children, JAR scales); used in market research and launch decisions", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 16,
    1728, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Food Technology", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-foodsci2019-case2', 4, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'C2Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C2Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.5, 1 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.5, 3 from me_q where key = 'C2Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Double fortified salt (DFS), used in some national nutrition programmes, is common salt fortified with iodine and', null, 'Double fortified salt carries iodine (against goitre) and iron (against anaemia).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2019, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Vitamin A', false, 1), ('B', 'Zinc', false, 2), ('C', 'Iron', true, 3), ('D', 'Calcium', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Peels and seeds left over from mango pulp processing are a rich source of which compound that can be recovered as a by-product?', null, 'Fruit peels (mango, citrus, apple pomace) contain pectin, which is extracted and used as a gelling agent.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2019, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Pectin', true, 1), ('B', 'Collagen', false, 2), ('C', 'Casein', false, 3), ('D', 'Gluten', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Potassium metabisulphite (KMS) acts as a preservative in fruit juices and squashes because it releases', null, 'KMS releases sulphur dioxide in acid products; SO₂ inhibits moulds, yeasts and bacteria (it is not used in coloured juices as it bleaches anthocyanins).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2019, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Sulphur dioxide', true, 1), ('B', 'Nitrogen', false, 2), ('C', 'Benzoic acid', false, 3), ('D', 'Carbon dioxide', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Pectin consists mainly of chains of which partly methylated sugar acid?', null, 'Pectin is a polymer of D-galacturonic acid, partly esterified with methanol; the degree of methylation decides how it gels.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2019, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'N4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Gluconic acid', false, 1), ('B', 'Lactic acid', false, 2), ('C', 'Glucuronic acid', false, 3), ('D', 'Galacturonic acid', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on modified atmosphere packaging.

a) What is modified atmosphere packaging (MAP)? (1 mark)', 'a) Modified atmosphere packaging (MAP) is the packaging of food in an atmosphere different from normal air: the air in the pack is removed and replaced with a chosen gas mixture, usually of carbon dioxide, oxygen and nitrogen, and the pack is sealed in a film with suitable gas barrier properties. It slows microbial growth, respiration and oxidation and so extends shelf life, usually together with chilled storage.', null, '[{"point": "MAP: packing food in a gas mixture different from air (changed proportions of O₂, CO₂, N₂) inside a package of suitable barrier film, sealed, to slow microbial growth, respiration and oxidation and extend shelf life", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2019, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-foodsci2019-s5', 1, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'S5a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S5a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on modified atmosphere packaging.

b) Explain the role of carbon dioxide, oxygen and nitrogen in MAP, with one food example. (3 marks)', 'b) Carbon dioxide is the main antimicrobial gas: at concentrations above about 20% it inhibits most aerobic spoilage bacteria and moulds; it dissolves in the moisture and fat of the food, which can cause the pack to collapse or a slightly sour taste. Oxygen is normally kept as low as possible to slow oxidative rancidity, respiration and the growth of aerobic organisms, but for red meat a high oxygen level (about 70%) is used to keep the bright red oxymyoglobin colour, and fresh fruits and vegetables need some oxygen to avoid anaerobic respiration and off-flavours. Nitrogen is an inert filler gas: it displaces oxygen, prevents oxidation, and keeps the pack from collapsing when CO₂ dissolves. Examples: potato chips and roasted coffee are flushed with nitrogen; fresh red meat is packed in about 70% O₂ + 30% CO₂; hard cheese and bakery products in CO₂/N₂ mixtures; and cut salads in low-O₂ packs.', null, '[{"point": "CO₂: main antimicrobial gas - inhibits aerobic bacteria and moulds, dissolves in the food (may cause pack collapse, sour taste) (1); O₂: kept low to slow oxidation, respiration and aerobic spoilage, but kept high in red-meat packs to keep the bright red oxymyoglobin colour and some O₂ for fresh produce to avoid anaerobic respiration (1); N₂: inert filler gas - replaces oxygen, prevents pack collapse, reduces rancidity; examples: snacks/ coffee (N₂), red meat (high O₂ + CO₂), cheese, bakery, cut salads (1)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2019, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-foodsci2019-s5', 2, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'S5b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S5b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S5b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S5b';
commit;
