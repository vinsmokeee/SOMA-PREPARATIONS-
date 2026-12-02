-- ME Paper III (Technical, Nutrition and Dietetics): BCSE 2016, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'nutrition-and-dietetics', 'Nutrition and Dietetics' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'nutrition-dietetics') is null then raise exception 'unknown specialisation nutrition-dietetics'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Non-digestible food products that stimulate the growth of symbiotic bacterial species, already in the colon, that improves the health of the host are called', null, 'Prebiotics are non-digestible food components (e.g. inulin, oligosaccharides) that feed beneficial colon bacteria; probiotics are the live bacteria themselves.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Antibiotics', false, 1), ('B', 'Nitrogenous wastes', false, 2), ('C', 'Prebiotics', true, 3), ('D', 'Probiotics', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following vegetarian diet, allows the use of egg(s) in their diet?', null, 'Ovo-vegetarians eat eggs but no meat, fish or dairy; lacto-vegetarians eat dairy but no eggs; vegans eat no animal foods.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Ovo-Vegetarian Diet', true, 1), ('B', 'Lacto-vegetarian diet', false, 2), ('C', 'VEGAN diet', false, 3), ('D', 'Zen Macrobiotic Diet', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'This diet is also known as non-residue diet, the foods allowed, leaves no residue in the gastrointestinal tract. Therefore it is non-distending, non-irritating, and non-stimulating to peristaltic action.', null, 'The clear liquid diet (water, clear broth, strained juice, plain gelatin) leaves almost no residue, so it does not distend or stimulate the bowel.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Soft Diet', false, 1), ('B', 'Bland Diet', false, 2), ('C', 'Full Liquid Diet', false, 3), ('D', 'Clear Liquid Diet', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The deficiency of this nutrient is associated with impaired immune function, anorexia, dysgeusia, delayed wound healing and pressure sores.', null, 'Zinc deficiency impairs immunity, taste (dysgeusia), appetite and wound healing.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Folic Acid', false, 1), ('B', 'Ascorbic Acid', false, 2), ('C', 'Zinc', true, 3), ('D', 'Calcium', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Characterized by hematuria, edema, proteinuria, hypertension and immune complex, glomerulonephritis is caused by', null, 'Post-streptococcal (immune-complex) glomerulonephritis follows group A streptococcal throat or skin infection.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Salmonella typhi', false, 1), ('B', 'Mycobacterium tuberculosis', false, 2), ('C', 'Streptococcal infection', true, 3), ('D', 'Entamoeba histolytica', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is not a soluble fiber?', null, 'Cellulose is an insoluble fibre; gums, pectin and mucilages are soluble.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Cellulose', true, 1), ('B', 'Mucilages', false, 2), ('C', 'Pectin', false, 3), ('D', 'Gums', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Originally known as the “antisterility vitamin,” it is known for its antioxidative properties. It also appears to be important for the development and maintenance of nerve and muscle function.', null, 'Vitamin E (tocopherol, ''anti-sterility vitamin'' in rats) is the main fat-soluble antioxidant and protects nerves and muscles.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Vitamin E', true, 1), ('B', 'Ascorbic acid', false, 2), ('C', 'Thiamine', false, 3), ('D', 'Vitamin D', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In an 1800 kcal diet, 90 g was allotted for protein alone. What percentage of the total energy makes up the protein distribution?', null, '90 g x 4 kcal = 360 kcal; 360 / 1800 = 20%.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '15%', false, 1), ('B', '20%', true, 2), ('C', '25%', false, 3), ('D', '10%', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'If a product is said to be “Cholesterol Free”. It contains how much cholesterol?', null, '''Cholesterol free'' means less than 2 mg cholesterol per serving (US FDA labelling rule, 21 CFR 101.62).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'None', false, 1), ('B', 'less than 2 mg', true, 2), ('C', 'Less than 0.5g', false, 3), ('D', 'less than 5 mg', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'It is a potentially life-threatening complication seen in Type 1 DM. It occurs when blood glucose cannot get into the body cells or when not enough insulin is available to utilize glucose.', null, 'Diabetic ketoacidosis: without insulin, cells cannot use glucose, fat is broken down and ketones cause acidosis.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M12' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Diabetic Ketoacidosis', true, 1), ('B', 'Diabetic Neuropathy', false, 2), ('C', 'Diabetic Retinopathy', false, 3), ('D', 'Diabetic Nephropathy', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'This type of diet is given to those patients suffering from Celiac Disease, wherein wheat, oats, rye, barley and cereals containing these are eliminated.', null, 'Coeliac disease is treated with a lifelong gluten-free diet (no wheat, barley, rye; oats only if uncontaminated).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M13', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M13' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Gluten-free Diet', true, 1), ('B', 'Acid-ASH Diet', false, 2), ('C', 'Mediterranean Diet', false, 3), ('D', 'Ketogenic Diet', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Inflammation of the tongue, maybe a symptom of a gastrointestinal disorder or a nutritional deficiency (deficiencies in niacin, riboflavin, vitamin B12, folic acid or iron).', null, 'Glossitis is inflammation of the tongue, seen in deficiencies of niacin, riboflavin, B12, folate and iron.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M15', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M15' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Cheilosis', false, 1), ('B', 'Gingivitis', false, 2), ('C', 'Pellagra', false, 3), ('D', 'Glossitis', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Hormone that is secreted by the pyloric mucosa that stimulates hydrochloric acid secretion by the parietal cells.', null, 'Gastrin from G cells of the pyloric antrum stimulates HCl secretion by the parietal cells.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M16', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M16' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Thyroxine', false, 1), ('B', 'Insulin', false, 2), ('C', 'Pepsin', false, 3), ('D', 'Gastrin', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Artificially created form of fat that occurs when an unsaturated fat is hydrogenated, a process that makes the fat solid and spreadable.', null, 'Partial hydrogenation of unsaturated oils produces trans fats.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M18', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M18' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Polyunsaturated Fatty Acids', false, 1), ('B', 'Monounsaturated Fatty Acids', false, 2), ('C', 'Trans Fats', true, 3), ('D', 'Saturated Fatty Acids', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'This is one of the interpretations of growth problems in children, indicated by low weight-for-height and often termed acute malnutrition.', null, 'Wasting = low weight-for-height (acute malnutrition); stunting = low height-for-age.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M19', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M19' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Stunting', false, 1), ('B', 'Obesity', false, 2), ('C', 'Wasting', true, 3), ('D', 'Low birth weight', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The process that explains the swelling and increase in viscosity of the starch molecule due to absorption of water on heating is', null, 'Starch granules absorb water and swell on heating, thickening the mixture: gelatinisation.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M20', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M20' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Imbibition', false, 1), ('B', 'Gelatinization', true, 2), ('C', 'Diffusion', false, 3), ('D', 'Osmosis', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M20';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A sugar alcohol found in fruits and is poorly digested yielding about half as much calories as glucose.', null, 'Sorbitol occurs in fruits (apples, pears, prunes), is slowly absorbed and gives about 2.6 kcal/g.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M21', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M21' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Maltitol', false, 1), ('B', 'Sorbitol', true, 2), ('C', 'Inositol', false, 3), ('D', 'Mannitol', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A 3-year-old girl with a body weight of 7 kg is referred to the paediatric ward of your hospital. The child has oedema on her face and lower limbs, a flaky-paint appearance of the skin and sparse, soft, thin hair. She also has loose bowel motions, anaemia and bleeding gums. What is the child suffering from?', null, 'Oedema, flaky-paint dermatosis and sparse, soft hair are signs of kwashiorkor.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M22', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M22' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Failure to thrive', false, 1), ('B', 'Marasmus', false, 2), ('C', 'Underweight', false, 3), ('D', 'Kwashiorkor', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M22';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'This diet is a high fat, low carbohydrate and adequate protein diet. This diet is suggested for seizure control', null, 'The ketogenic diet (high fat, very low carbohydrate, adequate protein) is used to control epilepsy.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M24', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M24' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Ketogenic diet', true, 1), ('B', 'Atkins diet', false, 2), ('C', 'Kempner`s diet', false, 3), ('D', 'DASH diet', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M24';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Prescribing a proper and accurate progressive diet is very vital especially if the patient is bound for an operation or has already undergone operation (post op). Which of the following is the right progressive diet for a post-op?', null, 'Post-operative diet progresses NPO -> clear liquid -> full liquid -> soft -> normal diet as tolerated.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M28', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M28' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'NPO- Clear Liquid- Full Liquid- Soft Diet –Normal Diet', true, 1), ('B', 'NPO -Full Liquid – Bland - Normal Diet', false, 2), ('C', 'Liquid Diet -Soft Diet -Low Protein – Normal Diet', false, 3), ('D', 'NPO- Soft Diet - Clear Liquid - Full Liquid – Normal Diet', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M28';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Inflammation of the gall bladder without infection is', null, 'Cholecystitis is inflammation of the gallbladder; cholangitis is infection of the bile ducts.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M29', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M29' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Choledocolithiasis', false, 1), ('B', 'Cholecystolithiasis', false, 2), ('C', 'Cholecystitis', true, 3), ('D', 'Cholangitis', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M29';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 1. Explain the following conditions:

a) Necrosis (2.5 marks)', 'a) Necrosis is the death of cells or tissue in a living body after severe injury - loss of blood supply (ischaemia), infection, toxins, trauma, burns or pressure. Unlike apoptosis (programmed cell death), it is uncontrolled: cells swell and burst, releasing their contents and causing inflammation. Types include coagulative necrosis (myocardial infarction), liquefactive necrosis (abscess, brain infarct), caseous necrosis (tuberculosis), fat necrosis (acute pancreatitis) and gangrene (e.g. diabetic foot). In nutrition care, necrotic wounds and pressure sores increase protein and energy needs and need adequate protein, zinc and vitamin C for healing.', null, '[{"point": "a) Definition: death of cells or tissue in a living body caused by injury (ischaemia, infection, toxins, trauma, burns), unregulated, with inflammation (unlike apoptosis)", "marks": 1.5}, {"point": "a) Types/ examples and relevance: coagulative (infarct), liquefactive (abscess, brain), caseous (TB), fat necrosis (pancreatitis), gangrene; pressure sores; raises energy/ protein needs, delays healing", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nutri2016-part2', 1, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'S1a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'S1a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S1a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 1. Explain the following conditions:

b) Dysphagia (2.5 marks)', 'b) Dysphagia is difficulty in swallowing food or liquid. Oropharyngeal dysphagia (trouble starting a swallow) follows stroke, Parkinson''s disease, dementia or head and neck cancer; oesophageal dysphagia (food sticking in the chest) is due to strictures, tumours or achalasia. Signs are coughing or choking while eating, a wet voice, drooling, food sticking and weight loss. Complications are aspiration pneumonia, dehydration and malnutrition. Management: a swallowing assessment, texture-modified foods and thickened fluids (IDDSI levels), sitting upright for meals, small mouthfuls and supervision, and nasogastric or PEG tube feeding when oral intake is unsafe or not enough.', null, '[{"point": "b) Definition: difficulty in swallowing; oropharyngeal (stroke, Parkinson''s, head and neck cancer) or oesophageal (stricture, cancer, achalasia); signs - coughing/ choking, wet voice, food sticking, weight loss", "marks": 1.5}, {"point": "b) Risks and management: aspiration pneumonia, dehydration, malnutrition; swallow assessment (speech therapist), texture-modified diet and thickened fluids (IDDSI), upright posture, tube feeding if unsafe", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nutri2016-part2', 2, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'S1b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'S1b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S1b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 2. What are some of the feeding problems faced by school children? (5 marks)', '1. Skipping breakfast and irregular meals - children leave early or walk long distances, so concentration and learning suffer.
2. Inadequate lunches - packed lunches or school meals that lack variety, protein, fruits and vegetables.
3. Faddy (fussy) eating and food dislikes, often refusing vegetables or pulses.
4. Frequent snacking on junk food - chips, instant noodles, sweets, biscuits and sugary drinks from shops near the school - encouraged by peers, advertising and screen time; this displaces nutritious food.
5. Poor appetite due to illness, worm infestation or emotional stress.
6. Dental caries from sweets, causing pain when eating.
7. Nutritional problems: thinness and stunting, iron-deficiency anaemia, iodine or vitamin A deficiency, and growing overweight and obesity; eating disorders and dieting among adolescent girls.
8. Food insecurity in poor households, poor hygiene and unsafe food (diarrhoea), and parents'' limited knowledge of a balanced diet.', null, '[{"point": "Meal patterns: skipping breakfast, irregular meals, inadequate packed lunch/ school meals, long distances to school", "marks": 1.5}, {"point": "Food choices: fussy/ faddy eating, junk food, sweets and sugary drinks, low fruit and vegetable intake, influence of peers, advertising and screens", "marks": 1.5}, {"point": "Health-related: poor appetite from illness or worm infestation, dental caries, micronutrient deficiencies (iron, iodine, vitamin A), undernutrition (thinness, stunting) and overweight/ obesity, eating disorders in adolescents", "marks": 1.5}, {"point": "Others: food insecurity/ poverty, poor hygiene and food safety, lack of nutrition knowledge of parents", "marks": 0.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nutri2016-part2', 3, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'S2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'S2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 3. Enumerate the non-pharmacological management of the feeding problems (of school children). (5 marks)', '1. Nutrition education for children, parents, cooks and teachers on a balanced diet, using local foods.
2. A regular meal pattern: a healthy breakfast every day, planned packed lunches and healthy snacks (fruits, boiled eggs, roasted maize or soybeans) instead of junk food.
3. School-based measures: nutritious school meals (school feeding programme), healthy canteen rules, limiting the sale of junk food and sugary drinks in and around schools, school agriculture/ kitchen gardens, safe drinking water and hand washing before meals.
4. Positive feeding practices: offer a variety of foods in small, attractive portions, involve children in choosing and preparing food, eat family meals together, parents as role models, avoid forcing food or using sweets as rewards, and introduce disliked foods repeatedly.
5. Lifestyle: limit screen time and encourage daily physical activity to improve appetite and prevent obesity.
6. Follow-up: regular growth monitoring (height, weight, BMI-for-age), dental hygiene, counselling for children with eating disorders or emotional problems, and referral to a dietitian or doctor when needed.', null, '[{"point": "Nutrition education for children, parents and teachers; regular meal pattern with a healthy breakfast; balanced packed lunches", "marks": 1.5}, {"point": "School measures: school feeding/ healthy school meals, healthy canteens, restricting junk food and sugary drinks near schools, school gardens, safe water and hand washing", "marks": 1.5}, {"point": "Feeding approach: variety, attractive small portions, involving children in preparing food, family meals, role modelling, no forcing/ rewarding with sweets, limit screen time, physical activity", "marks": 1.5}, {"point": "Follow-up: growth monitoring, counselling (eating disorders), dental hygiene, referral when needed", "marks": 0.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nutri2016-part2', 4, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'S3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'S3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 4. What type of diet will you prescribe to a cancer patient? List some of the objectives of a cancer treatment diet. (5 marks)', 'Diet: a high-energy, high-protein, nutrient-dense diet - about 25-30 kcal/kg/day and 1.0-1.5 g protein/kg/day (ESPEN) - given as small, frequent meals and snacks with fortified foods (milk powder, eggs, oil added to porridge and dal) and oral nutritional supplements. It is modified for symptoms: soft or liquid, bland, cool foods for mouth ulcers (mucositis); dry, starchy foods for nausea; low-fibre for diarrhoea; extra fluids; strict food hygiene when white cells are low. If intake stays inadequate, use tube feeding (or parenteral nutrition if the gut cannot be used).
Objectives:
1. Prevent or correct malnutrition and weight loss (cancer cachexia).
2. Preserve lean body mass and strength.
3. Help the patient tolerate treatment (surgery, chemotherapy, radiotherapy) with fewer interruptions.
4. Manage side effects such as nausea, vomiting, taste changes, mouth ulcers and diarrhoea.
5. Support immune function and wound healing, and reduce infection.
6. Improve quality of life and well-being.', null, '[{"point": "Diet: high-energy, high-protein, nutrient-dense diet (about 25-30 kcal/kg, protein 1.0-1.5 g/kg), small frequent meals, oral supplements; texture and content modified for symptoms (soft, bland, cold foods), food safety; tube/ parenteral feeding if intake inadequate", "marks": 2.5}, {"point": "Objectives: prevent or correct malnutrition and weight loss (cachexia), preserve lean body mass, help tolerate treatment (surgery, chemo, radiotherapy), manage side effects (nausea, mucositis, taste changes, diarrhoea), support immunity and healing, improve quality of life", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nutri2016-part2', 5, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'S4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'S4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question 1: Kidney failure with uncontrolled diabetes
Mr Namgay Tshering, a 55-year-old contractor, was admitted on 22 August 2016 with fatigue, nausea, abdominal pain, headache and vomiting. Endoscopy last July was positive for H. pylori. He does not smoke or drink alcohol, but has a family history of diabetes and cardiovascular disease. He has a very poor appetite, usually prefers to eat instant noodles (koka) even at regular meals and often drinks a lot of fruit juice. He says he weighed about 65 kg six months ago; he now weighs 50 kg at 175 cm height. Physical examination shows a pale complexion and pedal oedema.
Laboratory results: CBC - RBC 3 million/µL, haematocrit 30%, haemoglobin 10 g/dL. RFT - urea 55 mg/dL, creatinine 6.5 mg/dL, potassium 8.8 mEq/L, sodium 135 mEq/L, chloride 96 mEq/L. BP 160/100 mmHg. Blood sugar - FBS 350 mg/dL, PPBS 300 mg/dL. Urine output 900 mL over 24 hours.
Reminders: physical activity (bed rest) = 27.5 kcal/kg; protein allowance = 0.6 g/kg. Round protein to the nearest 5 g and calories to the nearest 50 kcal.

1. What is the primary diagnosis of the patient? (2.5 marks)', 'Chronic kidney disease, stage 5 (end-stage kidney disease/ kidney failure): creatinine 6.5 mg/dL, raised urea, eGFR about 9 mL/min, oedema, anaemia, high potassium and symptoms of uraemia (fatigue, nausea, vomiting, headache). The most likely cause is diabetic nephropathy from uncontrolled diabetes mellitus (FBS 350 mg/dL), worsened by hypertension.', null, '[{"point": "Chronic kidney disease stage 5 / end-stage kidney disease (creatinine 6.5, urea 55, eGFR about 9)", "marks": 1.5}, {"point": "Most likely diabetic nephropathy (uncontrolled diabetes, family history) with hypertension", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nutri2016-case1', 1, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question 1: Kidney failure with uncontrolled diabetes
Mr Namgay Tshering, a 55-year-old contractor, was admitted on 22 August 2016 with fatigue, nausea, abdominal pain, headache and vomiting. Endoscopy last July was positive for H. pylori. He does not smoke or drink alcohol, but has a family history of diabetes and cardiovascular disease. He has a very poor appetite, usually prefers to eat instant noodles (koka) even at regular meals and often drinks a lot of fruit juice. He says he weighed about 65 kg six months ago; he now weighs 50 kg at 175 cm height. Physical examination shows a pale complexion and pedal oedema.
Laboratory results: CBC - RBC 3 million/µL, haematocrit 30%, haemoglobin 10 g/dL. RFT - urea 55 mg/dL, creatinine 6.5 mg/dL, potassium 8.8 mEq/L, sodium 135 mEq/L, chloride 96 mEq/L. BP 160/100 mmHg. Blood sugar - FBS 350 mg/dL, PPBS 300 mg/dL. Urine output 900 mL over 24 hours.
Reminders: physical activity (bed rest) = 27.5 kcal/kg; protein allowance = 0.6 g/kg. Round protein to the nearest 5 g and calories to the nearest 50 kcal.

2. What are the underlying complications? (2.5 marks)', 'Uncontrolled diabetes mellitus (FBS 350, PPBS 300 mg/dL); hypertension (160/100 mmHg); dangerous hyperkalaemia (potassium 8.8 mEq/L); anaemia of kidney disease (Hb 10 g/dL, haematocrit 30%, pale); fluid retention with pedal oedema; uraemic symptoms (nausea, vomiting, fatigue, headache); severe unintentional weight loss and malnutrition (BMI 16.3); and H. pylori infection (gastritis or peptic ulcer) causing abdominal pain and poor appetite.', null, '[{"point": "Any five: uncontrolled diabetes/ hyperglycaemia; hypertension (160/100); hyperkalaemia (8.8); anaemia (Hb 10, Hct 30); fluid retention/ oedema; uraemia (nausea, vomiting); severe weight loss/ malnutrition (BMI 16.3); H. pylori infection (gastritis/ peptic ulcer, abdominal pain)", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nutri2016-case1', 2, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question 1: Kidney failure with uncontrolled diabetes
Mr Namgay Tshering, a 55-year-old contractor, was admitted on 22 August 2016 with fatigue, nausea, abdominal pain, headache and vomiting. Endoscopy last July was positive for H. pylori. He does not smoke or drink alcohol, but has a family history of diabetes and cardiovascular disease. He has a very poor appetite, usually prefers to eat instant noodles (koka) even at regular meals and often drinks a lot of fruit juice. He says he weighed about 65 kg six months ago; he now weighs 50 kg at 175 cm height. Physical examination shows a pale complexion and pedal oedema.
Laboratory results: CBC - RBC 3 million/µL, haematocrit 30%, haemoglobin 10 g/dL. RFT - urea 55 mg/dL, creatinine 6.5 mg/dL, potassium 8.8 mEq/L, sodium 135 mEq/L, chloride 96 mEq/L. BP 160/100 mmHg. Blood sugar - FBS 350 mg/dL, PPBS 300 mg/dL. Urine output 900 mL over 24 hours.
Reminders: physical activity (bed rest) = 27.5 kcal/kg; protein allowance = 0.6 g/kg. Round protein to the nearest 5 g and calories to the nearest 50 kcal.

3. Show the Cockcroft-Gault calculation to assess the stage of kidney disease. Interpret what stage he is in. (2.5 marks)', 'Cockcroft-Gault: creatinine clearance = (140 - age) x weight (kg) / (72 x serum creatinine in mg/dL) = (140 - 55) x 50 / (72 x 6.5) = 4250 / 468 ≈ 9 mL/min. An eGFR below 15 mL/min is stage 5 CKD (kidney failure) under the KDIGO classification (stage 1 ≥ 90, 2: 60-89, 3a: 45-59, 3b: 30-44, 4: 15-29, 5: < 15), so he needs renal replacement therapy (dialysis or transplant).', null, '[{"point": "Formula: CrCl = (140 - age) x weight (kg) / (72 x serum creatinine mg/dL)", "marks": 1}, {"point": "Working: (140 - 55) x 50 / (72 x 6.5) = 4250 / 468 ≈ 9 mL/min", "marks": 1}, {"point": "Interpretation: below 15 mL/min = stage 5 CKD (kidney failure); needs dialysis/ transplant", "marks": 0.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nutri2016-case1', 3, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'C1Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C1Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question 1: Kidney failure with uncontrolled diabetes
Mr Namgay Tshering, a 55-year-old contractor, was admitted on 22 August 2016 with fatigue, nausea, abdominal pain, headache and vomiting. Endoscopy last July was positive for H. pylori. He does not smoke or drink alcohol, but has a family history of diabetes and cardiovascular disease. He has a very poor appetite, usually prefers to eat instant noodles (koka) even at regular meals and often drinks a lot of fruit juice. He says he weighed about 65 kg six months ago; he now weighs 50 kg at 175 cm height. Physical examination shows a pale complexion and pedal oedema.
Laboratory results: CBC - RBC 3 million/µL, haematocrit 30%, haemoglobin 10 g/dL. RFT - urea 55 mg/dL, creatinine 6.5 mg/dL, potassium 8.8 mEq/L, sodium 135 mEq/L, chloride 96 mEq/L. BP 160/100 mmHg. Blood sugar - FBS 350 mg/dL, PPBS 300 mg/dL. Urine output 900 mL over 24 hours.
Reminders: physical activity (bed rest) = 27.5 kcal/kg; protein allowance = 0.6 g/kg. Round protein to the nearest 5 g and calories to the nearest 50 kcal.

4. What is the nutritional status of the patient (use the WHO BMI cut-offs)? What is the other name for BMI? (2.5 marks)', 'BMI = weight / height² = 50 / (1.75 x 1.75) = 50 / 3.06 = 16.3 kg/m². By the WHO cut-offs (< 18.5 underweight; 17.0-18.49 mild, 16.0-16.99 moderate, < 16 severe thinness) he is underweight with moderate thinness - malnourished, also shown by the large recent weight loss (note that oedema may hide some loss). The other name for BMI is the Quetelet index.', null, '[{"point": "BMI = 50 / 1.75² = 16.3 kg/m² - underweight (moderate thinness, 16.0-16.99; < 18.5 underweight); malnourished with 23% weight loss", "marks": 1.5}, {"point": "Other name: Quetelet index", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nutri2016-case1', 4, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'C1Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C1Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C1Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question 1: Kidney failure with uncontrolled diabetes
Mr Namgay Tshering, a 55-year-old contractor, was admitted on 22 August 2016 with fatigue, nausea, abdominal pain, headache and vomiting. Endoscopy last July was positive for H. pylori. He does not smoke or drink alcohol, but has a family history of diabetes and cardiovascular disease. He has a very poor appetite, usually prefers to eat instant noodles (koka) even at regular meals and often drinks a lot of fruit juice. He says he weighed about 65 kg six months ago; he now weighs 50 kg at 175 cm height. Physical examination shows a pale complexion and pedal oedema.
Laboratory results: CBC - RBC 3 million/µL, haematocrit 30%, haemoglobin 10 g/dL. RFT - urea 55 mg/dL, creatinine 6.5 mg/dL, potassium 8.8 mEq/L, sodium 135 mEq/L, chloride 96 mEq/L. BP 160/100 mmHg. Blood sugar - FBS 350 mg/dL, PPBS 300 mg/dL. Urine output 900 mL over 24 hours.
Reminders: physical activity (bed rest) = 27.5 kcal/kg; protein allowance = 0.6 g/kg. Round protein to the nearest 5 g and calories to the nearest 50 kcal.

5. What is the ideal body weight? What is the % weight loss? Calculate the total energy requirement, total protein needs and total fluid requirement. (5 marks)', 'Ideal body weight (BMI 22): 22 x 1.75² = 22 x 3.06 = 67.4 → 67 kg (Tannhauser method: (175 - 100) - 10% = 67.5 kg, about the same).
% weight loss = (usual weight - present weight) / usual weight x 100 = (65 - 50) / 65 x 100 = 23% in six months - severe weight loss (more than 10% in 6 months).
Total energy requirement = IBW x activity factor = 67 x 27.5 = 1842.5 → 1850 kcal/day.
Total protein = 67 x 0.6 g = 40.2 → 40 g/day, at least half from high biological value protein (egg white, milk, fish, chicken).
Total fluid = previous 24-hour urine output + 500 mL (insensible loss) = 900 + 500 = 1400 mL/day, including all liquids (tea, soups, dal water).
(Note: with an eGFR of about 9 mL/min and potassium 8.8 mEq/L he needs urgent dialysis; once on dialysis protein rises to about 1.0-1.2 g/kg.)', null, '[{"point": "IBW: BMI 22 x 1.75² ≈ 67 kg (or Tannhauser (175 - 100) - 10% = 67.5 kg)", "marks": 1}, {"point": "% weight loss = (65 - 50) / 65 x 100 ≈ 23% in six months - severe (> 10% in 6 months)", "marks": 1}, {"point": "Energy = 67 x 27.5 = 1842.5 → 1850 kcal/day", "marks": 1}, {"point": "Protein = 67 x 0.6 = 40.2 → 40 g/day (mostly HBV)", "marks": 1}, {"point": "Fluid = previous day''s urine output + 500 mL insensible loss = 900 + 500 = 1400 mL/day", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nutri2016-case1', 5, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'C1Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C1Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question 1: Kidney failure with uncontrolled diabetes
Mr Namgay Tshering, a 55-year-old contractor, was admitted on 22 August 2016 with fatigue, nausea, abdominal pain, headache and vomiting. Endoscopy last July was positive for H. pylori. He does not smoke or drink alcohol, but has a family history of diabetes and cardiovascular disease. He has a very poor appetite, usually prefers to eat instant noodles (koka) even at regular meals and often drinks a lot of fruit juice. He says he weighed about 65 kg six months ago; he now weighs 50 kg at 175 cm height. Physical examination shows a pale complexion and pedal oedema.
Laboratory results: CBC - RBC 3 million/µL, haematocrit 30%, haemoglobin 10 g/dL. RFT - urea 55 mg/dL, creatinine 6.5 mg/dL, potassium 8.8 mEq/L, sodium 135 mEq/L, chloride 96 mEq/L. BP 160/100 mmHg. Blood sugar - FBS 350 mg/dL, PPBS 300 mg/dL. Urine output 900 mL over 24 hours.
Reminders: physical activity (bed rest) = 27.5 kcal/kg; protein allowance = 0.6 g/kg. Round protein to the nearest 5 g and calories to the nearest 50 kcal.

6. What are some of the complications of diabetes mellitus? (2.5 marks)', 'Acute complications: hypoglycaemia, diabetic ketoacidosis, hyperosmolar hyperglycaemic state and frequent infections. Chronic microvascular complications: diabetic nephropathy (as in this patient), retinopathy (blindness) and neuropathy (numbness, diabetic foot ulcers, amputation, gastroparesis). Macrovascular complications: coronary heart disease (heart attack), stroke and peripheral arterial disease. Others: poor wound healing, erectile dysfunction and depression.', null, '[{"point": "Acute: hypoglycaemia, diabetic ketoacidosis, hyperosmolar hyperglycaemic state, infections", "marks": 1}, {"point": "Chronic microvascular: nephropathy, retinopathy, neuropathy (diabetic foot); macrovascular: coronary heart disease, stroke, peripheral arterial disease; others - gastroparesis, poor wound healing", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nutri2016-case1', 6, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'C1Q6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C1Q6' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'C1Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'C1Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C1Q6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question 1: Kidney failure with uncontrolled diabetes
Mr Namgay Tshering, a 55-year-old contractor, was admitted on 22 August 2016 with fatigue, nausea, abdominal pain, headache and vomiting. Endoscopy last July was positive for H. pylori. He does not smoke or drink alcohol, but has a family history of diabetes and cardiovascular disease. He has a very poor appetite, usually prefers to eat instant noodles (koka) even at regular meals and often drinks a lot of fruit juice. He says he weighed about 65 kg six months ago; he now weighs 50 kg at 175 cm height. Physical examination shows a pale complexion and pedal oedema.
Laboratory results: CBC - RBC 3 million/µL, haematocrit 30%, haemoglobin 10 g/dL. RFT - urea 55 mg/dL, creatinine 6.5 mg/dL, potassium 8.8 mEq/L, sodium 135 mEq/L, chloride 96 mEq/L. BP 160/100 mmHg. Blood sugar - FBS 350 mg/dL, PPBS 300 mg/dL. Urine output 900 mL over 24 hours.
Reminders: physical activity (bed rest) = 27.5 kcal/kg; protein allowance = 0.6 g/kg. Round protein to the nearest 5 g and calories to the nearest 50 kcal.

7. What is the diet prescription of the patient? List the foods allowed and not allowed based on food groups. (5 marks)', 'Diet prescription: about 1850 kcal, 40 g protein (at least 50% high biological value), carbohydrate about 285 g and fat about 60 g (about 30% of energy), sodium below 2 g (no added salt), potassium restricted (about 2 g/day, about 50 mEq), phosphorus restricted (800-1000 mg), fluid 1400 mL/day; a diabetic pattern with consistent, measured complex carbohydrate and no added sugar; small, frequent, soft and bland meals because of nausea and gastritis.
Allowed (in measured amounts): cereals - rice, semolina, refined wheat flour (low in potassium and phosphorus), small portions spread through the day; protein - egg white, small portions of chicken or fish (counted in the 40 g); vegetables - low-potassium ones such as cabbage, cauliflower, bottle gourd, beans and cucumber, leached and boiled; fruits - small portions of low-potassium fruit such as apple or pear; fats - vegetable oil in cooking, unsalted butter in small amounts.
Not allowed: salt and salty foods - salt in tea (suja), pickles, dried meat and fish, instant noodles (koka) with their seasoning, chips, processed foods; high-potassium foods - bananas, oranges, dried fruits, fruit juices, potatoes, tomatoes, large portions of pulses and green leafy vegetables, salt substitutes (potassium chloride); sugar, sweets, honey and sugary drinks; high-phosphorus foods - organ meats, colas, processed cheese, large amounts of milk and nuts.', null, '[{"point": "Prescription: about 1850 kcal, 40 g protein (≥ 50% HBV), low sodium (< 2 g Na), low potassium (about 2 g/ 50 mEq), low phosphorus, fluid 1400 mL; diabetic - controlled complex carbohydrate, no sugar/ juice; small frequent soft meals", "marks": 2}, {"point": "Foods allowed by group: cereals (white rice, refined flour, semolina in measured amounts), limited HBV protein (egg white, small portions of chicken/ fish), low-potassium vegetables (leached: cabbage, cauliflower, bottle gourd, beans), low-potassium fruits in small amounts (apple, pear), unsalted fats/ oils", "marks": 1.5}, {"point": "Not allowed: salt, salty tea, pickles, dried/ processed meat, instant noodles (koka), chips; high-potassium foods (banana, orange, potato, tomato, dried fruit, fruit juice, dal in large amounts); sugar, sweets, sugary drinks; high-phosphorus foods (organ meats, colas, whole pulses), excess milk", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nutri2016-case1', 7, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'C1Q7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C1Q7' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C1Q7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question 1: Kidney failure with uncontrolled diabetes
Mr Namgay Tshering, a 55-year-old contractor, was admitted on 22 August 2016 with fatigue, nausea, abdominal pain, headache and vomiting. Endoscopy last July was positive for H. pylori. He does not smoke or drink alcohol, but has a family history of diabetes and cardiovascular disease. He has a very poor appetite, usually prefers to eat instant noodles (koka) even at regular meals and often drinks a lot of fruit juice. He says he weighed about 65 kg six months ago; he now weighs 50 kg at 175 cm height. Physical examination shows a pale complexion and pedal oedema.
Laboratory results: CBC - RBC 3 million/µL, haematocrit 30%, haemoglobin 10 g/dL. RFT - urea 55 mg/dL, creatinine 6.5 mg/dL, potassium 8.8 mEq/L, sodium 135 mEq/L, chloride 96 mEq/L. BP 160/100 mmHg. Blood sugar - FBS 350 mg/dL, PPBS 300 mg/dL. Urine output 900 mL over 24 hours.
Reminders: physical activity (bed rest) = 27.5 kcal/kg; protein allowance = 0.6 g/kg. Round protein to the nearest 5 g and calories to the nearest 50 kcal.

8. Name the condition in which potassium in the blood is higher than normal. List some food items that should be avoided. Mention a method that can reduce the potassium levels of food. (2.5 marks)', 'The condition is hyperkalaemia (serum potassium above the normal 3.5-5.0 mEq/L; 8.8 mEq/L is life-threatening and can cause cardiac arrest). Avoid high-potassium foods: bananas, oranges, dried fruits, coconut water, fruit juices, potatoes, tomatoes, spinach and other green leafy vegetables in large amounts, pulses and nuts, chocolate, and salt substitutes containing potassium chloride. Method: leaching - peel and cut vegetables into small pieces, soak them in a large amount of warm water for at least 2 hours (or boil them in plenty of water), discard the water and then cook; this removes a good part of the potassium.', null, '[{"point": "Hyperkalaemia (serum potassium above about 5.0-5.5 mEq/L)", "marks": 0.5}, {"point": "Avoid: banana, orange, dried fruits, coconut water, fruit juices, potato, tomato, spinach, pulses in large amounts, salt substitutes (KCl)", "marks": 1}, {"point": "Method: leaching - peel, cut into small pieces, soak in plenty of warm water (2 hours or more) and/ or boil in a large amount of water, discard the water", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nutri2016-case1', 8, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'C1Q8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C1Q8' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'C1Q8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'C1Q8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C1Q8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question 2: Salt reduction and non-communicable diseases
According to the World Health Organization (WHO), non-communicable diseases (NCDs) are the leading cause of death, accounting for more deaths than all other causes combined. NCDs hit low- and middle-income populations hardest, which carry nearly 80% of NCD deaths. To reduce the growing burden, WHO recommends reducing salt intake in the general population as a cost-effective strategy. A STEPS survey conducted by WHO in Bhutan reported an average salt intake of 9 g per person per day - an alarmingly high intake. Here, salt is the common name for sodium chloride.

1. According to WHO, what is the daily recommended sodium intake for an adult? What is the amount of sodium in that recommended amount of salt? (1 marks)', 'WHO recommends that adults consume less than 2 g of sodium a day, which is less than 5 g of salt (about one level teaspoon). Salt (NaCl) is about 39-40% sodium by weight, so 5 g of salt contains about 5 x 0.39 ≈ 2 g of sodium.', null, '[{"point": "WHO: less than 2 g sodium per day, i.e. less than 5 g salt (about one teaspoon) per day", "marks": 0.5}, {"point": "5 g salt contains about 2 g sodium (salt is about 40% sodium: 5 x 0.39 ≈ 1.97 g)", "marks": 0.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nutri2016-case2', 1, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question 2: Salt reduction and non-communicable diseases
According to the World Health Organization (WHO), non-communicable diseases (NCDs) are the leading cause of death, accounting for more deaths than all other causes combined. NCDs hit low- and middle-income populations hardest, which carry nearly 80% of NCD deaths. To reduce the growing burden, WHO recommends reducing salt intake in the general population as a cost-effective strategy. A STEPS survey conducted by WHO in Bhutan reported an average salt intake of 9 g per person per day - an alarmingly high intake. Here, salt is the common name for sodium chloride.

2. What is the relationship between high salt intake and NCDs? Explain in detail. (7.5 marks)', 'High salt intake is a major cause of NCDs, mainly through raised blood pressure.
1. Hypertension: when sodium intake is high, the kidneys retain sodium and water to keep its concentration normal, so extracellular fluid and blood volume rise; sodium also increases the stiffness and resistance of the arteries (through the nervous system and hormones). Blood pressure rises in proportion to salt intake, and lowering salt lowers it, especially in older people, people with hypertension and those sensitive to salt.
2. Cardiovascular disease: raised blood pressure is the leading risk factor for stroke and an important cause of coronary heart disease, heart attack and heart failure. High salt also thickens the heart muscle (left ventricular hypertrophy) and damages blood vessel linings independently of blood pressure. About 1.9 million deaths a year worldwide are attributed to excess sodium (WHO).
3. Chronic kidney disease: high blood pressure and salt damage the small vessels of the kidney, increase protein in the urine and speed the progression of kidney disease, which then raises blood pressure further.
4. Stomach cancer: high intake of salty and salt-preserved foods (dried meat and fish, pickles) damages the stomach lining and, with H. pylori, increases the risk of gastric cancer.
5. Others: more calcium lost in the urine (osteoporosis), fluid retention in heart and kidney failure, and possibly obesity through more sugary drinks.
Because reducing salt from about 9 g to 5 g a day lowers blood pressure and the number of strokes and heart attacks at very low cost, WHO lists salt reduction as a ''best buy'' for NCD prevention.', null, '[{"point": "Hypertension: sodium retention increases extracellular fluid and blood volume, raises vascular resistance, stiffens arteries; BP rises with salt intake (dose-response)", "marks": 2.5}, {"point": "Cardiovascular disease and stroke: hypertension is the main risk factor for stroke, heart attack, heart failure; salt also causes left ventricular hypertrophy independently", "marks": 2}, {"point": "Kidney disease: high BP and salt damage kidneys, proteinuria, CKD progression", "marks": 1}, {"point": "Others: stomach cancer (with H. pylori), osteoporosis (urinary calcium loss), fluid retention/ heart failure; evidence: reducing salt lowers BP and CVD deaths, cost-effective ''best buy''", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 7.5,
    810, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nutri2016-case2', 2, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 4.5, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question 2: Salt reduction and non-communicable diseases
According to the World Health Organization (WHO), non-communicable diseases (NCDs) are the leading cause of death, accounting for more deaths than all other causes combined. NCDs hit low- and middle-income populations hardest, which carry nearly 80% of NCD deaths. To reduce the growing burden, WHO recommends reducing salt intake in the general population as a cost-effective strategy. A STEPS survey conducted by WHO in Bhutan reported an average salt intake of 9 g per person per day - an alarmingly high intake. Here, salt is the common name for sodium chloride.

3. What are the other risk factors for NCDs? (2.5 marks)', 'Behavioural (modifiable) risk factors: tobacco use (smoking, chewing doma with tobacco), harmful use of alcohol (ara, beer), unhealthy diet (low fruit and vegetable intake, high saturated fat, trans fat and sugar) and physical inactivity. Metabolic risk factors: overweight and obesity, raised blood pressure, raised blood glucose (diabetes) and raised blood lipids. Environmental: household and outdoor air pollution (indoor wood smoke). Non-modifiable: increasing age, sex and family history (genetics). Stress and poor sleep also contribute.', null, '[{"point": "Behavioural (modifiable): tobacco use, harmful use of alcohol (ara, beer), unhealthy diet (low fruits/ vegetables, high fat, sugar), physical inactivity", "marks": 1.5}, {"point": "Metabolic: overweight/ obesity, raised blood glucose, raised blood lipids, raised BP; others - air pollution (indoor smoke), stress; non-modifiable: age, sex, genetics/ family history", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nutri2016-case2', 3, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question 2: Salt reduction and non-communicable diseases
According to the World Health Organization (WHO), non-communicable diseases (NCDs) are the leading cause of death, accounting for more deaths than all other causes combined. NCDs hit low- and middle-income populations hardest, which carry nearly 80% of NCD deaths. To reduce the growing burden, WHO recommends reducing salt intake in the general population as a cost-effective strategy. A STEPS survey conducted by WHO in Bhutan reported an average salt intake of 9 g per person per day - an alarmingly high intake. Here, salt is the common name for sodium chloride.

4. In line with the WHO recommendation, the Ministry of Health has asked you to develop a salt reduction strategy. Design an appropriate plan on salt reduction: be clear in your objective, identify partners and stakeholders, and mention the outcomes. (10 marks)', 'Plan: National Salt Reduction Strategy (for example 5 years).
Goal: reduce NCDs (hypertension, stroke, heart and kidney disease) by reducing population salt intake.
Objectives (SMART): (1) reduce the average salt intake of Bhutanese adults from about 9 g to below 5 g per day (at least a 30% relative reduction, the WHO global target) within the plan period; (2) raise public awareness so that most people know the WHO limit and the main sources of salt; (3) reduce the salt content of processed, imported and institutional foods; (4) set up monitoring of salt intake.
Strategies and activities (WHO SHAKE approach):
- Surveillance: measure salt intake by 24-hour urine sodium in STEPS surveys and the salt content of common foods.
- Awareness and behaviour change: mass media, social media and community campaigns (''Less salt in suja, ezay and curries''), counselling in BHUs and hospitals, school lessons, use of measuring spoons, using herbs and spices for taste.
- Settings: reduce salt in school feeding, monastic institutions, hospitals, armed forces and office canteens; train cooks; healthy-school and healthy-workplace policies.
- Industry and trade: salt targets and reformulation of processed foods (instant noodles, chips, sauces, pickles, cheese); work with importers on lower-salt products.
- Regulation and labelling: front-of-pack labelling of sodium and warning labels, restrictions on marketing of salty snacks to children, standards for salt content.
- Keep iodised salt: reduce salt but keep the iodine level adequate (adjust iodisation) so iodine deficiency does not return.
Partners and stakeholders: Ministry of Health (nutrition, NCD and health promotion programmes) as lead; Bhutan Food and Drug Authority (formerly BAFRA) and the standards bureau (standards, labelling, inspection); Ministry of Education (school feeding, curriculum); agriculture and trade ministries; food industry, importers, shopkeepers, restaurants and hotels; local governments (dzongkhag and gewog), religious bodies and monastic institutions; media; civil society; development partners (WHO, UNICEF, WFP).
Outcomes: short term - more people aware and using less salt, salt-reduction guidelines in institutions, labelling rules adopted; medium term - lower salt content of foods and fall in average salt intake measured by urine sodium; long term - lower average blood pressure and hypertension prevalence, fewer strokes, heart attacks and kidney failures, and lower health care costs. Monitoring and evaluation through baseline and follow-up surveys, process indicators and a mid-term review.', null, '[{"point": "Goal and SMART objectives: e.g. reduce average population salt intake from 9 g to below 5 g/day (or a 30% relative reduction by 2025, WHO global target); raise awareness; reduce salt in processed and served foods", "marks": 2}, {"point": "Strategies/ activities: awareness and behaviour change (suja, ezay, pickles, dried meat, koka), education in schools, health facilities and communities; reformulation and salt targets with food industry/ importers; front-of-pack labelling, regulation; salt reduction in school, hospital, institutional meals (setting-based); measurement and monitoring (urinary sodium, STEPS)", "marks": 3.5}, {"point": "Partners and stakeholders: MoH (nutrition, NCD, health promotion), Bhutan Food and Drug Authority (formerly BAFRA)/ standards bureau, Ministry of Education (school feeding), agriculture, trade/ economic affairs, food industry, importers and shopkeepers, restaurants/ hoteliers, local governments, media, religious bodies, CSOs, WHO/ UNICEF; keep salt iodisation adequate", "marks": 2.5}, {"point": "Outcomes and monitoring: reduced mean salt intake (24-h urine sodium), lower BP/ hypertension prevalence, fewer strokes/ CVD; process indicators (campaigns, reformulated products, labelling law); timeline and evaluation", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nutri2016-case2', 4, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'C2Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C2Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question 2: Salt reduction and non-communicable diseases
According to the World Health Organization (WHO), non-communicable diseases (NCDs) are the leading cause of death, accounting for more deaths than all other causes combined. NCDs hit low- and middle-income populations hardest, which carry nearly 80% of NCD deaths. To reduce the growing burden, WHO recommends reducing salt intake in the general population as a cost-effective strategy. A STEPS survey conducted by WHO in Bhutan reported an average salt intake of 9 g per person per day - an alarmingly high intake. Here, salt is the common name for sodium chloride.

5. You have developed a salt reduction strategy for Bhutan. Identify at least four important risk factors that could impede your strategy and what can be done to address them. (4 marks)', '1. Strong taste preferences and cultural habits (salty suja, ezay, pickles, dried meat and fish): reduce salt gradually (taste adapts in a few weeks), promote herbs, spices, chilli and lemon for flavour, and use religious and community leaders as role models.
2. Low awareness and hidden salt in processed foods: run sustained campaigns, teach people to read labels, and make sodium labelling compulsory.
3. Heavy reliance on imported processed foods and weak regulation, with resistance from traders and the food industry: introduce standards and labelling rules, engage importers and producers early, and give recognition or incentives for low-salt products.
4. Limited funding, trained staff and monitoring capacity: integrate salt reduction into existing NCD, school and health-promotion programmes, seek support from WHO and other partners, and use simple monitoring tools.
5. Fear of iodine deficiency returning: monitor iodine status and adjust the iodine content of salt.
6. Poor coordination between sectors: set up a multisectoral steering committee with clear roles and regular review.', null, '[{"point": "Four barriers with solutions (1 mark each): cultural taste/ habits (suja, ezay, dried meat) - gradual reduction, alternatives (spices, herbs), community leaders; low awareness/ hidden salt - campaigns, labelling; imported processed foods/ weak regulation and industry resistance - regulation, dialogue with importers, incentives; limited funding/ staff/ monitoring capacity - integrate into existing programmes, partners; iodine deficiency concern - adjust iodisation; low priority/ coordination - multisectoral committee", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nutri2016-case2', 5, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'C2Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C2Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 2.5, 1 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C2Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In peritoneal dialysis, waste products and excess fluid pass from the blood into the dialysis solution across the', null, 'Peritoneal dialysis uses the patient''s own peritoneum as the membrane; haemodialysis uses an artificial dialyser outside the body.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2016, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Peritoneal membrane', true, 1), ('B', 'Pleural membrane', false, 2), ('C', 'Glomerular basement membrane', false, 3), ('D', 'Artificial membrane of a dialyser', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The Recommended Dietary Allowance (RDA) of protein for a healthy adult is about', null, 'The adult protein RDA is about 0.8 g/kg/day (ICMR-NIN suggests about 0.83 g/kg); illness, burns and surgery need more.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2016, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '3.0 g per kg body weight per day', false, 1), ('B', '0.4 g per kg body weight per day', false, 2), ('C', '0.8 g per kg body weight per day', true, 3), ('D', '2.0 g per kg body weight per day', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The carotenoid mainly responsible for the red colour of tomatoes and watermelon is', null, 'Lycopene is the red carotenoid of tomato and watermelon; lutein and zeaxanthin are yellow pigments; chlorophyll is not a carotenoid.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2016, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Chlorophyll', false, 1), ('B', 'Lycopene', true, 2), ('C', 'Zeaxanthin', false, 3), ('D', 'Lutein', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A patient with gout and a high uric acid level should limit which food most, because it is very high in purines?', null, 'Organ meats, some seafood and meat extracts are very high in purines; low-fat dairy, eggs and cereals are suitable.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2016, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'N4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Eggs', false, 1), ('B', 'Rice', false, 2), ('C', 'Low-fat milk and curd', false, 3), ('D', 'Organ meats such as liver and kidney', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'According to WHO, complementary foods should be introduced, while breastfeeding continues, at the age of', null, 'WHO: exclusive breastfeeding for the first 6 months, then safe, adequate complementary foods with continued breastfeeding to 2 years or beyond.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2016, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'N5', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '2 months', false, 1), ('B', '4 months', false, 2), ('C', '12 months', false, 3), ('D', '6 months', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Under the WHO child growth standards, a child whose weight-for-age is below -2 SD of the median is classified as', null, 'Low weight-for-age = underweight; low height-for-age = stunting; low weight-for-height = wasting.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2016, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'N6', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Wasted', false, 1), ('B', 'Underweight', true, 2), ('C', 'Stunted', false, 3), ('D', 'Overweight', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Pernicious anaemia is a macrocytic (megaloblastic) anaemia caused by poor absorption of vitamin B12 due to lack of', null, 'Autoimmune loss of gastric parietal cells removes intrinsic factor, which B12 needs for absorption in the terminal ileum; treatment is B12 injections.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2016, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'N7', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Lactase', false, 1), ('B', 'Intrinsic factor', true, 2), ('C', 'Bile salts', false, 3), ('D', 'Gastrin', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following, taken with a meal, REDUCES the absorption of non-haem iron?', null, 'Tannins in tea and coffee (and phytates, calcium) inhibit non-haem iron absorption; vitamin C and meat/fish enhance it.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2016, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'N8', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Meat', false, 1), ('B', 'Orange juice', false, 2), ('C', 'Fish', false, 3), ('D', 'Tea (tannins)', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N8';
commit;
