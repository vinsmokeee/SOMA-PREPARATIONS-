-- ME Paper III (Technical, Nutrition and Dietetics): BCSE 2015, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'nutrition-and-dietetics', 'Nutrition and Dietetics' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'nutrition-dietetics') is null then raise exception 'unknown specialisation nutrition-dietetics'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Although dietary recommendations are nutrient levels recommended per person per day, in practice these levels are achieved', null, 'Recommended intakes are per-day targets, but a person''s intake varies day to day, so they are met as an average over a period of days or weeks.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'As an average within twenty-four hours', false, 1), ('B', 'As an average over a period of time (days, weeks or months)', true, 2), ('C', 'As an average by a reference population', false, 3), ('D', 'As an average over a year', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following mineral is the most abundant in the human body?', null, 'Calcium is the most abundant mineral in the body (about 1-1.5 kg, 99% in bones and teeth).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Sodium', false, 1), ('B', 'Calcium', true, 2), ('C', 'Iron', false, 3), ('D', 'Magnesium', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'National Dietary Guidelines that are commonly represented as food pyramids serves as', null, 'Food-based dietary guidelines and food pyramids guide food choices from the food groups to promote health and prevent disease; they are not therapeutic or individual meal plans.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Guideline to choose foods from various food groups to promote health and prevent diseases', true, 1), ('B', 'Meal plans for patients admitted in the hospital', false, 2), ('C', 'Meal plans for individuals to meet their daily requirements', false, 3), ('D', 'Guidelines to treat malnutrition', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The four building blocks of anthropometry in children are', null, 'Child anthropometry rests on stature (length or height), weight, age and sex; the indices are made from these.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Height, length, age and sex', false, 1), ('B', 'Height, weight, length and age', false, 2), ('C', 'Stature, weight, age and sex', true, 3), ('D', 'Length, birth weight, age and sex', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Wernicke-Korsakoff syndrome is associated with', null, 'Wernicke-Korsakoff syndrome is brain (CNS) damage from thiamine (vitamin B1) deficiency, typically in alcohol dependence.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Nerve damage involving CNS due to deficiency of thiamin', true, 1), ('B', 'Metabolic disorder due to deficiency of hormones and their receptors', false, 2), ('C', 'Perinatal infection due to bacterial food poisoning', false, 3), ('D', 'Liver damage due to alcohol consumption', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The term ''fat free'' on a food label indicates', null, '''Fat free'' means less than 0.5 g of fat per serving (US FDA labelling rule, 21 CFR 101.62).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'That there is no fat in the food', false, 1), ('B', 'That the fat content of the food is < 5.0 grams per serving', false, 2), ('C', 'That the fat content of the food is < 0.5 gram per serving', true, 3), ('D', 'That the fat content of the food is < 0.1 gram per serving', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In patients with severe burn injury involving ___________ of body surface area, enteral feeding should be established to prevent the risk of post-burn malnutrition', null, 'Burns of 20% or more of total body surface area cause marked hypermetabolism; early enteral feeding is started to prevent malnutrition.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '≤ 20%', false, 1), ('B', '9 - 10%', false, 2), ('C', '10 - 15%', false, 3), ('D', '≥20%', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The two micronutrients that must be supplemented with the diet of a post burn patient for regaining tissue are', null, 'Vitamin C (collagen synthesis) and zinc (protein synthesis, cell division) are the key micronutrients for wound and tissue healing.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M11' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Iron and B complex', false, 1), ('B', 'Ascorbic acid and Zinc', true, 2), ('C', 'Magnesium and tryptophan', false, 3), ('D', 'Biotin and folic acid', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Total Parenteral Nutrition has all of the following features EXCEPT', null, 'TPN uses a hypertonic solution that must go through a central vein; a peripheral vein can only take dilute solutions.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M12' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Intravenous infusions are intended to provide all nutrients', false, 1), ('B', 'It is used when long-term nutritional support is needed', false, 2), ('C', 'It is administered through a peripheral vein', true, 3), ('D', 'A hypertonic solution is used', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Maternal weight gain of < 1 kg during the second and third trimester of pregnancy is considered as', null, 'Normal gain in the 2nd and 3rd trimesters is about 0.4-0.5 kg a week; less than 1 kg is inadequate.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M13', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M13' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Inadequate nutrition', true, 1), ('B', 'Appropriate during that time of pregnancy', false, 2), ('C', 'Excessive weight gain risking the life of mother and child', false, 3), ('D', 'Adequate nutrition', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Human milk is appropriate as the sole source of infant nutrition for up to _____months of life', null, 'WHO: exclusive breastfeeding for the first 6 months; breast milk alone is enough until then.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M14', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M14' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '6 months', true, 1), ('B', '4 months', false, 2), ('C', '12 months', false, 3), ('D', '24 months', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The statement ‘ 1750 civil servants above the age of 45 years were being treated for Type II diabetes in March 2001’, is a statement of', null, 'Prevalence = all existing cases (old and new) at a point in time; incidence counts only new cases.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M15', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M15' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Morbidity', false, 1), ('B', 'Incidence', false, 2), ('C', 'Mortality', false, 3), ('D', 'Prevalence', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following statement is not true about insulin', null, 'Insulin inhibits gluconeogenesis in the liver; it promotes glucose uptake and stimulates lipoprotein lipase.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M16', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M16' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Stimulates synthesis of lipoprotein lipase', false, 1), ('B', 'Promotes up take of glucose by cells', false, 2), ('C', 'Promotes gluconeogenesis in liver', true, 3), ('D', 'Is a hormone', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'An average level of blood glucose of an individual over the past three months can be detected through', null, 'Glycated haemoglobin (HbA1c) reflects average blood glucose over the previous 2-3 months.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M17', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M17' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'HbA1C', true, 1), ('B', 'Glucose tolerance test', false, 2), ('C', 'Fasting blood sugar', false, 3), ('D', 'Post prandial blood test', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The micronutrient potassium is abundant in which of the following food groups?', null, 'Fruits and vegetables (banana, orange, potato, leafy greens) are the richest sources of potassium.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M18', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M18' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Legumes and beans', false, 1), ('B', 'Animal source proteins', false, 2), ('C', 'Fruits and vegetables', true, 3), ('D', 'Cereals and grains', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'It is evident that dietary modification that result in ___________________and ______________ lowers blood pressure', null, 'A higher potassium intake and lower sodium intake lower blood pressure (the basis of the DASH diet).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M19', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M19' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Increase calcium intake and reduce sodium intake', false, 1), ('B', 'Increase sodium and reduce potassium intake', false, 2), ('C', 'Increase Vitamin D intake and reduce sodium intake', false, 3), ('D', 'Increase potassium intake and reduce sodium intake', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A low Height-for-Age Z score by the WHO definition indicates ___________ in children', null, 'Height-for-age Z score below -2 SD of the WHO standard defines stunting (chronic undernutrition).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M20', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M20' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Under weight', false, 1), ('B', 'Wasting', false, 2), ('C', 'Obesity', false, 3), ('D', 'Stunting', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M20';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The macronutrients of interest that are thought to influence brain development and vision acuity in infants are', null, 'Long-chain polyunsaturated fatty acids (DHA, arachidonic acid) support infant brain development and visual acuity.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M23', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M23' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'High-density lipoprotein', false, 1), ('B', 'Essential amino acids', false, 2), ('C', 'Long-chain polyunsaturated fatty acids', true, 3), ('D', 'Hemoglobin', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M23';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A low weight-for height index in children indicate', null, 'Low weight-for-height is wasting, a sign of acute malnutrition; stunting is low height-for-age.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M24', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M24' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Acute malnutrition', true, 1), ('B', 'Obesity', false, 2), ('C', 'Chronic malnutrition', false, 3), ('D', 'Stunting', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M24';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The essential amino acid tryptophan is a substrate of', null, 'Tryptophan is converted in the body to niacin (about 60 mg tryptophan = 1 mg niacin equivalent).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M26', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M26' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Niacin', true, 1), ('B', 'Folate', false, 2), ('C', 'Thiamine', false, 3), ('D', 'Riboflavin', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M26';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The pathogenesis of dental caries is basically a result of', null, 'Plaque bacteria (e.g. Streptococcus mutans) ferment dietary carbohydrate to acid, which dissolves enamel.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M28', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M28' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Bone resorption', false, 1), ('B', 'Diet deficient in vitamin D', false, 2), ('C', 'Resident bacterial that ferments carbohydrate to acid', true, 3), ('D', 'Diet deficient in calcium and vitamin D', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M28';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is used to calculate a recipe', null, 'Recipes are calculated by adding up the nutrient values of the ingredients from a food composition table.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M29', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M29' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Twenty-four hour food frequency table', false, 1), ('B', 'Food guide pyramid', false, 2), ('C', 'Food diaries', false, 3), ('D', 'Food composition table', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M29';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 1. Describe the following diets:

a) Dukan''s diet (2.5 marks)', 'a) Dukan''s diet is a popular high-protein, very low-carbohydrate and low-fat diet for weight loss, devised by a French doctor. It has four phases. 1. Attack: a few days of unlimited lean protein (lean meat, fish, egg white, fat-free dairy) with oat bran and plenty of water, for fast early loss. 2. Cruise: alternating pure-protein days with protein plus non-starchy vegetables until the target weight is reached. 3. Consolidation: fruit, wholemeal bread, cheese and starchy meals are added slowly, for a set number of days per kilogram lost. 4. Stabilisation: lifelong rules such as one pure-protein day a week, oat bran daily and regular walking. Because it is very low in carbohydrate and fibre it can cause ketosis, bad breath, constipation, tiredness and vitamin and mineral gaps, can strain the kidneys, and weight is often regained; dietitians do not recommend it for long-term use.', null, '[{"point": "a) What it is: a high-protein, very low-carbohydrate, low-fat weight-loss diet in four phases (attack, cruise, consolidation, stabilisation), with oat bran", "marks": 1.5}, {"point": "a) Phases and limits: attack (pure protein, a few days), cruise (alternate protein and protein + non-starchy vegetables), consolidation (adds fruit, bread, cheese), stabilisation (lifelong, one protein day a week); criticisms: ketosis, constipation, kidney strain, nutrient gaps, weight regain, not recommended long term", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nutri2015-part2', 1, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'S1a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'S1a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S1a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 1. Describe the following diets:

b) DASH (2.5 marks)', 'b) DASH stands for Dietary Approaches to Stop Hypertension. It is a balanced eating pattern shown in trials to lower blood pressure. It is rich in fruits, vegetables, whole grains, low-fat milk products, nuts, seeds and pulses, with fish and poultry in moderation, and low in saturated fat, red meat, sweets and sugary drinks. It therefore provides plenty of potassium, calcium, magnesium and fibre, and limits sodium to 2300 mg a day (the standard DASH) or 1500 mg (the lower-sodium version). In trials it lowered systolic blood pressure by several mmHg, more when combined with salt reduction, and it also helps weight control, blood lipids and diabetes risk. It is recommended for people with high blood pressure and for the general public to prevent it.', null, '[{"point": "b) DASH = Dietary Approaches to Stop Hypertension: rich in fruit, vegetables, whole grains, low-fat dairy, nuts, pulses, fish and poultry; low in salt/ sodium, saturated fat, red meat, sweets", "marks": 1.5}, {"point": "b) Features and effect: high potassium, calcium, magnesium and fibre; sodium 2300 mg (standard) or 1500 mg (lower) a day; lowers blood pressure; also helps weight, lipids, diabetes; used for hypertension and prevention", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nutri2015-part2', 2, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'S1b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'S1b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S1b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 2. Explain food records (food diary) and write at least two advantages and two disadvantages. (5 marks)', 'A food record (food diary) is a prospective method in which the person writes down every food and drink consumed, with the amount (weighed on a scale, or in household measures such as cups and spoons) at the time of eating, usually for 3 to 7 days including at least one weekend day.
Advantages: 1. It does not depend on memory, so it is less affected by recall error. 2. It gives detailed information on amounts, meal timing, cooking methods and brands, and several days show day-to-day variation (so it can estimate usual intake). 3. Weighed records are among the most accurate methods.
Disadvantages: 1. It needs a literate, motivated and trained person, so it is unsuitable for illiterate people, young children and the elderly without help. 2. Recording is a burden, so people eat less, choose simpler foods or under-report, which changes the usual diet. 3. It is costly and slow to code and analyse.', null, '[{"point": "Explanation: the person (or a carer) records all foods and drinks, with amounts (weighed or household measures), as they are eaten, usually for 3-7 days including a weekend day", "marks": 2}, {"point": "Advantages (any two): does not rely on memory; detailed intake, meals, timing and methods of cooking; weighed records are accurate; can show day-to-day variation; no interviewer bias", "marks": 1.5}, {"point": "Disadvantages (any two): needs literate, motivated people; burden causes under-reporting or change in usual diet; takes time to code and analyse; not for children, elderly or illiterate people without help", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nutri2015-part2', 3, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'S2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'S2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 3. Explain the food frequency questionnaire (FFQ) and write at least two advantages and two disadvantages. (5 marks)', 'A food frequency questionnaire (FFQ) is a list of foods or food groups on which the person reports how often each is usually eaten (per day, week, month or year) over a stated period such as the past month or year. It may be qualitative (frequency only) or semi-quantitative (with standard portion sizes), and it is mainly used to describe usual long-term diet and to link diet with disease in large studies.
Advantages: 1. It is quick, cheap and easy to give to large numbers of people, and can be self-administered or machine-read. 2. It reflects usual intake over a long period, not just a few days, and ranks people by intake. 3. It places a small burden on the respondent.
Disadvantages: 1. It depends on memory and on the person''s judgement of portion sizes. 2. The food list is fixed, so foods may be missed and the list must be adapted to local foods and validated. 3. It gives less accurate absolute amounts of energy and nutrients, with over- or under-reporting.', null, '[{"point": "Explanation: a list of foods/ food groups; the person says how often each is eaten (per day, week, month, year) over a past period; may be qualitative or semi-quantitative (portion sizes); suited to long-term usual intake and diet-disease studies", "marks": 2}, {"point": "Advantages (any two): quick, cheap, easy to give to large groups; self-administered; reflects usual long-term intake; low respondent burden; ranks people by intake", "marks": 1.5}, {"point": "Disadvantages (any two): relies on memory and perception of portion size; fixed food list may miss foods and must be adapted to the culture; less accurate for absolute amounts; over- or under-reporting; must be validated", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nutri2015-part2', 4, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'S3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'S3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 4. Explain the 24-hour dietary recall and write at least two advantages and two disadvantages. (5 marks)', 'The 24-hour dietary recall is a retrospective interview in which a trained interviewer asks the person to recall everything eaten and drunk in the previous 24 hours (or the previous day), including the time, amount, preparation and brand, using probing questions, household measures, food models or photographs. It is repeated on different days, including a weekend, to estimate usual intake.
Advantages: 1. It is quick (20-30 minutes) and cheap, and the respondent burden is low. 2. It can be used with illiterate people and does not alter the usual diet, because the eating has already taken place. 3. It gives detailed intake data and a good estimate of the average intake of a group.
Disadvantages: 1. It depends on memory and honesty, with omission of snacks and under-reporting. 2. One day does not show usual intake because of day-to-day variation, so repeated recalls are needed. 3. Estimating portion sizes is difficult and a trained interviewer is needed.', null, '[{"point": "Explanation: a trained interviewer asks the person to recall all foods and drinks consumed in the previous 24 hours (or previous day), with amounts, using probes, food models/ cups/ photographs; repeated on several days for usual intake", "marks": 2}, {"point": "Advantages (any two): quick (20-30 min); low burden; suitable for illiterate people; does not change the diet because it is retrospective; cheap; good for group averages", "marks": 1.5}, {"point": "Disadvantages (any two): depends on memory and honesty; one day does not show usual intake (day-to-day variation); portion size errors; needs a trained interviewer; under-reporting (obese) and omission of snacks", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nutri2015-part2', 5, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'S4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'S4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question 1: Pulmonary tuberculosis in a young vegetarian nun
Nim Dem is a 22-year-old nun diagnosed with pulmonary TB. She is a vegetarian: she does not eat any meat but eats eggs and dairy products. She weighs 45 kg and is 154 cm tall. She is on anti-TB drugs and comes for a weekly follow-up at your clinic for dietary consultation.

a) Calculate and interpret her nutritional status. (1.5 marks)', 'BMI = weight (kg) / height (m)^2 = 45 / (1.54 x 1.54) = 45 / 2.37 = 19.0 kg/m2. By the WHO adult cut-offs (< 18.5 underweight, 18.5-24.9 normal, 25-29.9 overweight, 30 or more obese) she is in the normal range, but at the lower end; TB raises energy needs and causes weight loss, so she is at high risk of becoming underweight. Her usual weight and recent weight loss should be asked, and her weight, BMI and mid-upper-arm circumference followed at each visit.', null, '[{"point": "BMI = 45 / (1.54 x 1.54) = 45 / 2.37 = 19.0 kg/m2", "marks": 0.75}, {"point": "Interpretation: normal range (18.5-24.9) but at the low end; with active TB she is at risk of undernutrition, so monitor weight (and MUAC)", "marks": 0.75}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1.5,
    162, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nutri2015-case1', 1, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question 1: Pulmonary tuberculosis in a young vegetarian nun
Nim Dem is a 22-year-old nun diagnosed with pulmonary TB. She is a vegetarian: she does not eat any meat but eats eggs and dairy products. She weighs 45 kg and is 154 cm tall. She is on anti-TB drugs and comes for a weekly follow-up at your clinic for dietary consultation.

b) What type of dietary guidance will you offer Nim Dem? (2.5 marks)', '1. A high-energy, high-protein, balanced diet: about 35-40 kcal/kg a day (about 1600-1800 kcal) and 1.2-1.5 g protein/kg (about 55-70 g), to prevent wasting and help healing.
2. Because she eats no meat, protein should come from eggs, milk, curd, cheese, pulses, soybean and nuts, combining cereals and pulses.
3. Small, frequent meals and snacks if her appetite is poor; add milk powder, eggs or oil to porridge and soups.
4. Micronutrient-rich foods: green leafy vegetables, orange and yellow vegetables and fruit, vitamin C foods with iron-rich foods; dairy for calcium; iron, vitamin B12 and zinc need attention in a vegetarian diet.
5. Vitamin B6 (pyridoxine) is given with isoniazid to prevent neuropathy; other supplements only as prescribed.
6. Explain the importance of taking all TB drugs regularly, managing side effects (nausea, loss of appetite - take as advised, small meals), safe food and water, no alcohol or tobacco, and rest. Counselling and family or community support, with weekly follow-up.', null, '[{"point": "Energy- and protein-rich balanced diet (about 35-40 kcal/kg, protein 1.2-1.5 g/kg) in small frequent meals; lacto-ovo foods, pulses, soy, nuts as protein sources", "marks": 1}, {"point": "Micronutrient-rich foods (green leafy vegetables, fruit, vitamin C with iron foods), adequate fluids; vitamin B6 with isoniazid; supplements as prescribed", "marks": 0.75}, {"point": "Advice on drug side effects, taking drugs, food hygiene, avoiding alcohol/ tobacco, rest/ light activity; counselling, family support, weekly follow-up", "marks": 0.75}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nutri2015-case1', 2, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question 1: Pulmonary tuberculosis in a young vegetarian nun
Nim Dem is a 22-year-old nun diagnosed with pulmonary TB. She is a vegetarian: she does not eat any meat but eats eggs and dairy products. She weighs 45 kg and is 154 cm tall. She is on anti-TB drugs and comes for a weekly follow-up at your clinic for dietary consultation.

c) Plan a one-day meal for Nim Dem that would at least meet the average daily requirement of all nutrients. (7.5 marks)', 'Target: about 1800-2000 kcal and 55-75 g protein (lacto-ovo vegetarian, local foods). Approximate one-day plan:
Early morning: milk tea (100 mL milk, 1 tsp sugar) - 85 kcal, 3 g protein.
Breakfast: 2 chapati (200 kcal, 6 g), 1 egg omelette in 1 tsp oil (125 kcal, 6.5 g), 1 cup stir-fried vegetables (60 kcal, 2 g).
Mid-morning: 1 banana and 15 g roasted soybean (155 kcal, 6.5 g).
Lunch: 1 cup red rice (200 kcal, 4 g), 1/2 cup dal (115 kcal, 8 g), 1/2 cup vegetables with 20 g cheese (110 kcal, 5 g), 1/2 cup cooked green leafy vegetables (40 kcal, 3 g), 3/4 cup curd (75 kcal, 4 g).
Evening: milk tea (85 kcal, 3 g) with 1 boiled potato or maize cob (80 kcal, 2 g).
Dinner: 1 cup red rice (200 kcal, 4 g), 40 g paneer with vegetables (160 kcal, 8 g), 1/2 cup dal (115 kcal, 8 g), 1 fruit such as apple or orange (55 kcal). 
Total about 1850 kcal and 75 g protein (cooking oil about 3 teaspoons for the day is included approximately). Dal, leafy greens and soybean give iron (taken with the vitamin C of fruit and vegetables); milk, curd and cheese give calcium and vitamin B12; egg gives B12 and zinc; orange and green vegetables give vitamin A. If appetite is poor, split the plan into 6 small meals. (Values are approximate, from standard food composition tables.)', null, '[{"point": "Energy and protein target stated (about 1800-2000 kcal, 55-75 g protein) and meals planned across the day (early tea, breakfast, mid-morning, lunch, evening, dinner)", "marks": 2}, {"point": "Food groups: cereals (red rice, chapati), pulses/ dal, milk/ curd/ cheese, egg, vegetables including green leafy, fruit, nuts/ soybean, oil: with amounts", "marks": 3}, {"point": "Nutrient adequacy checked: protein, iron (dal, leafy vegetables + vitamin C), calcium (milk, cheese), vitamin A (orange fruit, greens), vitamin B12 (milk, egg); approximate totals; local foods and acceptable to a vegetarian", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 7.5,
    810, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nutri2015-case1', 3, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'C1Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C1Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 4.5, 1 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question 1: Pulmonary tuberculosis in a young vegetarian nun
Nim Dem is a 22-year-old nun diagnosed with pulmonary TB. She is a vegetarian: she does not eat any meat but eats eggs and dairy products. She weighs 45 kg and is 154 cm tall. She is on anti-TB drugs and comes for a weekly follow-up at your clinic for dietary consultation.

d) Nim Dem is at risk of developing deficiency of which micronutrients? (1 marks)', 'She is at risk of deficiency of vitamin B6 (pyridoxine) because isoniazid blocks it, vitamin B12 and iron and zinc (vegetarian diet with phytates, and TB itself), vitamin D (TB, little sun in a monastery and rifampicin effect), vitamin A and calcium. People starting TB treatment often have low vitamins A, D and E and low iron, zinc and selenium (WHO).', null, '[{"point": "Any four: vitamin B6 (isoniazid), vitamin B12 (vegetarian), iron, zinc, vitamin D, vitamin A, calcium, selenium", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nutri2015-case1', 4, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'C1Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C1Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'C1Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question 1: Pulmonary tuberculosis in a young vegetarian nun
Nim Dem is a 22-year-old nun diagnosed with pulmonary TB. She is a vegetarian: she does not eat any meat but eats eggs and dairy products. She weighs 45 kg and is 154 cm tall. She is on anti-TB drugs and comes for a weekly follow-up at your clinic for dietary consultation.

e) How would you monitor nutrition adequacy for Nim Dem? (2.5 marks)', 'Weekly at each visit: (1) Anthropometry - body weight (the key indicator; a loss or no gain in a month is a warning sign), BMI and MUAC; (2) Dietary intake - a 24-hour recall or food diary checked against the plan, appetite, vomiting or nausea; (3) Clinical - signs of anaemia and vitamin deficiencies (pallor, glossitis, cheilosis, numbness of feet), general condition, side effects of drugs; (4) Laboratory when available - haemoglobin, serum albumin, liver function; (5) TB treatment progress - sputum conversion, adherence. Revise the diet according to the findings.', null, '[{"point": "Anthropometry: weight at every weekly visit, BMI, MUAC; target gain of about 0.5 kg a week/ no loss", "marks": 1}, {"point": "Diet: 24-hour recall or food diary, appetite, meal pattern, intake against the plan", "marks": 0.5}, {"point": "Clinical and laboratory: signs of deficiency, haemoglobin, albumin where available, drug side effects (nausea, jaundice, neuropathy), TB treatment response and adherence", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nutri2015-case1', 5, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'C1Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C1Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C1Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question 1: Pulmonary tuberculosis in a young vegetarian nun
Nim Dem is a 22-year-old nun diagnosed with pulmonary TB. She is a vegetarian: she does not eat any meat but eats eggs and dairy products. She weighs 45 kg and is 154 cm tall. She is on anti-TB drugs and comes for a weekly follow-up at your clinic for dietary consultation.

f) Malnutrition has a multifactorial aetiology. Explain the causes of malnutrition in the developing world using the conceptual framework for malnutrition (UNICEF/ FAO), with a focus on the relationship between nutrition and infection. (10 marks)', 'The conceptual framework of the causes of malnutrition (UNICEF 1990, used by FAO and WHO) has three levels.
1. Immediate causes: inadequate dietary intake (too little food or poor quality) and disease (infection). They affect each other.
2. Underlying causes: household food insecurity (poor access to enough, safe, nutritious food); inadequate maternal and child care and feeding practices; unhealthy household environment (unsafe water, poor sanitation and hygiene) and inadequate health services.
3. Basic causes: the way resources are controlled - economic, political, social and cultural structures, poverty, low education, inequality, conflict and climate - which decide the underlying causes.
Nutrition and infection: they form a vicious cycle. Infection reduces appetite and food intake, causes vomiting and diarrhoea that lose nutrients, impairs absorption, raises metabolic needs (fever) and causes nutrient losses, so it leads to malnutrition. Malnutrition weakens immunity and the gut barrier, so infections become more frequent, longer and more severe. Examples: diarrhoea, measles, pneumonia, worms, tuberculosis (as in Nim Dem, where TB causes wasting and undernutrition increases the risk of TB).
Breaking the cycle: promote breastfeeding and complementary feeding, immunisation, ORS and zinc for diarrhoea, deworming, vitamin A, clean water, sanitation and hand washing, treatment of infections, food security and nutrition education, and action on poverty and women''s education.', null, '[{"point": "Framework: immediate causes - inadequate dietary intake and disease; underlying causes - household food insecurity, inadequate maternal and child care, unhealthy environment and poor health services; basic causes - resources, economic, political and social structure, poverty", "marks": 4}, {"point": "Nutrition-infection cycle: infection lowers appetite, increases losses (diarrhoea, vomiting), reduces absorption, raises metabolic needs, nutrient losses; malnutrition weakens immunity, so infections are more frequent, longer and more severe", "marks": 4}, {"point": "Example and breaking the cycle: diarrhoea, measles, TB, worms, HIV; interventions - breastfeeding, immunisation, ORS/ zinc, deworming, WASH, food security, education, health services", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nutri2015-case1', 6, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'C1Q6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C1Q6' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question 2: Poorly controlled type 2 diabetes
Mrs Phum Maya is a 60-year-old woman with known type 2 diabetes for the last 8 years. She has not had a medical check-up for the last 6 months. She is now admitted to the medical ward with fatigue, blurred vision, urinary incontinence and bouts of giddiness. Her laboratory results: fasting blood glucose 200 mg/dl, post-prandial glucose 400 mg/dl, HbA1c 8%, serum cholesterol 214 mg/dl and triglyceride 275 mg/dl. Her weight is 80 kg and height 160 cm. She says she did not come for follow-up because she was always told to reduce weight and stop eating sweets and fats, and she could not comply.

a) If Mrs Phum Maya had come to the hospital for the first time, how would you have known that she was diabetic? Describe the diagnostic procedure for diabetes. (5 marks)', 'Suspect diabetes from symptoms (polyuria, polydipsia, polyphagia, unexplained weight loss, fatigue, blurred vision, recurrent infections, slow-healing wounds) and risk factors (age over 45, overweight, family history, inactivity, gestational diabetes). Diagnostic tests (WHO/ADA): (1) fasting plasma glucose 126 mg/dl (7.0 mmol/L) or more after at least 8 hours without food; (2) 2-hour plasma glucose 200 mg/dl (11.1 mmol/L) or more in an oral glucose tolerance test with 75 g glucose; (3) HbA1c 6.5% or more; (4) random plasma glucose 200 mg/dl or more with classic symptoms. Without clear symptoms, a positive result is confirmed by repeating on another day. Prediabetes: FPG 100-125 mg/dl or HbA1c 5.7-6.4%. Mrs Maya''s values (fasting 200, post-prandial 400, HbA1c 8%) are all in the diabetic range.', null, '[{"point": "Clinical suspicion: symptoms (polyuria, polydipsia, polyphagia, weight loss, fatigue, blurred vision, slow healing, infections) and risk factors (age, obesity, family history)", "marks": 1.5}, {"point": "Tests (WHO/ADA): fasting plasma glucose 126 mg/dl or more (after 8 h fast); 2-h OGTT (75 g) 200 mg/dl or more; HbA1c 6.5% or more; random glucose 200 mg/dl or more with symptoms", "marks": 2.5}, {"point": "Confirm by repeating on another day unless clear symptoms; prediabetes ranges; her values (FBG 200, PPBS 400, HbA1c 8%) are diabetic", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nutri2015-case2', 1, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question 2: Poorly controlled type 2 diabetes
Mrs Phum Maya is a 60-year-old woman with known type 2 diabetes for the last 8 years. She has not had a medical check-up for the last 6 months. She is now admitted to the medical ward with fatigue, blurred vision, urinary incontinence and bouts of giddiness. Her laboratory results: fasting blood glucose 200 mg/dl, post-prandial glucose 400 mg/dl, HbA1c 8%, serum cholesterol 214 mg/dl and triglyceride 275 mg/dl. Her weight is 80 kg and height 160 cm. She says she did not come for follow-up because she was always told to reduce weight and stop eating sweets and fats, and she could not comply.

b) Plan a meal taking into consideration her diabetes, overweight and raised blood lipids. (7.5 marks)', 'Her BMI is 80 / 1.6^2 = 31.3 (obese) and ideal weight is about 60 kg. Aim: weight loss, glucose and lipid control. Prescription: about 1400-1500 kcal (20-25 kcal/kg ideal weight); carbohydrate about 55% (mainly complex, high fibre, low glycaemic index), protein about 17% (about 60 g, 1 g/kg ideal weight), fat about 25% (saturated fat under 7%, no trans fat), fibre 25-30 g, salt below 5 g.
Exchange plan: cereals 5 (red rice, whole wheat or buckwheat; one exchange = 30 g raw grain), pulses 2, skimmed milk or curd 2 cups, vegetables 3 or more (green leafy and others, free), fruit 2 (apple, orange, guava; no juice), egg or fish 2, oil 5 teaspoons.
Sample day: Breakfast: 1 cup oatmeal or 2 chapati, 1 egg, vegetables, tea without sugar. Mid-morning: 1 apple. Lunch: 1 cup cooked red rice, 1 cup dal, 2 cups vegetables/ salad, 1/2 cup curd. Evening: skimmed-milk tea, roasted soybean 15 g. Dinner: 1 cup cooked rice or 2 chapati, fish or egg or paneer curry, 1 cup vegetables, 1 small fruit. Eat at regular times and do not skip meals.
Avoid: sugar, sweets, jams, sweet drinks and fruit juices, refined flour and white bread, fried and oily foods (pakoda, puri), butter, ghee, cheese in excess, fatty red meat, organ meats, processed food and salty foods. Add 30 minutes of walking daily.', null, '[{"point": "Her needs: BMI 80/1.6^2 = 31.3 (obese); reduce weight - about 1400-1500 kcal (20-25 kcal/kg of ideal weight 60 kg); carbohydrate about 50-55% (complex, low GI), protein about 1 g/kg ideal weight (60 g), fat under 30% (saturated < 7%), fibre 25-30 g, low salt", "marks": 3}, {"point": "Meal pattern: 3 meals and 2-3 small snacks at fixed times; sample foods with amounts - cereal 5 exchanges, pulses 2, skimmed milk 2, vegetables 3 or more, fruit 2, egg/ fish 2, oil 5 tsp", "marks": 3}, {"point": "Avoid sugar, sweets, juices, refined cereals, fried and fatty foods, butter, red meat; use whole grains, leafy vegetables, pulses, fish, nuts in small amounts", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 7.5,
    810, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nutri2015-case2', 2, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 4.5, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question 2: Poorly controlled type 2 diabetes
Mrs Phum Maya is a 60-year-old woman with known type 2 diabetes for the last 8 years. She has not had a medical check-up for the last 6 months. She is now admitted to the medical ward with fatigue, blurred vision, urinary incontinence and bouts of giddiness. Her laboratory results: fasting blood glucose 200 mg/dl, post-prandial glucose 400 mg/dl, HbA1c 8%, serum cholesterol 214 mg/dl and triglyceride 275 mg/dl. Her weight is 80 kg and height 160 cm. She says she did not come for follow-up because she was always told to reduce weight and stop eating sweets and fats, and she could not comply.

c) What are the probable symptoms she would experience with her current level of laboratory findings? (2.5 marks)', 'With fasting glucose 200 and post-meal 400 mg/dl: frequent urination (polyuria, with urgency or incontinence), excessive thirst (polydipsia), increased hunger (polyphagia), fatigue and weakness, blurred vision, dry mouth and dry itchy skin, giddiness from dehydration, recurrent urinary, skin and fungal infections, slow wound healing and tingling or numbness of the feet. Raised cholesterol and triglyceride cause no symptoms but increase the risk of heart disease and stroke.', null, '[{"point": "Hyperglycaemic symptoms: polyuria (and incontinence), polydipsia, polyphagia, fatigue/ weakness, blurred vision", "marks": 1.5}, {"point": "Others: weight loss, dry skin, itching, recurrent infections (urinary, skin, fungal), slow wound healing, numbness/ tingling, giddiness from dehydration; high lipids usually silent", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nutri2015-case2', 3, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question 2: Poorly controlled type 2 diabetes
Mrs Phum Maya is a 60-year-old woman with known type 2 diabetes for the last 8 years. She has not had a medical check-up for the last 6 months. She is now admitted to the medical ward with fatigue, blurred vision, urinary incontinence and bouts of giddiness. Her laboratory results: fasting blood glucose 200 mg/dl, post-prandial glucose 400 mg/dl, HbA1c 8%, serum cholesterol 214 mg/dl and triglyceride 275 mg/dl. Her weight is 80 kg and height 160 cm. She says she did not come for follow-up because she was always told to reduce weight and stop eating sweets and fats, and she could not comply.

d) What can you infer from her HbA1c level? (1.5 marks)', 'HbA1c reflects the average blood glucose over the past 2-3 months. 8% corresponds to an average glucose of about 180 mg/dl (10 mmol/L), well above the usual target of below 7%, so her diabetes has been poorly controlled for months. It shows poor adherence and puts her at high risk of microvascular and macrovascular complications. Her treatment, diet and monitoring need to be reviewed.', null, '[{"point": "HbA1c 8% = average blood glucose about 180 mg/dl over the past 2-3 months (about 10 mmol/L): poor long-term control (target below 7%)", "marks": 1}, {"point": "Higher risk of complications; needs treatment review, diet, drugs, monitoring", "marks": 0.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1.5,
    162, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nutri2015-case2', 4, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'C2Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C2Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'C2Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question 2: Poorly controlled type 2 diabetes
Mrs Phum Maya is a 60-year-old woman with known type 2 diabetes for the last 8 years. She has not had a medical check-up for the last 6 months. She is now admitted to the medical ward with fatigue, blurred vision, urinary incontinence and bouts of giddiness. Her laboratory results: fasting blood glucose 200 mg/dl, post-prandial glucose 400 mg/dl, HbA1c 8%, serum cholesterol 214 mg/dl and triglyceride 275 mg/dl. Her weight is 80 kg and height 160 cm. She says she did not come for follow-up because she was always told to reduce weight and stop eating sweets and fats, and she could not comply.

e) Write at least five complications of diabetes. Identify some of the complications from Mrs Phum Maya''s history. (2.5 marks)', 'Complications: diabetic retinopathy (and cataract), nephropathy (kidney failure), peripheral and autonomic neuropathy, coronary heart disease, stroke, peripheral arterial disease with foot ulcers and amputation, recurrent infections, and acute complications - diabetic ketoacidosis, hyperosmolar state and hypoglycaemia. In Mrs Maya: blurred vision suggests retinopathy (or cataract), urinary incontinence may be from autonomic neuropathy (bladder), giddiness may be from neuropathy, dehydration or low blood pressure, and fatigue may reflect anaemia or early kidney disease. Her raised cholesterol and triglycerides plus obesity put her at high risk of heart disease and stroke.', null, '[{"point": "Five complications: retinopathy, nephropathy, neuropathy, coronary heart disease/ stroke, peripheral vascular disease/ diabetic foot, infections, DKA/ hyperosmolar state, hypoglycaemia", "marks": 1.5}, {"point": "Her history: blurred vision (retinopathy or cataract), urinary incontinence (autonomic neuropathy/ neurogenic bladder), giddiness (neuropathy/ hypotension/ hypoglycaemia), fatigue (anaemia/ kidney disease); dyslipidaemia and obesity raise cardiovascular risk", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nutri2015-case2', 5, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'C2Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C2Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C2Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question 2: Poorly controlled type 2 diabetes
Mrs Phum Maya is a 60-year-old woman with known type 2 diabetes for the last 8 years. She has not had a medical check-up for the last 6 months. She is now admitted to the medical ward with fatigue, blurred vision, urinary incontinence and bouts of giddiness. Her laboratory results: fasting blood glucose 200 mg/dl, post-prandial glucose 400 mg/dl, HbA1c 8%, serum cholesterol 214 mg/dl and triglyceride 275 mg/dl. Her weight is 80 kg and height 160 cm. She says she did not come for follow-up because she was always told to reduce weight and stop eating sweets and fats, and she could not comply.

f) What are the main causes of type 2 diabetes? (2.5 marks)', 'Type 2 diabetes results from insulin resistance (muscle, liver and fat cells respond poorly to insulin) combined with a relative lack of insulin because the pancreatic beta cells cannot compensate. Contributing causes and risk factors: overweight and obesity (especially abdominal), physical inactivity, an unhealthy diet high in refined carbohydrate, sugar and fat, increasing age, family history and genetic factors, previous gestational diabetes, polycystic ovary syndrome, hypertension and dyslipidaemia, smoking and some ethnic groups.', null, '[{"point": "Insulin resistance with relative insulin deficiency (beta-cell failure)", "marks": 1}, {"point": "Risk factors: obesity (central), physical inactivity, unhealthy diet, age, family history/ genetics, gestational diabetes, PCOS, hypertension, smoking, ethnicity", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nutri2015-case2', 6, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'C2Q6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C2Q6' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'C2Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'C2Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C2Q6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question 2: Poorly controlled type 2 diabetes
Mrs Phum Maya is a 60-year-old woman with known type 2 diabetes for the last 8 years. She has not had a medical check-up for the last 6 months. She is now admitted to the medical ward with fatigue, blurred vision, urinary incontinence and bouts of giddiness. Her laboratory results: fasting blood glucose 200 mg/dl, post-prandial glucose 400 mg/dl, HbA1c 8%, serum cholesterol 214 mg/dl and triglyceride 275 mg/dl. Her weight is 80 kg and height 160 cm. She says she did not come for follow-up because she was always told to reduce weight and stop eating sweets and fats, and she could not comply.

g) Outline a strategy to create awareness about diabetes for the promotion of health and wellness in the community. (3.5 marks)', 'Objective: increase community knowledge of diabetes risk factors, symptoms, prevention and early screening, and encourage healthy diet and physical activity. Target groups: adults over 30, those with family history or overweight, schools, workplaces, monastic institutions and the general public. Activities: (1) mass media, social media and posters in local languages; (2) health talks and demonstrations of healthy local meals by health workers and village health workers; (3) screening camps (blood glucose, BMI, blood pressure) with referral; (4) school health programmes and healthy canteens; (5) community walking and exercise groups, healthy workplace and monastery policies; (6) support groups for people with diabetes and counselling on diet, foot care and medication. Partners: Ministry of Health, Ministry of Education, local governments, religious institutions, VHWs, media and civil society. Evaluation: number screened, knowledge and behaviour surveys, new cases detected early and control rates.', null, '[{"point": "Objective and target groups: raise knowledge about risk factors, early symptoms, screening, healthy diet and exercise; community, schools, workplaces, monasteries", "marks": 1}, {"point": "Activities: IEC/ BCC messages through media, health talks, village health workers, screening camps, school programmes, walking groups; ministry and local government partners; use local foods/ language", "marks": 1.5}, {"point": "Partners and evaluation: MoH, schools, dzongkhag/ gewog, religious institutions, VHWs, media; indicators - people screened, knowledge, behaviour; follow-up", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3.5,
    378, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nutri2015-case2', 7, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'C2Q7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C2Q7' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 2.0, 1 from me_q where key = 'C2Q7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C2Q7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'When energy intake is adequate, the body''s need for dietary protein for tissue building is lower because carbohydrate and fat supply the energy. This effect is called', null, 'When enough non-protein energy is eaten, dietary protein is not burnt for energy but used for tissue synthesis: carbohydrate and fat ''spare'' protein.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2015, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Specific dynamic action', false, 1), ('B', 'Protein sparing', true, 2), ('C', 'Protein turnover', false, 3), ('D', 'Protein denaturation', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'WHO recommends that saturated fatty acids should provide less than ______ of total energy intake in adults', null, 'WHO (2023 guideline): saturated fat under 10% and trans fat under 1% of total energy.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2015, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '40%', false, 1), ('B', '10%', true, 2), ('C', '30%', false, 3), ('D', '20%', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is a normal inhabitant of the human gut that causes food poisoning mainly when food is kept warm for long, after cooking?', null, 'C. perfringens spores survive cooking in meat dishes and multiply when the food is cooled slowly or kept warm; V. cholerae, Shigella and S. typhi are not normal gut flora.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2015, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Salmonella typhi', false, 1), ('B', 'Shigella dysenteriae', false, 2), ('C', 'Vibrio cholerae', false, 3), ('D', 'Clostridium perfringens', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following foods is a rich source of potassium?', null, 'Bananas, along with other fruits, vegetables and pulses, are rich in potassium; sugar and oil contain almost none.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2015, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'N4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Cooking oil', false, 1), ('B', 'Banana', true, 2), ('C', 'White rice', false, 3), ('D', 'Refined sugar', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Pellagra, with dermatitis on sun-exposed skin, diarrhoea and dementia, is caused by deficiency of', null, 'Pellagra (''three Ds'': dermatitis, diarrhoea, dementia) is due to niacin deficiency, as in diets based mainly on maize.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2015, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'N5', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Thiamine', false, 1), ('B', 'Niacin', true, 2), ('C', 'Vitamin C', false, 3), ('D', 'Vitamin D', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'According to WHO, the weight-for-height Z score below -3 SD in a child 6-59 months old indicates', null, 'Weight-for-height below -3 SD (or MUAC under 115 mm, or oedema) defines severe acute malnutrition.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2015, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'N6', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Overweight', false, 1), ('B', 'Moderate stunting', false, 2), ('C', 'Normal nutrition', false, 3), ('D', 'Severe acute malnutrition', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The body mass index (BMI) is calculated as', null, 'BMI = weight (kg) / height (m)^2; WHO adult normal range is 18.5-24.9 kg/m2.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2015, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'N7', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Weight in kg multiplied by height in metres', false, 1), ('B', 'Weight in kg divided by height in metres squared', true, 2), ('C', 'Weight in kg divided by height in centimetres', false, 3), ('D', 'Height in metres divided by weight in kg', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is the most reliable way to prevent iodine deficiency in a population?', null, 'Universal salt iodisation is the WHO-recommended, cost-effective strategy against iodine deficiency disorders.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2015, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'N8', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Universal salt iodisation', true, 1), ('B', 'Giving iron tablets', false, 2), ('C', 'Eating more fruit', false, 3), ('D', 'Drinking boiled water', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N8';
commit;
