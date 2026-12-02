-- ME Paper III (Technical, Nutrition and Dietetics): BCSE 2019, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'nutrition-and-dietetics', 'Nutrition and Dietetics' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'nutrition-dietetics') is null then raise exception 'unknown specialisation nutrition-dietetics'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following nutrients is needed for making hormones, healthier skin and to make cell membrane?', null, 'Fats (lipids) form cell membranes (phospholipids, cholesterol), are precursors of steroid hormones and keep skin healthy (essential fatty acids).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Fiber', false, 1), ('B', 'Fat', true, 2), ('C', 'Vitamin B12', false, 3), ('D', 'Carbohydrate', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'How many servings of vegetables do we need each day?', null, 'The Food Guide Pyramid recommends 3-5 servings of vegetables a day (6-11 is for the bread/cereal group).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '2-3', false, 1), ('B', '6-11', false, 2), ('C', '3-5', true, 3), ('D', '1-2', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Foods from meat, poultry, fish, dry beans, eggs and nuts group are an important source of', null, 'The meat, poultry, fish, beans, eggs and nuts group is an important source of iron (with protein and zinc).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Iron', true, 1), ('B', 'Fiber', false, 2), ('C', 'Beta carotene', false, 3), ('D', 'Calcium', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is added to food label because people sometimes do not eat enough of this?', null, 'Calcium is listed on food labels because many people do not get enough of it.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Calcium', true, 1), ('B', 'Sodium', false, 2), ('C', 'Cholesterol', false, 3), ('D', 'Fat', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Your body needs vitamins and minerals because', null, 'Vitamins and minerals give no energy; they act as coenzymes and cofactors that help carry out metabolic reactions.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'they insulate the body’s organs.', false, 1), ('B', 'they withdraw the heat from the body.', false, 2), ('C', 'they give the body energy.', false, 3), ('D', 'they help carry out metabolic reactions.', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Amylases in saliva begins the breakdown of carbohydrate into', null, 'Salivary amylase breaks starch into smaller sugars (maltose, dextrins) - the ''simple sugar'' option.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Fatty acid', false, 1), ('B', 'Simple sugar', true, 2), ('C', 'Amino acid', false, 3), ('D', 'Polypeptide', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Jam, jellies and preserves can be preserved by adding sugar at a concentration of', null, 'Jams, jellies and preserves keep because of a high sugar (soluble solids) content of about 65% or more.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '65%', true, 1), ('B', '30%', false, 2), ('C', '75%', false, 3), ('D', '40%', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The mould inhibitor used in bread is', null, 'Sodium or calcium propionate is the usual mould inhibitor in bread.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Calcium carbonate', false, 1), ('B', 'None of the above.', false, 2), ('C', 'Sodium chloride', false, 3), ('D', 'Sodium/calcium propionate', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Who developed the process of canning?', null, 'Nicolas Appert developed canning (preserving food in sealed, heated containers) in about 1809.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Louis Pasteur', false, 1), ('B', 'Norman Borlaug', false, 2), ('C', 'Nicolas Appert', true, 3), ('D', 'Walter Hasse', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The first synthetic sweetening agent used was', null, 'Saccharin (discovered 1879) was the first synthetic sweetener.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M11' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Cyclamate', false, 1), ('B', 'Sucralose', false, 2), ('C', 'Aspartame', false, 3), ('D', 'Saccharine', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In high temperature, short time method of pasteurization, milk is heated at a temperature of', null, 'HTST pasteurisation heats milk to about 72 °C (161 °F) for 15 seconds.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M12' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '62 °C for 30 seconds', false, 1), ('B', '72 °C for 30 seconds', false, 2), ('C', '62 °C for 15 seconds', false, 3), ('D', '72 °C for 15 seconds', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Butylated hydroxy anisole (BHA) is', null, 'BHA is a synthetic antioxidant that prevents rancidity of fats.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M13', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M13' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Stabilizer', false, 1), ('B', 'Antioxidant', true, 2), ('C', 'Emulsion', false, 3), ('D', 'Chelating agent', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Yellow coloured vegetables are rich sources of', null, 'Yellow and orange vegetables are rich in beta-carotene, the precursor of vitamin A.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M15', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M15' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Vitamin C', false, 1), ('B', 'Vitamin A', true, 2), ('C', 'Vitamin D', false, 3), ('D', 'Vitamin B', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Vitamin D is chemically known as', null, 'Vitamin D is chemically calciferol (ergocalciferol D2, cholecalciferol D3).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M16', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M16' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Calciferol', true, 1), ('B', 'Tocopherol', false, 2), ('C', 'Cobalamin', false, 3), ('D', 'Retinol', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Louis Pasteur established the modern era of food microbiology in 1857 when he showed that microorganisms cause ____________ spoilage.', null, 'In 1857 Pasteur showed that the souring (spoilage) of milk is caused by microorganisms.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M17', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M17' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Wine', false, 1), ('B', 'Beer', false, 2), ('C', 'Juice', false, 3), ('D', 'Milk', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which gastrointestinal hormone stimulates insulin secretion?', null, 'GIP (glucose-dependent insulinotropic peptide) is an incretin that stimulates insulin secretion.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M18', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M18' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Gastrin', false, 1), ('B', 'Secretin', false, 2), ('C', 'GIP', true, 3), ('D', 'CCK', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What do the endocrine cells of the pancreas secrete? Choose the correct cell - hormone pair.', null, 'Alpha cells secrete glucagon; beta cells insulin; delta cells somatostatin.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M19', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M19' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Beta cells - somatostatin', false, 1), ('B', 'Alpha cells - glucagon', true, 2), ('C', 'Omega cells - growth hormone', false, 3), ('D', 'Delta cells - insulin', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What do the delta cells of the pancreas secrete?', null, 'Delta cells of the islets of Langerhans secrete somatostatin.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M20', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M20' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Pancreatic enzymes', false, 1), ('B', 'Glucose', false, 2), ('C', 'Cortisol', false, 3), ('D', 'Somatostatin', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M20';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose the incorrect statement about BMR from the following:', null, 'BMR rises in cold, not warm, climates; the other statements are correct.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M21', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M21' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'BMR is inversely proportional to the age.', false, 1), ('B', 'BMR is directly related to surface area.', false, 2), ('C', 'BMR is increased in warm climate.', true, 3), ('D', 'Males have higher BMR than age matched females.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following has the highest glycemic index?', null, 'Dextrose (glucose) is the reference food with a GI of 100.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M24', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M24' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Dextrose', true, 1), ('B', 'Ice cream', false, 2), ('C', 'Bread', false, 3), ('D', 'Cucumber', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M24';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A 34-year-old female has reported with a history of forgetfulness, loss of hair and cold intolerance. She has been diagnosed with hypothyroidism. What would be the effect of this disease on BMR?', null, 'Thyroid hormone deficiency lowers the BMR.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M25', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M25' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'BMR goes down.', true, 1), ('B', 'BMR remains unaltered.', false, 2), ('C', 'BMR increases.', false, 3), ('D', 'There is initial rise with a subsequent fall.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M25';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In a child suffering from marasmus, which of the following clinical manifestation is NOT observed?', null, 'Generalised oedema is a feature of kwashiorkor, not marasmus.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M26', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M26' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Watery diarrhea with acid stools.', false, 1), ('B', 'Generalized edema.', true, 2), ('C', 'Subnormal temperature.', false, 3), ('D', 'Visible peristalsis from thin abdominal wall.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M26';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which vitamin is required for almost all aspects of protein and amino acid metabolism?', null, 'Vitamin B6 (pyridoxal phosphate) is the coenzyme of transamination, decarboxylation and most amino acid reactions.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M28', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M28' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Vitamin B12', false, 1), ('B', 'Vitamin C', false, 2), ('C', 'Vitamin B6', true, 3), ('D', 'Vitamin B3', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M28';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Cholesterol is a precursor of all of the following EXCEPT', null, 'Bilirubin comes from haem breakdown, not cholesterol; bile salts, steroid hormones and vitamin D come from cholesterol.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M29', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M29' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Bilirubin', true, 1), ('B', 'Vitamin D', false, 2), ('C', 'Steroids', false, 3), ('D', 'Bile salt', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M29';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The disease caused due to deficiency of iodine is', null, 'Iodine deficiency causes goitre (and other iodine deficiency disorders).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M30', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M30' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Goiter', true, 1), ('B', 'Chicken pox', false, 2), ('C', 'Swine flu', false, 3), ('D', 'Anemia', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M30';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 1. What are the methods and principles of food preservation? (5 marks)', 'Principles: (1) prevent or delay microbial decomposition - by keeping microbes out (asepsis, hygienic handling, packaging), removing them (filtration, washing), killing them (heat, irradiation) or hindering their growth (cold, drying, salt or sugar, acids, chemicals, removal of air); (2) prevent or delay self-decomposition of the food - by destroying or inactivating its enzymes (blanching) and preventing chemical reactions such as oxidation and rancidity (antioxidants, airtight packing); (3) prevent damage by insects, rodents and mechanical causes.
Methods: 1. High temperature - pasteurisation (e.g. milk at 72 °C for 15 s), sterilisation, canning, blanching, boiling. 2. Low temperature - refrigeration (0-5 °C), freezing (-18 °C or below). 3. Drying/ dehydration - sun drying (dried chilli, dried yak or beef meat, dried vegetables), mechanical drying, freeze-drying, evaporation/ concentration. 4. High osmotic pressure - sugar (jams and jellies, about 65% sugar), salt (salted meat, fish, pickles). 5. Fermentation and acids - curd, cheese, vinegar pickles. 6. Chemical preservatives - sodium benzoate, potassium metabisulphite, sodium/calcium propionate, antioxidants (BHA, BHT). 7. Smoking. 8. Irradiation. 9. Packaging - vacuum, modified atmosphere and airtight canning.', null, '[{"point": "Principles: prevent/ delay microbial spoilage (remove, kill or inhibit microbes - asepsis, removal, anaerobic conditions), prevent/ delay self-decomposition (destroy/ inactivate enzymes, prevent chemical reactions such as oxidation), prevent damage by insects, rodents and physical causes", "marks": 2}, {"point": "Methods by heat: pasteurisation, sterilisation, canning, blanching; by low temperature: refrigeration, freezing", "marks": 1}, {"point": "Removal of water: drying/ dehydration (sun drying, e.g. dried chilli, beef/ yak meat), freeze-drying, concentration; high osmotic pressure: sugar (jam 65%), salt (pickling)", "marks": 1}, {"point": "Chemical preservatives (benzoate, propionate, sulphites, antioxidants), acid/ fermentation (pickles, curd), smoking, irradiation, modified atmosphere/ vacuum packaging, filtration", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nutri2019-part2', 1, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'S1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'S1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 2. Differentiate between enteral and parenteral feeding. (5 marks)', 'Enteral feeding delivers nutrition into the gastrointestinal tract - orally (supplements) or by tube (nasogastric, nasoduodenal/ nasojejunal, gastrostomy such as PEG, or jejunostomy). Parenteral feeding delivers nutrients directly into the blood through a vein - a peripheral vein (PPN, short-term, lower concentration) or a central vein (total parenteral nutrition, TPN) - bypassing the gut.
Indications: enteral when the gut works but the patient cannot eat enough (unconsciousness, stroke with dysphagia, head and neck cancer, severe burns, anorexia); parenteral when the gut cannot be used or cannot absorb enough (intestinal obstruction, prolonged ileus, short bowel syndrome, severe malabsorption, high-output fistula, severe pancreatitis not tolerating enteral feeds).
Composition: enteral - standard polymeric formulas, blenderised home-made feeds, or specialised (peptide, diabetic, renal) formulas; parenteral - sterile solutions of dextrose, amino acids and lipid emulsion with electrolytes, vitamins and trace elements.
Advantages and risks: enteral feeding is more physiological, maintains gut mucosa and immunity (less bacterial translocation), is cheaper and safer, but can cause diarrhoea, nausea, aspiration, and tube blockage or displacement. Parenteral feeding is expensive and needs strict asepsis and monitoring, with risks of catheter infection/ sepsis, thrombosis, pneumothorax at insertion, hyperglycaemia, electrolyte imbalance, refeeding syndrome, liver dysfunction and gut atrophy. Rule: ''If the gut works, use it.''', null, '[{"point": "Definition/ route: enteral - nutrients into the GI tract (oral supplements or tube: NG, NJ, PEG, jejunostomy); parenteral - nutrients directly into the bloodstream (peripheral or central vein, TPN/ PPN), bypassing the gut", "marks": 1.5}, {"point": "Indications: enteral - functioning gut but unable to eat enough (stroke, coma, burns, head and neck cancer); parenteral - gut not working or not usable (obstruction, ileus, short bowel, severe malabsorption, high-output fistula)", "marks": 1}, {"point": "Composition: enteral - standard/ blenderised/ specialised formulas, whole or partly digested nutrients; parenteral - sterile solutions of dextrose, amino acids, lipid emulsion, electrolytes, vitamins, trace elements", "marks": 1}, {"point": "Advantages and complications: enteral - physiological, keeps gut integrity and immunity, cheaper, safer; diarrhoea, aspiration, tube blockage/ displacement; parenteral - expensive, needs sterile technique; catheter sepsis, thrombosis, hyperglycaemia, fluid/ electrolyte imbalance, liver dysfunction, gut atrophy, refeeding syndrome", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nutri2019-part2', 2, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'S2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'S2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 3. What are the different ways to assess the nutritional status? Elaborate with their cut-off levels. (10 marks)', 'Nutritional status is assessed by the ABCD methods (with screening tools and vital statistics at population level).
A. Anthropometry - Adults: BMI = weight (kg)/height (m)². WHO cut-offs: below 18.5 underweight (below 16 severe thinness), 18.5-24.9 normal, 25-29.9 overweight, 30 or more obese (classes I 30-34.9, II 35-39.9, III 40+); for Asian populations, public-health action points of 23 (increased risk) and 27.5 (high risk). Waist circumference: increased risk above 94 cm in men and 80 cm in women (WHO; substantially increased above 102/88 cm; Asian cut-offs 90/80 cm). Waist-hip ratio above 0.90 (men) or 0.85 (women). Children: WHO Child Growth Standards Z-scores - weight-for-age below -2 SD underweight; height/length-for-age below -2 SD stunting (below -3 SD severe); weight-for-height below -2 SD wasting (below -3 SD severe wasting/ SAM); above +2 SD overweight. MUAC (6-59 months): below 115 mm severe acute malnutrition, 115-124 mm moderate acute malnutrition; bilateral pitting oedema = SAM. Others - skinfold thickness, growth monitoring charts, weight change (unintentional loss above 5% in 1 month or 10% in 6 months is significant).
B. Biochemical tests - haemoglobin (anaemia: below 13 g/dL in men, below 12 in non-pregnant women, below 11 in pregnant women and children 6-59 months); serum ferritin below 15 µg/L = depleted iron stores; serum albumin below 3.5 g/dL (low protein status/ illness; also prealbumin); serum retinol below 0.70 µmol/L = vitamin A deficiency; median urinary iodine below 100 µg/L = insufficient iodine intake in a population; fasting plasma glucose 126 mg/dL (7.0 mmol/L) or more = diabetes; HbA1c 6.5% or more; total cholesterol above 200 mg/dL, LDL above 130 mg/dL; serum vitamin D, B12, folate.
C. Clinical examination - medical history and physical signs of malnutrition: wasting and oedema (kwashiorkor), pale conjunctiva (anaemia), Bitot''s spots and night blindness (vitamin A), angular stomatitis and glossitis (riboflavin), bleeding gums (vitamin C), goitre (iodine), hair changes (flag sign), dermatosis, rickets.
D. Dietary assessment - 24-hour recall, food frequency questionnaire, diet history, weighed food records/ food diaries; intakes are compared with recommended dietary allowances (energy, protein, micronutrients) and food-group guidance; household food security.
Also: nutrition screening tools such as MUST, NRS-2002 and Subjective Global Assessment in hospitals; and at population level, vital and health statistics (infant and under-five mortality) and ecological factors (food production, prices, infections).', null, '[{"point": "Anthropometry with cut-offs: BMI (WHO adults: <18.5 underweight, 18.5-24.9 normal, 25-29.9 overweight, >=30 obese; Asian 23/27.5); waist circumference (men >90/102 cm, women >80/88 cm), waist-hip ratio (men >0.9, women >0.85)", "marks": 2}, {"point": "Child anthropometry: WHO growth standards Z-scores - weight-for-age (underweight), height-for-age (stunting), weight-for-height (wasting) below -2 SD moderate, below -3 SD severe; MUAC 6-59 months <115 mm SAM, 115-124 mm MAM; bilateral oedema = SAM; BMI-for-age > +2 SD obese", "marks": 2}, {"point": "Biochemical with cut-offs: haemoglobin (anaemia <13 g/dL men, <12 non-pregnant women, <11 children 6-59 months and pregnant women), serum ferritin (<15 µg/L iron deficiency), serum albumin (<3.5 g/dL), serum retinol (<0.70 µmol/L), urinary iodine (<100 µg/L), fasting glucose (>=126 mg/dL diabetes), lipids", "marks": 2.5}, {"point": "Clinical examination: signs of deficiency (Bitot''s spots, angular stomatitis, goitre, pallor, oedema, hair/ skin changes) and medical history", "marks": 1.5}, {"point": "Dietary assessment: 24-hour recall, food frequency questionnaire, diet history, weighed food records, compared with RDA; plus screening tools (MUST, SGA) and ecological/ vital statistics", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nutri2019-part2', 3, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'S3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'S3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'S3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question 1: Abdominal swelling in a man who drinks alcohol
Mr Penjor, aged 43 years, started noticing his abdomen growing larger, with dyspnoea, oliguria, dysgeusia, nausea and GI discomfort. On consultation, he was advised to undergo a blood test and ultrasonography. The blood test revealed abnormal SGOT, SGPT and GGT, and hypernatraemia. Ultrasound revealed distended hepatic veins, fibrous hepatocytes and reduced liver size with mild necrosis of the parenchymal liver cells, along with abundant fluid collection in the peritoneal cavity. He was strictly advised to abstain from alcohol and continue the prescribed medications. His height is 5 ft 8 in and he weighs 75 kg.

1. Diagnose the case. (1 marks)', 'Alcoholic liver cirrhosis, decompensated, with ascites (portal hypertension): a small, fibrotic liver with necrosis, abnormal liver enzymes with raised GGT (alcohol), a large abdomen with free peritoneal fluid, breathlessness and reduced urine output.', null, '[{"point": "Alcoholic liver cirrhosis (decompensated) with ascites (portal hypertension) - shrunken fibrotic liver, raised liver enzymes/ GGT, alcohol history", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nutri2019-case1', 1, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question 1: Abdominal swelling in a man who drinks alcohol
Mr Penjor, aged 43 years, started noticing his abdomen growing larger, with dyspnoea, oliguria, dysgeusia, nausea and GI discomfort. On consultation, he was advised to undergo a blood test and ultrasonography. The blood test revealed abnormal SGOT, SGPT and GGT, and hypernatraemia. Ultrasound revealed distended hepatic veins, fibrous hepatocytes and reduced liver size with mild necrosis of the parenchymal liver cells, along with abundant fluid collection in the peritoneal cavity. He was strictly advised to abstain from alcohol and continue the prescribed medications. His height is 5 ft 8 in and he weighs 75 kg.

2. Write the nutritional management of the patient. (5 marks)', 'Aims: total abstinence from alcohol, correct and prevent malnutrition and muscle wasting, control ascites, prevent hepatic encephalopathy and other complications, and support liver regeneration.
Energy: about 35 kcal/kg of estimated dry weight. With abundant ascites his weight (75 kg) is inflated; subtracting about 10-15% gives a dry weight of about 65 kg, so energy is about 2200-2300 kcal/day.
Protein: 1.2-1.5 g/kg (about 80-95 g/day) of good-quality protein - protein is NOT restricted, even if encephalopathy develops; if he becomes intolerant, use more vegetable and dairy protein, spread it through the day, or add branched-chain amino acids.
Carbohydrate: the main energy source (about 50-60% of energy), with complex carbohydrates; check blood glucose (cirrhosis often causes glucose intolerance).
Fat: moderate (about 25-30% of energy); use medium-chain triglycerides if there is fat malabsorption.
Sodium: moderate restriction to about 2 g sodium (about 5 g salt) a day to control ascites with diuretics - no added salt, no pickles, salted dried meat, processed or packaged foods; fluid restriction only if serum sodium falls very low.
Meal pattern: 4-6 small, frequent meals (ascites causes early fullness) with a late-evening carbohydrate-rich snack to shorten the overnight fast; soft, well-cooked foods if oesophageal varices are present.
Micronutrients: thiamine (to prevent Wernicke''s encephalopathy), folate, other B vitamins, zinc, magnesium and vitamins A, D, E, K as needed.
Monitoring: weight (dry weight), abdominal girth, intake, electrolytes, albumin and mental state; use oral supplements or tube feeding if intake stays below needs.', null, '[{"point": "Aims: stop alcohol, prevent/ correct malnutrition and muscle loss, control ascites, prevent encephalopathy and complications", "marks": 1}, {"point": "Energy about 35 kcal/kg dry body weight (dry weight estimated by subtracting ascites, about 10-15%) ≈ 2200-2300 kcal; protein 1.2-1.5 g/kg (not restricted, even with encephalopathy; vegetable and dairy protein, BCAA if intolerant)", "marks": 1.5}, {"point": "Sodium restriction about 2 g sodium (about 5 g salt)/day for ascites; fluid restriction only if serum sodium is very low; no added salt, pickles, processed foods", "marks": 1}, {"point": "Meal pattern: small frequent meals, late-evening carbohydrate snack, avoid fasting > 6 h; moderate fat (medium-chain fats if steatorrhoea), adequate carbohydrate; soft food if varices", "marks": 1}, {"point": "Micronutrients: thiamine, folate, B vitamins, zinc, fat-soluble vitamins, magnesium; monitor weight, girth, electrolytes; tube feeding if intake is inadequate", "marks": 0.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nutri2019-case1', 2, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question 1: Abdominal swelling in a man who drinks alcohol
Mr Penjor, aged 43 years, started noticing his abdomen growing larger, with dyspnoea, oliguria, dysgeusia, nausea and GI discomfort. On consultation, he was advised to undergo a blood test and ultrasonography. The blood test revealed abnormal SGOT, SGPT and GGT, and hypernatraemia. Ultrasound revealed distended hepatic veins, fibrous hepatocytes and reduced liver size with mild necrosis of the parenchymal liver cells, along with abundant fluid collection in the peritoneal cavity. He was strictly advised to abstain from alcohol and continue the prescribed medications. His height is 5 ft 8 in and he weighs 75 kg.

3. Plan and calculate a day''s menu for him. (5 marks)', 'Calculation: height 5 ft 8 in = 172.7 cm. Weight 75 kg includes ascites; estimated dry weight about 65 kg (BMI about 21.8). Energy = 35 x 65 ≈ 2250 kcal/day. Protein = 1.2-1.5 x 65 = 78-98 g → about 85-90 g/day. Sodium about 2 g/day (no added salt). Fat about 25-30% of energy.
Early morning (6.30 am): tea with 150 mL milk + 2 plain biscuits - about 170 kcal, 5 g protein.
Breakfast (8.30 am): wheat porridge (40 g broken wheat cooked in 200 mL milk) + 1 boiled egg - about 355 kcal, 16 g protein.
Mid-morning (11 am): 1 banana + 100 g curd - about 160 kcal, 4 g protein.
Lunch (1 pm): rice (75 g raw, about 1½ cups cooked) + dal (30 g raw) + chicken or fish curry (60 g) + 150 g mixed vegetables cooked with 2 tsp oil, no added salt - about 625 kcal, 27 g protein.
Evening (4.30 pm): 200 mL milk + 30 g roasted chana (gram) - about 240 kcal, 12 g protein.
Dinner (7.30 pm): 2 chapatis (60 g atta) + paneer or egg curry (50 g paneer, 1 tsp oil) + vegetable dish - about 430 kcal, 17 g protein.
Late-evening snack (9.30 pm): 2 slices bread with jam or a small bowl of rice porridge + 100 mL milk - about 250 kcal, 6 g protein.
Total about 2230 kcal and 87 g protein. Cook without added salt (use lemon, garlic, ginger, coriander for taste); no pickles, salted dried meat, instant noodles, cheese-heavy ema datshi or packaged snacks; no alcohol.', null, '[{"point": "Calculation stated: height 172.7 cm; dry weight about 65 kg; energy 35 kcal/kg ≈ 2250 kcal; protein 1.2-1.5 g/kg ≈ 80-95 g; sodium about 2 g", "marks": 2}, {"point": "6 small meals including a late-evening snack, with portions and local foods (rice, roti, dal, egg, chicken/ fish, milk/ curd, vegetables, fruit), low salt", "marks": 2}, {"point": "Totals add up to the targets (about 2200-2300 kcal and 85-90 g protein); no alcohol, no added salt/ pickles", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nutri2019-case1', 3, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'C1Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C1Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question 1: Abdominal swelling in a man who drinks alcohol
Mr Penjor, aged 43 years, started noticing his abdomen growing larger, with dyspnoea, oliguria, dysgeusia, nausea and GI discomfort. On consultation, he was advised to undergo a blood test and ultrasonography. The blood test revealed abnormal SGOT, SGPT and GGT, and hypernatraemia. Ultrasound revealed distended hepatic veins, fibrous hepatocytes and reduced liver size with mild necrosis of the parenchymal liver cells, along with abundant fluid collection in the peritoneal cavity. He was strictly advised to abstain from alcohol and continue the prescribed medications. His height is 5 ft 8 in and he weighs 75 kg.

4. What micronutrient deficiencies would you expect to find on assessing him? (1 marks)', 'Alcoholic cirrhosis commonly causes deficiencies of thiamine (B1), folate, pyridoxine (B6), niacin and other B vitamins; zinc (which also explains his dysgeusia - altered taste), magnesium and phosphate; and fat-soluble vitamins A, D, E and K (poor intake, malabsorption and poor liver storage - vitamin K deficiency raises the bleeding risk).', null, '[{"point": "Any two or more: thiamine (B1), folate, pyridoxine (B6), B12, niacin; zinc, magnesium; fat-soluble vitamins A, D, E, K (with alcohol and liver disease)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nutri2019-case1', 4, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'C1Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C1Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'C1Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question 1: Abdominal swelling in a man who drinks alcohol
Mr Penjor, aged 43 years, started noticing his abdomen growing larger, with dyspnoea, oliguria, dysgeusia, nausea and GI discomfort. On consultation, he was advised to undergo a blood test and ultrasonography. The blood test revealed abnormal SGOT, SGPT and GGT, and hypernatraemia. Ultrasound revealed distended hepatic veins, fibrous hepatocytes and reduced liver size with mild necrosis of the parenchymal liver cells, along with abundant fluid collection in the peritoneal cavity. He was strictly advised to abstain from alcohol and continue the prescribed medications. His height is 5 ft 8 in and he weighs 75 kg.

5. What instructions will you give him during counselling? (3 marks)', '1. Stop alcohol completely and permanently - it is the single most important step; involve his family and seek help (counselling, support groups) if needed. 2. Eat 5-6 small meals a day and a snack at bedtime; do not skip meals; eat enough protein (egg, dal, milk, curd, fish, chicken) - protein should not be cut down. 3. Follow a low-salt diet: no salt at the table, very little in cooking; avoid pickles, salted dried meat and fish, instant noodles, chips, packaged and processed foods. 4. Take medicines (diuretics, vitamins) exactly as prescribed; avoid painkillers such as NSAIDs and unprescribed herbal medicines. 5. Weigh himself daily (sudden gain = fluid) and report increasing swelling, breathlessness, confusion or drowsiness, black stools or vomiting blood, or fever. 6. Practise food and water hygiene; keep follow-up appointments for blood tests.', null, '[{"point": "Complete abstinence from alcohol (ara, beer, whisky) for life; seek support; explain why", "marks": 1}, {"point": "Low-salt diet: no added salt, avoid pickles, dried salted meat, processed/ packaged foods; do not restrict protein; small frequent meals and a bedtime snack; adequate energy", "marks": 1}, {"point": "Take medicines (diuretics) as prescribed; weigh daily/ watch abdominal girth; avoid NSAIDs and unprescribed herbal medicines; food hygiene; report confusion, black stools, vomiting blood, fever; regular follow-up", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nutri2019-case1', 5, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'C1Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C1Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C1Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question 1: Abdominal swelling in a man who drinks alcohol
Mr Penjor, aged 43 years, started noticing his abdomen growing larger, with dyspnoea, oliguria, dysgeusia, nausea and GI discomfort. On consultation, he was advised to undergo a blood test and ultrasonography. The blood test revealed abnormal SGOT, SGPT and GGT, and hypernatraemia. Ultrasound revealed distended hepatic veins, fibrous hepatocytes and reduced liver size with mild necrosis of the parenchymal liver cells, along with abundant fluid collection in the peritoneal cavity. He was strictly advised to abstain from alcohol and continue the prescribed medications. His height is 5 ft 8 in and he weighs 75 kg.

6. Explain the pathogenesis of hypertension, and the causes and types of hypertension. (10 marks)', 'Hypertension is a sustained rise in arterial blood pressure to 140/90 mmHg or more (WHO/ISH; the 2017 ACC/AHA guideline uses 130/80). Blood pressure = cardiac output x total peripheral resistance, so hypertension results from a rise in either.
Pathogenesis: (1) Sympathetic nervous system overactivity (stress, obesity) raises heart rate, cardiac output and vasoconstriction. (2) Renin-angiotensin-aldosterone system - angiotensin II constricts arterioles and stimulates aldosterone, which retains sodium and water and expands blood volume. (3) Kidney and sodium - impaired renal sodium excretion and salt sensitivity: high salt intake increases blood volume and pressure (pressure natriuresis is reset). (4) Endothelial dysfunction - less nitric oxide and more endothelin and other vasoconstrictors. (5) Vascular remodelling and arterial stiffness - thickening of arteriole walls and stiff large arteries (with age) keep resistance high. (6) Insulin resistance and obesity - hyperinsulinaemia increases sodium retention and sympathetic activity. (7) Genetic factors interacting with environment (salt, alcohol, weight).
Types: Primary (essential) hypertension - about 90-95% of cases; no single identifiable cause, multifactorial. Secondary hypertension - about 5-10%, due to an identifiable cause. Other descriptions: by severity (stage 1 140-159/90-99, stage 2 160+/100+ mmHg); isolated systolic hypertension (older people); white-coat and masked hypertension; resistant hypertension; malignant/ accelerated hypertension and hypertensive emergency; hypertension in pregnancy (gestational hypertension, pre-eclampsia).
Causes and risk factors: Primary - increasing age, family history, high salt and low potassium intake (e.g. salty suja, dried meat, pickles), overweight and obesity, harmful alcohol use, physical inactivity, smoking, chronic stress and unhealthy diet. Secondary - renal parenchymal disease (chronic kidney disease, glomerulonephritis), renovascular disease (renal artery stenosis), endocrine causes (primary aldosteronism/ Conn''s syndrome, phaeochromocytoma, Cushing''s syndrome, hyper- and hypothyroidism, hyperparathyroidism), coarctation of the aorta, obstructive sleep apnoea, pregnancy, and drugs (oral contraceptives, corticosteroids, NSAIDs, decongestants).', null, '[{"point": "Definition: sustained BP >= 140/90 mmHg (or >= 130/80 by ACC/AHA 2017); BP = cardiac output x peripheral resistance", "marks": 1}, {"point": "Pathogenesis: increased cardiac output and/ or peripheral resistance via sympathetic overactivity, RAAS (angiotensin II vasoconstriction, aldosterone sodium/ water retention), renal sodium retention/ salt sensitivity, endothelial dysfunction (low nitric oxide, endothelin), vascular remodelling/ arterial stiffness, insulin resistance/ obesity, genetic factors", "marks": 4}, {"point": "Types: primary (essential) about 90-95% - no single cause, multifactorial; secondary about 5-10%; also by severity (stage 1/ 2), isolated systolic, white-coat/ masked, resistant, malignant (hypertensive emergency), pregnancy-induced", "marks": 2}, {"point": "Causes/ risk factors: primary - age, family history, high salt, low potassium, obesity, alcohol, physical inactivity, stress, smoking; secondary - renal parenchymal disease, renal artery stenosis, primary aldosteronism, phaeochromocytoma, Cushing''s, thyroid disease, coarctation of aorta, sleep apnoea, drugs (oral contraceptives, steroids, NSAIDs), pregnancy", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nutri2019-case1', 6, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'C1Q6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C1Q6' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question 2: Tube feeding after major burns
A 39-year-old woman from a low-income family has 60% burns. Her height is 5 ft 2 in and her weight is 50 kg. She is unable to eat orally, and Ryles tube (RT, nasogastric) feeding has been suggested.

1. Plan the diet with calculations and give the nutritional advice you would offer. (10 marks)', 'Assessment: 39-year-old woman, height 5 ft 2 in = 157.5 cm, weight 50 kg (BMI 20.2, normal), 60% TBSA burns - severe hypermetabolic state with very high energy and protein needs; cannot eat, so Ryles tube feeding is used; low income, so a home-made (blenderised) feed is needed.
Energy (Curreri formula): 25 kcal x body weight + 40 kcal x %TBSA = (25 x 50) + (40 x 60) = 1250 + 2400 = 3650 kcal. Because Curreri overestimates large burns, TBSA is usually capped at 50%: 1250 + 2000 = 3250 kcal. Target about 3000-3250 kcal/day (adjust by weight and indirect calorimetry if available).
Protein: 1.5-2.0 g/kg = 75-100 g → about 100-115 g/day (about 15-20% of energy), to limit muscle loss and help wound healing.
Fat: about 25-30% of energy; carbohydrate: the rest (about 55-60%), not more than about 5 mg/kg/min glucose.
Micronutrients: vitamin C (about 500 mg-1 g/day), zinc, vitamin A and a multivitamin-mineral supplement for wound healing.
Fluids: burn resuscitation fluids (e.g. Parkland) are given IV by the medical team; the feed plus water flushes supplies about 2.5-3 L/day afterwards.
Low-cost blenderised RT feed for one day (all cooked, blended and strained):
- Whole milk 1500 mL - about 1000 kcal, 48 g protein
- Skimmed milk powder 50 g - about 180 kcal, 17 g protein
- Eggs 4 (cooked, blended) - about 300 kcal, 24 g protein
- Rice or wheat flour 150 g (cooked as thin gruel) - about 525 kcal, 11 g protein
- Dal (lentils) 60 g, cooked and blended - about 210 kcal, 14 g protein
- Sugar 60 g - about 240 kcal
- Vegetable oil 40 g - about 360 kcal
- Bananas 2, mashed - about 200 kcal, 2 g protein
Total about 3000 kcal and 116 g protein in about 2.4-2.5 L.
Feeding plan: start early (within 24 hours of the burn); begin with small volumes (about 100 mL every 2-3 hours) and increase over 2-3 days to 8 feeds of about 300 mL every 2-3 hours by day and night; give by gravity or syringe slowly; keep the head of the bed raised 30-45° during and for 30-60 minutes after feeds; flush the tube with 30-50 mL boiled cooled water before and after each feed and medicine.
Advice: prepare each feed freshly with boiled water and clean utensils, strain to prevent tube blockage, store in a clean covered container and discard leftovers after a few hours (or refrigerate up to 24 hours); check tolerance (vomiting, distension, diarrhoea); monitor weight twice weekly, intake charts, wound healing, blood glucose, electrolytes and albumin; give the vitamin and mineral supplements; move to oral high-energy, high-protein foods as soon as she can swallow safely; teach the family to prepare the feed at low cost using milk, eggs, flour and dal.', null, '[{"point": "Energy calculation, e.g. Curreri: 25 kcal x 50 kg + 40 kcal x %TBSA (capped at 50%) = 1250 + 2000 = 3250 kcal (or 1250 + 2400 = 3650 uncapped; Toronto/ indirect calorimetry where available) - target about 3000-3250 kcal", "marks": 2}, {"point": "Protein 1.5-2 g/kg = 75-100 g (20-25% of energy); fat about 20-30%; carbohydrate the rest; fluids per burn resuscitation plus feed volume; micronutrients (vitamin C, zinc, vitamin A, multivitamin)", "marks": 2}, {"point": "Low-cost blenderised RT feed from local foods (milk, milk powder, eggs, rice/ wheat flour, dal, sugar, oil, banana) with amounts and totals matching the targets", "marks": 3}, {"point": "Feeding plan: start early (within 24 h), small volumes and increase (e.g. 8 feeds of 250-300 mL every 2-3 h), head raised 30-45°, flush tube, hygiene, freshly prepared, strain", "marks": 2}, {"point": "Advice/ monitoring: weight, intake, wound healing, glucose, electrolytes, tolerance (diarrhoea, residuals); advise family on preparation and hygiene; move to oral diet when possible", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nutri2019-case2', 1, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question 2: Tube feeding after major burns
A 39-year-old woman from a low-income family has 60% burns. Her height is 5 ft 2 in and her weight is 50 kg. She is unable to eat orally, and Ryles tube (RT, nasogastric) feeding has been suggested.

2. Explain the glycolysis pathway and write a note on its significance. (7 marks)', 'Glycolysis (Embden-Meyerhof pathway) is the breakdown of one glucose to two pyruvate (aerobic conditions) or two lactate (anaerobic conditions). It occurs in the cytosol of all cells.
Steps:
1. Glucose + ATP -> glucose-6-phosphate (hexokinase; glucokinase in liver) - irreversible.
2. Glucose-6-phosphate -> fructose-6-phosphate (phosphohexose isomerase).
3. Fructose-6-phosphate + ATP -> fructose-1,6-bisphosphate (phosphofructokinase-1) - irreversible, rate-limiting.
4. Fructose-1,6-bisphosphate -> dihydroxyacetone phosphate + glyceraldehyde-3-phosphate (aldolase).
5. DHAP -> glyceraldehyde-3-phosphate (triose phosphate isomerase); so 2 G3P go on.
6. G3P + NAD+ + Pi -> 1,3-bisphosphoglycerate + NADH (glyceraldehyde-3-phosphate dehydrogenase).
7. 1,3-BPG + ADP -> 3-phosphoglycerate + ATP (phosphoglycerate kinase; substrate-level phosphorylation).
8. 3-phosphoglycerate -> 2-phosphoglycerate (phosphoglycerate mutase).
9. 2-phosphoglycerate -> phosphoenolpyruvate + water (enolase; inhibited by fluoride).
10. PEP + ADP -> pyruvate + ATP (pyruvate kinase) - irreversible.
Under anaerobic conditions pyruvate is reduced to lactate by lactate dehydrogenase, regenerating NAD+. Under aerobic conditions pyruvate enters mitochondria (pyruvate dehydrogenase -> acetyl-CoA -> TCA cycle).
Energy: 2 ATP used and 4 ATP made - net 2 ATP per glucose anaerobically; aerobically the 2 NADH add about 3-5 ATP via shuttles (about 5-7 ATP to pyruvate; about 30-32 ATP for complete oxidation).
Regulation: the three irreversible enzymes - hexokinase/glucokinase, PFK-1 (activated by AMP and fructose-2,6-bisphosphate, inhibited by ATP and citrate) and pyruvate kinase; insulin stimulates and glucagon inhibits glycolysis in the liver.
Significance: (1) the only source of ATP for red blood cells (no mitochondria) and important for the lens, cornea, renal medulla and exercising muscle; (2) provides energy quickly and without oxygen (hypoxia, sprinting); (3) supplies intermediates for other pathways - DHAP to glycerol-3-phosphate for fat synthesis, 2,3-bisphosphoglycerate in red cells (oxygen release from haemoglobin), pyruvate for alanine and acetyl-CoA; (4) prepares glucose for complete oxidation in the TCA cycle; (5) clinical - lactic acidosis in shock or hypoxia, haemolytic anaemia in pyruvate kinase deficiency, high glycolysis in cancer cells (Warburg effect), fluoride used in blood glucose tubes to stop glycolysis.', null, '[{"point": "Definition: oxidation of glucose to pyruvate (aerobic) or lactate (anaerobic) in the cytosol of all cells (Embden-Meyerhof pathway)", "marks": 1}, {"point": "Preparatory (energy investment) steps: glucose -> G6P (hexokinase/ glucokinase, ATP) -> F6P (phosphohexose isomerase) -> F1,6-BP (PFK-1, ATP, rate-limiting) -> DHAP + G3P (aldolase); triose phosphate isomerase", "marks": 2}, {"point": "Pay-off steps: G3P -> 1,3-BPG (G3P dehydrogenase, NADH) -> 3-PG (phosphoglycerate kinase, ATP) -> 2-PG (mutase) -> PEP (enolase) -> pyruvate (pyruvate kinase, ATP); pyruvate -> lactate (LDH) without oxygen", "marks": 2}, {"point": "Energy and regulation: net 2 ATP (anaerobic) / about 7-8 ATP aerobic with NADH shuttle (to pyruvate); irreversible steps hexokinase, PFK-1, pyruvate kinase; insulin stimulates", "marks": 1}, {"point": "Significance: only ATP source for RBCs, energy in hypoxia/ exercising muscle; provides intermediates (glycerol-3-P for fat, 2,3-BPG in RBC, amino acids); links to TCA cycle; Pasteur effect; clinical - lactic acidosis, pyruvate kinase deficiency, cancer cells (Warburg), fluoride inhibits enolase", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 7,
    756, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nutri2019-case2', 2, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 4.0, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question 2: Tube feeding after major burns
A 39-year-old woman from a low-income family has 60% burns. Her height is 5 ft 2 in and her weight is 50 kg. She is unable to eat orally, and Ryles tube (RT, nasogastric) feeding has been suggested.

3. Discuss the hormones secreted by the adrenal cortex with respect to: (i) their actions and functions; (ii) the regulation of their synthesis; (iii) disorders associated with adrenal cortex hormones. (8 marks)', '(i) Actions and functions - the adrenal cortex has three zones making three groups of steroid hormones:
- Zona glomerulosa - mineralocorticoids, mainly aldosterone: acts on the distal tubule and collecting duct to retain sodium and water and excrete potassium and hydrogen ions, so it maintains blood volume, blood pressure and electrolyte balance.
- Zona fasciculata - glucocorticoids, mainly cortisol: raises blood glucose (gluconeogenesis, reduced peripheral glucose uptake), increases protein breakdown in muscle and lipolysis (with fat redistribution to the trunk and face), anti-inflammatory and immunosuppressive effects, helps the body cope with stress, has permissive effects on catecholamines and glucagon, and affects bone (reduced formation), mood and kidney water excretion.
- Zona reticularis - adrenal androgens (DHEA, DHEA-S, androstenedione): weak androgens converted in tissues; important for pubic and axillary hair and libido in women, and a source of oestrogen after menopause.
(ii) Regulation of synthesis - all are made from cholesterol (transported into mitochondria by StAR protein; side-chain cleavage to pregnenolone, then hydroxylases). Cortisol: hypothalamic CRH stimulates pituitary ACTH, which stimulates cortisol; cortisol inhibits CRH and ACTH by negative feedback; secretion follows a diurnal rhythm (highest in the early morning) and rises with physical and emotional stress, hypoglycaemia and infection. Aldosterone: mainly the renin-angiotensin system (low blood volume/ pressure or low sodium -> renin -> angiotensin II -> aldosterone) and high plasma potassium; ACTH has only a minor effect. Adrenal androgens: stimulated by ACTH (no direct feedback by androgens).
(iii) Disorders - Cushing''s syndrome (excess cortisol: from steroid drugs, pituitary adenoma (Cushing''s disease), adrenal tumour or ectopic ACTH - moon face, central obesity, striae, hypertension, diabetes, osteoporosis); Addison''s disease (primary adrenal insufficiency, e.g. autoimmune or TB - weakness, weight loss, hypotension, hyperpigmentation, hyponatraemia, hyperkalaemia, hypoglycaemia; adrenal crisis); secondary adrenal insufficiency (pituitary disease or sudden withdrawal of long-term steroids); Conn''s syndrome (primary hyperaldosteronism - hypertension, hypokalaemia); congenital adrenal hyperplasia (usually 21-hydroxylase deficiency - low cortisol and aldosterone, excess androgens - ambiguous genitalia in girls, early virilisation, salt-wasting crises); androgen-secreting adrenal tumours (virilism, hirsutism).', null, '[{"point": "(i) Zones/ hormones and actions: zona glomerulosa - mineralocorticoids (aldosterone: Na and water retention, K and H excretion, BP); zona fasciculata - glucocorticoids (cortisol: gluconeogenesis, raises blood glucose, protein catabolism, lipolysis/ fat redistribution, anti-inflammatory, immunosuppressive, stress response, permissive); zona reticularis - androgens (DHEA, androstenedione: pubic/ axillary hair, libido)", "marks": 3}, {"point": "(ii) Regulation: all made from cholesterol (StAR, side-chain cleavage); cortisol by hypothalamus CRH -> pituitary ACTH -> cortisol with negative feedback, diurnal rhythm, stress; aldosterone by renin-angiotensin II, high plasma K+ (ACTH minor); adrenal androgens by ACTH", "marks": 2}, {"point": "(iii) Disorders: Cushing''s syndrome (excess cortisol), Addison''s disease (primary adrenal insufficiency), Conn''s syndrome (primary hyperaldosteronism), congenital adrenal hyperplasia (21-hydroxylase deficiency - virilisation, salt wasting), adrenal virilism/ tumours, secondary adrenal insufficiency (steroid withdrawal)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 8,
    864, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nutri2019-case2', 3, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.0, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is a MODIFIABLE risk factor for type 2 diabetes?', null, 'Physical inactivity (like unhealthy diet and obesity) can be changed; age, family history and ethnicity cannot.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2019, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Ethnic background', false, 1), ('B', 'Family history of diabetes', false, 2), ('C', 'Increasing age', false, 3), ('D', 'Physical inactivity', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The limiting amino acid in most cereal grains such as rice and wheat is', null, 'Cereals are low in lysine; pulses are low in methionine, so cereal-pulse mixtures (rice and dal) complement each other.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2019, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Leucine', false, 1), ('B', 'Lysine', true, 2), ('C', 'Methionine', false, 3), ('D', 'Tryptophan only in rice', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Current ESPEN guidance for adults with liver cirrhosis recommends a daily protein intake of about', null, 'ESPEN (2019): 1.2-1.5 g protein/kg/day; protein should not be restricted, even in hepatic encephalopathy.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2019, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '3.0 g/kg body weight', false, 1), ('B', '1.2-1.5 g/kg body weight', true, 2), ('C', '0.8 g/kg body weight', false, 3), ('D', '0.5 g/kg body weight', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which biochemical finding is characteristic of kwashiorkor?', null, 'Kwashiorkor shows marked hypoalbuminaemia, which contributes to the oedema.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2019, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'N4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Raised blood glucose', false, 1), ('B', 'Raised serum cholesterol', false, 2), ('C', 'Low serum albumin', true, 3), ('D', 'Raised serum albumin', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which enzyme converts succinate to fumarate in the citric acid (TCA) cycle?', null, 'Succinate dehydrogenase (FAD-linked, also complex II of the respiratory chain) oxidises succinate to fumarate.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2019, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'N5', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Fumarase', false, 1), ('B', 'Malate dehydrogenase', false, 2), ('C', 'Succinate dehydrogenase', true, 3), ('D', 'Aconitase', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N5';
commit;
