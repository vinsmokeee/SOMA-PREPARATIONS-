-- ME Paper III (Technical, MBBS): BCSE 2023, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'mbbs', 'MBBS' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'mbbs-medicine') is null then raise exception 'unknown specialisation mbbs-medicine'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Angina is characterized by heavy or crushing central chest pain, which is', null, 'Stable angina is brought on by exertion and relieved by rest (or nitrates).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, MBBS", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'M1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Relieved by rest.', true, 1), ('B', 'Relieved by betablockers.', false, 2), ('C', 'No change by rest.', false, 3), ('D', 'Aggravated by rest.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Losartan belongs to', null, 'Losartan is an angiotensin II receptor blocker.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, MBBS", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'M2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Beta blocker group', false, 1), ('B', 'Angiotensin Converting Enzyme Inhibitor group', false, 2), ('C', 'Calcium channel blocker group', false, 3), ('D', 'Angiotensin II Receptor Blocker group', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Primary hypothyroidism is diagnosed by', null, 'Primary hypothyroidism: high TSH, low free T4.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, MBBS", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'M4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Increased TSH and low free T3', false, 1), ('B', 'Decreased TSH and high free T3', false, 2), ('C', 'Decreased TSH and low free T4', false, 3), ('D', 'Increased TSH and low free T4', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In Bhutan, birth dose of hepatitis B vaccine is given', null, 'Hepatitis B birth dose within 24 hours.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, MBBS", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Within 48 hours', false, 1), ('B', 'Within 24 hours', true, 2), ('C', 'After 48 hours', false, 3), ('D', 'Within one week', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The loading dose of Magnesium Sulphate for eclampsia management is', null, 'Pritchard regimen: 4 g IV plus 10 g IM (5 g in each buttock).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, MBBS", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'M7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '4gm IV and 10 gm IM', true, 1), ('B', '10gm IV and 8gm IM', false, 2), ('C', '10gm IV and 4gm IM', false, 3), ('D', '4gm IV and 5 gm IM', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Magnesium Sulphate toxicity is manifested by', null, 'Toxicity: oliguria, loss of knee jerk, respiratory depression.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, MBBS", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'M8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'decreased urine output, brisk knee reflex and diminished respiratory rate', false, 1), ('B', 'decreased urine output, absent knee reflex and increased respiratory rate.', false, 2), ('C', 'decreased urine output, brisk knee reflex and increased respiratory rate', false, 3), ('D', 'decreased urine output, absent knee reflex and decreased respiratory rate', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Following is NOT a major criterion of modified Jones criteria for rheumatic fever diagnosis', null, 'Fever is a minor criterion.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, MBBS", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'M9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Polyarthritis', false, 1), ('B', 'Fever', true, 2), ('C', 'Carditis', false, 3), ('D', 'Chorea', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Neonatal jaundice is physiological if', null, 'Physiological jaundice appears after 24 h, resolves within 2 weeks and does not reach palms and soles.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, MBBS", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'M10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'it occurs on the first day of life.', false, 1), ('B', 'it lasts longer than 14 days.', false, 2), ('C', 'jaundice present at palms and soles.', false, 3), ('D', 'none of the above are present.', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Extreme scar tissue overgrowth is termed as', null, 'Keloid.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, MBBS", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'M12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M12' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Stretching', false, 1), ('B', 'Contracture', false, 2), ('C', 'Keloid', true, 3), ('D', 'Hypertrophy', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Dinner fork deformity is seen in', null, 'Colles'' fracture of the distal radius.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, MBBS", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'M13', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M13' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Fracture of radius', false, 1), ('B', 'Colles’ fracture', true, 2), ('C', 'Fracture of ulna', false, 3), ('D', 'Monteggia fracture', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Triple therapy for eradication of H.pylori contains', null, 'PPI plus two antibiotics (e.g. amoxicillin and clarithromycin).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, MBBS", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'M14', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M14' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'one antibiotic and two proton pump inhibitors.', false, 1), ('B', 'two antibiotics and one proton pump inhibitor.', true, 2), ('C', 'one antibiotic, one proton pump inhibitor and one H2 blocker.', false, 3), ('D', 'two antibiotics and one H2 blocker.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Patients with Parkinson disease present with', null, 'Resting tremor, cogwheel rigidity and micrographia.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, MBBS", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'M15', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M15' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Essential tremor, cogwheel rigidity and micrographia.', false, 1), ('B', 'Narrow shuffling gait, paucity of facial expression and macrographia.', false, 2), ('C', 'Resting tremor, cogwheel rigidity and micrographia.', true, 3), ('D', 'Resting tremor, rigidity and macrographia.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The murmur present in mitral stenosis is', null, 'Mitral stenosis: low-pitched mid-diastolic rumble.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, MBBS", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'M16', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M16' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Early systolic', false, 1), ('B', 'Mid diastolic', true, 2), ('C', 'Ejection systolic', false, 3), ('D', 'Pansystolic', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Macrovascular complication of diabetes is', null, 'Ischaemic heart disease is macrovascular; retinopathy and nephropathy are microvascular.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, MBBS", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'M17', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M17' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Ischemic heart disease', true, 1), ('B', 'Nephropathy', false, 2), ('C', 'Retinopathy', false, 3), ('D', 'Coagulopathy', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The first stage in bone healing is', null, 'Haematoma formation comes first.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, MBBS", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'M18', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M18' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Stage of callus', false, 1), ('B', 'Stage of remodelling', false, 2), ('C', 'Stage of hematoma', true, 3), ('D', 'Stage of granulation tissue', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Gonorrhoea which is caused by Neisseria gonorrhoea, appears in smear as', null, 'Intracellular Gram-negative diplococci in pus cells.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, MBBS", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'M19', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M19' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Intracellular gram-negative diplococcus.', true, 1), ('B', 'Extracellular Gram-positive diplococcus.', false, 2), ('C', 'Extracellular Gram-negative diplococcus.', false, 3), ('D', 'Intracellular Gram-positive diplococcus.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Complication of gastric ulcer is', null, 'Bleeding, perforation and pyloric stenosis.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, MBBS", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'M20', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M20' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'All of the above', true, 1), ('B', 'Pyloric stenosis', false, 2), ('C', 'Perforation', false, 3), ('D', 'Gastrointestinal bleeding', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M20';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Atypical pneumonia is caused by', null, 'Mycoplasma pneumoniae.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, MBBS", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'M21', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M21' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Hemophilus influenza', false, 1), ('B', 'Pseudomonas species', false, 2), ('C', 'Cryptococci', false, 3), ('D', 'Mycoplasma', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Most important dose dependent side effect of INH is', null, 'Peripheral neuropathy (prevent with pyridoxine).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, MBBS", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'M22', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M22' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Ototoxicity', false, 1), ('B', 'Arthralgia', false, 2), ('C', 'Peripheral Neuropathy', true, 3), ('D', 'Colour blindness', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M22';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The most common site for intussusception is at', null, 'Ileocaecal (ileocolic) junction.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, MBBS", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'M23', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M23' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Ileal-caecal junction', true, 1), ('B', 'Colorectal junction', false, 2), ('C', 'Colocolic area', false, 3), ('D', 'Ileoileal area', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M23';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In early pregnancy ultrasound scan is done for', null, 'Early scan: dating and viability (also number of fetuses, location).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, MBBS", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'M24', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M24' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'estimation of gestational age and foetal anomaly.', false, 1), ('B', 'estimation of gestational age and foetal viability.', true, 2), ('C', 'estimation of expected date of delivery and foetal presentation', false, 3), ('D', 'estimation of expected date of delivery and liquor volume.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M24';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The commonest cause of postpartum hemorrhage is', null, 'Uterine atony.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, MBBS", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'M25', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M25' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Trauma of the genital tract', false, 1), ('B', 'Retained products of conception', false, 2), ('C', 'Atonic uterus', true, 3), ('D', 'Coagulopathies.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M25';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which one of the following vaccines is a live vaccine?', null, 'BCG is live attenuated.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, MBBS", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'M26', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M26' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Tetanus diphtheria (Td)', false, 1), ('B', 'IPV', false, 2), ('C', 'Hepatitis B', false, 3), ('D', 'BCG', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M26';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Zero dose of Oral Polio Vaccine (OPV) is given', null, 'Zero-dose OPV: at birth, up to 2 weeks.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, MBBS", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'M27', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M27' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Between birth and 6 weeks', false, 1), ('B', 'Between birth and 2 weeks', true, 2), ('C', 'After 9 months of age', false, 3), ('D', 'At 6 weeks of age', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M27';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'AEFI stands for', null, 'Adverse Events Following Immunization.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, MBBS", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'M28', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M28' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Adverse Effects Following Immunization', false, 1), ('B', 'Adverse Effects Following Injection', false, 2), ('C', 'Adverse Events Following Immunization', true, 3), ('D', 'Adverse Events Following Injection', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M28';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Maternal Mortality ratio is defined as the', null, 'Per 100,000 live births.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, MBBS", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'M29', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M29' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'number of maternal deaths per 100,000 live births.', true, 1), ('B', 'number of maternal deaths per 100,000 pregnancies.', false, 2), ('C', 'number of maternal deaths per 1000 live births.', false, 3), ('D', 'number of maternal deaths per 1000 delivery.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M29';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Open Vial policy or multi dose vial policy is NOT applicable to', null, 'BCG is reconstituted: discard within 6 hours or at session end.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, MBBS", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'M30', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M30' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Td vaccine', false, 1), ('B', 'Hepatitis B vaccine.', false, 2), ('C', 'OPV', false, 3), ('D', 'BCG vaccine', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M30';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A 4-year-old child was brought to OPD with fever and maculopapular rash for a duration of 3 days. The rash started from the neck and has reached the abdomen. The mother also said that the child has cough and loss of appetite. On examination there was runny nose and red eyes.

a) What is the most probable diagnosis? (1 mark)', 'a) Measles (fever, cough, coryza, conjunctivitis and a maculopapular rash spreading downwards from the head and neck).', null, '[{"point": "Measles", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, MBBS", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2023-s1', 1, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'S1a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'S1a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S1a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A 4-year-old child was brought to OPD with fever and maculopapular rash for a duration of 3 days. The rash started from the neck and has reached the abdomen. The mother also said that the child has cough and loss of appetite. On examination there was runny nose and red eyes.

b) Which vitamin is given as treatment and what dose? (2 marks)', 'b) Vitamin A - for a 4-year-old, 200,000 IU orally on two consecutive days (100,000 IU at 6-11 months; 50,000 IU under 6 months), with a third dose after 2-4 weeks if there are eye signs.', null, '[{"point": "Vitamin A: 200,000 IU orally once daily for 2 days at age ≥12 months (100,000 IU 6-11 months; 50,000 IU <6 months)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, MBBS", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2023-s1', 2, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'S1b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'S1b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S1b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A 4-year-old child was brought to OPD with fever and maculopapular rash for a duration of 3 days. The rash started from the neck and has reached the abdomen. The mother also said that the child has cough and loss of appetite. On examination there was runny nose and red eyes.

c) Write two complications of the disease. (2 marks)', 'c) Pneumonia (most common cause of death) and diarrhoea; also otitis media, encephalitis, corneal ulceration and blindness, malnutrition and, years later, subacute sclerosing panencephalitis.', null, '[{"point": "Any two: pneumonia, diarrhoea, otitis media, encephalitis, malnutrition, corneal ulceration/ blindness, SSPE, laryngotracheobronchitis", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, MBBS", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2023-s1', 3, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'S1c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'S1c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S1c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S1c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S1c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'The main objective of Open vial policy is to reduce the vaccine wastage. It applies only to liquid vaccines and not to vaccines that need to be reconstituted. There are criteria for this practice.

a) What is open vial policy? (1 mark)', 'a) The open vial (multi-dose vial) policy allows opened multi-dose vials of certain liquid vaccines (e.g. OPV, Td, Hepatitis B, pentavalent, PCV) to be used in subsequent sessions for up to 28 days, instead of discarding them at the end of the session, to reduce wastage.', null, '[{"point": "Opened multi-dose vials of certain liquid vaccines may be used in later sessions (up to 28 days) if conditions are met, instead of discarding at session end", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, MBBS", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2023-s2', 1, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'S2a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'S2a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S2a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'The main objective of Open vial policy is to reduce the vaccine wastage. It applies only to liquid vaccines and not to vaccines that need to be reconstituted. There are criteria for this practice.

b) What are the criteria to fulfil to practice open vial policy? (2 marks)', 'b) The vaccine is within its expiry date; it has been kept at 2-8 °C; the VVM has not reached the discard point; aseptic technique was used for every dose; the septum has not been submerged in water or contaminated; and the date of opening is written on the vial. It does not apply to reconstituted vaccines (BCG, measles-rubella) - these are discarded within 6 hours or at the end of the session.', null, '[{"point": "Criteria: not past expiry; stored at 2-8 °C; VVM not at discard point; aseptic technique used; septum not submerged in water/ contaminated; date of opening written on vial; WHO-prequalified vaccine with preservative", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, MBBS", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2023-s2', 2, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'S2b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'S2b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S2b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S2b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S2b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'The main objective of Open vial policy is to reduce the vaccine wastage. It applies only to liquid vaccines and not to vaccines that need to be reconstituted. There are criteria for this practice.

c) What does VVM mean and its use? (2 marks)', 'c) VVM - Vaccine Vial Monitor: a heat-sensitive label on the vial whose inner square darkens with cumulative heat exposure. If the square is lighter than the outer circle the vaccine can be used; if it matches or is darker than the circle the vaccine has been damaged by heat and must be discarded.', null, '[{"point": "Vaccine Vial Monitor - heat-sensitive label that changes colour with cumulative heat exposure; inner square darker than/ same as outer circle = discard; shows whether vaccine is still usable", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, MBBS", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2023-s2', 3, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'S2c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'S2c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S2c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S2c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S2c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A 20-year-old male was brought to the emergency early morning with history of acute abdominal pain for a duration of three hours. His pain started from the umbilical area and was colicky. On examination there was rebound tenderness at the right iliac fossa. The patient vomited twice at the emergency ward. He had mild fever, BP was 120/88 mmHg and pulse rate of 100/minute.

a) What is the most probable diagnosis? (1 mark)', 'a) Acute appendicitis (periumbilical colicky pain shifting to the right iliac fossa, rebound tenderness, vomiting, mild fever, tachycardia).', null, '[{"point": "Acute appendicitis", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, MBBS", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2023-s3', 1, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'S3a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'S3a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S3a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A 20-year-old male was brought to the emergency early morning with history of acute abdominal pain for a duration of three hours. His pain started from the umbilical area and was colicky. On examination there was rebound tenderness at the right iliac fossa. The patient vomited twice at the emergency ward. He had mild fever, BP was 120/88 mmHg and pulse rate of 100/minute.

b) Write 3 differential diagnosis for this disease. (2 marks)', 'b) Mesenteric lymphadenitis, right ureteric colic or pyelonephritis, acute gastroenteritis; also Meckel''s diverticulitis, Crohn''s ileitis, perforated duodenal ulcer.', null, '[{"point": "Any three: mesenteric adenitis, right ureteric colic/ pyelonephritis, acute gastroenteritis, Meckel''s diverticulitis, terminal ileitis (Crohn''s), perforated peptic ulcer, cholecystitis, intussusception", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, MBBS", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2023-s3', 2, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'S3b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'S3b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S3b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S3b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S3b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A 20-year-old male was brought to the emergency early morning with history of acute abdominal pain for a duration of three hours. His pain started from the umbilical area and was colicky. On examination there was rebound tenderness at the right iliac fossa. The patient vomited twice at the emergency ward. He had mild fever, BP was 120/88 mmHg and pulse rate of 100/minute.

c) How will you manage this patient? (2 marks)', 'c) Admit, keep nil by mouth, start IV fluids, analgesia and antiemetics; send full blood count, urine routine and abdominal ultrasound (Alvarado score); give IV antibiotics (e.g. ceftriaxone and metronidazole) and arrange appendicectomy (open or laparoscopic).', null, '[{"point": "Nil by mouth, IV fluids, analgesia, antiemetic, IV antibiotics; investigations (CBC, urine, ultrasound, Alvarado score); appendicectomy (open/ laparoscopic)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, MBBS", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2023-s3', 3, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'S3c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'S3c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S3c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S3c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S3c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A 52-year-old man has pain in the epigastric area for a duration of one month. The pain occurs after eating food. He has loss of appetite and weight. He gives a history of 2 episodes of passing black colour stool within the last 2 weeks. He smokes cigarette and consumes alcohol daily.

a) What is your clinical diagnosis? (1 mark)', 'a) Gastric ulcer (peptic ulcer disease) complicated by upper gastrointestinal bleeding (melaena); with weight loss at 52, gastric carcinoma must be excluded.', null, '[{"point": "Gastric ulcer (peptic ulcer disease) with upper GI bleed (melaena); rule out gastric carcinoma", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, MBBS", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2023-s4', 1, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'S4a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'S4a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S4a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A 52-year-old man has pain in the epigastric area for a duration of one month. The pain occurs after eating food. He has loss of appetite and weight. He gives a history of 2 episodes of passing black colour stool within the last 2 weeks. He smokes cigarette and consumes alcohol daily.

b) Name the organism that causes this disease. (1 mark)', 'b) Helicobacter pylori.', null, '[{"point": "Helicobacter pylori", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, MBBS", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2023-s4', 2, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'S4b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'S4b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S4b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A 52-year-old man has pain in the epigastric area for a duration of one month. The pain occurs after eating food. He has loss of appetite and weight. He gives a history of 2 episodes of passing black colour stool within the last 2 weeks. He smokes cigarette and consumes alcohol daily.

c) Name one adaptive feature that allows the organism to colonise the gastric mucosa. (1 mark)', 'c) Production of urease, which converts urea to ammonia and neutralises gastric acid around the bacterium (also flagella and spiral shape to move through mucus, and adhesins).', null, '[{"point": "Urease (ammonia neutralises acid) or flagella/ spiral shape to move through mucus, adhesins", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, MBBS", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2023-s4', 3, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'S4c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'S4c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S4c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A 52-year-old man has pain in the epigastric area for a duration of one month. The pain occurs after eating food. He has loss of appetite and weight. He gives a history of 2 episodes of passing black colour stool within the last 2 weeks. He smokes cigarette and consumes alcohol daily.

d) How will you manage this patient? (2 marks)', 'd) Assess for bleeding and resuscitate if needed (vitals, haemoglobin, IV fluids/ transfusion); urgent upper GI endoscopy with biopsy for malignancy and H. pylori; high-dose proton pump inhibitor; H. pylori eradication triple therapy (PPI + amoxicillin + clarithromycin for 14 days); stop smoking, alcohol and NSAIDs; repeat endoscopy to confirm healing.', null, '[{"point": "Resuscitate/ assess bleed (Hb, transfusion if needed), urgent upper GI endoscopy with biopsy (malignancy, H. pylori), PPI, H. pylori triple therapy, stop smoking/ alcohol/ NSAIDs, follow-up endoscopy", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, MBBS", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2023-s4', 4, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'S4d', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'S4d' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S4d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S4d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S4d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
A 45-year-old man visited a hospital with headache for a duration of 2 weeks with blurring of vision. On examination his blood pressure was 160/100 mmHg and second reading was 160/90 mmHg. He works in an office issuing driving licenses. He smokes 30 cigarettes and a bottle of beer daily. He drives to his office and back home. His height is 150 cm and weighs 75 kg.

(i) What is the best method to confirm the diagnosis? (1)
(ii) What are risk factors the patient has for the disease? (3)
(iii) What is his BMI? Write the BMI calculation formula. Categorize BMI. (5)
(iv) What are the other names for essential hypertension? (2)
(v) Define essential hypertension. (1) (12 marks)', '(i) Confirm with repeated, properly taken BP readings on at least two separate visits, ideally ambulatory (24-hour) or home BP monitoring. (ii) Risk factors: heavy smoking, daily alcohol, obesity, sedentary lifestyle (desk job, drives everywhere), male sex and middle age, possibly stress and a salty diet. (iii) BMI = weight (kg)/height (m)² = 75/(1.5)² = 33.3 kg/m² - obese. WHO categories: below 18.5 underweight; 18.5-24.9 normal; 25-29.9 overweight; 30 or more obese (class I 30-34.9, II 35-39.9, III 40+); Asian cut-offs: overweight 23, obese 27.5. (iv) Primary or idiopathic hypertension. (v) Essential hypertension is persistently raised blood pressure (140/90 mmHg or more) for which no specific secondary cause can be found; it accounts for about 90-95% of cases.', null, '[{"point": "(i) Repeated BP measurements on separate occasions/ ambulatory (or home) BP monitoring", "marks": 1}, {"point": "(ii) Smoking, alcohol, obesity, sedentary job/ lifestyle (driving, desk work), male, age, stress (also salt diet, family history)", "marks": 3}, {"point": "(iii) BMI = weight (kg)/ height (m)² = 75/1.5² = 33.3 kg/m² - obese; categories: <18.5 underweight, 18.5-24.9 normal, 25-29.9 overweight, ≥30 obese (Asian cut-offs 23/ 27.5)", "marks": 5}, {"point": "(iv) Primary hypertension, idiopathic hypertension", "marks": 2}, {"point": "(v) Raised BP (≥140/90) with no identifiable secondary cause (90-95% of cases)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 12,
    1296, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, MBBS", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2023-case1', 1, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 7.0, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 3.0, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
A 45-year-old man visited a hospital with headache for a duration of 2 weeks with blurring of vision. On examination his blood pressure was 160/100 mmHg and second reading was 160/90 mmHg. He works in an office issuing driving licenses. He smokes 30 cigarettes and a bottle of beer daily. He drives to his office and back home. His height is 150 cm and weighs 75 kg.

(vi) Write down the stages of hypertension. (5)
(vii) When will you suspect secondary hypertension? (3) (8 marks)', '(vi) Using JNC 7 (followed in many national guidelines): normal below 120/80 mmHg; pre-hypertension 120-139/80-89; stage 1 hypertension 140-159/90-99; stage 2 hypertension 160 or more/100 or more. (ESH: grade 1 140-159/90-99, grade 2 160-179/100-109, grade 3 180+/110+; ACC/AHA 2017 uses 130/80 for stage 1.) This patient''s 160/100 is stage 2. (vii) Suspect secondary hypertension when onset is before 30 or after 55 years or sudden, BP is severe or resistant to three drugs, there is unprovoked hypokalaemia (hyperaldosteronism), a renal bruit or kidney disease, episodic headache, sweating and palpitations (phaeochromocytoma), Cushingoid features, snoring/sleep apnoea, or radio-femoral delay (coarctation).', null, '[{"point": "(vi) Stages (e.g. JNC 7/ national guideline): normal <120/80, pre-hypertension 120-139/80-89, stage 1 140-159/90-99, stage 2 ≥160/≥100 (or ESH grades 1-3, ACC/AHA 2017)", "marks": 5}, {"point": "(vii) Young onset (<30) or sudden onset, severe/ resistant hypertension, hypokalaemia, abdominal bruit, episodic symptoms (pheochromocytoma), features of Cushing''s, kidney disease, sleep apnoea, poor response to treatment", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 8,
    864, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, MBBS", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2023-case1', 2, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.0, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
A 45-year-old man visited a hospital with headache for a duration of 2 weeks with blurring of vision. On examination his blood pressure was 160/100 mmHg and second reading was 160/90 mmHg. He works in an office issuing driving licenses. He smokes 30 cigarettes and a bottle of beer daily. He drives to his office and back home. His height is 150 cm and weighs 75 kg.

(viii) What are the basic tests done for cardiovascular risk assessment? How is the risk assessment done? (5)
(ix) Name the investigations done for target organ damage assessment. (5) (10 marks)', '(viii) Basic tests: fasting blood glucose or HbA1c, lipid profile (total and HDL cholesterol), serum creatinine and electrolytes, urine for protein/sugar, plus weight, BMI and waist. Risk assessment uses the WHO/ISH (HEARTS) cardiovascular risk charts for the region: age, sex, smoking status, systolic BP, diabetes and total cholesterol (or BMI if cholesterol is unavailable) give the 10-year risk of a heart attack or stroke (below 10%, 10-20%, 20-30% and so on), which guides treatment intensity. (ix) Target organ damage: ECG (left ventricular hypertrophy, ischaemia) and echocardiography; fundoscopy for hypertensive retinopathy (his blurred vision); urine albumin-creatinine ratio, serum creatinine and eGFR for kidney damage; chest X-ray; carotid ultrasound or ankle-brachial index; CT/MRI brain if neurological symptoms.', null, '[{"point": "(viii) Tests: blood sugar (FBS/ HbA1c), lipid profile, serum creatinine/ eGFR, urine for protein, BMI/ waist; risk assessed with WHO/ ISH (HEARTS) risk charts using age, sex, smoking, SBP, diabetes, cholesterol - 10-year risk category", "marks": 5}, {"point": "(ix) TOD: ECG and echocardiography (LVH), fundoscopy (retinopathy), urine albumin/ ACR and creatinine/ eGFR (kidney), chest X-ray, carotid ultrasound/ ABI, CT/ MRI brain if neurological signs", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, MBBS", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2023-case1', 3, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'C1Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'C1Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
A 45-year-old man visited a hospital with headache for a duration of 2 weeks with blurring of vision. On examination his blood pressure was 160/100 mmHg and second reading was 160/90 mmHg. He works in an office issuing driving licenses. He smokes 30 cigarettes and a bottle of beer daily. He drives to his office and back home. His height is 150 cm and weighs 75 kg.

(x) Classify the drugs used in the treatment of hypertension with examples. (10) (10 marks)', '1. ACE inhibitors - enalapril, lisinopril, ramipril. 2. Angiotensin II receptor blockers - losartan, telmisartan. 3. Calcium channel blockers - dihydropyridines (amlodipine, nifedipine) and non-dihydropyridines (verapamil, diltiazem). 4. Diuretics - thiazide and thiazide-like (hydrochlorothiazide, chlorthalidone, indapamide), loop (furosemide), potassium-sparing/aldosterone antagonists (spironolactone, amiloride). 5. Beta blockers - atenolol, metoprolol, bisoprolol; alpha-beta blockers (labetalol, carvedilol). 6. Alpha-1 blockers - prazosin. 7. Centrally acting - methyldopa (pregnancy), clonidine. 8. Direct vasodilators - hydralazine, minoxidil, sodium nitroprusside (emergencies). 9. Renin inhibitor - aliskiren.', null, '[{"point": "ACE inhibitors (enalapril, lisinopril)", "marks": 1.5}, {"point": "ARBs (losartan, telmisartan)", "marks": 1.5}, {"point": "Calcium channel blockers (amlodipine, nifedipine; verapamil, diltiazem)", "marks": 1.5}, {"point": "Diuretics - thiazide (hydrochlorothiazide, chlorthalidone), loop (furosemide), potassium-sparing (spironolactone)", "marks": 1.5}, {"point": "Beta blockers (atenolol, metoprolol)", "marks": 1.5}, {"point": "Alpha blockers (prazosin), centrally acting (methyldopa, clonidine), vasodilators (hydralazine, sodium nitroprusside), renin inhibitor (aliskiren)", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, MBBS", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2023-case1', 4, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'C1Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'C1Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
A 45-year-old man visited a hospital with headache for a duration of 2 weeks with blurring of vision. On examination his blood pressure was 160/100 mmHg and second reading was 160/90 mmHg. He works in an office issuing driving licenses. He smokes 30 cigarettes and a bottle of beer daily. He drives to his office and back home. His height is 150 cm and weighs 75 kg.

(xi) Mention the complications of hypertension. (5)
(xii) What advise will you give to this patient for blood pressure reduction? (5) (10 marks)', '(xi) Complications: stroke (ischaemic and haemorrhagic); coronary heart disease and myocardial infarction; left ventricular hypertrophy and heart failure; chronic kidney disease; hypertensive retinopathy and vision loss; aortic aneurysm and dissection; peripheral arterial disease; hypertensive emergencies (encephalopathy); vascular dementia. (xii) Advice: stop smoking completely; cut down or stop alcohol; lose weight gradually through diet and exercise; reduce salt to under 5 g per day (less salty suja, pickles, processed foods); eat more fruit and vegetables and less fat (DASH diet); exercise at least 30 minutes on most days (walk part of the way to work instead of driving); manage stress and sleep; take medicines regularly and check BP at follow-up; do not drive until vision problems are assessed.', null, '[{"point": "(xi) Stroke, coronary heart disease/ MI, heart failure/ LVH, chronic kidney disease, retinopathy, aortic dissection/ aneurysm, peripheral arterial disease, hypertensive emergency, dementia", "marks": 5}, {"point": "(xii) Stop smoking, reduce/ stop alcohol, lose weight (target BMI), salt <5 g/day, DASH diet (fruit, vegetables), regular exercise 30 min most days, stress management, drug adherence and follow-up; driving safety with blurred vision", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, MBBS", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2023-case1', 5, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'C1Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'C1Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
Mr. X, 42-year-old male complained of lethargy over the past month despite eating 5 times a day. He smokes and also takes alcohol regularly. He had been feeling thirstier than usual and had to wake up more frequently to urinate. He also complained of blurred vision. On examination his pulse rate was 75/min and BP 126/82 mmHg. There was a non-healing ulcer on his right toe which had been there for 3 months. He weighs 80 kg and is 160 cm tall.

1. What is your clinical diagnosis and give reasons? (5 marks)', 'Type 2 diabetes mellitus with complications (diabetic foot ulcer, possible retinopathy). Reasons: classic osmotic symptoms - excessive thirst (polydipsia), frequent urination including at night (polyuria, nocturia) and eating often (polyphagia) yet lethargic; blurred vision (hyperglycaemia or retinopathy); a non-healing toe ulcer for 3 months (neuropathy, vascular disease, poor healing); adult onset with obesity (BMI = 80/1.6² = 31.3) and smoking and alcohol use.', null, '[{"point": "Diabetes mellitus, probably type 2 (with complications - diabetic foot ulcer, possible retinopathy)", "marks": 2}, {"point": "Reasons: polyuria/ nocturia, polydipsia, polyphagia with lethargy, blurred vision, non-healing foot ulcer, obesity (BMI 31.3), age 42, smoking/ alcohol", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, MBBS", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2023-case2', 1, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
Mr. X, 42-year-old male complained of lethargy over the past month despite eating 5 times a day. He smokes and also takes alcohol regularly. He had been feeling thirstier than usual and had to wake up more frequently to urinate. He also complained of blurred vision. On examination his pulse rate was 75/min and BP 126/82 mmHg. There was a non-healing ulcer on his right toe which had been there for 3 months. He weighs 80 kg and is 160 cm tall.

2. What other relevant history will you ask and how will you confirm your diagnosis? (5 marks)', 'History: duration of symptoms and weight change; family history of diabetes; numbness, tingling or burning in feet; leg pain on walking (claudication); chest pain or breathlessness; vision history; recurrent infections (skin, urinary, fungal); medicines such as steroids; diet and physical activity; amount of smoking and alcohol; erectile dysfunction; previous BP and cholesterol results; how the ulcer started. Confirmation (WHO/ADA): fasting plasma glucose 126 mg/dL (7.0 mmol/L) or more, 2-hour glucose 200 mg/dL (11.1 mmol/L) or more in an OGTT, HbA1c 6.5% or more, or random glucose 200 mg/dL or more with classic symptoms (as here); check urine for ketones.', null, '[{"point": "History: weight change, family history, duration of symptoms, numbness/ tingling, claudication, chest pain, visual history, infections, medications (steroids), diet/ exercise, smoking/ alcohol amount, erectile dysfunction, previous BP/ lipids", "marks": 2.5}, {"point": "Confirm: FPG ≥126 mg/dL (7.0 mmol/L), 2-h OGTT ≥200 mg/dL, HbA1c ≥6.5%, or random ≥200 with symptoms; repeat if asymptomatic; urine ketones", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, MBBS", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2023-case2', 2, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
Mr. X, 42-year-old male complained of lethargy over the past month despite eating 5 times a day. He smokes and also takes alcohol regularly. He had been feeling thirstier than usual and had to wake up more frequently to urinate. He also complained of blurred vision. On examination his pulse rate was 75/min and BP 126/82 mmHg. There was a non-healing ulcer on his right toe which had been there for 3 months. He weighs 80 kg and is 160 cm tall.

3. Classify the disease. (7 marks)', 'WHO/ADA classification: (1) Type 1 diabetes - autoimmune destruction of pancreatic beta cells causing absolute insulin deficiency, usually in the young, prone to ketoacidosis. (2) Type 2 diabetes - insulin resistance with relative insulin deficiency, linked to obesity and inactivity, about 90% of cases. (3) Gestational diabetes - first recognised in pregnancy. (4) Other specific types - monogenic diabetes (MODY, neonatal diabetes); diseases of the exocrine pancreas (chronic pancreatitis - including alcohol-related, pancreatectomy, cystic fibrosis); endocrinopathies (Cushing''s syndrome, acromegaly, phaeochromocytoma); drug- or chemical-induced (glucocorticoids, thiazides); infections; and genetic syndromes.', null, '[{"point": "Type 1 (autoimmune beta-cell destruction, absolute insulin deficiency)", "marks": 1.5}, {"point": "Type 2 (insulin resistance with relative deficiency)", "marks": 1.5}, {"point": "Gestational diabetes", "marks": 1.5}, {"point": "Other specific types: monogenic (MODY, neonatal), diseases of exocrine pancreas (pancreatitis, cystic fibrosis), endocrinopathies (Cushing''s, acromegaly), drug-induced (steroids), infections, genetic syndromes", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 7,
    756, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, MBBS", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2023-case2', 3, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 4.0, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
Mr. X, 42-year-old male complained of lethargy over the past month despite eating 5 times a day. He smokes and also takes alcohol regularly. He had been feeling thirstier than usual and had to wake up more frequently to urinate. He also complained of blurred vision. On examination his pulse rate was 75/min and BP 126/82 mmHg. There was a non-healing ulcer on his right toe which had been there for 3 months. He weighs 80 kg and is 160 cm tall.

4. How will you manage the patient? (15 marks)', 'Education about the disease, self-care and warning signs. Lifestyle: balanced, calorie-controlled diet with less sugar and refined rice and more vegetables and fibre; weight loss of 5-10%; at least 150 minutes of exercise per week (once the ulcer allows - non-weight-bearing); stop smoking and alcohol; self-monitoring of blood glucose. Medicines: start metformin (titrated to 1-2 g/day) unless contraindicated; because he is symptomatic with an infected/non-healing ulcer and probably very high glucose, start insulin (basal or basal-bolus) to control glucose rapidly, then review; other options are sulfonylureas (gliclazide), DPP-4 inhibitors, SGLT2 inhibitors or GLP-1 agonists. Targets: HbA1c below 7%, fasting glucose 80-130 mg/dL. Cardiovascular protection: BP below 130/80, statin therapy, aspirin if indicated. Screen for complications: fundoscopy, urine ACR and creatinine, lipid profile, ECG, foot examination; manage the foot ulcer; vaccinate (influenza, pneumococcal); regular follow-up with a diabetes team (doctor, nurse, dietitian, podiatrist).', null, '[{"point": "Education and lifestyle: diet (calorie control, low sugar, fibre), weight loss, exercise, stop smoking/ alcohol, self-monitoring", "marks": 4}, {"point": "Drugs: metformin first line; add sulfonylurea (gliclazide)/ DPP-4/ SGLT2/ insulin if HbA1c high or symptomatic/ infection (insulin for foot infection/ very high glucose); targets HbA1c <7%", "marks": 5}, {"point": "Cardiovascular risk: BP control, statin, aspirin if indicated", "marks": 2}, {"point": "Screening and complications: eyes (fundoscopy), kidneys (ACR, creatinine), feet; foot ulcer care, vaccination; regular follow-up/ multidisciplinary team", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, MBBS", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2023-case2', 4, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'C2Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'C2Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C2Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
Mr. X, 42-year-old male complained of lethargy over the past month despite eating 5 times a day. He smokes and also takes alcohol regularly. He had been feeling thirstier than usual and had to wake up more frequently to urinate. He also complained of blurred vision. On examination his pulse rate was 75/min and BP 126/82 mmHg. There was a non-healing ulcer on his right toe which had been there for 3 months. He weighs 80 kg and is 160 cm tall.

5. Mention the complications of the disease. (6 marks)', 'Acute: hypoglycaemia (from treatment), diabetic ketoacidosis, hyperosmolar hyperglycaemic state, and infections. Chronic microvascular: retinopathy (blindness), nephropathy (chronic kidney disease) and neuropathy (peripheral, autonomic). Macrovascular: coronary heart disease and myocardial infarction, stroke, peripheral arterial disease. Others: diabetic foot ulcers, gangrene and amputation, cataract, erectile dysfunction, gastroparesis and periodontal disease.', null, '[{"point": "Acute: hypoglycaemia (on treatment), DKA, hyperosmolar hyperglycaemic state, infections", "marks": 2}, {"point": "Microvascular: retinopathy, nephropathy, neuropathy", "marks": 2}, {"point": "Macrovascular: coronary heart disease, stroke, peripheral vascular disease; diabetic foot/ amputation; others (cataract, erectile dysfunction, gastroparesis)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 6,
    648, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, MBBS", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2023-case2', 5, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'C2Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'C2Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.5, 1 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.5, 2 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
Mr. X, 42-year-old male complained of lethargy over the past month despite eating 5 times a day. He smokes and also takes alcohol regularly. He had been feeling thirstier than usual and had to wake up more frequently to urinate. He also complained of blurred vision. On examination his pulse rate was 75/min and BP 126/82 mmHg. There was a non-healing ulcer on his right toe which had been there for 3 months. He weighs 80 kg and is 160 cm tall.

6. What are the features that you would look for, in relation to his foot ulcer? (5 marks)', 'The ulcer: site (pressure point), size and depth, whether bone can be probed (osteomyelitis), the base (granulation, slough, necrosis), discharge and smell, edges, surrounding redness, swelling and warmth (cellulitis), abscess, crepitus or gangrene, and fever (systemic infection). Neuropathy: loss of protective sensation with a 10 g monofilament and tuning fork, dry skin, callus and deformities (claw toes, Charcot foot). Vascular status: dorsalis pedis and posterior tibial pulses, capillary refill, skin colour and temperature, hair loss, and ankle-brachial index. Classify the ulcer (e.g. Wagner grade).', null, '[{"point": "Ulcer: site, size, depth (probe to bone), base/ slough, discharge, smell, edges, surrounding cellulitis, gangrene, crepitus", "marks": 2}, {"point": "Neuropathy: sensation (10 g monofilament, vibration), callus, deformity (Charcot, claw toes)", "marks": 1.5}, {"point": "Vascular: pulses (dorsalis pedis, posterior tibial), capillary refill, skin changes, ABI; signs of osteomyelitis/ systemic infection", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, MBBS", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2023-case2', 6, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'C2Q6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'C2Q6' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
Mr. X, 42-year-old male complained of lethargy over the past month despite eating 5 times a day. He smokes and also takes alcohol regularly. He had been feeling thirstier than usual and had to wake up more frequently to urinate. He also complained of blurred vision. On examination his pulse rate was 75/min and BP 126/82 mmHg. There was a non-healing ulcer on his right toe which had been there for 3 months. He weighs 80 kg and is 160 cm tall.

7. How will you manage his foot ulcer? (7 marks)', 'Investigate: X-ray of the foot for osteomyelitis or gas, deep tissue or pus culture, full blood count and ESR/CRP, glucose and HbA1c, and Doppler or ABI if pulses are weak. Treat: tight glucose control (insulin); antibiotics guided by culture (start empirically, e.g. amoxicillin-clavulanate or clindamycin for mild-moderate infection; IV for severe); surgical debridement of dead and infected tissue and drainage of any abscess; regular moist dressings; off-loading - rest, no weight-bearing on the toe, total contact cast or special footwear; refer for revascularisation if ischaemic; amputation only if gangrene or uncontrolled osteomyelitis. Stop smoking, and teach daily foot inspection, hygiene and proper footwear to prevent recurrence.', null, '[{"point": "Investigations: X-ray foot (osteomyelitis), wound swab/ tissue culture, blood glucose, CBC/ ESR, Doppler if ischaemic", "marks": 1.5}, {"point": "Glycaemic control (insulin), antibiotics per culture for infection", "marks": 1.5}, {"point": "Wound care: debridement of dead tissue, regular dressings (moist), off-loading (no weight-bearing, total contact cast/ footwear)", "marks": 2.5}, {"point": "Revascularisation referral if ischaemia; surgery/ amputation if gangrene/ osteomyelitis; stop smoking; foot care education and footwear", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 7,
    756, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, MBBS", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2023-case2', 7, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'C2Q7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'C2Q7' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 4.0, 1 from me_q where key = 'C2Q7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C2Q7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A loud pansystolic murmur best heard at the left lower sternal border in a child suggests', null, 'VSD: harsh pansystolic murmur at the left lower sternal border, often with a thrill.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS): BCSE 2023, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'patent ductus arteriosus', false, 1), ('B', 'ventricular septal defect', true, 2), ('C', 'mitral stenosis', false, 3), ('D', 'aortic stenosis', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The main mechanism by which metformin lowers blood glucose is', null, 'Metformin mainly suppresses hepatic gluconeogenesis (and improves insulin sensitivity); it does not cause hypoglycaemia alone.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS): BCSE 2023, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'reducing hepatic glucose production', true, 1), ('B', 'increasing renal glucose excretion', false, 2), ('C', 'stimulating insulin secretion from beta cells', false, 3), ('D', 'blocking intestinal glucose absorption completely', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The characteristic skin lesion at the site of the mite bite in scrub typhus is', null, 'A painless black eschar at the chigger bite site is typical of scrub typhus (Orientia tsutsugamushi).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS): BCSE 2023, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'petechial rash on palms only', false, 1), ('B', 'vesicle in crops', false, 2), ('C', 'eschar', true, 3), ('D', 'target lesion', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
commit;
