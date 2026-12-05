-- ME Paper III (Technical, Food Science): BCSE 2010, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'food-science', 'Food Science' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'food-science') is null then raise exception 'unknown specialisation food-science'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In which of the following groups are all foods produced using fermentation?', null, 'Cheese (lactic acid bacteria, moulds), yoghurt (S. thermophilus and L. bulgaricus) and salami (lactic acid bacteria) are all fermented; jam, honey and fresh milk are not.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Food Science", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'M1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Cheese, jam, pickles', false, 1), ('B', 'Honey, salami, pickles', false, 2), ('C', 'Jam, honey, milk', false, 3), ('D', 'Cheese, yoghurt, salami', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '____________ is the most heat-resistant enzyme.', null, 'Peroxidase is the most heat-stable common enzyme of vegetables; its inactivation is used as the indicator of adequate blanching.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Food Science", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'M2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Lipoxygenase', false, 1), ('B', 'Catalase', false, 2), ('C', 'Peroxidase', true, 3), ('D', 'None of the above', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which enzyme is responsible for softening of fruits and vegetables?', null, 'Polygalacturonase breaks down the pectin chains of the cell wall (middle lamella), the main cause of softening during ripening; pectin esterase only de-esterifies pectin to prepare it, and lipoxygenase acts on fats.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Food Science", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'M3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Pectin esterase', false, 1), ('B', 'Polygalacturonase', true, 2), ('C', 'Lipoxygenase', false, 3), ('D', 'All of the above', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which statement is correct?', null, 'All three ranges are correct: Bi < 0.1 negligible internal resistance; Bi > 40 negligible surface resistance; 0.1-40 finite internal and surface resistance (Singh and Heldman).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Food Science", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'M5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'There is negligible internal resistance to heat transfer if the Biot number is less than 0.1', false, 1), ('B', 'There is finite internal and external resistance to heat transfer if the Biot number is between 0.1 and 40', false, 2), ('C', 'There is negligible surface resistance to heat transfer if the Biot number is greater than 40', false, 3), ('D', 'All of the above', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following characteristics are essential when a food is to be used by soldiers on active duty?', null, 'Field rations must be light to carry and keep for a long time without refrigeration; high fibre is not a requirement.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Food Science", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'M7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Biodegradable packaging and energy-dense', false, 1), ('B', 'Low-cost and easily transportable', false, 2), ('C', 'High in energy and dietary fibre', false, 3), ('D', 'Light weight and shelf-stable', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is the principal carbohydrate storage product in animals?', null, 'Animals store carbohydrate as glycogen in liver and muscle; plants store starch.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Food Science", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'M8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Starch', false, 1), ('B', 'Cellulose', false, 2), ('C', 'Glycogen', true, 3), ('D', 'Protein', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is the purpose of the nutrition panel on a food label?', null, 'The nutrition information panel tells consumers the amounts of energy and nutrients per serving and per 100 g.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Food Science", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'M9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'To inform consumers of the nutritional content', true, 1), ('B', 'To show the additives included', false, 2), ('C', 'To inform consumers of nutrient functions in the body', false, 3), ('D', 'To show the quantity of ingredients in the product', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '___________ is the sugar that is a product of starch hydrolysis.', null, 'Amylases break starch down to maltose (a disaccharide of two glucose units) and dextrins.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Food Science", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'M10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Sucrose', false, 1), ('B', 'Lactose', false, 2), ('C', 'Maltose', true, 3), ('D', 'Fructose', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A food that has 10 g fat, 20 g carbohydrates and 10 g protein has ____________ calories.', null, 'Fat 10 g x 9 = 90 kcal; carbohydrate 20 g x 4 = 80 kcal; protein 10 g x 4 = 40 kcal; total 210 kcal.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Food Science", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'M11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M11' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '210', true, 1), ('B', '480', false, 2), ('C', '330', false, 3), ('D', '380', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The enzyme present in saliva is _____________', null, 'Saliva contains salivary amylase (ptyalin), which starts starch digestion in the mouth; pepsin is in the stomach.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Food Science", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'M13', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M13' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Papain', false, 1), ('B', 'Amylase', true, 2), ('C', 'Lactase', false, 3), ('D', 'Pepsin', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is the role of an oxygen scavenger sachet in active packaging?', null, 'Oxygen scavengers (e.g. iron powder) absorb oxygen, a gas that causes rancidity, discolouration and mould growth and so shortens shelf life.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Food Science", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'M14', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M14' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'To absorb moisture, thus preventing mould growth', false, 1), ('B', 'To replace nitrogen content, thus preventing flavour changes', false, 2), ('C', 'To absorb undesirable gases that reduce product shelf life', true, 3), ('D', 'To add carbon dioxide that extends product shelf life', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Food manufacturers have responded to concerns about environmental issues by increasing the use of which of the following?', null, 'Biodegradable and recyclable packaging reduces waste and pollution, a direct response to environmental concerns.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Food Science", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'M16', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M16' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Organic fertiliser', false, 1), ('B', 'Biodegradable packaging', true, 2), ('C', 'Fresh ingredients', false, 3), ('D', 'Food additives', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Each of the following is an essential nutrient except', null, 'Glucose can be made by the body (from glycogen, amino acids, glycerol), so it is not essential; vitamin B12, calcium and the amino acid methionine must come from the diet.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Food Science", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'M17', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M17' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Glucose', true, 1), ('B', 'Calcium', false, 2), ('C', 'Vitamin B12', false, 3), ('D', 'Methionine', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The starter culture consisting of a mixture of Streptococcus thermophilus and Lactobacillus bulgaricus is used for making', null, 'S. thermophilus and L. delbrueckii subsp. bulgaricus are the classic yoghurt starter, growing together and producing lactic acid and flavour (acetaldehyde).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Food Science", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'M18', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M18' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Yoghurt', true, 1), ('B', 'Sauerkraut', false, 2), ('C', 'All of the above', false, 3), ('D', 'Dry sausage', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '____________ is a thin layer of unstable forms of cocoa fat that crystallise at the surface of a coating to produce dullness or white specks.', null, 'Fat bloom is a greyish-white film of unstable cocoa butter crystals on the surface of chocolate or coatings, caused by poor tempering or temperature changes.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Food Science", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'M19', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M19' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Enrobing', false, 1), ('B', 'Entrainment', false, 2), ('C', 'None of the above', false, 3), ('D', 'Bloom', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following aspects of food processing would be similar in both the domestic and the industrial setting?', null, 'Storage conditions (e.g. refrigeration, dry storage) and processing techniques (mixing, baking, boiling) follow the same principles at home and in industry; equipment and distribution differ greatly.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Food Science", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'M20', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M20' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Processing techniques and distribution', false, 1), ('B', 'Storage conditions and processing techniques', true, 2), ('C', 'Equipment and storage conditions', false, 3), ('D', 'Equipment and distribution', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M20';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Several major brands of beer are _________ rather than pasteurised to better preserve the flavour and aroma of the original product.', null, 'Sterile (membrane) filtration removes yeasts and bacteria without heat, so the fresh flavour and aroma are kept.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Food Science", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'M21', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M21' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Filtered', true, 1), ('B', 'Precipitated', false, 2), ('C', 'Centrifuged', false, 3), ('D', 'All of the above', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Of what elements are carbohydrates composed?', null, 'Carbohydrates contain only carbon, hydrogen and oxygen (general formula Cx(H2O)y).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Food Science", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'M22', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M22' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'C, H and N', false, 1), ('B', 'C, H and O', true, 2), ('C', 'C, H, O and N', false, 3), ('D', 'C, H, O and S', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M22';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '__________ is the critical water activity (aw) below which no micro-organism can grow.', null, 'Below about aw 0.6 no micro-organism can grow (the most tolerant xerophilic moulds and osmophilic yeasts stop at about 0.61-0.65).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Food Science", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'M25', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M25' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '0.8', false, 1), ('B', '0.5', false, 2), ('C', 'None of the above', false, 3), ('D', '0.6', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M25';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is an example of a line extension?', null, 'A line extension adds a variation (new flavour, size or form) to an existing product line under the same brand.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Food Science", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'M28', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M28' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'A simulation of an existing food', false, 1), ('B', 'A food manufactured using new technology', false, 2), ('C', 'A genetically modified food', false, 3), ('D', 'A new flavour for an existing food', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M28';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '__________ is a systematic and preventive approach to the safety of foods.', null, 'HACCP (Hazard Analysis and Critical Control Point) is the systematic, preventive approach that identifies hazards and controls them at critical control points.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Food Science", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'M30', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M30' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'GAP', false, 1), ('B', 'QCS', false, 2), ('C', 'HACCP', true, 3), ('D', 'GMP', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M30';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Why is breastfeeding good for babies? (printed for 5 marks; marked out of 4)', 'Breastfeeding is the best way to feed a baby because:
1. Ideal nutrition: breast milk contains the right amounts of energy, protein, fat (including the long-chain fatty acids such as DHA needed for brain and eye development), lactose, vitamins and minerals for a baby. Its proteins are easily digested, its iron and zinc are well absorbed, and its composition changes to suit the baby - colostrum in the first days, then mature milk, and foremilk and hindmilk within a feed.
2. Protection against infection: colostrum and breast milk contain antibodies (especially secretory IgA), lactoferrin, lysozyme, living white cells and the bifidus factor, which encourages friendly Lactobacillus bifidus in the gut. Breastfed babies have fewer diarrhoeal, respiratory and ear infections. Breast milk is clean, free of germs and always at the right temperature, so there is no risk from dirty bottles or unsafe water.
3. Long-term health: breastfed children have lower risks of allergies, obesity and type 2 diabetes later in life, and better development.
4. Bonding and convenience: breastfeeding builds a close bond between mother and baby, costs nothing and is always available. WHO recommends exclusive breastfeeding for the first six months, then continued breastfeeding with complementary foods up to two years or beyond.', null, '[{"point": "Ideal nutrition: right amounts of energy, protein, fat (including long-chain fatty acids such as DHA), lactose, vitamins and minerals, easily digested and absorbed; changes to meet the baby''s needs (colostrum, foremilk/ hindmilk)", "marks": 1.5}, {"point": "Protection: colostrum and milk contain antibodies (secretory IgA), lactoferrin, lysozyme, white cells and bifidus factor - fewer diarrhoeal, respiratory and ear infections; safe, clean, at the right temperature", "marks": 1.5}, {"point": "Other benefits: lower risk of allergies, obesity and diabetes later; better development; bonding between mother and baby; free and always available (exclusive for 6 months, WHO)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Food Science", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'S1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'S1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 2.5, 1 from me_q where key = 'S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Outline the factors that determine microbial growth in food. (printed for 5 marks; marked out of 4)', 'Microbial growth in food depends on two main groups of factors.
1. Intrinsic factors (properties of the food itself):
- pH: most bacteria grow best near neutral pH (6.5-7.5); acid foods (below pH 4.6) mainly support yeasts, moulds and acid-tolerant bacteria.
- Water activity (available moisture): most bacteria need aw above about 0.91, yeasts about 0.88 and moulds about 0.80; drying, salting and sugaring lower aw.
- Oxidation-reduction (redox) potential: aerobes need a high Eh, anaerobes such as Clostridium a low Eh.
- Nutrient content: water, energy sources (sugars, starch), nitrogen sources (proteins, amino acids), vitamins and minerals.
- Natural antimicrobial constituents (e.g. lysozyme in egg white, essential oils in spices, lactoferrin in milk) and biological structures (egg shell, fruit skin, seed coat) that protect the food.
2. Extrinsic factors (the storage environment):
- Temperature: psychrophiles, mesophiles and thermophiles grow at different ranges; the danger zone is about 5-60 C.
- Relative humidity of storage: high humidity lets the surface of dry foods pick up moisture and spoil.
- Gases in the atmosphere: oxygen favours aerobes; carbon dioxide (as in modified atmosphere packaging) slows many spoilage organisms.
- Time: the longer the storage, the more growth.
Implicit factors (the kinds and numbers of micro-organisms present and their interactions) and processing (heating, smoking, preservatives) also affect growth.', null, '[{"point": "Intrinsic factors (properties of the food): pH/ acidity, water activity (moisture), oxidation-reduction potential, nutrient content, natural antimicrobial substances and biological structures (skins, shells)", "marks": 2}, {"point": "Extrinsic factors (storage environment): temperature, relative humidity, gases of the atmosphere (O2, CO2), time; implicit factors (the microbes present, their numbers and interactions) and processing factors may be added", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Food Science", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'S2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'S2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 2.5, 1 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on food emulsions.

a) What is an emulsion? (1 mark)', 'a) An emulsion is a stable dispersion of small droplets of one liquid (the dispersed phase) in another liquid with which it does not mix (the continuous phase), for example oil and water.', null, '[{"point": "Emulsion: a dispersion of droplets of one liquid in another liquid with which it does not mix (immiscible), e.g. oil and water", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Food Science", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-foodsci2010-s3', 1, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'S3a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'S3a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S3a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on food emulsions.

b) State the type of emulsion found in milk, butter and mayonnaise, and explain how an emulsifier keeps an emulsion stable. (3 marks)', 'b) Types: milk is an oil-in-water emulsion (fat globules in the watery serum); butter is a water-in-oil emulsion (water droplets in fat); mayonnaise is an oil-in-water emulsion (up to about 80% oil as droplets in vinegar and egg yolk).
How an emulsifier works: an emulsifier such as lecithin (from egg yolk or soya), mono- and diglycerides or certain proteins has a hydrophilic (water-loving) head and a lipophilic (fat-loving) tail. Its molecules gather at the surface of the droplets, with each end in the liquid it likes. This lowers the interfacial tension, so the droplets are easier to form when mixing, and builds a protective film (and sometimes an electric charge) around each droplet, so the droplets repel each other and do not join together (coalesce) and separate. Stabilisers such as gums thicken the continuous phase and slow the droplets'' movement.', null, '[{"point": "Milk - oil-in-water; butter - water-in-oil; mayonnaise - oil-in-water (1.5). Emulsifier (e.g. lecithin of egg yolk, mono- and diglycerides) has a water-loving (hydrophilic) and a fat-loving (lipophilic) part; it gathers at the oil-water interface, lowers the interfacial tension and forms a film around the droplets that stops them joining (coalescing) (1.5)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Food Science", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-foodsci2010-s3', 2, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'S3b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'S3b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S3b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S3b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S3b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
Cupcakes are small cakes which are often decorated and are a popular treat for people of all ages. A recipe for the cakes:
Cupcakes: 110 grams plain flour; 1/2 teaspoon baking powder; 65 grams butter; 65 grams caster sugar; 1/2 teaspoon vanilla essence; 1 egg; 60 ml milk.
1. Preheat the oven to 200 C. 2. Place paper cases into the cupcake tin. 3. Sift the flour and baking powder. 4. Cream the butter and sugar. 5. Mix in the vanilla essence. 6. Add the egg gradually; mix well. 7. Fold in the flour and milk alternately, about 1/3 at a time. 8. Spoon the mixture into the paper cases. 9. Bake in the preheated oven for 12 to 15 minutes. 10. Turn onto a wire rack to cool.
Butter, egg and plain flour are all key ingredients in the preparation of the cupcakes. The creaming of the butter and sugar and the baking of the cakes are two of the complex processes involved in making them. During baking, the mixture changes colour and the cakes brown. Decorated cupcakes have become a popular product sold at community and farmers'' markets.

1. For each of the following ingredients, identify the natural food component in the ingredient and explain one main function of that component in the preparation of the cupcakes: (i) butter (7 marks); (ii) egg (7 marks); (iii) plain flour (7 marks). (21 marks)', '(i) Butter - natural food component: fat (milk fat, about 80% of butter). Function: during creaming the solid fat traps tiny air bubbles (aeration), which expand in the oven and give the cake its light, even texture. The fat also coats the flour particles and limits gluten development (shortening), so the crumb is tender, and it adds flavour, colour and moistness that improves keeping quality.
(ii) Egg - natural food component: protein (mainly albumins such as ovalbumin in the white; the yolk also contains fat and the emulsifier lecithin). Function: the egg proteins coagulate (set) when heated, at about 60-70 C, forming part of the structure of the cake together with the starch and gluten. The lecithin in the yolk also acts as an emulsifier, holding the fat and the water of the batter together when the egg is added gradually, and the beaten egg helps hold air.
(iii) Plain flour - natural food components: starch (about 70%) and protein (gluten-forming proteins). Function: in the oven the starch granules absorb water from the milk and egg and gelatinise, setting into the soft, firm crumb of the cake. The gluten proteins form a stretchy network that holds the gas from the baking powder and the air from creaming, giving the cake its shape and volume. (Either component with a correct function is accepted.)', null, '[{"point": "(i) Butter: fat (milk fat, about 80%) - traps air during creaming (aeration, light texture); also shortens (coats gluten - tender crumb), adds flavour and keeps the cake moist", "marks": 7}, {"point": "(ii) Egg: protein (albumin/ ovalbumin; also lecithin in yolk) - coagulates on heating to set the structure; also traps air (foam) and emulsifies the fat (lecithin)", "marks": 7}, {"point": "(iii) Plain flour: starch (and protein - gluten) - starch gelatinises on heating with the liquid and sets the crumb structure; gluten forms a network that holds the gas and gives structure", "marks": 7}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 21,
    2268, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Food Science", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-foodsci2010-case1', 1, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 13.0, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.0, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.0, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
Cupcakes are small cakes which are often decorated and are a popular treat for people of all ages. A recipe for the cakes:
Cupcakes: 110 grams plain flour; 1/2 teaspoon baking powder; 65 grams butter; 65 grams caster sugar; 1/2 teaspoon vanilla essence; 1 egg; 60 ml milk.
1. Preheat the oven to 200 C. 2. Place paper cases into the cupcake tin. 3. Sift the flour and baking powder. 4. Cream the butter and sugar. 5. Mix in the vanilla essence. 6. Add the egg gradually; mix well. 7. Fold in the flour and milk alternately, about 1/3 at a time. 8. Spoon the mixture into the paper cases. 9. Bake in the preheated oven for 12 to 15 minutes. 10. Turn onto a wire rack to cool.
Butter, egg and plain flour are all key ingredients in the preparation of the cupcakes. The creaming of the butter and sugar and the baking of the cakes are two of the complex processes involved in making them. During baking, the mixture changes colour and the cakes brown. Decorated cupcakes have become a popular product sold at community and farmers'' markets.

2. Select one of the two complex processes (creaming of the butter and sugar, or baking of the cakes): (i) name the process you have selected (3 marks); (ii) outline two important steps which are necessary to maximise the quality of the cupcakes in that process (6 marks). (9 marks)', '(i) Selected process: creaming of the butter and sugar (either process is accepted).
(ii) Two important steps for quality in creaming:
1. Use butter that is soft, at room temperature (about 18-21 C) but not melted, with fine caster sugar. The sharp edges of the small sugar crystals cut into the plastic fat and trap air; melted butter cannot hold air, and coarse sugar gives fewer, larger bubbles.
2. Beat the butter and sugar long enough, until the mixture is pale, light and fluffy and has increased in volume, then add the egg a little at a time with beating, so that the emulsion does not curdle and the trapped air is kept.
(For baking: preheat the oven to the correct temperature (200 C) before the cakes go in, so the batter sets quickly with good rise; fill the cases evenly about two-thirds full and bake in the centre of the oven for the correct time, without opening the door in the first minutes, testing that the cakes spring back or a skewer comes out clean.)', null, '[{"point": "(i) Process named: creaming OR baking", "marks": 3}, {"point": "(ii) Two correct steps, 3 marks each, e.g. creaming: butter at room temperature (soft, not melted); fine caster sugar; beat until light, pale and fluffy (enough air); add egg gradually to stop curdling. Baking: preheat the oven to the correct temperature (200 C); fill cases evenly (about two-thirds); place in the centre; do not open the door early; correct time (12-15 min), test with skewer/ spring-back", "marks": 6}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 9,
    972, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Food Science", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-foodsci2010-case1', 2, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.5, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
Cupcakes are small cakes which are often decorated and are a popular treat for people of all ages. A recipe for the cakes:
Cupcakes: 110 grams plain flour; 1/2 teaspoon baking powder; 65 grams butter; 65 grams caster sugar; 1/2 teaspoon vanilla essence; 1 egg; 60 ml milk.
1. Preheat the oven to 200 C. 2. Place paper cases into the cupcake tin. 3. Sift the flour and baking powder. 4. Cream the butter and sugar. 5. Mix in the vanilla essence. 6. Add the egg gradually; mix well. 7. Fold in the flour and milk alternately, about 1/3 at a time. 8. Spoon the mixture into the paper cases. 9. Bake in the preheated oven for 12 to 15 minutes. 10. Turn onto a wire rack to cool.
Butter, egg and plain flour are all key ingredients in the preparation of the cupcakes. The creaming of the butter and sugar and the baking of the cakes are two of the complex processes involved in making them. During baking, the mixture changes colour and the cakes brown. Decorated cupcakes have become a popular product sold at community and farmers'' markets.

3. Browning of the cakes: (i) name one process which can cause the cakes to brown (5 marks); (ii) outline how this process browns the cakes (5 marks). (10 marks)', '(i) The Maillard reaction (a non-enzymic browning reaction). Caramelisation of the sugar also contributes.
(ii) In the hot oven the surface of the cake dries and reaches temperatures above about 140 C. There, reducing sugars (glucose, lactose from the milk, and sugars formed from sucrose) react with the free amino groups of amino acids and proteins from the egg, milk and flour. A long series of reactions (condensation, Amadori rearrangement, breakdown and polymerisation) produces brown pigments called melanoidins and many flavour and aroma compounds, giving the golden-brown colour and baked flavour of the crust. The inside of the cake stays moist and below 100 C, so it does not brown.
(Caramelisation: when sugar itself is heated to high temperature (above about 160 C for sucrose) it breaks down and its products polymerise into brown caramel pigments with a typical caramel flavour; no protein is needed.)', null, '[{"point": "(i) Maillard reaction (non-enzymic browning) - or caramelisation (dextrinisation also accepted)", "marks": 5}, {"point": "(ii) Maillard: on heating (above about 140 C at the surface) reducing sugars react with amino acids/ proteins (from egg, milk, flour) -> series of reactions -> brown melanoidin pigments and flavour compounds; dry hot surface favours it. Caramelisation: sugar (sucrose) heated to high temperature breaks down and polymerises into brown caramel compounds and flavours", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Food Science", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-foodsci2010-case1', 3, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'C1Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C1Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
Cupcakes are small cakes which are often decorated and are a popular treat for people of all ages. A recipe for the cakes:
Cupcakes: 110 grams plain flour; 1/2 teaspoon baking powder; 65 grams butter; 65 grams caster sugar; 1/2 teaspoon vanilla essence; 1 egg; 60 ml milk.
1. Preheat the oven to 200 C. 2. Place paper cases into the cupcake tin. 3. Sift the flour and baking powder. 4. Cream the butter and sugar. 5. Mix in the vanilla essence. 6. Add the egg gradually; mix well. 7. Fold in the flour and milk alternately, about 1/3 at a time. 8. Spoon the mixture into the paper cases. 9. Bake in the preheated oven for 12 to 15 minutes. 10. Turn onto a wire rack to cool.
Butter, egg and plain flour are all key ingredients in the preparation of the cupcakes. The creaming of the butter and sugar and the baking of the cakes are two of the complex processes involved in making them. During baking, the mixture changes colour and the cakes brown. Decorated cupcakes have become a popular product sold at community and farmers'' markets.

4. Identify the food manufacturing (production) system which would be used by a cake stall owner to produce the cakes for sale at a community or farmers'' market. (5 marks)', 'The cake stall owner would use batch production (small-scale batch production): a fixed number of cupcakes (for example several dozen of one flavour) is made at one time, following the same recipe, using the same equipment, and then the next batch (another flavour or decoration) is made. (One-off or job production is used for special custom orders, such as a single decorated cake for a wedding; continuous and mass production are used only in large factories.)', null, '[{"point": "Batch production (small-scale batch production) - a set quantity of one product made at a time with the same recipe and equipment; job/ one-off production accepted for custom orders", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Food Science", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-foodsci2010-case1', 4, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'C1Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C1Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
Cupcakes are small cakes which are often decorated and are a popular treat for people of all ages. A recipe for the cakes:
Cupcakes: 110 grams plain flour; 1/2 teaspoon baking powder; 65 grams butter; 65 grams caster sugar; 1/2 teaspoon vanilla essence; 1 egg; 60 ml milk.
1. Preheat the oven to 200 C. 2. Place paper cases into the cupcake tin. 3. Sift the flour and baking powder. 4. Cream the butter and sugar. 5. Mix in the vanilla essence. 6. Add the egg gradually; mix well. 7. Fold in the flour and milk alternately, about 1/3 at a time. 8. Spoon the mixture into the paper cases. 9. Bake in the preheated oven for 12 to 15 minutes. 10. Turn onto a wire rack to cool.
Butter, egg and plain flour are all key ingredients in the preparation of the cupcakes. The creaming of the butter and sugar and the baking of the cakes are two of the complex processes involved in making them. During baking, the mixture changes colour and the cakes brown. Decorated cupcakes have become a popular product sold at community and farmers'' markets.

5. Outline two features of this food manufacturing system which make it a suitable system to produce the cupcakes for a community or farmers'' market. (5 marks)', '1. Flexibility: in batch production the owner can change the flavour, icing or decoration from one batch to the next, so the stall can offer a variety of cupcakes and respond to customer demand, seasons and special occasions.
2. Small quantities and low cost: only the number of cakes the owner expects to sell at the market is made, so the cakes are fresh and little is wasted, and the process needs only small-scale equipment (mixer, ovens, trays) and one or a few workers, so set-up costs are low.
(Also accepted: every cake in a batch is made with the same recipe and method, so quality and size are consistent; the handmade, decorated look is valued by market customers.)', null, '[{"point": "Two features explained, 2.5 each: small, controlled quantities matched to expected sales (little waste, fresh); flexibility - change flavour/ decoration between batches to meet demand; low capital cost - domestic/ small equipment, few workers; consistent quality within a batch (same recipe); handmade, individual appearance valued at markets", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Food Science", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-foodsci2010-case1', 5, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'C1Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C1Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
A blend of sorghum syrup is to be produced by mixing pure sorghum syrup with corn syrup and semi-syrup to produce 100 kg of blended product. Properties of the three syrups are shown in the table below. All percentages are by mass.
Component: % water, % sugar, % flavour, kg
Sorghum syrup (S): 23.0, 75.5, 1.5, ?
Corn syrup (C): 20.0, 80.0, 0.0, ?
Semi-syrup (P): 40.0, 59.0, 1.0, ?
Desired blend: 24.0, 75.0, 1.0, 100.00

1. Determine the mass of: (i) sorghum syrup S (20 marks); (ii) corn syrup C (10 marks); (iii) semi-syrup P (10 marks). (40 marks)', 'Basis: 100 kg of blend. Unknowns S, C and P (kg).
Total mass balance: S + C + P = 100 ... (1)
Water balance: 0.230S + 0.200C + 0.400P = 0.24 x 100 = 24 ... (2)
Flavour balance: 0.015S + 0.000C + 0.010P = 0.01 x 100 = 1 ... (3)
(The sugar balance, 0.755S + 0.800C + 0.590P = 75, is not independent, because the percentages of each stream add up to 100; it is used as a check.)
From (3): 1.5S + P = 100, so P = 100 - 1.5S.
From (1): C = 100 - S - P = 100 - S - 100 + 1.5S = 0.5S.
Substitute in (2) (multiplied by 100): 23S + 20(0.5S) + 40(100 - 1.5S) = 2400
23S + 10S + 4000 - 60S = 2400
-27S = -1600, so S = 59.26 kg.
(i) Sorghum syrup S = 59.26 kg.
(ii) Corn syrup C = 0.5 x 59.26 = 29.63 kg.
(iii) Semi-syrup P = 100 - 1.5 x 59.26 = 11.11 kg.
Check: total 59.26 + 29.63 + 11.11 = 100.00 kg; water 13.63 + 5.93 + 4.44 = 24.0 kg; flavour 0.89 + 0 + 0.11 = 1.00 kg; sugar 44.74 + 23.70 + 6.56 = 75.0 kg. All match the desired blend.', null, '[{"point": "(i) Balances set up: total S + C + P = 100; water 0.23S + 0.20C + 0.40P = 24; flavour 0.015S + 0.01P = 1 (sugar balance dependent/ used as check) (10); solved: P = 100 - 1.5S, C = 0.5S, 23S + 10S + 4000 - 60S = 2400 -> S = 59.26 kg (10)", "marks": 20}, {"point": "(ii) C = 100 - S - P = 0.5S = 29.63 kg", "marks": 10}, {"point": "(iii) P = 100 - 1.5S = 11.11 kg; check sugar: 0.755 x 59.26 + 0.80 x 29.63 + 0.59 x 11.11 = 44.74 + 23.70 + 6.56 = 75.0 kg (75%)", "marks": 10}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 40,
    4320, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Food Science", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-foodsci2010-case2', 1, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 24.0, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 10.0, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 6.0, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
A blend of sorghum syrup is to be produced by mixing pure sorghum syrup with corn syrup and semi-syrup to produce 100 kg of blended product. Properties of the three syrups are shown in the table below. All percentages are by mass.
Component: % water, % sugar, % flavour, kg
Sorghum syrup (S): 23.0, 75.5, 1.5, ?
Corn syrup (C): 20.0, 80.0, 0.0, ?
Semi-syrup (P): 40.0, 59.0, 1.0, ?
Desired blend: 24.0, 75.0, 1.0, 100.00

2. If the corn syrup in the above problem contains 1.1% flavour, the solution of the mass balance equations gives a negative value for at least one ingredient. What does this indicate about achieving the desired flavour level in the blend? (10 marks)', 'With 1.1% flavour in the corn syrup the flavour balance becomes 0.015S + 0.011C + 0.010P = 1, i.e. 1.5S + 1.1C + P = 100. Subtracting the total balance S + C + P = 100 gives 0.5S + 0.1C = 0, so C = -5S. The only answer without a negative mass is S = C = 0 and P = 100 kg, but then the blend would contain 40% water instead of 24%, so the water balance fails; solving all the equations together therefore gives a negative mass for at least one syrup.
This indicates that the desired flavour level cannot be achieved: all three ingredients would contain 1.0% flavour or more (1.5%, 1.1% and 1.0%), and a blend can never have a lower concentration of a component than the lowest of its ingredients - it can reach exactly 1.0% only if it is made entirely of the 1.0% semi-syrup, which does not meet the water and sugar specifications. A negative mass in a mass balance means that the ingredient would have to be taken out of the mixture, which is physically impossible: the specification is infeasible with these raw materials.
To make the product, the processor must either accept a higher flavour level (relax the specification) or use a different ingredient with less than 1% flavour, such as a flavour-free corn syrup or a sugar solution, to dilute the flavour.', null, '[{"point": "Working/ reason: flavour balance becomes 1.5S + 1.1C + P = 100; with S + C + P = 100 this gives 0.5S + 0.1C = 0 (C = -5S): a non-negative solution needs S = C = 0 (only P), which fails the water balance (40% not 24%) (4)", "marks": 4}, {"point": "Meaning: the desired blend (1.0% flavour together with 24% water and 75% sugar) is physically impossible with these three ingredients - every ingredient then has at least 1.0% flavour, two of them more, so the blend cannot be brought down to 1.0%; a negative mass means an ingredient would have to be removed (3)", "marks": 3}, {"point": "What to do: change the specification (accept a higher flavour level) or use another ingredient with less than 1% flavour (e.g. a flavour-free syrup/ sugar solution, or a flavour-stripped syrup) (3)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Food Science", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-foodsci2010-case2', 2, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The F0 value of a thermal process is the equivalent heating time in minutes at', null, 'F0 is the sterilising value expressed as minutes at the reference temperature 121.1 C (250 F) with z = 10 C, the value used for Clostridium botulinum spores.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2010, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '121.1 C, for micro-organisms with a z value of 18 C', false, 1), ('B', '72 C, for micro-organisms with a z value of 8 C', false, 2), ('C', '121.1 C, for micro-organisms with a z value of 10 C', true, 3), ('D', '100 C, for micro-organisms with a z value of 10 C', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which micro-organism is the main target of the heat process for low-acid canned foods, because its spores survive mild heating and its toxin is deadly?', null, 'Low-acid canned foods (pH above 4.6) are processed to destroy C. botulinum spores (the 12D botulinum cook); the others are killed by much milder heat.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2010, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Clostridium botulinum', true, 1), ('B', 'Penicillium expansum', false, 2), ('C', 'Lactobacillus plantarum', false, 3), ('D', 'Saccharomyces cerevisiae', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Weak-acid preservatives such as benzoic acid and sorbic acid are most effective', null, 'Only the undissociated acid passes through the microbial cell membrane; the lower the pH, the larger the undissociated fraction, so these preservatives work best in acid foods.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2010, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Equally at every pH', false, 1), ('B', 'In acid foods (low pH), where more of the acid is undissociated', true, 2), ('C', 'Only in frozen foods', false, 3), ('D', 'In alkaline foods (high pH), where more of the acid is dissociated', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is the main function of pectin added to jam?', null, 'Pectin forms a gel network with sugar (about 65% soluble solids) and acid (pH about 3), which gives jam its set.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2010, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'N4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'To give the jam its colour', false, 1), ('B', 'To form a gel and give the jam its set', true, 2), ('C', 'To increase the acidity of the jam', false, 3), ('D', 'To sweeten the jam', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The enzyme lactase breaks lactose down into', null, 'Lactase (beta-galactosidase) hydrolyses lactose, the milk sugar, into glucose and galactose; sucrose gives glucose and fructose, maltose two glucose.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2010, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'N5', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Glucose and galactose', true, 1), ('B', 'Glucose and fructose', false, 2), ('C', 'Two molecules of glucose', false, 3), ('D', 'Galactose and fructose', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The compound that makes the eyes water when onions are cut is', null, 'Cutting releases the enzyme alliinase; its products are converted by lachrymatory-factor synthase into the volatile syn-propanethial-S-oxide, which irritates the eyes. Allicin is formed in garlic, capsaicin is the hot compound of chilli.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2010, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'N6', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Capsaicin', false, 1), ('B', 'Allicin', false, 2), ('C', 'Syn-propanethial-S-oxide', true, 3), ('D', 'Solanine', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N6';
commit;
