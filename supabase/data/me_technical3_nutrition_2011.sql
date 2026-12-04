-- ME Paper III (Technical, Nutrition and Dietetics): BCSE 2011, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'nutrition-and-dietetics', 'Nutrition and Dietetics' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'nutrition-dietetics') is null then raise exception 'unknown specialisation nutrition-dietetics'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'World Breastfeeding Week is observed during', null, 'World Breastfeeding Week is held every year from 1 to 7 August (WABA, WHO, UNICEF).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '1st week of August', true, 1), ('B', '1st week of July', false, 2), ('C', '2nd week of May', false, 3), ('D', 'Last week of September', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which milk is said to have a high amount of fat?', null, 'Buffalo milk has about 6-8% fat, more than cow milk (about 3.5-4%) and breast milk (about 3.5-4.5%).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Buffalo milk', true, 1), ('B', 'Cow milk', false, 2), ('C', 'Skimmed milk', false, 3), ('D', 'Breast milk', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which enzyme is responsible for the development of rancid flavours in milk?', null, 'Lipase splits milk fat into free fatty acids (such as butyric acid), causing hydrolytic rancidity and off-flavours.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Phosphatase', false, 1), ('B', 'Lactase', false, 2), ('C', 'Paracasein', false, 3), ('D', 'Lipase', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'According to the Bhutan Multiple Indicator Survey (BMIS) 2010, the stunting prevalence among children under five in Bhutan was', null, 'BMIS 2010 found 33.5% of children under five stunted (height-for-age below -2 SD).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '29.9%', false, 1), ('B', '33.4%', false, 2), ('C', '33.5%', true, 3), ('D', '33.2%', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '1 gram of fat will give', null, 'Fat gives 9 kcal/g; carbohydrate and protein give 4 kcal/g (alcohol 7 kcal/g).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M11' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '9 kcal', true, 1), ('B', '4 kcal', false, 2), ('C', '7 kcal', false, 3), ('D', '5 kcal', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Banana releases ______ gas to help ripen itself', null, 'Ripening fruits such as bananas produce ethylene, a plant hormone that speeds ripening.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M12' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Nitrogen', false, 1), ('B', 'Carbon dioxide', false, 2), ('C', 'Ethylene', true, 3), ('D', 'Methylene', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The normal specific gravity of cow''s milk is about', null, 'The specific gravity of cow''s milk is about 1.028-1.034 (average about 1.032); adding water lowers it.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M13', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M13' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '1.03', true, 1), ('B', '1.04', false, 2), ('C', '1.00', false, 3), ('D', '1.02', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Enzyme which is used as a stabiliser in beer and other beverages and also as a meat tenderiser', null, 'Papain (from papaya) breaks down proteins: it tenderises meat and prevents chill haze in beer (chill-proofing).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M14', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M14' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Anthocyanase', false, 1), ('B', 'Glycosidases', false, 2), ('C', 'Amylase', false, 3), ('D', 'Papain', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'One serving of cooked rice is about', null, 'In common food-group guidance, half a cup of cooked rice counts as one serving of grains.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M19', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M19' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '1 cup rice', false, 1), ('B', '1/2 cup rice', true, 2), ('C', '1/4 cup rice', false, 3), ('D', '2 cups rice', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Infantile beriberi is caused due to deficiency of', null, 'Infantile beriberi occurs in breastfed babies of thiamine-deficient mothers (diets of polished rice).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M23', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M23' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Vitamin C', false, 1), ('B', 'Thiamine', true, 2), ('C', 'Riboflavin', false, 3), ('D', 'Niacin', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M23';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Bhutan was declared as having eliminated IDD as a public health problem in the year', null, 'Bhutan was recognised as having eliminated iodine deficiency disorders as a public health problem in 2003, through universal salt iodisation.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M27', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M27' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '2005', false, 1), ('B', '2010', false, 2), ('C', '2003', true, 3), ('D', '2001', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M27';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'An adult weighing 10% more than standard weight is', null, 'By the older weight-for-height standards, 10-20% above desirable weight is overweight and more than 20% is obesity.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M28', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M28' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Mild obesity', false, 1), ('B', 'Moderate obesity', false, 2), ('C', 'Overweight', true, 3), ('D', 'Severe obesity', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M28';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Fats from animal foods such as butter, ghee, lard and fatty meat are mainly', null, 'Butter, ghee, lard and fatty meat are rich in saturated fatty acids; plant oils and fish are rich in unsaturated fats.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M29', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M29' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Essential fatty acids', false, 1), ('B', 'Trans fats', false, 2), ('C', 'Unsaturated fats', false, 3), ('D', 'Saturated fats', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M29';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '______ is about thirty times sweeter than sucrose', null, 'Cyclamate is about 30-50 times sweeter than sucrose; aspartame is about 200 times and saccharin about 300-500 times.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M30', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M30' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Aspartame', false, 1), ('B', 'Cyclamate', true, 2), ('C', 'Saccharin', false, 3), ('D', 'Alitame', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M30';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 1. A patient has a blood cholesterol of less than 140 mg/dL, a random blood sugar of more than 250 mg/dL, a serum creatinine of 3.5 mg/dL and a blood pressure of 150/100 mmHg. What kind of diet would you prescribe as a dietician? Plan a day''s menu for the patient. (10 marks)', 'Interpretation: random blood sugar above 250 mg/dL shows uncontrolled diabetes; serum creatinine 3.5 mg/dL shows marked kidney impairment (chronic kidney disease, probably diabetic nephropathy); 150/100 mmHg is hypertension (stage 1-2); total cholesterol below 140 mg/dL is normal, so no strict lipid diet is needed, but fat should still be heart-healthy.
Diet prescribed: a combined diabetic, renal (protein-controlled) and low-sodium diet.
- Energy: 25-35 kcal/kg ideal body weight (about 1600-1800 kcal for a 55-60 kg adult) to keep a healthy weight and prevent muscle breakdown.
- Carbohydrate: about 50-55% of energy from complex, high-fibre, low-GI foods (red rice, buckwheat, whole wheat), spread evenly over 3 meals and 2-3 snacks; no sugar, sweets, honey or sugary drinks.
- Protein: restricted to about 0.6-0.8 g/kg/day (about 40-45 g) before dialysis, at least half from high biological value foods (egg white, chicken, fish, milk) - to slow kidney damage; increased if dialysis starts.
- Fat: about 25-30% of energy, mainly vegetable oils (mustard, sunflower); avoid butter, ghee, fried and fatty meat, vanaspati.
- Sodium: less than 2 g a day (less than 5 g salt) - no added salt at the table, avoid ezay, pickles, dried salted meat and fish, chips, instant noodles and processed foods.
- Potassium and phosphorus: limit according to blood levels - leach vegetables (peel, cut, soak and boil in plenty of water), choose low-potassium fruits (apple, pear, pineapple), limit dal, nuts, dried fruits, cola drinks and large amounts of milk.
- Fluid: according to urine output and swelling.
Sample day''s menu (about 1700 kcal, about 45 g protein, low salt):
- Early morning: tea without sugar (or with sweetener) + 2 plain crackers.
- Breakfast: 1 cup cooked oats/ wheat porridge made with water and 1/2 cup milk + 1 boiled egg white + 1 small apple.
- Mid-morning: 1 cup leached vegetable soup (no salt) or 1 pear.
- Lunch: 1 cup cooked red rice + 1 small bowl leached cabbage/ beans/ pumpkin curry cooked with 1 tsp oil + 30 g chicken or fish (no added salt) + cucumber salad with lemon.
- Evening: 1 cup tea without sugar + 1 small chapati or 2 rice crackers.
- Dinner: 2 small chapatis or 3/4 cup rice + leached vegetable curry (cauliflower, radish, gourd) + 1/2 small bowl thin dal.
- Bedtime: 1/2 cup milk (if potassium and phosphorus are normal).
Advice: eat at regular times with medicines/insulin, keep active as advised, and monitor blood glucose, blood pressure, creatinine and electrolytes regularly.', null, '[{"point": "Interpretation: uncontrolled diabetes (RBS > 250), impaired kidney function/ CKD (creatinine 3.5 - likely diabetic nephropathy), hypertension (150/100); cholesterol normal", "marks": 2}, {"point": "Diet prescription: diabetic + renal + low-salt diet - energy about 25-35 kcal/kg (e.g. 1600-1800 kcal), carbohydrate controlled, complex/ low GI, no added sugar, evenly spread meals; protein restricted 0.6-0.8 g/kg (about 40-45 g) mostly high biological value", "marks": 2}, {"point": "Sodium < 2 g/day (no added salt, ezay, pickles, processed foods); potassium and phosphorus controlled according to blood levels (leach vegetables, limit dal/ nuts/ dairy, colas); fluid by urine output; fat mainly unsaturated, no trans fat", "marks": 2}, {"point": "Day''s menu with portions: 3 meals + 2-3 snacks, red rice/ chapati portions, vegetables (leached), small portions of egg/ chicken/ fish/ milk, fruit low in potassium (apple, pear), no sweets, low salt, cooking with little oil", "marks": 3}, {"point": "Monitoring/ advice: blood glucose, BP, creatinine, electrolytes; with medicines/ insulin; physical activity", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nutri2011-part2', 1, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'S1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'S1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'S1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 2. Draw a table showing the deficiency diseases of vitamins A, B1, D, E and K, and write down the vitamin-rich food sources for each. (10 marks)', '| Vitamin | Deficiency disease / signs | Rich food sources |
| A (retinol) | Night blindness, xerophthalmia (Bitot''s spots, corneal xerosis, keratomalacia - blindness), dry rough skin (follicular hyperkeratosis), poor immunity and more infections | Liver, egg yolk, milk, butter, ghee, cheese, fish liver oil; beta-carotene in dark green leafy vegetables, carrot, pumpkin, sweet potato, mango, papaya |
| B1 (thiamine) | Beriberi - dry (peripheral neuritis, weakness), wet (oedema, heart failure), infantile beriberi; Wernicke-Korsakoff syndrome in alcoholics | Whole cereals, unpolished or parboiled rice, wheat flour (atta), pulses, groundnuts, pork, yeast, fortified foods |
| D (calciferol) | Rickets in children (bowed legs, delayed closure of fontanelle), osteomalacia in adults, low blood calcium, osteoporosis | Sunlight on the skin (main source), fish liver oil, oily fish, egg yolk, liver, fortified milk and margarine |
| E (tocopherol) | Rare: haemolytic anaemia in premature infants, peripheral neuropathy, muscle weakness, loss of balance (ataxia), poor vision | Vegetable oils (sunflower, safflower, wheat-germ oil), nuts and seeds, green leafy vegetables, whole grains |
| K (phylloquinone/ menaquinone) | Bleeding: haemorrhagic disease (vitamin K deficiency bleeding) of the newborn, prolonged prothrombin time, easy bruising, bleeding gums | Green leafy vegetables (spinach, cabbage, broccoli), soya bean and other vegetable oils, liver; also made by bacteria in the large intestine |', null, '[{"point": "Vitamin A: night blindness, xerophthalmia (Bitot''s spots, keratomalacia), poor immunity, follicular hyperkeratosis | liver, egg yolk, milk/ butter/ ghee, fish liver oil; carotenes in dark green leafy vegetables, carrot, pumpkin, mango, papaya", "marks": 2}, {"point": "Vitamin B1 (thiamine): beriberi (wet - heart failure, oedema; dry - neuritis; infantile), Wernicke-Korsakoff syndrome | whole grains, unpolished/ parboiled rice, pulses, nuts, pork, yeast, fortified cereals", "marks": 2}, {"point": "Vitamin D: rickets (children), osteomalacia (adults), osteoporosis, hypocalcaemia | sunlight on skin, fish liver oil, oily fish, egg yolk, liver, fortified milk", "marks": 2}, {"point": "Vitamin E: haemolytic anaemia (premature infants), neuropathy, muscle weakness, ataxia | vegetable oils (sunflower, wheat germ), nuts, seeds, green leafy vegetables", "marks": 2}, {"point": "Vitamin K: bleeding/ haemorrhagic disease of the newborn, prolonged prothrombin time, easy bruising | green leafy vegetables (spinach, cabbage, broccoli), soya bean oil, liver; made by gut bacteria", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nutri2011-part2', 2, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'S2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'S2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'S2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question 1: Therapeutic diets and tube feeding
This question is about therapeutic diets, tube feeding, and planning a diet for a low-income patient with diabetes, hypertension and heart disease.

1. Define therapeutic diet. (1.5 marks)', 'A therapeutic diet is a modification of the normal balanced diet, prescribed by a doctor or dietitian, to treat or control a disease, correct a deficiency or prevent complications - by changing its consistency (liquid, soft), energy, one or more nutrients (protein, fat, sodium, fibre), or meal frequency. Examples: diabetic, renal, low-sodium, high-protein and liquid diets.', null, '[{"point": "A modification of the normal (balanced) diet planned to treat or manage a disease/ condition or prevent complications", "marks": 1}, {"point": "Changes in consistency, energy, nutrients, texture or feeding frequency according to the patient''s needs (e.g. diabetic, renal, low-salt diet)", "marks": 0.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1.5,
    162, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nutri2011-case1', 1, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question 1: Therapeutic diets and tube feeding
This question is about therapeutic diets, tube feeding, and planning a diet for a low-income patient with diabetes, hypertension and heart disease.

2. Elaborate on the different types of therapeutic diets, considering the energy, protein and fat each would provide. (7.5 marks)', 'Therapeutic diets are grouped by the change made to the normal diet:
1. Consistency-modified diets:
- Clear liquid diet - water, clear soups, strained fruit juice, tea, ORS: about 500-1000 kcal, very little protein and almost no fat; used for 1-2 days after surgery or before procedures, because it is nutritionally inadequate.
- Full liquid diet - milk, soups, custard, porridge-thin cereals, eggnog: about 1500-2000 kcal and 45-75 g protein, fat from milk; after surgery, chewing or swallowing problems.
- Soft (semi-solid) diet - soft rice, khichdi, mashed vegetables, eggs, fish: normal energy (about 1800-2200 kcal), normal protein and fat, low in fibre and spices; for convalescence and gastrointestinal disease.
2. Energy-modified diets:
- Low-calorie (weight-reduction) diet - about 1000-1500 kcal (a deficit of 500 kcal/day), normal protein (about 1 g/kg) to protect muscle, fat under 25-30% of energy.
- High-calorie diet - about 2500-3500 kcal, with 1.2-1.5 g protein/kg and extra fat and snacks, for undernutrition, tuberculosis, fever, cancer.
3. Protein-modified diets:
- High-protein diet - 1.2-2 g/kg/day (80-120 g) for burns, surgery, wounds, tuberculosis, nephrotic syndrome, with enough energy so protein is used for repair.
- Low-protein diet - 0.6-0.8 g/kg/day for chronic kidney disease before dialysis, with adequate energy from carbohydrate and fat.
4. Fat- and other nutrient-modified diets:
- Low-fat diet (below about 40-50 g fat/day) - gallbladder disease, pancreatitis, fat malabsorption.
- Fat-controlled (cardiac) diet - total fat 25-30% of energy, saturated fat below 7-10%, no trans fat, dietary cholesterol limited, more fibre - heart disease, dyslipidaemia.
- Diabetic diet - normal energy for ideal weight, controlled complex carbohydrate (45-60%), protein 15-20%, fat below 30%, regular meals.
- Low-sodium diet (below 2 g sodium) - hypertension, heart failure, oedema, kidney and liver disease.
- High-fibre (constipation, diabetes) and low-fibre/ low-residue diets (diarrhoea, before bowel surgery), gluten-free diet (coeliac disease).', null, '[{"point": "Consistency-modified diets: clear liquid (water, broth, juices - about 500-1000 kcal, little protein, almost no fat; short term), full liquid (milk, soups, custard - 1500-2000 kcal, 45-75 g protein), soft/ semi-solid diet (normal energy and protein, low fibre, easy to chew), bland diet", "marks": 2.5}, {"point": "Energy-modified: low-calorie/ weight-reduction diet (1000-1500 kcal, normal protein 1 g/kg, fat < 25-30%), high-calorie diet (2500-3500 kcal for undernutrition, TB, burns)", "marks": 1.5}, {"point": "Protein-modified: high-protein (1.2-2 g/kg - burns, surgery, TB, nephrotic syndrome), low-protein (0.6-0.8 g/kg - CKD pre-dialysis, hepatic encephalopathy (older practice))", "marks": 1.5}, {"point": "Fat/ other nutrient-modified: low-fat (< 40-50 g/day - gallbladder, pancreatitis), fat-controlled/ cardiac (saturated fat < 7-10%, cholesterol limited), diabetic (carbohydrate controlled 45-60%), low-sodium (< 2 g Na), high/ low fibre, gluten-free", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 7.5,
    810, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nutri2011-case1', 2, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 4.5, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question 1: Therapeutic diets and tube feeding
This question is about therapeutic diets, tube feeding, and planning a diet for a low-income patient with diabetes, hypertension and heart disease.

3. What do you understand by tube feeding, and what kind of patients need this kind of feed? (3 marks)', 'Tube feeding (enteral tube nutrition) is the delivery of liquid food or a nutritionally complete formula directly into the stomach or small intestine through a tube, used when the gut works but the patient cannot eat, or cannot eat enough, by mouth. Routes: nasogastric or nasojejunal tube for short-term feeding (less than about 4-6 weeks); gastrostomy (PEG) or jejunostomy for long-term feeding.
Patients who need it: 1. unconscious or comatose patients and those on ventilators in the ICU; 2. patients with swallowing problems - stroke, Parkinson''s disease, motor neurone disease; 3. head and neck or oesophageal cancer, surgery or injury, oesophageal obstruction; 4. patients with high needs who cannot eat enough - severe burns, major trauma, sepsis, cancer; 5. severe malnutrition or anorexia; 6. premature and low-birth-weight babies who cannot suck; in general, anyone whose oral intake is below about 60-75% of requirements for several days.', null, '[{"point": "Definition: enteral nutrition - giving liquid food/ formula directly into the stomach or small intestine through a tube (nasogastric, nasojejunal, gastrostomy/ PEG, jejunostomy) when the gut works but oral intake is impossible or inadequate", "marks": 1.5}, {"point": "Patients: unconscious/ coma, stroke or neurological dysphagia, head and neck cancer/ surgery, oesophageal obstruction, severe burns/ trauma/ critical illness (ICU, ventilated), very low birth weight/ premature infants, severe malnutrition/ anorexia, intake below 60-75% of needs for several days", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nutri2011-case1', 3, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'C1Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C1Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question 1: Therapeutic diets and tube feeding
This question is about therapeutic diets, tube feeding, and planning a diet for a low-income patient with diabetes, hypertension and heart disease.

4. What are the different types of food that can be given through tube feeding? (3 marks)', '1. Blenderised (home-made or hospital kitchen) feeds - ordinary foods liquidised and strained: milk, rice or wheat gruel, dal water, eggs, vegetable soups, fruit juice, with sugar and oil added for energy. They are cheap and use local foods, but their composition varies, they block fine tubes easily and can be contaminated, so they must be freshly made and strained.
2. Standard (polymeric, whole-protein) commercial formulas - nutritionally complete feeds with intact protein, carbohydrate (maltodextrin), fat, vitamins and minerals, usually 1 kcal/mL (1.5-2 kcal/mL in concentrated feeds), with or without fibre; suitable for most patients with normal digestion.
3. Special formulas - (a) peptide-based or elemental (pre-digested) feeds for patients with poor digestion or absorption (pancreatitis, short bowel); (b) modular feeds - single nutrients (protein powder, glucose polymer, oil or MCT) added to increase a nutrient; (c) disease-specific feeds - diabetic (low GI, more fibre and monounsaturated fat), renal (low electrolytes, concentrated), hepatic, pulmonary and immune-enhancing formulas.', null, '[{"point": "Blenderised (kitchen-made) feeds: liquidised/ strained foods - milk, rice/ cereal gruel, dal water, eggs, vegetable soup, fruit juice, oil, sugar; cheap, but risk of contamination, blockage, uncertain composition", "marks": 1}, {"point": "Commercial polymeric (standard/ whole-protein) formulas: intact protein, carbohydrate, fat, vitamins, minerals, 1-1.5 kcal/mL; with/ without fibre; high-energy/ high-protein", "marks": 1}, {"point": "Special formulas: peptide-based/ elemental (pre-digested - malabsorption, pancreatitis), modular feeds (protein, carbohydrate or fat modules), disease-specific (diabetic, renal, hepatic, pulmonary, immune-enhancing)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nutri2011-case1', 4, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'C1Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C1Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C1Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question 1: Therapeutic diets and tube feeding
This question is about therapeutic diets, tube feeding, and planning a diet for a low-income patient with diabetes, hypertension and heart disease.

5. What are the feeding requirements for tube feeding? (2.5 marks)', '1. Nutritional requirements - assess the patient and calculate needs: energy about 25-30 kcal/kg/day (more in burns or sepsis), protein 1.0-1.5 g/kg, fluid about 30-35 mL/kg (plus losses), with vitamins, minerals and electrolytes; choose a suitable formula and decide bolus, intermittent or continuous feeding.
2. Safe administration - confirm tube position before every feed (aspirate pH 5.5 or less, or x-ray); keep the head raised 30-45 degrees during the feed and for 30-60 minutes after to prevent aspiration; start slowly and increase gradually (e.g. continuous 20-30 mL/h increased every 4-8 hours, or bolus 100-200 mL increased to 250-400 mL every 3-4 hours); give feeds at room temperature; flush the tube with about 30 mL clean water before and after each feed and each medicine; follow hygiene - hand washing, freshly prepared feeds, clean equipment, discard opened feed after the allowed hang time.
3. Monitoring - tolerance (vomiting, distension, diarrhoea, constipation), fluid balance, weight, blood glucose and electrolytes (start slowly in severely malnourished patients because of refeeding syndrome), and care of the tube and nostril or stoma site.', null, '[{"point": "Assess needs and prescribe: energy 25-30 kcal/kg, protein 1-1.5 g/kg, fluid 30-35 mL/kg, micronutrients; choose formula", "marks": 1}, {"point": "Safe administration: check tube position before each feed, head raised 30-45 degrees during and 30-60 min after, start slowly and increase (bolus 100-200 mL up to 300-400 mL every 3-4 h, or continuous pump 20-30 mL/h increasing), room temperature, flush with 30 mL water before/ after feeds and drugs; hygiene - fresh feed, clean equipment, hang time limits", "marks": 1}, {"point": "Monitoring: gastric tolerance (vomiting, distension, diarrhoea), intake-output, weight, blood glucose, electrolytes (refeeding syndrome risk in malnourished), tube care", "marks": 0.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nutri2011-case1', 5, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'C1Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C1Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C1Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question 1: Therapeutic diets and tube feeding
This question is about therapeutic diets, tube feeding, and planning a diet for a low-income patient with diabetes, hypertension and heart disease.

6. A low-income patient with diabetes, hypertension and heart disease comes to you. What kind of therapeutic diet would you prescribe? Write down the principles of the diet and dietary suggestions, and plan a menu considering his economic status and lifestyle. (7.5 marks)', 'Diet prescribed: a combined diabetic, low-sodium and heart-healthy (low saturated fat) diet - in effect a DASH-type diet built from cheap local foods.
Principles:
1. Energy to reach or keep a healthy weight (about 25-30 kcal/kg ideal body weight; reduce by about 500 kcal/day if overweight).
2. Carbohydrate 50-60% of energy from complex, high-fibre, low-GI foods - red rice, buckwheat, maize, whole wheat, pulses - in controlled portions spread over the day; no sugar, sweets, sweet tea or soft drinks.
3. Protein 15-20% from cheap sources - dal, beans, soya, eggs, milk and curd; small portions of fish or chicken when affordable.
4. Fat below 30% of energy and saturated fat below 7-10%: limit butter tea, butter, ghee, fatty pork and dried fatty meat, fried snacks; use small amounts of vegetable oil; no vanaspati.
5. Salt below 5 g a day: no added salt at the table, little salt in cooking, avoid ezay, pickles, dried fish, chips and instant noodles.
6. Plenty of vegetables and seasonal fruits for fibre, potassium and antioxidants; regular meal times with medicines; no alcohol or tobacco; daily physical activity (30 minutes of brisk walking).
Low-cost suggestions: grow vegetables and greens in a kitchen garden; buy local foods in season; replace meat with dal, beans and eggs; use datshi or curd in small amounts with less salt; drink plain water instead of sweet drinks.
Sample day''s menu (about 1800 kcal):
- Early morning: tea without sugar (or with a little milk) and a handful of roasted soya beans or channa.
- Breakfast: 1 cup buckwheat or maize porridge or 2 buckwheat pancakes (khuli) + 1 boiled egg.
- Mid-morning: 1 guava or orange, or cucumber.
- Lunch: 1 cup red rice + 1 bowl dal + 1 large serving of green vegetable curry (spinach, beans) with little oil and salt + ema datshi made with a small amount of cheese and little salt + salad.
- Evening: tea without sugar + 1 cup puffed rice or a small roasted maize cob.
- Dinner: 3/4 cup red rice or 2 chapatis + vegetable curry (pumpkin, radish, cabbage) + small serving of egg curry, fish or beans.
- Bedtime (if hungry): 1/2 cup low-fat milk or curd.
He should take his medicines as prescribed, keep regular meal times (especially if on insulin or sulphonylureas), and have blood sugar, blood pressure and lipids checked regularly.', null, '[{"point": "Diet: diabetic, low-sodium, low-saturated-fat (cardiac/ DASH-type) diet; energy for ideal weight (about 25-30 kcal/kg; weight loss if overweight)", "marks": 1.5}, {"point": "Principles: complex high-fibre carbohydrates (red rice, buckwheat, maize, whole wheat, pulses) 50-60%, no sugar; protein 15-20% (pulses, eggs, milk); fat < 30%, saturated < 7-10%, avoid butter tea/ ghee/ fried foods/ fatty pork; salt < 5 g/day; plenty of vegetables and seasonal fruits (potassium, fibre); regular small meals; no alcohol/ tobacco", "marks": 2.5}, {"point": "Low-cost choices: local seasonal vegetables and greens (kitchen garden), dal and beans instead of meat, eggs, curd/ local cheese (datshi) in small amounts with little salt, cheap fruits (guava, banana in moderation), mustard oil sparingly; buy in season", "marks": 1.5}, {"point": "Sample day menu with portions fitting his lifestyle/ work, plus activity (walking 30 min/day) and medication timing", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 7.5,
    810, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nutri2011-case1', 6, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'C1Q6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C1Q6' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 4.5, 1 from me_q where key = 'C1Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C1Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question 2: Hypertension and anaemia
This question is about the causes and dietary management of hypertension, and about anaemia in Bhutan.

1. What do you mean by hypertension? What are the causes, types and symptoms of hypertension? (5 marks)', 'Hypertension is a persistently raised blood pressure in the arteries - a systolic pressure of 140 mmHg or more and/or a diastolic pressure of 90 mmHg or more on repeated measurements (WHO, JNC 7; the ACC/AHA 2017 guideline uses 130/80 mmHg).
Types: 1. Primary (essential) hypertension - about 90-95% of cases, with no single cause, from a mix of genetic and lifestyle factors. 2. Secondary hypertension - 5-10%, caused by another disease. By level: stage 1 (140-159/90-99) and stage 2 (160/100 or more) in JNC 7; also isolated systolic hypertension (elderly), pregnancy-induced hypertension/ pre-eclampsia, and hypertensive urgency/ emergency (malignant hypertension, usually 180/120 or more).
Causes and risk factors: essential - family history, increasing age, high salt intake, low potassium intake, overweight and obesity, physical inactivity, alcohol, smoking, stress; secondary - chronic kidney disease, renal artery stenosis, endocrine diseases (Cushing''s syndrome, primary aldosteronism, phaeochromocytoma, thyroid disease), drugs (oral contraceptives, steroids, NSAIDs), coarctation of the aorta, obstructive sleep apnoea, pregnancy.
Symptoms: usually none - the ''silent killer'' is found on screening. When present: headache (often in the morning, at the back of the head), dizziness, blurred vision, nosebleeds, palpitations, tiredness, and in severe cases chest pain, breathlessness or confusion. Long-standing hypertension damages the heart, brain, kidneys and eyes (stroke, heart attack, heart and kidney failure, retinopathy).', null, '[{"point": "Definition: persistently raised arterial blood pressure - 140/90 mmHg or more on repeated readings (WHO/ JNC 7; 130/80 or more by ACC/AHA 2017)", "marks": 1}, {"point": "Types: primary/ essential (about 90-95%, no single cause) and secondary (5-10%, due to another disease); by level - stage 1 and 2 (or grades), isolated systolic, pregnancy-induced/ pre-eclampsia, malignant/ hypertensive crisis", "marks": 1.5}, {"point": "Causes/ risk factors: essential - genetics, age, high salt, obesity, inactivity, alcohol, smoking, stress, low potassium; secondary - kidney disease, renal artery stenosis, endocrine (Cushing''s, Conn''s, phaeochromocytoma, thyroid), drugs (oral contraceptives, NSAIDs, steroids), coarctation, sleep apnoea, pregnancy", "marks": 1.5}, {"point": "Symptoms: often none (''silent killer''); headache (morning, occipital), dizziness, blurred vision, nosebleed, palpitations, fatigue, chest pain, breathlessness; complications - stroke, heart attack, heart/ kidney failure, retinopathy", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nutri2011-case2', 1, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question 2: Hypertension and anaemia
This question is about the causes and dietary management of hypertension, and about anaemia in Bhutan.

2. A patient whose blood pressure is 160/100 mmHg comes to your clinic. How would you advise him? Plan a diet stating the principles of the diet, the dietary management, the foods to be restricted and the lifestyle modifications to manage hypertension. Also explain the DASH diet to the patient. (5 marks)', 'Advice: 160/100 mmHg is stage 2 hypertension. He should be referred for medical review (repeat readings, tests for diabetes, lipids and kidney function, and usually antihypertensive medicine together with lifestyle change). Explain that it usually has no symptoms but can cause stroke, heart attack and kidney failure, so treatment must be continued.
Diet principles and management:
1. Reduce salt to less than 5 g a day (sodium below 2 g): little salt in cooking, none at the table.
2. Energy to reach and keep a healthy weight (lose weight if overweight; each kg lost lowers BP by about 1 mmHg).
3. Eat plenty of potassium-rich vegetables and fruits (at least 5 servings a day), whole grains (red rice, buckwheat, whole wheat), pulses, low-fat milk and curd for calcium and magnesium.
4. Limit total and saturated fat; use small amounts of vegetable oil; choose fish, chicken without skin, beans and eggs over fatty red meat.
Foods to restrict: added salt, salted butter tea, ezay and pickles, dried salted meat and fish, instant noodles, chips, papad, bouillon cubes, sauces and other processed foods; butter, ghee, fatty pork and fried foods; sugar, sweets and sweet drinks; alcohol.
Lifestyle modification: lose excess weight; at least 30 minutes of moderate activity (brisk walking) on most days; stop smoking and chewing tobacco; avoid or limit alcohol; manage stress and sleep well; take medicines regularly and check BP at home or at the health centre.
DASH diet (Dietary Approaches to Stop Hypertension): an eating plan rich in fruits, vegetables, whole grains, low-fat dairy, beans, nuts, fish and poultry, and low in saturated fat, red and processed meat, sweets and sugary drinks, with sodium limited (2300 mg, ideally 1500 mg a day). It works because it is high in potassium, calcium, magnesium and fibre and low in sodium and saturated fat; it lowers systolic blood pressure by about 8-14 mmHg, and even more when combined with a low-sodium diet. Sample day: red rice or whole-wheat chapati, dal, two or three vegetable dishes, a salad, two fruits, low-fat milk or curd, and a small serving of fish, chicken or egg, all with little salt.', null, '[{"point": "Interpretation/ advice: stage 2 hypertension - needs medical review and likely medication with lifestyle change; recheck BP; screen for diabetes, lipids, kidney", "marks": 0.5}, {"point": "Diet principles/ management: salt < 5 g/day (sodium < 2 g), energy for healthy weight, high potassium (fruits, vegetables), low saturated fat, high fibre, adequate calcium/ magnesium (low-fat dairy), regular meals", "marks": 1.5}, {"point": "Foods to restrict: added salt, salted butter tea, ezay, pickles, dried salted meat/ fish, processed and instant foods, chips, papad, bouillon cubes; butter, ghee, fatty meat, fried foods; sugar and sweet drinks; alcohol", "marks": 1}, {"point": "Lifestyle: weight loss (BMI 18.5-23/ 25), 30 min moderate activity most days (150 min/week), stop smoking and limit alcohol, manage stress/ sleep, take medicines regularly, home BP checks", "marks": 1}, {"point": "DASH explained: rich in fruits, vegetables, whole grains, low-fat dairy, pulses, nuts, fish/ poultry; low in saturated fat, red meat, sweets and sodium; high K, Ca, Mg and fibre; lowers systolic BP by about 8-14 mmHg (more with low sodium)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nutri2011-case2', 2, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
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
  values ('ME', 'passage', 'Question 2: Hypertension and anaemia
This question is about the causes and dietary management of hypertension, and about anaemia in Bhutan.

3. Elaborate on the causes of anaemia in different age groups. In Bhutan, what are the interventions taken by the government to curb this problem? (5 marks)', 'Causes by age group:
- Infants and young children (6-59 months): low iron stores at birth (prematurity, low birth weight, early cord clamping, anaemic mother), rapid growth, late or poor complementary feeding with few iron-rich foods, cow''s milk given too early, frequent infections and diarrhoea, worm infestation and malaria; inherited haemoglobin disorders (thalassaemia).
- School-age children and adolescents: rapid growth spurt, poor diets low in haem iron and vitamin C, worm infestation (hookworm), and in girls the start of menstruation.
- Women of reproductive age and pregnant women: menstrual blood loss, closely spaced or early pregnancies, increased needs in pregnancy and lactation, deficiency of iron and folate, tea or coffee with meals reducing iron absorption, postpartum haemorrhage.
- Adults and the elderly: poor intake, chronic diseases (kidney disease, tuberculosis, cancer), gastrointestinal blood loss (peptic ulcer, piles, cancer, NSAIDs), vitamin B12 deficiency (pernicious anaemia, strict vegetarian diets).
Interventions in Bhutan (Ministry of Health and partners - the expert should confirm current details):
1. Iron-folic acid tablets for pregnant (and lactating) women through antenatal care - the national prenatal IFA programme has high coverage.
2. Weekly iron-folic acid supplementation for adolescents in schools (and monastic institutions).
3. Deworming of school children (twice a year) and young children.
4. Fortified rice (with iron, folic acid, vitamin B12, zinc and other micronutrients) in school feeding programmes, with WFP support.
5. Nutrition education - iron-rich foods (meat, liver, green leafy vegetables, pulses), vitamin C with meals, avoiding tea with meals; promotion of exclusive breastfeeding and good complementary feeding.
6. Control of malaria and other infections, and national nutrition surveys (e.g. National Nutrition Survey 2015) to monitor anaemia.', null, '[{"point": "Infants and young children: low iron stores (prematurity, low birth weight, early cord clamping), prolonged exclusive milk feeding without iron-rich complementary foods, cow''s milk too early, worm infestation, malaria, frequent infections, haemoglobinopathies", "marks": 1}, {"point": "Adolescents and women of reproductive age: rapid growth, menstrual blood loss, poor diet (low haem iron, tea with meals), early or repeated pregnancy, worms; pregnancy - increased needs, folate/ iron deficiency; elderly - poor intake, chronic disease, GI blood loss (ulcers, cancer, NSAIDs), B12 deficiency; all ages - malaria, hookworm, chronic infections, thalassaemia", "marks": 1.5}, {"point": "Bhutan interventions: iron-folic acid supplementation for pregnant (and lactating) women in antenatal care; weekly iron-folic acid supplementation for adolescents in schools/ monastic institutions; deworming of school children (twice a year) and of children under five; fortified rice in school meals; nutrition education on iron-rich foods/ vitamin C, delayed tea; malaria control; vitamin A, micronutrient promotion; infant and young child feeding (exclusive breastfeeding, complementary feeding); national surveys/ monitoring", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nutri2011-case2', 3, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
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
  values ('ME', 'passage', 'Question 2: Hypertension and anaemia
This question is about the causes and dietary management of hypertension, and about anaemia in Bhutan.

4. Discuss iron deficiency anaemia and megaloblastic anaemia under the following: aetiology, diagnosis and clinical findings. (10 marks)', 'Iron deficiency anaemia (the commonest anaemia):
- Aetiology: (1) inadequate intake or poor absorption of iron - diets low in haem iron (meat, fish), high in phytates and tannins (tea with meals); (2) increased needs - infancy, adolescence, pregnancy; (3) chronic blood loss - heavy menstruation, hookworm infestation, peptic ulcer, piles, gastrointestinal cancer, NSAIDs; (4) malabsorption - coeliac disease, after gastrectomy.
- Diagnosis: low haemoglobin (WHO: below 11 g/dL in children 6-59 months and pregnant women, below 12 g/dL in non-pregnant women, below 13 g/dL in men); blood film shows microcytic, hypochromic red cells (low MCV, MCH, MCHC), anisocytosis and pencil cells; low serum ferritin (the best test of iron stores), low serum iron, raised total iron-binding capacity and low transferrin saturation; stool examination for ova and occult blood to find the cause; a rise in haemoglobin after iron therapy confirms it.
- Clinical findings: tiredness, weakness, breathlessness on exertion, palpitations, dizziness, headache; pallor of the skin, conjunctiva, nails and tongue; koilonychia (spoon-shaped nails), angular stomatitis, glossitis, brittle hair, pica (eating soil or ice); in children poor growth, poor attention and school performance; in severe cases tachycardia and heart failure.
Megaloblastic anaemia (a macrocytic anaemia from defective DNA synthesis):
- Aetiology: (1) vitamin B12 deficiency - pernicious anaemia (autoimmune loss of intrinsic factor), strict vegan diet, gastrectomy, disease or resection of the terminal ileum, fish tapeworm, long-term metformin or acid-suppressing drugs; (2) folate deficiency - poor diet with few fresh vegetables, overcooking, alcoholism, increased needs (pregnancy, haemolysis), malabsorption (coeliac disease), drugs (methotrexate, phenytoin, trimethoprim).
- Diagnosis: low haemoglobin with macrocytic red cells (MCV above 100 fL), oval macrocytes and hypersegmented neutrophils (6 or more lobes) on the blood film, sometimes low white cells and platelets; low serum vitamin B12 and/or low serum or red-cell folate; raised methylmalonic acid (B12 deficiency) and homocysteine (both); bone marrow shows megaloblasts; intrinsic factor and parietal cell antibodies for pernicious anaemia; raised LDH and bilirubin from ineffective erythropoiesis.
- Clinical findings: symptoms of anaemia; pallor with mild jaundice (lemon-yellow skin); sore, smooth, beefy-red tongue (glossitis), angular stomatitis, loss of appetite, diarrhoea and weight loss. Vitamin B12 deficiency also damages the nervous system - numbness and tingling of hands and feet, loss of vibration and position sense, unsteady gait (subacute combined degeneration of the spinal cord), memory loss, depression and dementia - which can be permanent. Folate deficiency in early pregnancy increases the risk of neural tube defects.', null, '[{"point": "Iron deficiency anaemia - aetiology: inadequate intake/ poor bioavailability (vegetarian diet, phytates, tea), increased needs (infancy, adolescence, pregnancy), blood loss (menstruation, hookworm, GI bleeding, ulcers, NSAIDs), malabsorption (coeliac, gastrectomy)", "marks": 2}, {"point": "IDA - diagnosis: low Hb (WHO < 11 g/dL children 6-59 mo/ pregnant, < 12 women, < 13 men), microcytic hypochromic RBCs (low MCV, MCH), low serum ferritin (best test), low serum iron, high TIBC/ transferrin, low transferrin saturation; stool for ova/ occult blood; response to iron", "marks": 1.5}, {"point": "IDA - clinical findings: fatigue, weakness, pallor, breathlessness, palpitations, dizziness; koilonychia (spoon nails), angular stomatitis, glossitis, pica, poor concentration/ growth in children, brittle hair", "marks": 1.5}, {"point": "Megaloblastic anaemia - aetiology: vitamin B12 deficiency (pernicious anaemia - lack of intrinsic factor, strict vegan diet, gastrectomy, ileal disease, fish tapeworm, metformin) and folate deficiency (poor diet, overcooking, alcohol, pregnancy, malabsorption, drugs - methotrexate, phenytoin)", "marks": 2}, {"point": "Megaloblastic - diagnosis: macrocytic RBCs (high MCV > 100 fL), hypersegmented neutrophils, low serum B12 and/ or folate (RBC folate), raised methylmalonic acid (B12) and homocysteine, bone marrow megaloblasts, intrinsic factor antibodies", "marks": 1.5}, {"point": "Megaloblastic - clinical findings: anaemia symptoms, pallor with mild jaundice (lemon-yellow), glossitis (beefy red tongue), angular stomatitis, diarrhoea; B12 only - neurological signs (numbness, tingling, loss of vibration/ position sense, ataxia, subacute combined degeneration, memory loss/ dementia); folate deficiency in pregnancy - neural tube defects", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nutri2011-case2', 4, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'C2Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C2Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The World Health Assembly global nutrition target for 2025 aims to reduce the number of stunted children under five by', null, 'The 2012 World Health Assembly set six targets for 2025; the first is a 40% reduction in the number of stunted children under five.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2011, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '75%', false, 1), ('B', '25%', false, 2), ('C', '10%', false, 3), ('D', '40%', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The purple-black colour of black rice is mainly due to pigments called', null, 'Black (purple) rice bran is rich in anthocyanins such as cyanidin-3-glucoside, which are antioxidant flavonoid pigments.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2011, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Curcumin', false, 1), ('B', 'Chlorophylls', false, 2), ('C', 'Anthocyanins', true, 3), ('D', 'Beta-carotene', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A glass (250 mL) of whole cow''s milk contains about 8 g protein, 8 g fat and 12 g carbohydrate. Its energy value is about', null, 'Energy = (8 x 4) + (8 x 9) + (12 x 4) = 32 + 72 + 48 = 152 kcal.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2011, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '96 kcal', false, 1), ('B', '200 kcal', false, 2), ('C', '112 kcal', false, 3), ('D', '152 kcal', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A 25-year-old man is recovering from surgery for a fractured femur and can eat normally. The most suitable diet for him is', null, 'Healing of bone and the surgical wound needs extra protein and energy plus calcium, vitamin D and other micronutrients; liquid or restrictive diets are not needed.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2011, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'N4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'A normal diet with extra protein and energy, and enough calcium and vitamin D', true, 1), ('B', 'A low-protein diet', false, 2), ('C', 'A very low-carbohydrate (Atkins) diet', false, 3), ('D', 'A clear liquid diet', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following foods is the richest source of dietary cholesterol?', null, 'Cholesterol is found only in animal foods; one egg yolk has about 185-200 mg. Plant foods such as oils, cereals and vegetables contain none.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2011, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'N5', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Egg yolk', true, 1), ('B', 'Groundnut oil', false, 2), ('C', 'Red rice', false, 3), ('D', 'Spinach', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In areas where vitamin A deficiency is a public health problem, WHO recommends that children aged 12-59 months receive high-dose vitamin A of', null, 'WHO: 100,000 IU once for infants 6-11 months and 200,000 IU every 4-6 months for children 12-59 months.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2011, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'N6', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '50,000 IU every week', false, 1), ('B', '200,000 IU every 4-6 months', true, 2), ('C', '100,000 IU every day', false, 3), ('D', '1,000,000 IU once in a lifetime', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Tetany (muscle spasms of the hands and feet, positive Chvostek''s and Trousseau''s signs) is caused by a low level in the blood of', null, 'Low ionised calcium (hypocalcaemia) makes nerves and muscles over-excitable, causing tetany; low magnesium and alkalosis can also cause it.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2011, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'N7', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Ionised calcium', true, 1), ('B', 'Glucose', false, 2), ('C', 'Iron', false, 3), ('D', 'Sodium', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Under the WHO/UNICEF/ICCIDD criteria for the sustainable elimination of iodine deficiency, the share of households using adequately iodized salt should be more than', null, 'The criteria are: more than 90% of households using adequately iodized salt and a median urinary iodine of 100-199 micrograms/L.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2011, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'N8', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '70%', false, 1), ('B', '90%', true, 2), ('C', '50%', false, 3), ('D', '30%', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Insulin lowers blood glucose mainly by', null, 'Insulin moves GLUT4 transporters to muscle and fat cell membranes and promotes glycogen, fat and protein synthesis; glucagon does the opposite.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2011, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'N9', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Stimulating gluconeogenesis in the liver', false, 1), ('B', 'Increasing glucose uptake into muscle and fat cells and promoting glycogen storage', true, 2), ('C', 'Increasing breakdown of stored fat', false, 3), ('D', 'Stimulating breakdown of liver glycogen', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'According to WHO, anaemia is classed as a severe public health problem in a population when its prevalence is', null, 'WHO cut-offs: below 5% normal, 5-19.9% mild, 20-39.9% moderate, 40% or more a severe public health problem.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2011, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'N10', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '20.0-39.9%', false, 1), ('B', 'Below 5%', false, 2), ('C', '40% or more', true, 3), ('D', '5.0-19.9%', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'WHO recommends intermittent (weekly) iron and folic acid supplementation for menstruating adolescent girls and women in places where anaemia is common, in a dose of', null, 'WHO (2011) advises 60 mg iron plus 2.8 mg folic acid once weekly, usually for 3 months followed by 3 months without, then repeated.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2011, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'N11', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '600 mg elemental iron once a month', false, 1), ('B', '60 mg elemental iron every day for life', false, 2), ('C', '6 mg elemental iron once a week', false, 3), ('D', '60 mg elemental iron with 2.8 mg (2800 micrograms) folic acid once a week', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N11';
commit;
