-- ME Paper III (Technical, Food & Nutrition): BCSE 2010, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'food-nutrition', 'Food & Nutrition' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'food-and-nutrition') is null then raise exception 'unknown specialisation food-and-nutrition'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Tick the odd one:', null, 'Glucose is a monosaccharide; sucrose, lactose and maltose are disaccharides.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-nutrition'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food & Nutrition): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Food and Nutrition", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-and-nutrition'), null)
  returning id
)
insert into me_q select 'M1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Glucose', true, 1), ('B', 'Lactose', false, 2), ('C', 'Maltose', false, 3), ('D', 'Sucrose', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Absorption is maximum in the small intestine because of ___________.', null, 'The small intestine is long, its folds, villi and microvilli give a huge surface area, and its lining is thin with a rich blood and lymph supply.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-nutrition'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food & Nutrition): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Food and Nutrition", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-and-nutrition'), null)
  returning id
)
insert into me_q select 'M2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'all the above', true, 1), ('B', 'its length', false, 2), ('C', 'the presence of villi', false, 3), ('D', 'its thin walls', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Bile juice is _______________.', null, 'Bile is alkaline (about pH 7.5-8) because of bicarbonate; with pancreatic juice it neutralises acid chyme from the stomach.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-nutrition'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food & Nutrition): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Food and Nutrition", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-and-nutrition'), null)
  returning id
)
insert into me_q select 'M3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'acidic', false, 1), ('B', 'neutral', false, 2), ('C', 'near acidic', false, 3), ('D', 'alkaline', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Photosynthesis is _______________.', null, 'Photosynthesis builds glucose from carbon dioxide and water using light energy - an energy-storing, anabolic process.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-nutrition'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food & Nutrition): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Food and Nutrition", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-and-nutrition'), null)
  returning id
)
insert into me_q select 'M5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'an energy releasing reaction', false, 1), ('B', 'none of the above', false, 2), ('C', 'a catabolic reaction', false, 3), ('D', 'an anabolic reaction', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The part of the digestive system where no digestion takes place is ______________.', null, 'The oesophagus only carries food to the stomach by peristalsis; it secretes mucus but no digestive enzymes.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-nutrition'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food & Nutrition): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Food and Nutrition", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-and-nutrition'), null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'mouth', false, 1), ('B', 'stomach', false, 2), ('C', 'oesophagus', true, 3), ('D', 'ileum', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '_________ is the body’s primary source of energy', null, 'Glucose is the main fuel used by body cells, and the brain and red blood cells depend on it; glycogen is the storage form.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-nutrition'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food & Nutrition): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Food and Nutrition", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-and-nutrition'), null)
  returning id
)
insert into me_q select 'M7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Glucose', true, 1), ('B', 'Galactose', false, 2), ('C', 'Glycogen', false, 3), ('D', 'Fructose', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Salivary gland secretes ptyalin which acts on:', null, 'Ptyalin (salivary alpha-amylase) starts the digestion of starch into maltose and dextrins.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-nutrition'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food & Nutrition): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Food and Nutrition", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-and-nutrition'), null)
  returning id
)
insert into me_q select 'M8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Nucleic acids', false, 1), ('B', 'Protein', false, 2), ('C', 'Starch', true, 3), ('D', 'Fat', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Under US FDA labelling rules, if a product is said to be "Sugar Free" it contains how much sugar?', null, 'Under US FDA rules ''sugar free'' means less than 0.5 g of sugars per labelled serving (Codex: not more than 0.5 g per 100 g or 100 ml).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-nutrition'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food & Nutrition): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Food and Nutrition", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-and-nutrition'), null)
  returning id
)
insert into me_q select 'M9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'none.', false, 1), ('B', 'less than 10.0 grams.', false, 2), ('C', 'less than 0.5 grams of sugar per serving.', true, 3), ('D', 'no more than 40 kcal per serving.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A person is said to be overweight if his/her Body Mass Index (BMI) is above:-', null, 'WHO classes adults with BMI 25 or more as overweight and 30 or more as obese.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-nutrition'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food & Nutrition): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Food and Nutrition", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-and-nutrition'), null)
  returning id
)
insert into me_q select 'M11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M11' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '18 kg/m2', false, 1), ('B', '35 kg/m2', false, 2), ('C', '30 kg/m2', false, 3), ('D', '25 kg/m2', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'World Health Organization recommends exclusive breastfeeding for a duration of:', null, 'WHO recommends exclusive breastfeeding for the first six months, then complementary foods with continued breastfeeding up to two years or beyond.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-nutrition'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food & Nutrition): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Food and Nutrition", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-and-nutrition'), null)
  returning id
)
insert into me_q select 'M12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M12' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Twelve months', false, 1), ('B', 'Four months', false, 2), ('C', 'Four to six months', false, 3), ('D', 'Six months', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Another name for Vitamin- C is', null, 'Vitamin C is ascorbic acid; niacin is B3, riboflavin B2, thiamine B1.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-nutrition'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food & Nutrition): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Food and Nutrition", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-and-nutrition'), null)
  returning id
)
insert into me_q select 'M13', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M13' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Riboflavin', false, 1), ('B', 'Ascorbic Acid', true, 2), ('C', 'Thiamine', false, 3), ('D', 'Niacin', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Beriberi is a deficiency of which vitamin:', null, 'Beriberi is caused by thiamine (vitamin B1) deficiency, common where polished rice is the staple.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-nutrition'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food & Nutrition): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Food and Nutrition", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-and-nutrition'), null)
  returning id
)
insert into me_q select 'M14', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M14' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Vitamin C', false, 1), ('B', 'Vitamin B12', false, 2), ('C', 'Vitamin D', false, 3), ('D', 'Vitamin B1', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'One gram of carbohydrate is equal to………. of energy.', null, 'Carbohydrate and protein give about 4 kcal per gram, fat 9 kcal and alcohol 7 kcal.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-nutrition'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food & Nutrition): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Food and Nutrition", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-and-nutrition'), null)
  returning id
)
insert into me_q select 'M15', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M15' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '6 kcals', false, 1), ('B', '9 kcals', false, 2), ('C', '4 kcals', true, 3), ('D', '3 kcals', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Drinking tea is to be avoided after an oral administration of:-', null, 'Tannins (polyphenols) in tea bind non-haem iron and reduce its absorption, so tea is avoided for about an hour around iron tablets.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-nutrition'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food & Nutrition): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Food and Nutrition", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-and-nutrition'), null)
  returning id
)
insert into me_q select 'M16', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M16' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Paracetamol tablets', false, 1), ('B', 'Iron tablets', true, 2), ('C', 'Vitamin A capsule', false, 3), ('D', 'Calcium tablets', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'During the regular growth monitoring programme in a health centre, which of the following indicator is used to monitor the child’s nutritional well being', null, 'Growth monitoring in clinics plots weight-for-age on the growth chart at each visit to see whether the child is gaining weight.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-nutrition'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food & Nutrition): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Food and Nutrition", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-and-nutrition'), null)
  returning id
)
insert into me_q select 'M18', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M18' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Weight for age', true, 1), ('B', 'Height for weight', false, 2), ('C', 'BMI for age', false, 3), ('D', 'Height for age', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Clinical signs for Iodine deficiency disorders is:', null, 'Goitre (an enlarged thyroid) is the clinical sign; urinary iodine and household salt iodine are biochemical and programme indicators.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-nutrition'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food & Nutrition): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Food and Nutrition", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-and-nutrition'), null)
  returning id
)
insert into me_q select 'M19', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M19' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Iodine content in salt at household level', false, 1), ('B', 'Urinary iodine content', false, 2), ('C', 'Goiter', true, 3), ('D', 'Serum TSH level', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'World Health Organization defines low birth weight as a child with less than:', null, 'WHO defines low birth weight as a birth weight below 2500 g.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-nutrition'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food & Nutrition): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Food and Nutrition", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-and-nutrition'), null)
  returning id
)
insert into me_q select 'M20', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M20' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Less than 3000 grams at birth', false, 1), ('B', 'Less than 2500grams at birth', true, 2), ('C', 'Less than 1500grams at birth', false, 3), ('D', 'Less than 1000 grams at birth', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M20';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Main dietary cause of high blood cholesterol level is', null, 'Saturated fats (and trans fats) raise blood LDL cholesterol more than dietary cholesterol does; unsaturated fats lower it.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-nutrition'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food & Nutrition): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Food and Nutrition", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-and-nutrition'), null)
  returning id
)
insert into me_q select 'M21', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M21' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Polyunsaturated fat', false, 1), ('B', 'Saturated fat', true, 2), ('C', 'Unsaturated fat', false, 3), ('D', 'Dietary fibre', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Table sugar that you use every day to make tea is actually:', null, 'Table sugar is sucrose, a disaccharide of glucose and fructose, made from sugar cane or sugar beet.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-nutrition'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food & Nutrition): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Food and Nutrition", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-and-nutrition'), null)
  returning id
)
insert into me_q select 'M25', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M25' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Lactose', false, 1), ('B', 'Maltose', false, 2), ('C', 'Sucrose', true, 3), ('D', 'Fructose', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M25';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Hardest substance in the body is:-', null, 'Tooth enamel, about 96% mineral (hydroxyapatite), is the hardest substance in the body.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-nutrition'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food & Nutrition): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Food and Nutrition", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-and-nutrition'), null)
  returning id
)
insert into me_q select 'M26', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M26' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Hip bone', false, 1), ('B', 'Enamel', true, 2), ('C', 'Dentine', false, 3), ('D', 'Cement', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M26';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Total fat intake should be:-', null, 'The acceptable range for adults is about 20-35% of energy from fat (US Institute of Medicine); WHO advises total fat no more than 30%.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-nutrition'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food & Nutrition): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Food and Nutrition", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-and-nutrition'), null)
  returning id
)
insert into me_q select 'M28', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M28' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '20-35% of total calories', true, 1), ('B', '45 – 65% of total calories', false, 2), ('C', '30-45% of total calories', false, 3), ('D', '10 – 25% of total calories', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M28';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Every day, you must have been watching CNN news channel. What does CNN stand for?', null, 'CNN is the Cable News Network, a US television news channel founded in 1980.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-nutrition'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food & Nutrition): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Food and Nutrition", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-and-nutrition'), null)
  returning id
)
insert into me_q select 'M30', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M30' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Corporation News Network', false, 1), ('B', 'Cable News Network', true, 2), ('C', 'Channel News Network', false, 3), ('D', 'Commercial News Network', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M30';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Suppose a good friend of yours comes to you for career counselling. Of the following three options, which one would you advise and why? (a) BSc (Nutrition); (b) BSc (Dietetics); (c) BSc (Home Science).', 'Any well-argued advice earns marks; one example:
First I would explain the three courses. BSc Nutrition studies the science of food, nutrients and their role in health, with community and public health nutrition, food science and research - it prepares for work in nutrition programmes, surveys, policy, research and food industry. BSc Dietetics applies nutrition to individuals in health and disease - medical nutrition therapy, therapeutic diets for diabetes, kidney and heart disease, hospital food services and counselling - and usually leads, with an internship, to registration as a dietitian. BSc Home Science is broad: food and nutrition, textiles, child development, family resource management and extension education - good for teaching and extension, but less specialised.
My advice: if my friend is interested in health care and working with patients, I would advise BSc Dietetics (or Nutrition and Dietetics), because hospitals in Bhutan (national and regional referral hospitals) increasingly need dietitians for non-communicable diseases such as diabetes, hypertension and kidney disease. If my friend prefers programmes, research and policy, I would advise BSc Nutrition, which suits work with the Ministry of Health''s nutrition programmes, the school feeding programme, food safety (BFDA), and agencies such as WFP and UNICEF. Home Science is useful but has fewer specialised jobs in Bhutan. The final choice should match my friend''s interests and strengths, the course''s recognition, and the chance of further study (a master''s degree) later.', null, '[{"point": "Explains each: Nutrition - science of food and nutrients, public health/ community nutrition, research, programmes; Dietetics - applying nutrition to individuals'' health and disease (therapeutic diets, hospitals, clinical practice; often leads to registered dietitian); Home Science - broad (food, textiles, child development, family resource management, extension)", "marks": 2}, {"point": "Clear advice with reasons linked to the friend''s interests/ strengths and job market (e.g. in Bhutan - MoH nutrition programmes, hospitals (dietitians), schools/ school feeding, agriculture/ food safety (BFDA), NGOs/ UN agencies; few home science posts)", "marks": 2}, {"point": "Mentions further study/ licensing, personal suitability; balanced, well-argued answer", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-nutrition'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food & Nutrition): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Food and Nutrition", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-and-nutrition'), null)
  returning id
)
insert into me_q select 'S1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'S1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Explain the following.

a) 24-hour dietary recall (2.5 marks)', 'a) 24-hour dietary recall: a dietary assessment method in which a trained interviewer asks the person to recall everything eaten and drunk during the previous 24 hours (or the previous day), meal by meal - the time, the food, how it was prepared and how much, using household measures, food models or pictures. The nutrient intake is then calculated from food composition tables. It is quick, cheap, needs no literacy and does not alter the diet, and is good for estimating the average intake of a group. Its limits: it depends on memory, one day may not be typical (repeated recalls on different days are needed for an individual''s usual intake), portion sizes are hard to estimate and people tend to under-report.', null, '[{"point": "Interview method: respondent recalls all foods and drinks consumed in the previous 24 hours (time, amounts using household measures/ models, preparation); nutrient intake calculated with food composition tables", "marks": 1.5}, {"point": "Advantages: quick, cheap, low burden, does not change diet, good for group means; limits: memory, one day not usual intake (repeat recalls), portion estimation errors, under-reporting", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-nutrition'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food & Nutrition): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Food and Nutrition", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-foodnut2010-s2', 1, null, null, (select id from public.specialisations where code = 'food-and-nutrition'), null)
  returning id
)
insert into me_q select 'S2a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'S2a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S2a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S2a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S2a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Explain the following.

b) Recommended Daily Allowance (RDA) (2.5 marks)', 'b) Recommended Dietary (Daily) Allowance (RDA): the average daily intake of a nutrient that is sufficient to meet the nutrient requirement of nearly all (97-98%) healthy people of a particular age, sex and physiological state (pregnancy, lactation). It is set at the Estimated Average Requirement plus two standard deviations, so it is a generous target. RDAs are used to plan diets and food programmes (such as school meals) and to judge the adequacy of group intakes; an intake below the RDA does not by itself mean an individual is deficient. For energy, the recommendation is the average requirement (not +2 SD), to avoid overweight.', null, '[{"point": "RDA: average daily intake of a nutrient sufficient to meet the requirement of nearly all (97-98%) healthy individuals of a given age, sex and physiological state; set at EAR + 2 SD", "marks": 1.5}, {"point": "Used for planning diets and assessing groups/ food programmes; not for individual diagnosis; examples (ICMR/ US values); energy is given as average requirement", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-nutrition'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food & Nutrition): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Food and Nutrition", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-foodnut2010-s2', 2, null, null, (select id from public.specialisations where code = 'food-and-nutrition'), null)
  returning id
)
insert into me_q select 'S2b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'S2b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S2b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S2b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S2b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Explain the source and importance of the following nutrients.

a) Omega-3 fatty acids (2.5 marks)', 'a) Omega-3 fatty acids - sources: oily fish (salmon, mackerel, sardines, trout, tuna) and fish oils, which supply EPA and DHA; plant sources of alpha-linolenic acid (ALA) - flaxseed (linseed), walnuts, chia seeds, mustard (rapeseed/ canola) and soybean oils, and green leafy vegetables. Importance: ALA is an essential fatty acid that the body cannot make; DHA is a structural part of the brain and retina and is important for the baby''s brain and eye development in pregnancy and infancy; EPA and DHA lower blood triglycerides, reduce inflammation and blood clotting and help regulate heart rhythm, so they lower the risk of heart disease.', null, '[{"point": "Sources: oily fish (salmon, mackerel, sardines, tuna), fish oil (EPA, DHA); plant ALA - flaxseed (linseed), walnuts, mustard/ canola and soybean oil, chia, green leafy vegetables", "marks": 1}, {"point": "Importance: essential fatty acid (ALA); EPA/DHA - brain and retina development (pregnancy, infancy), lower triglycerides, anti-inflammatory, anti-thrombotic, reduce risk of heart disease", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-nutrition'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food & Nutrition): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Food and Nutrition", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-foodnut2010-s3', 1, null, null, (select id from public.specialisations where code = 'food-and-nutrition'), null)
  returning id
)
insert into me_q select 'S3a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'S3a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S3a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S3a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S3a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Explain the source and importance of the following nutrients.

b) Fibre (2.5 marks)', 'b) Fibre (dietary fibre) - sources: whole grains and their bran (red and brown rice, buckwheat, maize, whole wheat, oats), pulses and beans, vegetables, fruits (especially with skins), nuts and seeds. It is soluble (pectins, gums, beta-glucan - oats, pulses, fruits) or insoluble (cellulose, lignin - bran, vegetables). Importance: insoluble fibre adds bulk and prevents constipation, haemorrhoids and diverticular disease; soluble fibre lowers blood cholesterol and slows sugar absorption, helping diabetes control; fibre gives fullness and helps weight control; it is fermented by gut bacteria into short-chain fatty acids that keep the colon healthy and lowers the risk of colorectal cancer. Adults need about 25-30 g a day.', null, '[{"point": "Sources: whole grains (brown/ red rice, buckwheat, maize, wheat bran), pulses/ beans, vegetables, fruits, nuts and seeds; soluble (oats, pulses, fruit pectin) and insoluble (bran, cellulose)", "marks": 1}, {"point": "Importance: prevents constipation, diverticular disease; soluble fibre lowers cholesterol and slows glucose absorption (diabetes control); satiety/ weight control; feeds gut bacteria; lowers colorectal cancer risk; recommended about 25-30 g/day", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-nutrition'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food & Nutrition): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Food and Nutrition", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-foodnut2010-s3', 2, null, null, (select id from public.specialisations where code = 'food-and-nutrition'), null)
  returning id
)
insert into me_q select 'S3b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'S3b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S3b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S3b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S3b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following two questions briefly.

a) Explain the difference in the nutritional value of 100 grams of skim milk and 100 grams of whole milk. (2 marks)', 'a) 100 g of whole milk contains about 3.5-4 g of fat and gives about 60-65 kcal, while 100 g of skim milk contains less than 0.5 g (usually about 0.1-0.2 g) of fat and gives about 35 kcal. Skim milk therefore has fewer calories and much less saturated fat and cholesterol, which suits people with overweight, heart disease or high cholesterol. Protein (about 3.3-3.5 g), lactose, calcium and the water-soluble B vitamins are about the same - slightly higher in skim milk per 100 g. The fat-soluble vitamins A and D are removed with the fat unless the skim milk is fortified; skim milk is not suitable for infants and young children, who need the energy and fat.', null, '[{"point": "Whole milk about 3.5-4% fat, about 60-65 kcal/100 g; skim milk under 0.5% fat (about 0.1-0.2 g), about 35 kcal - fewer calories, less saturated fat and cholesterol", "marks": 1}, {"point": "Protein, lactose, calcium, B vitamins about the same (slightly higher in skim); fat-soluble vitamins A and D removed with fat unless fortified; skim not suitable for young children", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-nutrition'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food & Nutrition): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Food and Nutrition", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-foodnut2010-s4', 1, null, null, (select id from public.specialisations where code = 'food-and-nutrition'), null)
  returning id
)
insert into me_q select 'S4a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'S4a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S4a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S4a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S4a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following two questions briefly.

b) What does UHT stand for? What are the advantages and disadvantages of UHT packaging? (3 marks)', 'b) UHT stands for Ultra High Temperature (or ultra-heat treatment): milk is heated to about 135-150 degrees C for 2-5 seconds, cooled rapidly and filled under aseptic conditions into sterile, multilayer cartons (paper, polyethylene and aluminium foil, e.g. Tetra Pak).
Advantages: the milk is commercially sterile and keeps for about 6-9 months unopened without refrigeration; it is safe, easy to transport and store (useful for remote areas, schools and emergencies), the light- and air-proof packaging protects quality, and there is less spoilage and waste.
Disadvantages: a slightly cooked or caramel flavour and colour; some loss of heat-sensitive vitamins (thiamine, B12, folate, vitamin C) and some protein changes; higher cost for processing and packaging; multilayer cartons are difficult to recycle and add to waste; once opened, the milk must be refrigerated and used within a few days.', null, '[{"point": "UHT = Ultra High Temperature (about 135-150 degrees C for 2-5 seconds), aseptic packaging in multilayer cartons (Tetra Pak)", "marks": 1}, {"point": "Advantages: commercially sterile, long shelf life (6-9 months) without refrigeration, safe, convenient transport/ storage to remote areas, less waste", "marks": 1}, {"point": "Disadvantages: cooked flavour, some loss of heat-sensitive vitamins (B1, B12, C, folate), costlier, multilayer cartons hard to recycle (waste), once opened must be refrigerated", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-nutrition'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food & Nutrition): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Food and Nutrition", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-foodnut2010-s4', 2, null, null, (select id from public.specialisations where code = 'food-and-nutrition'), null)
  returning id
)
insert into me_q select 'S4b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'S4b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S4b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S4b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S4b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'QUESTION 1: Nutrition situation of Bhutan
As a graduate of nutrition you must have referred to the nutrition situation of Bhutan. In this context, answer the following questions.

a. What is the current prevalence of malnutrition in children under five? (10 marks)', 'Answer from the latest national survey available (figures to be updated when a newer survey is published):
1. According to the National Nutrition Survey (NNS) 2015 (Ministry of Health), using the WHO Child Growth Standards (below -2 Z-scores), about 21% of children under five were stunted (low height-for-age - chronic undernutrition), about 7-9% were underweight (low weight-for-age) and about 3-4% were wasted (low weight-for-height - acute undernutrition); about 3% were overweight.
2. Trend: stunting has fallen steadily - from about 35% in the 2008 National Nutrition Survey to about 21% in 2015 - and underweight from about 10% to below 10%. Stunting is still a public health problem (20-30% is ''high'' on the WHO/UNICEF 2018 prevalence thresholds), higher among rural, poorer families and in some dzongkhags, and it starts in the first two years of life.
3. Micronutrient malnutrition (''hidden hunger''): anaemia is still common among young children, adolescent girls and pregnant women; iodine deficiency has been eliminated through iodised salt; vitamin A supplementation continues.
4. Overweight and obesity are rising in children and adults - Bhutan faces a ''double burden'' of malnutrition.', null, '[{"point": "Uses the latest national survey: National Nutrition Survey (NNS) 2015 - stunting about 21%, underweight about 7-9%, wasting about 3-4%, overweight about 3% (WHO Child Growth Standards, Z-score below -2)", "marks": 4}, {"point": "Trend: stunting fell from about 35% (2008 NNS) to about 21% (2015 NNS); underweight about 10% to about 9%; wasting low; regional/ rural-urban differences, higher in poorer/ rural children", "marks": 3}, {"point": "Micronutrient malnutrition: anaemia remains common in young children and women; vitamin A, iodine programmes; emerging overweight - double burden", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-nutrition'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Bhutan prevalence figures from NNS 2015 (newer surveys may exist) and the diet plan are typical values: an expert should check them."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food & Nutrition): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Food and Nutrition", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-foodnut2010-case1', 1, null, null, (select id from public.specialisations where code = 'food-and-nutrition'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'QUESTION 1: Nutrition situation of Bhutan
As a graduate of nutrition you must have referred to the nutrition situation of Bhutan. In this context, answer the following questions.

b. What are the major public health nutritional problems of Bhutan? (5 marks)', 'Major public health nutrition problems:
1. Child undernutrition - stunting (still about one in five children under five), underweight and some wasting; low birth weight; poor infant and young child feeding practices (early introduction of other foods, poor-quality complementary feeding).
2. Micronutrient deficiencies - iron deficiency anaemia in young children, adolescent girls and pregnant women; vitamin A deficiency (controlled by supplementation); thiamine (vitamin B1) deficiency causing beriberi outbreaks in boarding schools and monastic institutions that rely on polished rice; zinc and folate. Iodine deficiency disorders have been controlled by iodised salt.
3. Overweight, obesity and diet-related non-communicable diseases - diabetes, hypertension (very high salt intake from salt, suja and processed foods), heart disease, and alcohol-related liver disease.
4. Food safety and hygiene problems causing diarrhoeal disease, which worsens malnutrition; food insecurity in some remote areas.', null, '[{"point": "Undernutrition in children - stunting (chronic), underweight, wasting; low birth weight; poor infant and young child feeding (exclusive breastfeeding, complementary feeding)", "marks": 2}, {"point": "Micronutrient deficiencies - iron deficiency anaemia (children, women, adolescents), vitamin A, thiamine (beriberi outbreaks in boarding schools/ monasteries), zinc; (iodine controlled)", "marks": 1.5}, {"point": "Overnutrition and diet-related NCDs - overweight/ obesity, diabetes, hypertension (high salt - suja, cheese, ema datshi), alcohol; food safety/ hygiene and diarrhoea", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-nutrition'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Bhutan prevalence figures from NNS 2015 (newer surveys may exist) and the diet plan are typical values: an expert should check them."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food & Nutrition): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Food and Nutrition", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-foodnut2010-case1', 2, null, null, (select id from public.specialisations where code = 'food-and-nutrition'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'QUESTION 1: Nutrition situation of Bhutan
As a graduate of nutrition you must have referred to the nutrition situation of Bhutan. In this context, answer the following questions.

c. What strategies are in place to address these nutritional problems? (10 marks)', 'Strategies in place (Ministry of Health with Education, Agriculture and partners such as UNICEF, WFP and WHO):
1. Maternal, infant and young child nutrition: promotion of early initiation and exclusive breastfeeding for six months and good complementary feeding (IYCF counselling); growth monitoring and promotion at health centres; antenatal care with iron-folic acid supplements; focus on the first 1,000 days; Baby-Friendly Hospital practices and control of breast-milk substitute marketing; support for pregnant and lactating mothers.
2. Micronutrient programmes: universal salt iodisation (since the 1980s) with salt and urinary iodine monitoring; vitamin A supplementation for children; iron-folic acid supplements for pregnant women and weekly iron-folic acid for adolescents in schools; regular deworming of children; micronutrient powders for young children; food fortification - fortified rice in school meals and fortified oil; thiamine supplementation and diet improvement in schools and monastic institutions.
3. School-based programmes: the school feeding programme (taken over by the government from WFP), school agriculture and nutrition education; school health programme.
4. Non-communicable disease prevention: national NCD policy and action plan - salt reduction, healthy diets, physical activity, screening for diabetes and hypertension, community health workers and health promotion campaigns; alcohol control.
5. Food security and policy: the Food and Nutrition Security Policy, food-based dietary guidelines, support to agriculture and kitchen gardens, food safety regulation (BFDA); national nutrition surveys for surveillance; behaviour change communication through media, health workers and religious leaders; multisectoral coordination.', null, '[{"point": "Maternal and child: promotion of exclusive breastfeeding (6 months), IYCF counselling, growth monitoring and promotion, ANC with iron-folic acid, MCH handbook, 1000-day focus, maternal cash incentive/ nutrition supplements; Baby-friendly hospitals, breast milk substitutes regulation", "marks": 3}, {"point": "Micronutrients: universal salt iodisation (since 1980s) and monitoring; vitamin A supplementation for children; iron-folic acid (pregnant women, adolescents - weekly IFA in schools); deworming; micronutrient powders; food fortification (fortified rice in school feeding, fortified oil/ flour); thiamine supplementation in schools/ monasteries", "marks": 3}, {"point": "School feeding programme (WFP to government), school agriculture, nutrition education; food-based dietary guidelines; national food and nutrition security policy; NCD action plan - salt reduction, physical activity, health screening (HealthHelp, community health workers), alcohol policy", "marks": 3}, {"point": "Multisectoral coordination (health, agriculture, education), surveys/ surveillance, IEC/ behaviour change communication, agriculture for food security (kitchen gardens, livestock)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-nutrition'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Bhutan prevalence figures from NNS 2015 (newer surveys may exist) and the diet plan are typical values: an expert should check them."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food & Nutrition): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Food and Nutrition", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-foodnut2010-case1', 3, null, null, (select id from public.specialisations where code = 'food-and-nutrition'), null)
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
  values ('ME', 'passage', 'QUESTION 1: Nutrition situation of Bhutan
As a graduate of nutrition you must have referred to the nutrition situation of Bhutan. In this context, answer the following questions.

d. The Ministry of Health has a project funded by the World Diabetes Foundation (WDF). Suppose you are working for the MoH and posted at Mongar Regional Referral Hospital. You are asked to develop a diet plan for diabetes patients from the eastern region. Present your diet plan and explain it. (25 marks)', 'Diet plan for adults with type 2 diabetes from eastern Bhutan (Mongar Regional Referral Hospital):
1. Assessment first: age, sex, height, weight and BMI, waist, activity (farm work or office), usual diet, medication (oral drugs or insulin), blood glucose/ HbA1c, blood pressure, kidney function and lipids. The plan is individualised; below is a model plan for a moderately active adult of normal weight (about 1,800 kcal) - reduced to about 1,400-1,600 kcal (deficit of about 500 kcal a day) for overweight patients.
2. Nutrient targets: energy about 25-30 kcal/kg ideal body weight; carbohydrate about 50-55% of energy, mainly complex, high-fibre, lower-glycaemic local staples - red rice, maize (kharang), buckwheat (kule), millet, whole wheat - in measured portions; protein 15-20% (pulses/ dal, beans, eggs, fish, chicken, lean meat, low-fat milk, datshi in moderation); fat less than 30%, with less saturated fat (butter, fatty pork and sikam, ghee) and use of vegetable oils in small amounts; fibre 25-40 g a day from vegetables, pulses and whole grains; salt less than 5 g a day (less salt in ema datshi and suja, avoid dried salty meat and instant noodles); no added sugar.
3. Meal pattern: three regular meals and one or two small snacks, at the same times every day and matched to medication, so blood sugar is steady and hypoglycaemia is avoided.
Sample day:
- Early morning: suja or tea without sugar (little butter and salt) or plain tea; or warm water.
- Breakfast (about 7-8 am): kharang (maize grits) or red rice 3/4 cup cooked, or 2 slices of whole-wheat bread/ one buckwheat pancake (khuli) without sugar; one boiled egg; a vegetable dish (e.g. spinach, beans).
- Mid-morning: one medium fruit (orange, guava, apple, pear) or a handful of roasted soybeans/ peanuts.
- Lunch (about 1 pm): red rice 1 cup cooked (about 2/3 of the usual portion), dal 1 bowl, vegetable curry (half the plate vegetables - green leafy vegetables, beans, cabbage, radish, pumpkin leaves), a small piece of fish or chicken or lean meat (30-60 g) or datshi made with less cheese and salt, salad.
- Evening snack: low-fat milk or curd 1 cup, or roasted maize/ soybean, or a fruit.
- Dinner (by 7-8 pm): like lunch but smaller - red rice or buckwheat noodles (puta) 3/4 cup, dal or beans, vegetables, small portion of protein.
Foods to avoid or limit: sugar, honey, jaggery, sweets, biscuits, cakes, sweetened tea and soft drinks, packaged juice, fried snacks (zaw with sugar, chips), white bread and refined flour, large portions of white rice, fatty pork, too much butter and cheese, ara and other alcohol, salty processed foods.
4. Explanation: spreading measured amounts of high-fibre carbohydrate through the day prevents high peaks of blood glucose; using red rice, maize and buckwheat and plenty of vegetables and pulses gives fibre and slows absorption; limiting saturated fat and salt protects against heart disease and hypertension, which are common in diabetes; weight loss of 5-10% in overweight patients improves glucose control; regular meals with medication avoid hypoglycaemia; local, affordable foods make the plan acceptable to eastern Bhutanese families.
5. Supporting advice: at least 150 minutes of brisk activity a week (walking, farm work), stop smoking and chewing doma with sugar, limit alcohol, carry sugar sweets for hypoglycaemia if on insulin or sulfonylurea, check blood glucose and HbA1c regularly, foot care, involve the family who cooks, and follow up at the diabetes clinic for review and counselling.', null, '[{"point": "Assessment and principles: individualise (age, weight/ BMI, activity, medication/ insulin, blood glucose, kidney/ BP); energy to reach/ keep healthy weight (about 25-30 kcal/kg IBW; e.g. 1600-1800 kcal for a moderately active adult, less if overweight)", "marks": 5}, {"point": "Macronutrients: carbohydrate about 50-55% from complex, high-fibre, low-GI local staples (red rice, maize/ kharang, buckwheat, millet, wheat) in controlled portions spread evenly; protein 15-20% (pulses, eggs, fish, lean meat, low-fat milk/ cheese); fat under 30%, less saturated (less butter, fatty pork/ sikam); fibre 25-40 g; salt under 5 g (less suja, ema datshi salt)", "marks": 6}, {"point": "Meal pattern: 3 meals + 1-2 small snacks at regular times, matching medication; sample day''s menu with local foods and portions (e.g. breakfast kharang/ red rice + egg + vegetable; lunch red rice 1 cup + dal + vegetable curry + small meat/ fish; evening snack fruit/ roasted soybean; dinner similar, smaller)", "marks": 6}, {"point": "Foods to avoid/ limit: sugar, sweets, sweetened tea/ suja with sugar, soft drinks, juice, white bread/ biscuits, fried snacks, ara/ alcohol, large rice portions; foods to encourage: green leafy vegetables, beans, local fruits in moderation (guava, orange, apple)", "marks": 4}, {"point": "Explanation and education: why each part (glucose control, weight, heart and kidney protection), hypoglycaemia prevention, physical activity 150 min/week, foot care, monitoring HbA1c, family involvement, culturally acceptable, affordable; follow-up", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-nutrition'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 25,
    2700, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Bhutan prevalence figures from NNS 2015 (newer surveys may exist) and the diet plan are typical values: an expert should check them."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food & Nutrition): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Food and Nutrition", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-foodnut2010-case1', 4, null, null, (select id from public.specialisations where code = 'food-and-nutrition'), null)
  returning id
)
insert into me_q select 'C1Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C1Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 15.0, 1 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 6.0, 2 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 4.0, 3 from me_q where key = 'C1Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'QUESTION II: Anthropometric indices and survey sample size
Answer the following questions on anthropometry and the sample size of nutrition surveys.

a. Anthropometric indices can be expressed in relation to the reference population in two statistical terms. Define: (i) standard deviation from the median (Z-score); (ii) percentage of median. (10 marks)', '(i) Standard deviation from the median (Z-score or SD score): the difference between the child''s measurement and the median value of the reference population for the same age (or length) and sex, divided by the standard deviation of the reference population:
Z-score = (observed value - reference median) / reference standard deviation.
It shows how many standard deviations the child lies above or below the median. Cut-offs (WHO): below -2 Z-scores = moderate (stunting, underweight or wasting), below -3 = severe; above +2 weight-for-height = overweight. Z-scores have the same statistical meaning for every index and age, so they can be compared, and population means and SDs can be calculated; WHO recommends them.
(ii) Percentage of median: the child''s measurement expressed as a percentage of the median value of the reference population for the same age (or length) and sex:
% of median = (observed value / reference median) x 100.
Cut-offs commonly used: weight-for-height 80% or below = moderate wasting, 70% or below = severe; weight-for-age below 60% = severe underweight (Gomez classification used percentages too). It is simple to understand and was used in feeding programmes, but a given percentage does not mean the same degree of deviation for different indices and ages, so it is less exact than the Z-score.', null, '[{"point": "(i) Z-score (SD score): (observed value - median of reference population) / standard deviation of the reference population; expresses how many SDs a child is above or below the median", "marks": 3}, {"point": "(i) Cut-offs: below -2 = moderate malnutrition (stunting/ wasting/ underweight), below -3 = severe; advantages - same meaning across indices and ages, can compute mean and SD of a population, preferred by WHO", "marks": 2}, {"point": "(ii) Percentage of median: (observed value / median of reference) x 100", "marks": 3}, {"point": "(ii) Cut-offs e.g. weight-for-height below 80% (moderate), below 70% (severe); simple, used in feeding programmes; but same % means different SDs for different indices/ ages - less precise", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-nutrition'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Standard survey-methods content: an expert should check it."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food & Nutrition): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Food and Nutrition", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-foodnut2010-case2', 1, null, null, (select id from public.specialisations where code = 'food-and-nutrition'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'QUESTION II: Anthropometric indices and survey sample size
Answer the following questions on anthropometry and the sample size of nutrition surveys.

b. A little boy measures 84 cm in length and weighs 9.9 kg. (The reference median weight for boys of 84 cm is 11.7 kg and the standard deviation of the reference distribution for boys is 0.908.) Calculate the weight-for-length Z-score for this child. (20 marks)', 'Weight-for-length Z-score = (observed weight - reference median weight for that length) / standard deviation of the reference
= (9.9 kg - 11.7 kg) / 0.908
= -1.8 / 0.908
= -1.98 (about -2.0).
Interpretation: the boy''s weight is about 1.98 standard deviations below the median weight of reference boys of the same length. This is just above the -2 SD cut-off, so by the strict definition he is not classed as wasted (moderate wasting is below -2), but he is at the borderline - mildly wasted (between -1 and -2 SD) and at high risk. He needs assessment for illness, counselling of the mother on feeding (energy-dense, frequent meals, continued breastfeeding), and follow-up weighing. (For comparison, percentage of median = 9.9/11.7 x 100 = 84.6%.)', null, '[{"point": "Formula: Z = (observed weight - reference median weight) / reference SD", "marks": 5}, {"point": "Substitution: (9.9 - 11.7) / 0.908 = -1.8 / 0.908", "marks": 5}, {"point": "Result: Z = -1.98 (about -2.0)", "marks": 5}, {"point": "Interpretation: just above the -2 SD cut-off - not (yet) classified as wasted but at the borderline/ mild wasting (between -1 and -2 SD), at risk; needs nutrition counselling and follow-up; (% of median = 9.9/11.7 = 84.6%)", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-nutrition'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Standard survey-methods content: an expert should check it."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food & Nutrition): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Food and Nutrition", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-foodnut2010-case2', 2, null, null, (select id from public.specialisations where code = 'food-and-nutrition'), null)
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 12.0, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.0, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.0, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'QUESTION II: Anthropometric indices and survey sample size
Answer the following questions on anthropometry and the sample size of nutrition surveys.

c. The formula used to calculate the sample size for simple random or systematic sampling is: n = 1.96 squared x p x (1 - p) / d squared x design effect. (i) Explain what ''p'' and ''d'' stand for in this formula and their significance. (ii) What is the design effect? Explain its importance. (iii) What are the normal expected values for ''p'' and ''d''? (20 marks)', 'In the formula n = (1.96)squared x p(1 - p) / d squared x design effect, n is the required sample size and 1.96 is the standard normal value for 95% confidence.
(i) p is the expected (estimated) prevalence or proportion of the indicator in the population - for example the expected prevalence of stunting or anaemia - taken from a previous survey, a similar population or a pilot study. Significance: p(1 - p) is the variance of a proportion; it is greatest when p = 0.5, so the sample needed is largest when the prevalence is near 50% and smaller when it is very low or very high.
d is the desired precision - the absolute margin of error (half the width of the 95% confidence interval) that is acceptable around the estimate, e.g. 0.05 means the true value is expected to lie within +/- 5 percentage points. Significance: n is inversely proportional to d squared, so halving d makes the sample about four times larger; d is chosen to balance precision against cost.
(ii) The design effect (DEFF) is the ratio of the variance of an estimate obtained with a complex (cluster or multistage) sampling design to the variance that a simple random sample of the same size would give. It arises because people in the same cluster (village, household) tend to be similar (intra-cluster correlation). Importance: in cluster surveys the sample from the simple random formula is multiplied by the design effect (often about 1.5-2 for nutrition indicators; 2 is commonly used), otherwise the survey would be too small and the results less precise than planned. For simple random or systematic sampling the design effect is 1.
(iii) Normal expected values: p is taken from the most recent survey of the same indicator; if nothing is known, p = 0.5 (50%) is used because it gives the largest, safest sample. d is usually 0.05 (5%) - often between 0.03 and 0.10; for low prevalences a smaller d (e.g. about half of p) is chosen. With p = 0.5, d = 0.05 and design effect 2: n = 3.8416 x 0.25 / 0.0025 x 2 = about 768, then increased by about 10% for non-response.', null, '[{"point": "1.96 = z value for 95% confidence; n = required sample size", "marks": 2}, {"point": "(i) p = expected (estimated) prevalence of the condition (e.g. stunting) in the population, from previous surveys/ pilot; p(1-p) is the variance - largest at p = 0.5, so sample is largest when p is near 50%", "marks": 4}, {"point": "(i) d = desired precision (absolute margin of error) of the estimate, e.g. +/- 5 percentage points; smaller d -> much larger sample (n proportional to 1/d squared)", "marks": 4}, {"point": "(ii) Design effect: ratio of the variance under cluster (complex) sampling to that under simple random sampling; accounts for similarity of people within clusters (intra-cluster correlation); usually 1.5-2 for nutrition surveys (2 often used); n multiplied by it - without it the cluster survey would be too small and the estimate less precise than intended; = 1 for simple random sampling", "marks": 5}, {"point": "(iii) Expected values: p from previous survey; if unknown use 0.5 (50%) for the largest/ safest sample; d usually 0.05 (5%) (or 0.03-0.10 depending on p - for low prevalence use smaller d, e.g. half of p); plus allowance for non-response (about 10%)", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-nutrition'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Standard survey-methods content: an expert should check it."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food & Nutrition): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Food and Nutrition", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-foodnut2010-case2', 3, null, null, (select id from public.specialisations where code = 'food-and-nutrition'), null)
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 12.0, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.0, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.0, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Pepsin is secreted by the chief cells of the stomach as an inactive precursor called', null, 'Chief cells secrete pepsinogen, which hydrochloric acid (and pepsin itself) converts to active pepsin; trypsinogen, chymotrypsinogen and procarboxypeptidase come from the pancreas.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-nutrition'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food & Nutrition): BCSE 2010, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-and-nutrition'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'procarboxypeptidase', false, 1), ('B', 'pepsinogen', true, 2), ('C', 'chymotrypsinogen', false, 3), ('D', 'trypsinogen', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In the WHO Child Growth Standards, a child under five is classified as stunted when the height-for-age is', null, 'Stunting = height (length)-for-age below -2 SD; severe stunting below -3 SD. Wasting uses weight-for-height and underweight uses weight-for-age with the same cut-offs.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-nutrition'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food & Nutrition): BCSE 2010, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-and-nutrition'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'below -2 standard deviations (Z-score) of the median', true, 1), ('B', 'above +2 standard deviations of the median', false, 2), ('C', 'below -1 standard deviation of the median', false, 3), ('D', 'below the 50th percentile', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'According to WHO, a median urinary iodine concentration in school-age children that shows adequate iodine intake is', null, 'WHO/UNICEF/ICCIDD: median urinary iodine 100-199 ug/L = adequate; below 100 = insufficient (mild, moderate, severe deficiency); 300 or more = excessive.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-nutrition'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food & Nutrition): BCSE 2010, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-and-nutrition'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '300 micrograms per litre or more', false, 1), ('B', '50-99 micrograms per litre', false, 2), ('C', '20-49 micrograms per litre', false, 3), ('D', '100-199 micrograms per litre', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'How many amino acids are now classed as essential (indispensable) for adults and must come from the diet?', null, 'Nine: histidine, isoleucine, leucine, lysine, methionine, phenylalanine, threonine, tryptophan and valine (FAO/WHO/UNU); older texts listed eight, leaving out histidine.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-nutrition'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food & Nutrition): BCSE 2010, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-and-nutrition'), null)
  returning id
)
insert into me_q select 'N4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '12', false, 1), ('B', '20', false, 2), ('C', '9', true, 3), ('D', '8', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following cooking fats is richest in saturated fatty acids?', null, 'Coconut oil is about 85-90% saturated fat (mostly lauric and myristic acids); sunflower, mustard and soybean oils are mostly unsaturated.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-nutrition'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food & Nutrition): BCSE 2010, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-and-nutrition'), null)
  returning id
)
insert into me_q select 'N5', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Sunflower oil', false, 1), ('B', 'Mustard oil', false, 2), ('C', 'Soybean oil', false, 3), ('D', 'Coconut oil', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following nutrients is NOT naturally present in a hen''s egg in useful amounts?', null, 'Eggs supply high-quality protein, vitamins A, D, B12, riboflavin, choline and iron, but contain virtually no vitamin C.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-nutrition'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food & Nutrition): BCSE 2010, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-and-nutrition'), null)
  returning id
)
insert into me_q select 'N6', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Vitamin A', false, 1), ('B', 'Vitamin C', true, 2), ('C', 'Vitamin B12', false, 3), ('D', 'Vitamin D', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'On the glycaemic index (GI) scale, the reference food pure glucose is given a value of', null, 'GI compares the blood glucose rise after 50 g of available carbohydrate from a food with that after 50 g of glucose (= 100); low GI is 55 or less, high GI 70 or more.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-nutrition'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food & Nutrition): BCSE 2010, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-and-nutrition'), null)
  returning id
)
insert into me_q select 'N7', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '100', true, 1), ('B', '55', false, 2), ('C', '70', false, 3), ('D', '50', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In planning a nutrition survey, if the desired precision (margin of error, d) is made smaller, the required sample size will', null, 'Sample size n = z squared x p(1-p) / d squared x design effect, so halving d makes n about four times larger.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-nutrition'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food & Nutrition): BCSE 2010, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-and-nutrition'), null)
  returning id
)
insert into me_q select 'N8', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'increase', true, 1), ('B', 'stay the same', false, 2), ('C', 'decrease', false, 3), ('D', 'become zero', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N8';
commit;
