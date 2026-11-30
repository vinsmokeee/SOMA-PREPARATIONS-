-- ME Paper III (Technical, Nutrition and Dietetics): BCSE 2021, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'nutrition-and-dietetics', 'Nutrition and Dietetics' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'nutrition-dietetics') is null then raise exception 'unknown specialisation nutrition-dietetics'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is called Metabolic regulators?', null, 'Vitamins and minerals are the regulatory (protective) nutrients that control metabolic reactions.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Minerals and Roughage', false, 1), ('B', 'Vitamins and Minerals', true, 2), ('C', 'Carbohydrates and Vitamins', false, 3), ('D', 'Vitamins and Water', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Oligosaccharides are formed by how many sugar molecules?', null, 'Oligosaccharides contain a small number of monosaccharide units, usually given as 2 to 10.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '3 to 6 monosugars', false, 1), ('B', '5 to 10 monosugars', false, 2), ('C', '2 to 5 monosugars', false, 3), ('D', '2 to 10 monosugars', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In which form does our body stores glucose?', null, 'Glucose is stored in the body as glycogen, mainly in the liver and muscles.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Glycogen', true, 1), ('B', 'Starch', false, 2), ('C', 'Glycogen and cellulose', false, 3), ('D', 'Cellulose', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'If a person has not consumed food for a period of time, then the blood glucose levels starts decreasing. Which organ of body release glucose into the bloodstream to maintain healthy levels?', null, 'During fasting the liver releases glucose by glycogenolysis and gluconeogenesis; muscle lacks glucose-6-phosphatase.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Heart', false, 1), ('B', 'Heart and Liver', false, 2), ('C', 'Liver', true, 3), ('D', 'Muscles', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The digestive enzymes of cellular compounds are confined to', null, 'Lysosomes contain the hydrolytic (digestive) enzymes of the cell.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Ribosome', false, 1), ('B', 'Peroxisome', false, 2), ('C', 'Polysomes', false, 3), ('D', 'Lysosome', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The most active site of protein synthesis is', null, 'Ribosomes are the site of protein synthesis.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Cell sap', false, 1), ('B', 'Nucleus', false, 2), ('C', 'Ribosome', true, 3), ('D', 'Mitochondrion', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'HDL is synthesized and secreted from', null, 'HDL is synthesised and secreted mainly by the liver (and the intestine).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M12' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Muscle', false, 1), ('B', 'Kidney', false, 2), ('C', 'Liver', true, 3), ('D', 'Pancreas', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is a reducing sugar?', null, 'Isomaltose has a free anomeric carbon and is reducing; sucrose and trehalose are non-reducing; agar is a polysaccharide.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M13', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M13' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Agar', false, 1), ('B', 'Isomaltose', true, 2), ('C', 'Trehalose', false, 3), ('D', 'Sucrose', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following enzymes is not involved in HMP shunt?', null, 'Glyceraldehyde-3-phosphate dehydrogenase belongs to glycolysis, not the HMP shunt.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M14', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M14' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Glucose-6-p-dehydrogenase', false, 1), ('B', 'Glyceraldehyde-3-p dehydrogenase', true, 2), ('C', 'Transketolase', false, 3), ('D', 'Phosphogluconate dehydrogenase', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In case of severe denaturation of protein, there is', null, 'Severe denaturation unfolds the protein so far that it cannot refold - it is irreversible.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M17', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M17' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'irreversible denaturation.', true, 1), ('B', 'moderate reversible denaturation.', false, 2), ('C', 'reversible denaturation.', false, 3), ('D', 'None of the above', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The milk protein in the stomach in an adult is digested by', null, 'In adults milk protein (casein) is digested in the stomach by pepsin; rennin acts in infants.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M18', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M18' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Pepsin', true, 1), ('B', 'Rennin', false, 2), ('C', 'Chymotrypsinogen', false, 3), ('D', 'HCl', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Deterioration of food (rancidity) is due to presence of', null, 'Oxidative rancidity is caused by peroxidation of unsaturated lipids.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M19', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M19' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Vitamin E', false, 1), ('B', 'Cholesterol', false, 2), ('C', 'Phenolic compounds', false, 3), ('D', 'Peroxidation of lipids', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A fatty acid which is not synthesized in human body and has to be supplied in the diet is', null, 'Linoleic acid (omega-6) is an essential fatty acid; humans cannot make it.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M20', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M20' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Linoleic acid', true, 1), ('B', 'Stearic acid', false, 2), ('C', 'Oleic acid', false, 3), ('D', 'Palmitic acid', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M20';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In the type II (a) hyper lipoproteinemia, there is an increase in', null, 'Type IIa hyperlipoproteinaemia is a rise in LDL (beta-lipoprotein).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M21', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M21' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Pre beta', false, 1), ('B', 'Chylomicron', false, 2), ('C', 'β', true, 3), ('D', 'α', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'During deficiency of thiamine, the concentration of which of the following compound rises in blood and intracellular fluid?', null, 'Thiamine (TPP) is needed by pyruvate dehydrogenase, so pyruvate (and lactate) accumulate in deficiency.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M23', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M23' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Amino acids', false, 1), ('B', 'Pyruvic acid', true, 2), ('C', 'Sugar', false, 3), ('D', 'Glycogen', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M23';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Pyridoxine deficiency leads to', null, 'Pyridoxal phosphate is needed for haem synthesis (ALA synthase): deficiency gives hypochromic microcytic (sideroblastic) anaemia.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M24', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M24' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Hypochromic microcytic anemia', true, 1), ('B', 'Megaloblastic anemia', false, 2), ('C', 'Pernicious anemia', false, 3), ('D', 'Aplastic anemia', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M24';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The enzyme used in Polymerase Chain Reaction (PCR) is', null, 'PCR uses heat-stable Taq DNA polymerase.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M26', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M26' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Ribonuclease', false, 1), ('B', 'RNA polymerase', false, 2), ('C', 'Endonuclease', false, 3), ('D', 'Taq polymerase', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M26';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A rise in blood calcium may indicate', null, 'Vitamin D excess raises intestinal calcium absorption and causes hypercalcaemia.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M27', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M27' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Rickets', false, 1), ('B', 'Osteomalacia', false, 2), ('C', 'Paget’s disease', false, 3), ('D', 'Hypervitaminosis D', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M27';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'BMR is increased in all of the following, EXCEPT', null, 'BMR is lowered in Addison''s disease (adrenal insufficiency); it rises in hyperthyroidism, anaemia and pregnancy.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M28', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M28' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Hyperthyroidism', false, 1), ('B', 'Addison’s disease', true, 2), ('C', 'Anaemia', false, 3), ('D', 'Pregnancy', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M28';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Selenium is a constituent of the enzyme______________________.', null, 'Selenium is part of the antioxidant enzyme glutathione peroxidase.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M29', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M29' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'glutathione peroxidase', true, 1), ('B', 'phenylalanin hydroxylase', false, 2), ('C', 'tyrosine hydroxylase', false, 3), ('D', 'homogentisate oxidase', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M29';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 1. The two fruits in the table below contain carbohydrate and therefore have a Glycaemic Index (GI) rating.
Orange: GI = 42; sugar content = 8 g/100 g
Watermelon: GI = 72; sugar content = 6.4 g/100 g

a) What are the three GI ratings? How would you categorise the two fruits in the table? (3 marks)', 'a) GI ratings (glucose = 100): low GI - 55 or less; medium (moderate) GI - 56 to 69; high GI - 70 or more. Orange, with a GI of 42, is a low-GI food: its carbohydrate is digested and absorbed slowly and raises blood glucose gradually. Watermelon, with a GI of 72, is a high-GI food: its sugar raises blood glucose quickly. Note that GI describes the quality of the carbohydrate, not the amount - watermelon has less sugar per 100 g (6.4 g) than orange (8 g), so a normal serving of watermelon has a low glycaemic load.', null, '[{"point": "a) Three GI ratings: low GI 55 or less; medium (moderate) GI 56-69; high GI 70 or more (glucose = 100)", "marks": 1.5}, {"point": "a) Orange (GI 42) is a low-GI fruit; watermelon (GI 72) is a high-GI fruit, even though it has less sugar per 100 g (its glycaemic load per serving is low)", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nutri2021-part2', 1, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'S1a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'S1a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S1a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 1. The two fruits in the table below contain carbohydrate and therefore have a Glycaemic Index (GI) rating.
Orange: GI = 42; sugar content = 8 g/100 g
Watermelon: GI = 72; sugar content = 6.4 g/100 g

b) List two groups of people for whom a knowledge of GI is useful. Explain why. (2 marks)', 'b) 1. People with diabetes, prediabetes or gestational diabetes: choosing low-GI foods (red rice, whole grains, legumes, most fruits) gives smaller and slower rises in blood glucose after meals, helping glycaemic control and reducing the risk of hypoglycaemia and hyperglycaemia swings. 2. Athletes and sports people: high-GI foods are useful for rapid glycogen refuelling during and after exercise, while low-GI meals before long events give sustained energy. (Other acceptable groups: people trying to lose weight or with obesity, insulin resistance or PCOS - low-GI foods are more satisfying and reduce insulin demand; people at risk of heart disease.)', null, '[{"point": "b) Group 1 with reason, e.g. people with diabetes or prediabetes - low-GI foods give smaller blood glucose rises and better control (HbA1c)", "marks": 1}, {"point": "b) Group 2 with reason, e.g. athletes (high-GI for quick recovery, low-GI before endurance events); people managing weight/ obesity, insulin resistance, PCOS or heart disease risk (low-GI foods keep them full longer and improve lipids)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nutri2021-part2', 2, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'S1b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'S1b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S1b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 2. Classify amino acids according to their structure and give one example of each class. (5 marks)', 'Amino acids are classified by the structure of their side chain (R group):
1. Aliphatic (simple, non-polar) amino acids - glycine, alanine, and the branched-chain valine, leucine and isoleucine. Example: alanine.
2. Hydroxyl (alcohol)-containing amino acids - serine, threonine. Example: serine.
3. Sulphur-containing amino acids - cysteine, methionine. Example: methionine.
4. Acidic (dicarboxylic) amino acids and their amides - aspartic acid, glutamic acid; asparagine, glutamine. Example: glutamic acid.
5. Basic amino acids - lysine, arginine, histidine. Example: lysine.
6. Aromatic amino acids - phenylalanine, tyrosine, tryptophan. Example: phenylalanine.
7. Imino acid (secondary amine, ring structure) - proline. Example: proline.
(Heterocyclic amino acids - tryptophan, histidine, proline - are sometimes listed as a separate class.)', null, '[{"point": "Aliphatic (non-polar side chain): glycine, alanine, valine, leucine, isoleucine; imino acid: proline", "marks": 1}, {"point": "Hydroxyl-containing: serine, threonine (tyrosine); sulphur-containing: cysteine, methionine", "marks": 1}, {"point": "Acidic (dicarboxylic) and their amides: aspartic acid, glutamic acid; asparagine, glutamine", "marks": 1}, {"point": "Basic: lysine, arginine, histidine", "marks": 1}, {"point": "Aromatic: phenylalanine, tyrosine, tryptophan (heterocyclic: histidine, tryptophan, proline)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nutri2021-part2', 3, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'S2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'S2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 3. Discuss the functions of PUFA and MUFA. (5 marks)', 'MUFA (monounsaturated fatty acids) have one double bond - mainly oleic acid - and are found in olive, mustard, groundnut and rapeseed oils, nuts and avocado. PUFA (polyunsaturated fatty acids) have two or more double bonds - the omega-6 linoleic acid (soybean, sunflower, corn oil) and the omega-3 alpha-linolenic acid (flaxseed, walnuts, soybean) and EPA/DHA (fish). Functions: 1. Heart health - replacing saturated fat with MUFA or PUFA lowers total and LDL cholesterol; MUFA maintain HDL; omega-3 PUFA lower triglycerides, reduce blood clotting and irregular heart rhythms and slightly lower blood pressure, so both reduce cardiovascular risk. 2. Essential fatty acids - linoleic and alpha-linolenic acids cannot be made in the body and must come from PUFA in the diet; deficiency causes scaly dermatitis and poor growth. 3. Structural - PUFA are built into the phospholipids of cell membranes, keeping them fluid; DHA is concentrated in the brain and retina and is vital for foetal and infant development. 4. Regulatory - PUFA are precursors of eicosanoids (prostaglandins, thromboxanes, leukotrienes); omega-3-derived eicosanoids are less inflammatory and less thrombotic. 5. Other - both supply energy (9 kcal/g) and help absorb fat-soluble vitamins; MUFA improve insulin sensitivity. Because PUFA oxidise easily (rancidity), they need antioxidants such as vitamin E and oils should not be reheated repeatedly.', null, '[{"point": "Definitions/ sources: MUFA one double bond (oleic acid; olive, mustard, groundnut oil, nuts, avocado); PUFA two or more (linoleic n-6, alpha-linolenic n-3, EPA/ DHA; soybean, sunflower oils, walnuts, flaxseed, fish)", "marks": 1}, {"point": "Lower LDL cholesterol when they replace saturated fat; MUFA keep HDL; n-3 PUFA lower triglycerides - reduce CVD risk", "marks": 1.5}, {"point": "PUFA supply essential fatty acids; part of cell membranes (fluidity); DHA for brain and retina development (pregnancy, infants)", "marks": 1}, {"point": "PUFA are precursors of eicosanoids (prostaglandins, thromboxanes, leukotrienes) - n-3 anti-inflammatory, anti-thrombotic, anti-arrhythmic, lower BP", "marks": 1}, {"point": "Energy (9 kcal/g), carriers of fat-soluble vitamins; MUFA improve insulin sensitivity; note PUFA oxidise easily (need vitamin E; avoid reheating)", "marks": 0.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nutri2021-part2', 4, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'S3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'S3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 4. What are the steps of glycogenesis? (5 marks)', 'Glycogenesis is the formation of glycogen from glucose. It takes place in the cytosol, mainly in liver and skeletal muscle, after a meal when blood glucose and insulin are high.
1. Phosphorylation: glucose + ATP -> glucose-6-phosphate, by glucokinase (liver) or hexokinase (muscle).
2. Isomerisation: glucose-6-phosphate -> glucose-1-phosphate, by phosphoglucomutase.
3. Activation: glucose-1-phosphate + UTP -> UDP-glucose + pyrophosphate, by UDP-glucose pyrophosphorylase; pyrophosphate is hydrolysed to 2 Pi, which drives the reaction forward.
4. Initiation and elongation: the protein glycogenin acts as a primer, attaching a few glucose units to itself; glycogen synthase (the rate-limiting, regulated enzyme - activated by insulin through dephosphorylation and inhibited by glucagon and adrenaline) then transfers glucose from UDP-glucose to the non-reducing end of the chain, forming alpha-1,4 glycosidic bonds.
5. Branching: when a chain is about 11 residues long, the branching enzyme (amylo-alpha(1,4)->(1,6)-transglucosidase) transfers a block of 6-8 glucose residues to a neighbouring position, forming an alpha-1,6 bond. Branches every 8-10 residues make glycogen compact, soluble and quick to break down.', null, '[{"point": "Definition: synthesis of glycogen from glucose, mainly in liver and muscle (cytosol), after meals; stimulated by insulin", "marks": 0.5}, {"point": "1. Glucose -> glucose-6-phosphate by glucokinase (liver)/ hexokinase (muscle), using ATP", "marks": 1}, {"point": "2. Glucose-6-phosphate -> glucose-1-phosphate by phosphoglucomutase", "marks": 0.5}, {"point": "3. Glucose-1-phosphate + UTP -> UDP-glucose + PPi by UDP-glucose pyrophosphorylase (PPi hydrolysed, making it irreversible)", "marks": 1}, {"point": "4. Primer: glycogenin attaches the first glucose residues to itself (or an existing glycogen chain); glycogen synthase adds glucose from UDP-glucose by alpha-1,4 bonds (rate-limiting, activated by insulin)", "marks": 1}, {"point": "5. Branching enzyme (amylo-alpha(1,4)->(1,6)-transglucosidase) moves a block of 6-8 residues to form alpha-1,6 branches every 8-10 residues", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nutri2021-part2', 5, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'S4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'S4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question 1: Obesity in a retired man
Ap Dawala, 58 years old, from Paro, has a height of 5 ft and weighs 96 kg. Since his retirement he has been leading a sedentary lifestyle. With a backache recently, he decided to visit Paro Hospital, where the doctor referred him to the dietitian. As the dietitian, answer the following questions.

1. Calculate his BMI and explain the severity of his condition based on the cut-off categories. (3 marks)', 'Height 5 ft = 60 inches x 2.54 = 152.4 cm = 1.524 m. BMI = weight / height² = 96 / (1.524)² = 96 / 2.32 = 41.3 kg/m². WHO cut-offs: underweight below 18.5; normal 18.5-24.9; overweight (pre-obese) 25-29.9; obese class I 30-34.9; class II 35-39.9; class III 40 or more (for Asians, overweight from 23 and obesity from 27.5). Ap Dawala is in obese class III (severe or ''morbid'' obesity). This carries a very high risk of type 2 diabetes, hypertension, dyslipidaemia, heart disease and stroke, sleep apnoea, fatty liver, and osteoarthritis and back pain - his backache is probably made worse by the excess weight on his spine. He needs urgent but realistic weight management.', null, '[{"point": "Height 5 ft = 152.4 cm = 1.524 m; BMI = 96 / 1.524² = 96 / 2.32 = 41.3 kg/m²", "marks": 1.5}, {"point": "WHO: obese class III (BMI 40 or more; ''morbid''/ very severe obesity); also far above the Asian cut-off (27.5); very high risk of diabetes, hypertension, CVD, OA/ back pain, sleep apnoea", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nutri2021-case1', 1, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question 1: Obesity in a retired man
Ap Dawala, 58 years old, from Paro, has a height of 5 ft and weighs 96 kg. Since his retirement he has been leading a sedentary lifestyle. With a backache recently, he decided to visit Paro Hospital, where the doctor referred him to the dietitian. As the dietitian, answer the following questions.

2. Explain the ways you would assess such a condition in general. (5 marks)', 'Obesity is assessed by: (1) Anthropometry - weight, height and BMI; waist circumference for central (abdominal) obesity (cut-offs for Asian men above 90 cm, WHO men above 102 cm, women above 80/88 cm); waist-hip ratio (men above 0.90-1.0) and waist-to-height ratio (above 0.5); skinfold thickness (triceps, subscapular) with callipers. (2) Body composition - bioelectrical impedance analysis, DEXA, and in research settings underwater weighing or air displacement, to measure body fat percentage (men above 25% = obese). (3) Biochemical - fasting blood glucose or HbA1c, lipid profile, liver function (fatty liver), kidney function, uric acid and thyroid function to exclude hypothyroidism. (4) Clinical - blood pressure, medical and weight history, comorbidities such as back pain, osteoarthritis, sleep apnoea, medicines that cause weight gain, family history, and secondary causes (Cushing''s, hypothyroidism). (5) Dietary and lifestyle - diet history, 24-hour recall or food frequency questionnaire (portion sizes, oil, sugar, alcohol, eating out), physical activity and sitting time, sleep, stress, and readiness to change.', null, '[{"point": "Anthropometry: weight, height, BMI; waist circumference (men > 90 cm Asian/ > 102 cm WHO), waist-hip ratio, waist-height ratio; skinfold thickness", "marks": 1.5}, {"point": "Body composition: bioelectrical impedance, DEXA, underwater weighing/ air displacement (research)", "marks": 1}, {"point": "Biochemical: fasting glucose/ HbA1c, lipid profile, liver and kidney function, thyroid function (TSH), uric acid", "marks": 1}, {"point": "Clinical and dietary: BP, comorbidities (back pain, OA, sleep apnoea), medicines, family history, weight history; diet history/ 24-h recall/ food frequency, physical activity, alcohol, readiness to change", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nutri2021-case1', 2, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question 1: Obesity in a retired man
Ap Dawala, 58 years old, from Paro, has a height of 5 ft and weighs 96 kg. Since his retirement he has been leading a sedentary lifestyle. With a backache recently, he decided to visit Paro Hospital, where the doctor referred him to the dietitian. As the dietitian, answer the following questions.

3. Explain the aetiology of such a condition in general. (5 marks)', 'Obesity results from a long-term positive energy balance - eating more energy than the body uses - stored as fat. Contributing factors: (1) Dietary - energy-dense foods high in fat and sugar, refined cereals (large helpings of white rice), fried snacks, sweet drinks, butter tea and alcohol, big portions and frequent eating out or snacking. (2) Physical inactivity - sedentary occupations, retirement (as for Ap Dawala), motor transport, TV and phones; ageing also reduces muscle mass and BMR, so needs fall while intake often does not. (3) Genetic and familial factors - obesity runs in families through genes (e.g. FTO) and shared habits. (4) Endocrine and medical causes - hypothyroidism, Cushing''s syndrome, PCOS, hypothalamic lesions; drugs such as steroids, some antidepressants and antipsychotics, insulin. (5) Psychological - stress, depression, boredom and emotional eating; poor sleep alters appetite hormones (leptin, ghrelin). (6) Socio-economic and environmental - urbanisation, rising income, easy access to cheap processed food, and cultural practices around food and hospitality. Stopping smoking can also cause weight gain.', null, '[{"point": "Basic cause: positive energy balance - energy intake more than expenditure over a long time", "marks": 1}, {"point": "Diet: energy-dense foods, fat, sugar, refined cereals, large portions, sweet drinks, alcohol, frequent snacking/ eating out", "marks": 1}, {"point": "Low physical activity: sedentary work/ retirement, TV, motor transport; ageing lowers BMR and muscle mass", "marks": 1}, {"point": "Genetic/ familial, endocrine (hypothyroidism, Cushing''s, PCOS), drugs (steroids, antipsychotics, insulin), psychological (stress, emotional eating), poor sleep, smoking cessation", "marks": 1.5}, {"point": "Socio-economic/ environmental: urbanisation, affluence, cultural foods (butter tea, oil, rice), obesogenic environment", "marks": 0.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nutri2021-case1', 3, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'C1Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C1Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question 1: Obesity in a retired man
Ap Dawala, 58 years old, from Paro, has a height of 5 ft and weighs 96 kg. Since his retirement he has been leading a sedentary lifestyle. With a backache recently, he decided to visit Paro Hospital, where the doctor referred him to the dietitian. As the dietitian, answer the following questions.

4. Write down the principles of nutrition (diet therapy) given the severity of his condition. (2 marks)', 'Diet therapy for severe obesity: a low-calorie, balanced diet giving an energy deficit of about 500-1000 kcal a day (about 1200-1500 kcal for him), for a slow, steady loss of 0.5-1 kg a week, aiming first for a 5-10% weight loss over 6 months. Normal to slightly high protein (about 1-1.2 g/kg of ideal body weight) to preserve muscle; high fibre and complex carbohydrates (vegetables, whole grains, pulses) for fullness; low fat (below 25-30% of energy, little saturated fat - less butter, cheese and fatty meat) and minimal sugar and alcohol; less salt; adequate vitamins, minerals and water; three regular meals with planned snacks; combined with increased physical activity and behaviour change.', null, '[{"point": "Low-calorie diet: deficit of about 500-1000 kcal/day (about 1200-1500 kcal for him) for a slow loss of 0.5-1 kg/week; aim 5-10% loss in 6 months", "marks": 1}, {"point": "Adequate protein (1-1.2 g/kg ideal weight), high fibre, complex carbohydrates, low fat (< 25-30%, little saturated fat), restrict sugar, alcohol and salt; adequate vitamins, minerals and fluid; small regular meals; with activity and behaviour change", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nutri2021-case1', 4, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'C1Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C1Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C1Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question 1: Obesity in a retired man
Ap Dawala, 58 years old, from Paro, has a height of 5 ft and weighs 96 kg. Since his retirement he has been leading a sedentary lifestyle. With a backache recently, he decided to visit Paro Hospital, where the doctor referred him to the dietitian. As the dietitian, answer the following questions.

5. What instructions will you give him during counselling? (5 marks)', '1. Explain his BMI (41.3, severe obesity) and how losing even 5-10% of his weight (5-10 kg) will ease his back pain and lower his risk of diabetes, high blood pressure and heart disease; agree a realistic goal of 0.5-1 kg a week. 2. Food: eat three regular meals and do not skip meals; reduce the rice portion (use a smaller plate; half the plate vegetables, a quarter rice - preferably red rice - and a quarter protein such as dal, eggs, fish or lean meat); use less oil and butter, and limit cheese-rich curries such as ema datshi; avoid fried snacks, sweets, biscuits, sweetened tea and soft drinks; limit alcohol (ara, beer); choose fruit and vegetables for snacks; drink water. 3. Physical activity: start with gentle walking for 10-15 minutes a day and build up to 30 minutes on most days (150-300 minutes a week), plus back-strengthening and stretching exercises guided by a physiotherapist; reduce sitting time and stay active in daily chores and gardening. 4. Behaviour: keep a food and activity diary, weigh weekly, eat slowly and without TV, plan meals and shopping, involve his family, manage stress, sleep 7-8 hours. 5. Avoid crash diets and slimming pills. 6. Review every 2-4 weeks, and check blood pressure, blood sugar and lipids.', null, '[{"point": "Set realistic goals (lose 0.5-1 kg/week, first 5-10%) and explain the health benefits (back pain, BP, diabetes risk)", "marks": 1}, {"point": "Food advice: smaller rice portions, half plate vegetables, less oil/ butter/ cheese, no fried snacks, sweets, sugary drinks, sweetened tea; limit alcohol (ara); more pulses, lean meat, fruit; regular meals, no skipping", "marks": 1.5}, {"point": "Activity: start with walking 10-15 minutes and build to 150-300 minutes/week of moderate activity, back-safe exercises (with physiotherapist), reduce sitting time", "marks": 1}, {"point": "Behaviour: self-monitoring (food diary, weekly weight), eat slowly, avoid eating while watching TV, plan meals, involve family; manage stress, sleep 7-8 h", "marks": 1}, {"point": "Follow-up every 2-4 weeks; screen for and manage comorbidities; avoid crash diets and slimming pills", "marks": 0.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nutri2021-case1', 5, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'C1Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C1Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question 1: Obesity in a retired man
Ap Dawala, 58 years old, from Paro, has a height of 5 ft and weighs 96 kg. Since his retirement he has been leading a sedentary lifestyle. With a backache recently, he decided to visit Paro Hospital, where the doctor referred him to the dietitian. As the dietitian, answer the following questions.

6. Plan a day''s menu for him based on his BMI. (5 marks)', 'Energy target: his estimated need (sedentary man, about 1900-2000 kcal) minus 500-750 kcal = about 1400 kcal a day; protein about 65 g (about 1.1 g/kg of his ideal weight of about 55-58 kg); fat below 30% of energy (about 3-4 teaspoons of oil a day); high fibre.
Early morning (6.30 am): 1 cup tea with low-fat milk, no sugar - 40 kcal.
Breakfast (8 am): 1 cup cooked buckwheat or oat porridge with low-fat milk (or 2 small roti), 1 boiled egg, ½ cup sauteed vegetables - 300 kcal.
Mid-morning (10.30 am): 1 apple or orange - 70 kcal.
Lunch (1 pm): 1 cup cooked red rice, 1 cup dal, 1 cup mixed vegetable curry with little oil and a little cheese, cucumber/ tomato salad - 420 kcal.
Evening (4.30 pm): 1 cup unsweetened tea + a handful of roasted soybeans or 1 small bowl of curd (low fat) - 120 kcal.
Dinner (7.30 pm): ¾ cup red rice, 60 g chicken or fish curry (or a bowl of beans), 1 cup green leafy vegetables (saag), clear vegetable soup - 400 kcal.
Bedtime (optional): ½ cup warm low-fat milk - 50 kcal.
Total about 1400 kcal, 65 g protein, about 40 g fat. Use 3-4 teaspoons of oil for the whole day, no sugar, fried foods or alcohol, and drink 8-10 glasses of water.', null, '[{"point": "Energy target about 1200-1500 kcal (deficit of 500-1000 kcal), protein about 60-70 g, fat < 30%; states the calculation/ assumption", "marks": 1.5}, {"point": "Breakfast, mid-morning, lunch, evening snack and dinner with portions using local foods (red rice, dal, vegetables, eggs/ lean meat, low-fat milk, fruit)", "marks": 2.5}, {"point": "High fibre, low oil (about 3-4 tsp/day), no sugar/ fried foods, adequate water; total adds up to the target", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nutri2021-case1', 6, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'C1Q6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C1Q6' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C1Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question 2: Gastric ulcer in an underweight woman
Aum Peday, a 45-year-old woman, visited the hospital, where the nurse recorded her height (158 cm) and weight (45 kg) and referred her to the doctor. After thorough investigation, she was diagnosed with a gastric ulcer. Taking this scenario, answer the following questions.

1. Write down the aetiology of gastric ulcer in general. (5 marks)', 'A gastric ulcer forms when the balance between aggressive factors (acid, pepsin, bile reflux) and protective factors (mucus-bicarbonate layer, mucosal blood flow, prostaglandins, cell renewal) is upset. Causes: (1) Helicobacter pylori infection - the most common cause; the bacterium damages the mucosa and causes chronic gastritis. (2) NSAIDs and aspirin - they block prostaglandin synthesis, weakening mucosal defence (risk higher with steroids, anticoagulants and old age). (3) Smoking - impairs healing and blood flow. (4) Alcohol - irritates the mucosa. (5) Physiological stress - severe burns, trauma, sepsis and ICU stay cause stress ulcers. (6) Hypersecretion of acid - Zollinger-Ellison syndrome (gastrinoma). (7) Others - bile reflux, gastric cancer presenting as an ulcer, genetic predisposition (family history, blood group O), and irregular eating habits. Spicy food and psychological stress may worsen symptoms but are not proven causes.', null, '[{"point": "Helicobacter pylori infection - the commonest cause (breaks mucosal defence, inflammation)", "marks": 1.5}, {"point": "NSAIDs and aspirin (block prostaglandins that protect the mucosa); steroids with NSAIDs", "marks": 1}, {"point": "Imbalance of aggressive factors (acid, pepsin, bile reflux) and protective factors (mucus, bicarbonate, blood flow, prostaglandins)", "marks": 1}, {"point": "Contributing: smoking, alcohol, stress/ critical illness (stress ulcers), Zollinger-Ellison syndrome, gastric cancer, family history, blood group O, irregular meals", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nutri2021-case2', 1, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question 2: Gastric ulcer in an underweight woman
Aum Peday, a 45-year-old woman, visited the hospital, where the nurse recorded her height (158 cm) and weight (45 kg) and referred her to the doctor. After thorough investigation, she was diagnosed with a gastric ulcer. Taking this scenario, answer the following questions.

2. Describe the symptoms and clinical findings. (4 marks)', 'Symptoms: burning or gnawing pain in the epigastrium, often starting soon after meals (in gastric ulcer food tends to bring on the pain, unlike duodenal ulcer, where food relieves it); pain may be periodic and may wake her at night. Nausea, vomiting, bloating, belching, heartburn, early fullness and loss of appetite; patients often avoid food for fear of pain, leading to weight loss - Aum Peday''s BMI is 45 / 1.58² = 18.0 kg/m², underweight. Clinical findings: epigastric tenderness; pallor and fatigue from iron-deficiency anaemia due to slow bleeding; with complications - haematemesis or coffee-ground vomitus and black tarry stools (melaena) from bleeding, sudden severe pain with a rigid abdomen (perforation), or repeated vomiting of undigested food (gastric outlet obstruction).', null, '[{"point": "Epigastric burning/ gnawing pain, typically soon after meals (food may worsen gastric ulcer pain); periodic, may wake at night", "marks": 1.5}, {"point": "Nausea, vomiting, bloating, belching, early satiety, loss of appetite, fear of eating -> weight loss (her BMI 18)", "marks": 1.5}, {"point": "Signs/ complications: epigastric tenderness; anaemia/ pallor, haematemesis, melaena (bleeding), perforation (sudden severe pain, rigid abdomen), gastric outlet obstruction (vomiting)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nutri2021-case2', 2, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 2.5, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question 2: Gastric ulcer in an underweight woman
Aum Peday, a 45-year-old woman, visited the hospital, where the nurse recorded her height (158 cm) and weight (45 kg) and referred her to the doctor. After thorough investigation, she was diagnosed with a gastric ulcer. Taking this scenario, answer the following questions.

3. Explain the ways to diagnose such a disease. (3 marks)', '1. History and examination (pain pattern, NSAID use, smoking, alcohol, alarm signs such as weight loss, bleeding, vomiting). 2. Upper GI endoscopy - the gold standard: it shows the ulcer directly, and biopsies are taken from a gastric ulcer to exclude cancer and to test for H. pylori (rapid urease test, histology, culture); repeat endoscopy confirms healing. 3. Non-invasive H. pylori tests - urea breath test, stool antigen test, serology (antibodies). 4. Barium meal X-ray where endoscopy is not available. 5. Blood tests - complete blood count for anaemia, iron studies, stool for occult blood, and fasting serum gastrin if Zollinger-Ellison syndrome is suspected.', null, '[{"point": "Upper GI endoscopy (oesophagogastroduodenoscopy) - gold standard; biopsy of gastric ulcer to exclude cancer and test for H. pylori (rapid urease test, histology)", "marks": 1.5}, {"point": "Non-invasive H. pylori tests: urea breath test, stool antigen, serology; barium meal if endoscopy unavailable", "marks": 1}, {"point": "Supporting: history, CBC (anaemia), stool occult blood, serum gastrin if Zollinger-Ellison suspected", "marks": 0.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nutri2021-case2', 3, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question 2: Gastric ulcer in an underweight woman
Aum Peday, a 45-year-old woman, visited the hospital, where the nurse recorded her height (158 cm) and weight (45 kg) and referred her to the doctor. After thorough investigation, she was diagnosed with a gastric ulcer. Taking this scenario, answer the following questions.

4. Given her condition, what would be some of the treatment objectives? (1 marks)', 'To relieve pain and symptoms, heal the ulcer and remove its cause (eradicate H. pylori, stop NSAIDs, alcohol and smoking), prevent complications (bleeding, perforation) and recurrence, and correct her undernutrition - gain weight to a BMI of at least 18.5 and correct any anaemia.', null, '[{"point": "Relieve pain and promote ulcer healing, eradicate H. pylori/ remove the cause, prevent complications and recurrence, and restore nutritional status (weight gain to BMI 18.5 or more)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nutri2021-case2', 4, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'C2Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C2Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'C2Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question 2: Gastric ulcer in an underweight woman
Aum Peday, a 45-year-old woman, visited the hospital, where the nurse recorded her height (158 cm) and weight (45 kg) and referred her to the doctor. After thorough investigation, she was diagnosed with a gastric ulcer. Taking this scenario, answer the following questions.

5. Explain the dietary management in detail. (5 marks)', '1. Liberal, individualised, well-balanced diet - modern management does not need a strict bland or milk-only diet; foods are restricted only if they cause discomfort. 2. Energy and protein: she is underweight (BMI 18.0), so give about 35-40 kcal/kg of her weight (about 1600-1800 kcal) and protein 1-1.2 g/kg (about 50-55 g) to heal the ulcer and gain weight. 3. Meal pattern: small, frequent meals (5-6 a day) at regular times; avoid long gaps and large meals that distend the stomach; eat slowly and chew well; do not eat for 2-3 hours before bed. 4. Avoid or limit: alcohol and smoking; coffee, strong tea and cola (they stimulate acid); very spicy foods such as chilli-rich dishes, black pepper, and very hot or acidic foods if they cause pain; fried and fatty foods if they cause discomfort. Milk gives only short relief and later stimulates acid, so it is not a treatment. 5. Include: high-fibre foods, fruits and vegetables, curd (probiotics), and nutrients for healing - protein, vitamin C, vitamin A, zinc and iron (correct anaemia). 6. Adequate fluids between meals. 7. Diet works alongside medical treatment - proton pump inhibitors and H. pylori eradication therapy, and avoiding NSAIDs.', null, '[{"point": "Liberal, individualised, well-balanced diet - no strict bland diet needed; adequate energy (about 35 kcal/kg ≈ 1600-1800 kcal) and protein (1-1.2 g/kg ≈ 50-55 g) for healing and weight gain", "marks": 1.5}, {"point": "Small, frequent meals at regular times (5-6/day), eat slowly, chew well, avoid large meals and eating 2-3 h before bed", "marks": 1}, {"point": "Avoid/ limit what increases acid or irritates: alcohol, smoking, coffee/ strong tea/ cola, very spicy food (chilli), pepper, foods that individually cause pain; milk is not a treatment (only temporary relief, then acid rebound)", "marks": 1.5}, {"point": "Include fibre-rich foods, fruits/ vegetables, iron, vitamin C, zinc, vitamin A for healing; probiotics (curd); adequate fluids; with medicines (PPI, H. pylori therapy)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nutri2021-case2', 5, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'C2Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C2Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question 2: Gastric ulcer in an underweight woman
Aum Peday, a 45-year-old woman, visited the hospital, where the nurse recorded her height (158 cm) and weight (45 kg) and referred her to the doctor. After thorough investigation, she was diagnosed with a gastric ulcer. Taking this scenario, answer the following questions.

6. List the foods that are to be included and excluded in this condition. (2 marks)', 'Include: soft cooked rice, rice or wheat porridge, roti and bread; eggs, fish, chicken, dal, beans and tofu; low-fat milk and curd; cooked vegetables (pumpkin, carrot, potato, beans, leafy greens) and soups; non-acidic fruits such as banana, papaya and apple; moderate amounts of oil and butter. Exclude or limit: alcohol (ara, beer), coffee, strong tea, cola and other caffeinated drinks; chilli (e.g. ema datshi), black pepper and very spicy curries; fried and very fatty foods; pickles; citrus fruits and tomato if they cause pain; very hot foods; and painkillers such as NSAIDs without medical advice.', null, '[{"point": "Include: soft cooked rice/ porridge, roti, bread, eggs, fish, chicken, dal, tofu, low-fat milk/ curd, cooked vegetables, non-acidic fruits (banana, papaya), small amounts of oil", "marks": 1}, {"point": "Exclude/ limit: alcohol, coffee, strong tea, cola, chilli and black pepper, very spicy/ fried/ fatty foods, pickles, citrus/ tomato if they cause pain, very hot foods; NSAIDs", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nutri2021-case2', 6, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'C2Q6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C2Q6' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'C2Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'C2Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C2Q6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question 2: Gastric ulcer in an underweight woman
Aum Peday, a 45-year-old woman, visited the hospital, where the nurse recorded her height (158 cm) and weight (45 kg) and referred her to the doctor. After thorough investigation, she was diagnosed with a gastric ulcer. Taking this scenario, answer the following questions.

7. Plan a day''s menu for her condition. (5 marks)', 'Target: about 1750 kcal (about 39 kcal/kg, to heal the ulcer and gain weight) and 55-60 g protein, in 6 small meals with mild seasoning (no chilli, coffee or alcohol).
7 am: 1 cup light tea with milk + 2 plain biscuits - 150 kcal.
8.30 am (breakfast): 1 cup rice or wheat porridge made with milk, 1 boiled egg, 1 banana - 350 kcal.
11 am: 1 cup curd (low fat) with 1 slice of bread or 2 small rice cakes - 200 kcal.
1 pm (lunch): 1 cup soft rice, 1 cup dal, 60 g chicken or fish stew (not spicy), 1 cup cooked pumpkin and green leafy vegetables - 500 kcal.
4 pm: 1 cup milk (or soy milk) + 1 papaya slice or apple - 180 kcal.
7 pm (dinner, at least 2-3 hours before bed): 1 cup soft rice or noodles, egg or paneer curry (mild), vegetable soup with carrot and spinach - 370 kcal.
Total about 1750 kcal and about 58 g protein. Eat slowly, drink water between meals, and avoid lying down soon after eating.', null, '[{"point": "Energy about 1700-1800 kcal (35-40 kcal/kg, for weight gain) and protein about 55-60 g; states the target", "marks": 1.5}, {"point": "5-6 small meals at regular times with portions and local foods, bland-to-moderate seasoning, no chilli/ coffee/ alcohol", "marks": 2.5}, {"point": "Protein/ iron/ vitamin C sources, adequate fluids, last meal 2-3 h before bed", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nutri2021-case2', 7, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'C2Q7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C2Q7' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Using the Atwater factors, how much energy does 1 g of dietary carbohydrate provide?', null, 'Atwater factors: carbohydrate and protein 4 kcal/g, alcohol 7 kcal/g, fat 9 kcal/g.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2021, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '2 kcal', false, 1), ('B', '9 kcal', false, 2), ('C', '4 kcal', true, 3), ('D', '7 kcal', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'WHO recommends that free sugars should provide less than what share of total energy intake?', null, 'WHO (2015): free sugars below 10% of total energy, with a further reduction to below 5% for added benefit.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2021, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '30%', false, 1), ('B', '5% as the only limit', false, 2), ('C', '20%', false, 3), ('D', '10%', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Complete hydrolysis of starch yields', null, 'Starch (amylose and amylopectin) is a polymer of glucose only, so complete hydrolysis gives glucose.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2021, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'maltose and sucrose', false, 1), ('B', 'glucose only', true, 2), ('C', 'glucose and galactose', false, 3), ('D', 'glucose and fructose', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The branch points in glycogen and amylopectin are formed by which glycosidic bonds?', null, 'Chains are joined by alpha-1,4 bonds; branches are attached by alpha-1,6 bonds.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2021, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'N4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'beta-1,4 bonds', false, 1), ('B', 'alpha-1,6 bonds', true, 2), ('C', 'beta-1,6 bonds', false, 3), ('D', 'alpha-1,4 bonds', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Cow''s milk is a poor source of which of the following nutrients?', null, 'Milk is rich in calcium, riboflavin and good-quality protein but is a poor source of iron (and vitamin C).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2021, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'N5', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Calcium', false, 1), ('B', 'Riboflavin', false, 2), ('C', 'Iron', true, 3), ('D', 'Protein', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is an essential (indispensable) amino acid for adults?', null, 'Lysine must come from the diet; alanine, glycine and serine can be made in the body.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2021, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'N6', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Glycine', false, 1), ('B', 'Alanine', false, 2), ('C', 'Serine', false, 3), ('D', 'Lysine', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which clinical feature is found in kwashiorkor but NOT in marasmus?', null, 'Bilateral pitting oedema defines kwashiorkor (oedematous malnutrition); marasmus is severe wasting without oedema.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2021, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'N7', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Bilateral pitting oedema', true, 1), ('B', 'Muscle wasting', false, 2), ('C', 'Very low weight-for-age', false, 3), ('D', 'Severe loss of subcutaneous fat', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following groups contains ONLY fat-soluble vitamins?', null, 'Vitamins A, D, E and K are fat-soluble; vitamin C and the B vitamins (including folate) are water-soluble.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2021, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'N8', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'B1, B2, D and K', false, 1), ('B', 'A, D, E and K', true, 2), ('C', 'A, C, D and E', false, 3), ('D', 'C, E, K and folate', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Salivary and pancreatic alpha-amylase are activated by which ion?', null, 'Alpha-amylase is a chloride-activated enzyme (calcium stabilises its structure).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2021, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'N9', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Potassium', false, 1), ('B', 'Magnesium', false, 2), ('C', 'Chloride', true, 3), ('D', 'Sodium', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which hormone increases water reabsorption in the collecting ducts of the kidney to regulate body water?', null, 'ADH from the posterior pituitary inserts aquaporins in the collecting ducts, conserving water.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2021, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'N10', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Antidiuretic hormone (vasopressin)', true, 1), ('B', 'Oxytocin', false, 2), ('C', 'Adrenocorticotropic hormone', false, 3), ('D', 'Follicle-stimulating hormone', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N10';
commit;
