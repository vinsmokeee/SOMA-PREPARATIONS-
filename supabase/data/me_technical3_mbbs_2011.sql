-- ME Paper III (Technical, MBBS / Medicine): BCSE 2011, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'mbbs-medicine', 'MBBS / Medicine' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'mbbs-medicine') is null then raise exception 'unknown specialisation mbbs-medicine'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The disease which is associated with increased age of the father is', null, 'New dominant mutations rise with paternal age - Marfan syndrome and achondroplasia are the classic examples; Down syndrome is linked to maternal age; PKU and albinism are recessive.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'M1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Phenylketonuria', false, 1), ('B', 'Marfan''s syndrome', true, 2), ('C', 'Albinism', false, 3), ('D', 'Down''s syndrome', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Protein antigens are detected by', null, 'Western blotting detects proteins with antibodies; Southern detects DNA and Northern detects RNA (''Eastern'' is not a standard method).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'M2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Northern blotting', false, 1), ('B', 'Southern blotting', false, 2), ('C', 'Western blotting', true, 3), ('D', 'Eastern blotting', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The most common cause of death in infancy in Down''s syndrome is', null, 'About 40-50% of babies with Down syndrome have congenital heart disease (AV septal defect, VSD), the main cause of death in infancy.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'M4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Congenital heart disease', true, 1), ('B', 'Septicaemia', false, 2), ('C', 'Intestinal obstruction', false, 3), ('D', 'Kernicterus', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Retroviruses contain', null, 'Retroviruses (e.g. HIV) carry two copies of single-stranded RNA and reverse transcriptase, which copies the RNA into DNA inside the host cell.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'M5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '60 S RNA only', false, 1), ('B', 'Both DNA and RNA', false, 2), ('C', 'RNA', true, 3), ('D', 'DNA', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The major serum immunoglobulin (Ig) is', null, 'IgG makes up about 75-80% of serum immunoglobulins; it is the only class that crosses the placenta.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'IgM', false, 1), ('B', 'IgG', true, 2), ('C', 'IgE', false, 3), ('D', 'IgD', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The drug used in post-herpetic neuralgia is', null, 'Among the options carbamazepine (an anticonvulsant for neuropathic pain) is used; gabapentin/ pregabalin, tricyclics and topical lidocaine are first line today. Steroids do not prevent or treat it reliably.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'M7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Diazepam', false, 1), ('B', 'Steroids', false, 2), ('C', 'Aspirin', false, 3), ('D', 'Carbamazepine', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The most common cause of upper GI bleed is', null, 'Peptic ulcer (duodenal and gastric) is the commonest cause of upper GI bleeding; varices are commoner where chronic liver disease is common.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'M12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M12' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Mallory-Weiss syndrome', false, 1), ('B', 'Ruptured varices', false, 2), ('C', 'Gastritis', false, 3), ('D', 'Peptic ulcer', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The earliest ECG change in hyperkalaemia is', null, 'Tall, narrow, peaked (tented) T waves are the earliest sign; later PR prolongation, loss of P waves, wide QRS and sine waves.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'M13', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M13' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Tall peaked T waves', true, 1), ('B', 'Prolonged PR interval', false, 2), ('C', 'T wave inversion', false, 3), ('D', 'Prolonged QT interval', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Patients with infectious mononucleosis develop a rash when treated with', null, 'Most patients with EBV infectious mononucleosis given ampicillin or amoxicillin develop a maculopapular rash (not a true allergy).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'M15', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M15' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Sulfonamides', false, 1), ('B', 'Ampicillin', true, 2), ('C', 'Cephalosporin', false, 3), ('D', 'Tetracycline', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A flu-like syndrome is seen with', null, 'A flu-like syndrome (fever, chills, myalgia) occurs with rifampicin, especially with intermittent or high-dose regimens.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'M16', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M16' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Rifampicin', true, 1), ('B', 'Thiacetazone', false, 2), ('C', 'INH', false, 3), ('D', 'PAS', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The lipoprotein which is protective against atherosclerosis is', null, 'HDL carries cholesterol from tissues back to the liver (reverse cholesterol transport), so high HDL protects against atherosclerosis.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'M17', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M17' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'VLDL', false, 1), ('B', 'HDL', true, 2), ('C', 'LDL', false, 3), ('D', 'Chylomicrons', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The most common cause of death in hypertension is', null, 'Heart disease (coronary heart disease and heart failure) is the commonest cause of death in hypertension; stroke is the next, and is relatively commoner in Asian populations.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'M18', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M18' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Renal failure', false, 1), ('B', 'Embolism', false, 2), ('C', 'Stroke', false, 3), ('D', 'Heart disease', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The drug contraindicated in pregnancy is', null, 'ACE inhibitors such as enalapril are fetotoxic (renal failure, oligohydramnios, skull defects) and contraindicated in pregnancy; methyldopa, labetalol, hydralazine and nifedipine are used.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'M19', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M19' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Methyldopa', false, 1), ('B', 'Hydralazine', false, 2), ('C', 'Enalapril', true, 3), ('D', 'Propranolol', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The most common type of epilepsy is', null, 'Among the options, generalised tonic-clonic (grand mal) seizures are the commonest type; counting all epilepsies, focal (partial) epilepsies are commonest in adults.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'M22', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M22' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Grand mal', true, 1), ('B', 'Atypical absence', false, 2), ('C', 'Petit mal', false, 3), ('D', 'Infantile spasm', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M22';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The anticoagulant of choice in pregnancy is', null, 'Heparin (now usually low-molecular-weight heparin) does not cross the placenta; warfarin and other coumarins/ indanediones (Dindevan, phenindione) are teratogenic.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'M23', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M23' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Phenindione', false, 1), ('B', 'Heparin', true, 2), ('C', 'Dindevan', false, 3), ('D', 'Warfarin', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M23';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The commonest cause of community-acquired pneumonia in adults is', null, 'Streptococcus pneumoniae (pneumococcus) is the commonest cause of community-acquired pneumonia in adults.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'M24', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M24' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Legionella pneumophila', false, 1), ('B', 'Chlamydia pneumoniae', false, 2), ('C', 'Streptococcus pneumoniae', true, 3), ('D', 'Mycoplasma pneumoniae', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M24';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Clubbing is seen in all except', null, 'Clubbing occurs in cyanotic (right-to-left) heart disease, not in acyanotic left-to-right shunts; cirrhosis, empyema and pulmonary AV fistula all cause clubbing.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'M26', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M26' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Left to right shunt', true, 1), ('B', 'Cirrhosis', false, 2), ('C', 'Empyema', false, 3), ('D', 'Pulmonary AV fistula', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M26';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following predisposes to digoxin toxicity?', null, 'Hypokalaemia increases digoxin binding to Na+/K+-ATPase and so its toxicity; hypercalcaemia (not hypocalcaemia), hypomagnesaemia, renal failure and hypothyroidism also predispose.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'M27', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M27' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Alkalosis', false, 1), ('B', 'Hypokalaemia', true, 2), ('C', 'Hyperthyroidism', false, 3), ('D', 'Hypocalcaemia', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M27';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Hookworm infestation is caused by', null, 'Hookworm infection is caused by Ancylostoma duodenale and Necator americanus; Ascaris is roundworm, Trichuris is whipworm.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'M29', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M29' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Ancylostoma duodenale', true, 1), ('B', 'Schistosoma mansoni', false, 2), ('C', 'Trichuris trichiura', false, 3), ('D', 'Ascaris lumbricoides', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M29';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Mrs. Pema presents to the labour and delivery room at 34 weeks of gestation complaining of regular uterine contractions about every 5 minutes for the past several hours. She is 32 years old, G2P0L0. She has noticed the passage of clear fluid per vaginum. The CTG demonstrates a reactive fetal heart rate tracing with regular uterine contractions about every 3-4 minutes. On sterile speculum examination the cervix is visually closed. A pool of amniotic fluid is seen in the vaginal vault. She has a temperature of 102 degrees Fahrenheit. Her fundus is tender to deep palpation. Her TLC is 19,000/mm3. The patient is very concerned because she had previously delivered a baby at 35 weeks who suffered respiratory distress syndrome. USG shows cephalic presentation, fetal size appropriate for gestational age and oligohydramnios.
Discuss with reasons the appropriate step in the management of this patient:

a) Diagnose her as chorioamnionitis or not (1 mark)', 'a) Yes, she has chorioamnionitis (intra-amniotic infection): fever of 102 °F, a tender uterine fundus and a white cell count of 19,000/mm3 following rupture of the membranes. Other supporting signs are maternal and fetal tachycardia and foul-smelling liquor.', null, '[{"point": "Yes - chorioamnionitis: fever 102 °F (>100.4 °F), uterine (fundal) tenderness, leucocytosis 19,000, after rupture of membranes (also look for maternal/ fetal tachycardia, foul liquor)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2011-s1', 1, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'S1a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'S1a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S1a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Mrs. Pema presents to the labour and delivery room at 34 weeks of gestation complaining of regular uterine contractions about every 5 minutes for the past several hours. She is 32 years old, G2P0L0. She has noticed the passage of clear fluid per vaginum. The CTG demonstrates a reactive fetal heart rate tracing with regular uterine contractions about every 3-4 minutes. On sterile speculum examination the cervix is visually closed. A pool of amniotic fluid is seen in the vaginal vault. She has a temperature of 102 degrees Fahrenheit. Her fundus is tender to deep palpation. Her TLC is 19,000/mm3. The patient is very concerned because she had previously delivered a baby at 35 weeks who suffered respiratory distress syndrome. USG shows cephalic presentation, fetal size appropriate for gestational age and oligohydramnios.
Discuss with reasons the appropriate step in the management of this patient:

b) Administer or not administer a tocolytic (1 mark)', 'b) No tocolytic should be given. Infection is a contraindication to tocolysis: delaying delivery keeps the fetus in an infected uterus and increases maternal and neonatal sepsis. At 34 weeks there is also little benefit from prolonging pregnancy.', null, '[{"point": "No tocolytic - intra-amniotic infection is a contraindication; labour helps remove the infected contents; at 34 weeks the benefit is small", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2011-s1', 2, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'S1b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'S1b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S1b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Mrs. Pema presents to the labour and delivery room at 34 weeks of gestation complaining of regular uterine contractions about every 5 minutes for the past several hours. She is 32 years old, G2P0L0. She has noticed the passage of clear fluid per vaginum. The CTG demonstrates a reactive fetal heart rate tracing with regular uterine contractions about every 3-4 minutes. On sterile speculum examination the cervix is visually closed. A pool of amniotic fluid is seen in the vaginal vault. She has a temperature of 102 degrees Fahrenheit. Her fundus is tender to deep palpation. Her TLC is 19,000/mm3. The patient is very concerned because she had previously delivered a baby at 35 weeks who suffered respiratory distress syndrome. USG shows cephalic presentation, fetal size appropriate for gestational age and oligohydramnios.
Discuss with reasons the appropriate step in the management of this patient:

c) Perform or not perform an emergent caesarean section (1 mark)', 'c) No emergent caesarean section. Chorioamnionitis by itself is not an indication for caesarean section; the fetus is cephalic with a reactive CTG, so delivery should be expedited vaginally (allow labour to progress, augment with oxytocin if needed). Caesarean section is reserved for the usual obstetric indications (fetal distress, obstructed labour).', null, '[{"point": "No emergent C/S - infection is not an indication; cephalic, reactive CTG: deliver vaginally (augment/ allow labour); C/S only for usual obstetric indications", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2011-s1', 3, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'S1c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'S1c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S1c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Mrs. Pema presents to the labour and delivery room at 34 weeks of gestation complaining of regular uterine contractions about every 5 minutes for the past several hours. She is 32 years old, G2P0L0. She has noticed the passage of clear fluid per vaginum. The CTG demonstrates a reactive fetal heart rate tracing with regular uterine contractions about every 3-4 minutes. On sterile speculum examination the cervix is visually closed. A pool of amniotic fluid is seen in the vaginal vault. She has a temperature of 102 degrees Fahrenheit. Her fundus is tender to deep palpation. Her TLC is 19,000/mm3. The patient is very concerned because she had previously delivered a baby at 35 weeks who suffered respiratory distress syndrome. USG shows cephalic presentation, fetal size appropriate for gestational age and oligohydramnios.
Discuss with reasons the appropriate step in the management of this patient:

d) Diagnose her as PROM or not (1 mark)', 'd) Yes, she has preterm prelabour rupture of membranes (PPROM): a history of clear fluid leaking, pooling of amniotic fluid in the posterior fornix on sterile speculum examination and oligohydramnios on ultrasound (a nitrazine or fern test can confirm). No digital examination should be done.', null, '[{"point": "Yes - preterm prelabour rupture of membranes (PPROM): pooling of fluid in the vault, history of clear fluid, oligohydramnios (confirm with nitrazine/ ferning if needed)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2011-s1', 4, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'S1d', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'S1d' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S1d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Mrs. Pema presents to the labour and delivery room at 34 weeks of gestation complaining of regular uterine contractions about every 5 minutes for the past several hours. She is 32 years old, G2P0L0. She has noticed the passage of clear fluid per vaginum. The CTG demonstrates a reactive fetal heart rate tracing with regular uterine contractions about every 3-4 minutes. On sterile speculum examination the cervix is visually closed. A pool of amniotic fluid is seen in the vaginal vault. She has a temperature of 102 degrees Fahrenheit. Her fundus is tender to deep palpation. Her TLC is 19,000/mm3. The patient is very concerned because she had previously delivered a baby at 35 weeks who suffered respiratory distress syndrome. USG shows cephalic presentation, fetal size appropriate for gestational age and oligohydramnios.
Discuss with reasons the appropriate step in the management of this patient:

e) Administer antibiotics or not (1 mark)', 'e) Yes, give broad-spectrum intravenous antibiotics immediately, for example ampicillin 2 g IV 6-hourly plus gentamicin, to treat the mother and reduce neonatal sepsis; add anaerobic cover (clindamycin or metronidazole) if caesarean section is needed. Give antipyretics, monitor mother and fetus, and inform the paediatrician to be present at birth because the baby is preterm and at risk of sepsis and respiratory distress (corticosteroids are not routinely given at 34 weeks when infection is present).', null, '[{"point": "Yes - broad-spectrum IV antibiotics at once, e.g. ampicillin + gentamicin (add clindamycin/ metronidazole if C/S); continue until delivery and as indicated after; also inform paediatrician", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2011-s1', 5, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'S1e', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'S1e' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S1e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Discuss with reasons why the following are the five most important things to do for a newborn infant.

a) Keep the baby warm (1 mark)', 'a) Keep the baby warm: a newborn has a large surface area, little subcutaneous fat and a wet skin, so it loses heat rapidly. Hypothermia leads to hypoglycaemia, metabolic acidosis, respiratory distress, infection and death. Dry the baby at once, place it skin-to-skin on the mother, cover the head and body, keep the room warm and delay bathing (the ''warm chain'').', null, '[{"point": "Newborns lose heat fast (large surface area, little fat, wet skin); hypothermia causes hypoglycaemia, acidosis, respiratory distress and death - dry, skin-to-skin, cover head, delay bathing (warm chain)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2011-s2', 1, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'S2a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'S2a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S2a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Discuss with reasons why the following are the five most important things to do for a newborn infant.

b) Initiate early breastfeeding (1 mark)', 'b) Initiate breastfeeding within the first hour: colostrum provides antibodies (secretory IgA), white cells and nutrition, protects against infection, prevents hypoglycaemia and hypothermia, promotes bonding, helps the uterus contract (less postpartum haemorrhage) and establishes exclusive breastfeeding; early initiation lowers neonatal mortality.', null, '[{"point": "Within the first hour: colostrum gives antibodies (IgA) and nutrition, prevents hypoglycaemia and hypothermia, helps bonding, uterine contraction (less PPH) and successful exclusive breastfeeding; lowers neonatal deaths", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2011-s2', 2, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'S2b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'S2b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S2b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Discuss with reasons why the following are the five most important things to do for a newborn infant.

c) Clean cord care and hand washing (1 mark)', 'c) Clean cord care and hand washing: the cord stump is a portal for infection. Washing hands before handling the baby, cutting and tying the cord with sterile instruments and keeping the stump clean and dry (with chlorhexidine where the national guideline advises) prevents omphalitis, neonatal sepsis and tetanus.', null, '[{"point": "Prevents omphalitis, neonatal tetanus and sepsis: hand washing before handling, cut and tie with sterile instruments, keep cord clean and dry (chlorhexidine where advised)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2011-s2', 3, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'S2c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'S2c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S2c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Discuss with reasons why the following are the five most important things to do for a newborn infant.

d) Give vitamin K injection (1 mark)', 'd) Give vitamin K: newborns have low vitamin K stores (poor placental transfer, a sterile gut and little vitamin K in breast milk), so they may bleed from the gut, skin, umbilicus or brain. Vitamin K1 1 mg IM (0.5 mg in preterm babies) at birth prevents vitamin K deficiency bleeding (haemorrhagic disease of the newborn).', null, '[{"point": "Newborns are deficient in vitamin K (poor placental transfer, sterile gut, little in breast milk): 1 mg IM (0.5 mg preterm) prevents vitamin K deficiency (haemorrhagic disease of the newborn) bleeding", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2011-s2', 4, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'S2d', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'S2d' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S2d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Discuss with reasons why the following are the five most important things to do for a newborn infant.

e) Count the respiration and heart rate (1 mark)', 'e) Count respiration and heart rate: this detects early whether the baby is breathing well or needs resuscitation or referral. Normal respiratory rate is 40-60/min and heart rate about 120-160/min; apnoea, a rate above 60, grunting, chest in-drawing, a heart rate below 100 or cyanosis are danger signs.', null, '[{"point": "Detects breathing problems and the need for resuscitation early: normal RR 40-60/min, HR 100-160 (120-160)/min; part of Apgar and danger-sign checks (apnoea, grunting, fast breathing, bradycardia)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2011-s2', 5, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'S2e', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'S2e' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S2e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Discuss briefly how you will manage a case of upper GI bleeding.', '1. Resuscitation (ABC) comes first. Protect the airway (especially with ongoing haematemesis or altered consciousness), give oxygen, insert two large-bore IV cannulae and send blood for CBC, grouping and cross-matching, coagulation profile, urea and creatinine (urea rises in upper GI bleeding) and liver function tests. Give crystalloid and then blood; a restrictive transfusion target (haemoglobin about 7-8 g/dL, higher with heart disease or massive bleeding) is used. Correct coagulopathy (vitamin K, fresh frozen plasma, platelets). Monitor pulse, blood pressure, urine output by catheter and CVP if needed.
2. Assess the cause and severity: history of NSAIDs, aspirin, alcohol, known liver disease, previous ulcer, retching (Mallory-Weiss); look for signs of chronic liver disease. Use the Glasgow-Blatchford score (before endoscopy) and Rockall score to decide urgency. Keep nil by mouth. Start IV proton pump inhibitor (e.g. pantoprazole) in suspected ulcer bleeding. In suspected variceal bleeding give terlipressin or octreotide plus a prophylactic antibiotic (ceftriaxone).
3. Upper GI endoscopy within 24 hours (as soon as stable, urgently if unstable) to find and treat the source: ulcers with active bleeding or a visible vessel are treated with adrenaline injection plus clips or thermal coagulation; varices with band ligation. A Sengstaken-Blakemore tube can be a temporary bridge. If bleeding continues or recurs despite endoscopy: surgery (under-running of the ulcer) or angiographic embolisation; TIPS for varices.
4. After the bleed: continue oral PPI, test and treat Helicobacter pylori, stop NSAIDs, give non-selective beta-blocker and repeat banding for varices, treat the underlying liver disease, and educate the patient.', null, '[{"point": "Resuscitation first (ABC): two large-bore IV cannulae, bloods (CBC, group and cross-match, coagulation, urea, LFT), crystalloid then blood transfusion (restrictive target Hb about 7-8 g/dL, higher in heart disease), oxygen, monitor pulse/ BP/ urine output; protect airway if haematemesis with low consciousness", "marks": 2}, {"point": "Assess severity and cause: history (NSAIDs, alcohol, liver disease, previous ulcer), signs of chronic liver disease, Glasgow-Blatchford/ Rockall score; IV proton pump inhibitor; in suspected varices - terlipressin/ octreotide plus antibiotic (ceftriaxone)", "marks": 1.5}, {"point": "Upper GI endoscopy within 24 h (urgently if unstable) - diagnose and treat: adrenaline injection + clips/ thermal for ulcers, band ligation for varices; balloon tamponade as a bridge; surgery or interventional radiology if endoscopy fails; TIPS for varices", "marks": 1}, {"point": "After bleeding stops: oral PPI, test and treat H. pylori, stop NSAIDs; beta-blocker and repeat banding for varices; treat cause", "marks": 0.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'S3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'S3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Discuss briefly how you will manage a 45-year-old chronic smoker with hypertension on antihypertensives who presents with a fasting blood sugar level above 330 mg/dl.', '1. Confirm and assess: a fasting sugar above 330 mg/dL in a smoker with hypertension is almost certainly diabetes mellitus (fasting ≥126 mg/dL on two occasions, or HbA1c ≥6.5%). Ask about polyuria, polydipsia, weight loss and infections; check for ketones and acid-base status to exclude diabetic ketoacidosis or hyperosmolar state, which need admission. Investigate HbA1c, renal function and electrolytes, urine for albumin and ketones, lipid profile, ECG, fundus examination and foot examination. Review his antihypertensives - thiazides and beta-blockers can worsen glucose control.
2. Control the sugar: with a fasting sugar above 300 mg/dL and symptoms, start insulin (basal insulin, or basal-bolus) to correct glucotoxicity quickly, and add metformin once stable (if renal function allows); later many patients can be managed on oral agents (metformin plus a sulfonylurea or others). Targets: HbA1c below 7%, fasting sugar 80-130 mg/dL. Teach home glucose monitoring, insulin technique and recognition of hypoglycaemia.
3. Control blood pressure and risk: target below 130/80 mmHg; use an ACE inhibitor (enalapril) or ARB as first choice for kidney protection, adding amlodipine or a diuretic as needed. Start a statin because diabetes plus smoking and hypertension gives high cardiovascular risk; aspirin only if he has established cardiovascular disease.
4. Lifestyle and follow-up: stop smoking (counselling, nicotine replacement), diabetic diet with less sugar and refined carbohydrate, regular exercise, weight reduction, limit alcohol. Follow up regularly with HbA1c every 3 months, and screen yearly for eye, kidney, nerve and foot complications.', null, '[{"point": "Confirm and assess: repeat fasting glucose/ HbA1c (diabetes if FBS ≥126 mg/dL twice or HbA1c ≥6.5%); symptoms, ketones/ acid-base (DKA/ HHS), urine, renal function, lipids, ECG, fundus, foot exam, urine albumin; review drugs that raise sugar (thiazides, beta-blockers)", "marks": 1.5}, {"point": "Treat hyperglycaemia: with FBS >300 mg/dL and symptoms, start insulin (basal or basal-bolus) then add/ switch to metformin when stable; otherwise metformin plus another agent; targets HbA1c <7%, FBS 80-130 mg/dL; teach monitoring and hypoglycaemia", "marks": 1.5}, {"point": "Blood pressure: target <130/80 mmHg; prefer ACE inhibitor/ ARB (renal protection), add amlodipine/ diuretic; statin for cardiovascular risk; aspirin only if established CVD", "marks": 1}, {"point": "Lifestyle and follow-up: stop smoking (counselling, nicotine replacement), diet, exercise, weight loss, limit alcohol; regular review, screening for complications, education", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'S4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'S4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case Study 1
Mr. Sonam is a 45-year-old man. He stays with his family in Paro. He is a chronic smoker and overweight. His father died of a chronic diabetic complication in JDWNRH Thimphu 10 years back.
His wife, Pema Choden, is 39 years old. She has conceived for the first time after their marriage and is at 39 weeks of gestation. She has been referred from Paro hospital to JDWNRH Thimphu because her blood pressure reading was 150/100 mmHg. Her baseline BP during the pregnancy was 100-120/60-90. She denies any headache, visual changes or abdominal pain. She has oedema of the legs. Her CTG is reactive and indicates irregular uterine contractions. Her P/V findings are 2-3 cm dilated, 50% effaced, station 0. Her repeat BP is 160/90 mmHg. Haematocrit is 34.0, platelets 160,000, SGOT 22, SGPT 15, and urine is negative for protein.

1. Discuss with reasons whether each of the following is the most likely or an unlikely diagnosis for Mrs. Pema Choden (2 marks each):
(i) Preeclampsia
(ii) Chronic hypertension
(iii) Chronic hypertension with superimposed preeclampsia
(iv) Eclampsia
(v) Pregnancy-induced (gestational) hypertension (10 marks)', '(i) Preeclampsia - unlikely at this point. Preeclampsia is new hypertension after 20 weeks with proteinuria, or, without proteinuria, with features of end-organ involvement (platelets below 100,000, raised liver enzymes to twice normal, renal impairment, pulmonary oedema, headache or visual symptoms). Her urine is negative for protein, platelets (160,000) and liver enzymes are normal and she has no headache, visual change or abdominal pain. Leg oedema is common in normal pregnancy and is no longer a diagnostic criterion.
(ii) Chronic hypertension - unlikely. This is hypertension present before pregnancy or diagnosed before 20 weeks (or persisting beyond 12 weeks after delivery). Her baseline BP during this pregnancy was normal (100-120/60-90).
(iii) Chronic hypertension with superimposed preeclampsia - unlikely, because she has neither pre-existing hypertension nor new proteinuria or end-organ features.
(iv) Eclampsia - unlikely at this point, because eclampsia requires new-onset generalised tonic-clonic seizures in a woman with a hypertensive disorder of pregnancy, and she has had no seizure.
(v) Pregnancy-induced (gestational) hypertension - the most likely diagnosis: new-onset BP of 140/90 or more after 20 weeks (150/100, then 160/90 mmHg) without proteinuria or end-organ dysfunction. A systolic of 160 is in the severe range, so she needs close monitoring of BP, urine protein and blood tests, antihypertensive treatment if severe-range readings persist, and delivery at 39 weeks, since she may progress to preeclampsia.', null, '[{"point": "(i) Unlikely: no proteinuria and no severe features (platelets 160,000, normal SGOT/ SGPT, no headache, visual change or epigastric pain); oedema alone does not diagnose preeclampsia", "marks": 2}, {"point": "(ii) Unlikely: chronic hypertension means BP ≥140/90 before pregnancy or before 20 weeks (or persisting >12 weeks postpartum); her baseline BP in pregnancy was normal", "marks": 2}, {"point": "(iii) Unlikely: needs pre-existing chronic hypertension plus new proteinuria/ end-organ features - neither present", "marks": 2}, {"point": "(iv) Unlikely at this stage: eclampsia needs seizures (tonic-clonic) not due to other causes - none yet", "marks": 2}, {"point": "(v) Most likely: new BP ≥140/90 after 20 weeks (150/100, 160/90 on repeat) without proteinuria or end-organ dysfunction = gestational hypertension (severe range systolic 160 - treat and watch closely)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2011-case1', 1, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case Study 1
Mr. Sonam is a 45-year-old man. He stays with his family in Paro. He is a chronic smoker and overweight. His father died of a chronic diabetic complication in JDWNRH Thimphu 10 years back.
His wife, Pema Choden, is 39 years old. She has conceived for the first time after their marriage and is at 39 weeks of gestation. She has been referred from Paro hospital to JDWNRH Thimphu because her blood pressure reading was 150/100 mmHg. Her baseline BP during the pregnancy was 100-120/60-90. She denies any headache, visual changes or abdominal pain. She has oedema of the legs. Her CTG is reactive and indicates irregular uterine contractions. Her P/V findings are 2-3 cm dilated, 50% effaced, station 0. Her repeat BP is 160/90 mmHg. Haematocrit is 34.0, platelets 160,000, SGOT 22, SGPT 15, and urine is negative for protein.

2. While Mrs. Pema Choden is being examined in the JDWNRH casualty, she develops a headache and feels funny. The casualty doctor observes her undergoing a tonic-clonic seizure. The doctor secures the airway and within a few minutes the seizure is over. Her blood pressure is 160/110 mmHg. The casualty doctor orders an immediate CTG and observes a fetal heart rate tracing down to the sixties (bradycardia).
Discuss with reasons why (i) to (iv) are appropriate management of Mrs. Pema Choden''s condition and (v) is not appropriate (2 marks each):
(i) Plan for induction of labour with amniotomy and oxytocin
(ii) Lower her BP with hydralazine
(iii) Begin magnesium sulphate IV
(iv) Place a Foley''s catheter
(v) Prepare for an emergent caesarean section (10 marks)', 'She now has eclampsia (a seizure in a woman with gestational hypertension that has progressed to preeclampsia).
(i) Induction of labour with amniotomy and oxytocin is appropriate. Delivery is the definitive treatment of eclampsia and should follow once the mother is stabilised (seizure controlled, BP lowered). She is at term with a favourable cervix (2-3 cm dilated, 50% effaced, station 0), so vaginal delivery by amniotomy and oxytocin is preferred and avoids the risks of surgery.
(ii) Lowering BP with hydralazine is appropriate. A BP of 160/110 is severe hypertension, which risks cerebral haemorrhage, the main cause of maternal death in eclampsia. Hydralazine 5-10 mg IV, repeated every 20 minutes (or IV labetalol or oral nifedipine), aims for about 140-150/90-100 mmHg; a sudden large fall must be avoided because it reduces placental perfusion.
(iii) Starting magnesium sulphate IV is appropriate: it is the drug of choice to stop and prevent further eclamptic seizures, more effective than diazepam or phenytoin (Collaborative Eclampsia Trial). For example a loading dose of 4 g IV over 15-20 minutes (with or without 10 g IM, Pritchard regimen) followed by 1 g/hour IV (Zuspan) or 5 g IM 4-hourly, continued for 24 hours after delivery or the last fit.
(iv) A Foley''s catheter is appropriate to measure hourly urine output. Oliguria indicates renal involvement and fluid status, and because magnesium is excreted by the kidney, a urine output below about 30 mL/hour (100 mL in 4 hours) means the dose must be reduced to prevent toxicity. Strict fluid balance also prevents pulmonary oedema.
(v) An emergent caesarean section is not appropriate now. Fetal bradycardia during and just after an eclamptic seizure is usually due to maternal hypoxia and uterine hyperactivity and typically recovers within 3-10 minutes once the mother is oxygenated and stabilised. Rushing an unstable, hypertensive mother who has just had a fit to theatre increases maternal risk. Stabilise the mother, give oxygen, place her in the left lateral position and observe the CTG; caesarean section is needed only if the bradycardia persists or for other obstetric indications.', null, '[{"point": "(i) Appropriate: eclampsia - delivery is the definitive treatment once mother is stabilised; at 39 weeks with a favourable cervix (2-3 cm, 50%, station 0) vaginal delivery by amniotomy + oxytocin is preferred", "marks": 2}, {"point": "(ii) Appropriate: BP 160/110 is severe - lower it to prevent stroke/ cerebral haemorrhage; hydralazine IV 5-10 mg (or labetalol IV, nifedipine oral); target about 140-150/90-100, avoid sudden falls (fetal compromise)", "marks": 2}, {"point": "(iii) Appropriate: magnesium sulphate is the drug of choice to stop and prevent recurrent eclamptic seizures (better than diazepam/ phenytoin - Collaborative Eclampsia Trial); loading 4 g IV (Zuspan) or Pritchard regimen, continue 24 h after delivery", "marks": 2}, {"point": "(iv) Appropriate: indwelling catheter to measure hourly urine output - oliguria shows renal involvement/ fluid status and magnesium is excreted by the kidney (stop/ reduce if <30 mL/h, risk of toxicity); fluid balance to avoid pulmonary oedema", "marks": 2}, {"point": "(v) Not appropriate: fetal bradycardia during/ after an eclamptic fit is usually transient (maternal hypoxia, uterine hypertonus) and recovers in 3-10 min after maternal stabilisation; operating on an unstable mother is dangerous; C/S only if bradycardia persists or for obstetric indications", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2011-case1', 2, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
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
  values ('ME', 'passage', 'Case Study 1
Mr. Sonam is a 45-year-old man. He stays with his family in Paro. He is a chronic smoker and overweight. His father died of a chronic diabetic complication in JDWNRH Thimphu 10 years back.
His wife, Pema Choden, is 39 years old. She has conceived for the first time after their marriage and is at 39 weeks of gestation. She has been referred from Paro hospital to JDWNRH Thimphu because her blood pressure reading was 150/100 mmHg. Her baseline BP during the pregnancy was 100-120/60-90. She denies any headache, visual changes or abdominal pain. She has oedema of the legs. Her CTG is reactive and indicates irregular uterine contractions. Her P/V findings are 2-3 cm dilated, 50% effaced, station 0. Her repeat BP is 160/90 mmHg. Haematocrit is 34.0, platelets 160,000, SGOT 22, SGPT 15, and urine is negative for protein.

3. After the convulsion Mrs. Pema Choden was put on magnesium sulphate. All of the following would be indications that she is receiving too much magnesium sulphate and that her infusion dose needs to be lowered except one. Explain each (2 marks each):
(i) Hyper-reflexia
(ii) Disappearance of patellar reflexes
(iii) Respiratory depression
(iv) Somnolence
(v) Slurred speech (10 marks)', 'Therapeutic serum magnesium for seizure prophylaxis is about 4-7 mEq/L (2-3.5 mmol/L). Magnesium blocks neuromuscular transmission and depresses the central nervous system, so toxicity causes loss of reflexes, weakness, drowsiness and respiratory depression.
(i) Hyper-reflexia is the exception: it is not a sign of magnesium excess. Magnesium reduces reflexes; brisk reflexes and clonus are features of severe preeclampsia/ eclampsia itself and may even mean the dose is not enough.
(ii) Disappearance of the patellar reflexes is the earliest clinical sign of toxicity (serum level about 8-10 mEq/L). Knee reflexes are checked before each dose or hourly; if absent, the infusion is stopped until they return.
(iii) Respiratory depression (respiratory rate below about 12-16/min) occurs at higher levels (about 12-15 mEq/L). The infusion must be stopped, oxygen given and the antidote, calcium gluconate 1 g (10 mL of 10% solution) IV slowly over 10 minutes, given; ventilation may be needed.
(iv) Somnolence (drowsiness) is a sign of central nervous system depression from high magnesium levels.
(v) Slurred speech, together with muscle weakness, flushing, nausea and double vision, also indicates excess magnesium. At very high levels cardiac conduction is affected and cardiac arrest can occur (above about 25 mEq/L).
Monitoring therefore includes patellar reflexes, respiratory rate, oxygen saturation, level of consciousness and hourly urine output (oliguria leads to accumulation), with serum magnesium where available.', null, '[{"point": "(i) The exception: hyper-reflexia is NOT a sign of magnesium excess (magnesium depresses neuromuscular transmission and causes hypo/ areflexia); brisk reflexes reflect the preeclamptic/ eclamptic state", "marks": 2}, {"point": "(ii) Toxicity: loss of patellar (knee) reflexes is the first clinical sign of toxicity (serum Mg about 8-10 mEq/L, 4-5 mmol/L); check before each dose - stop infusion if absent", "marks": 2}, {"point": "(iii) Toxicity: respiratory depression (RR <12-16/min) at about 12-15 mEq/L (5-6.5 mmol/L) - stop infusion, oxygen, give calcium gluconate 10 mL of 10% IV over 10 min, ventilate if needed", "marks": 2}, {"point": "(iv) Toxicity: somnolence/ drowsiness - central nervous system depression from high magnesium", "marks": 2}, {"point": "(v) Toxicity: slurred speech, also flushing, nausea, weakness, double vision; cardiac conduction defects and arrest at very high levels; monitor urine output, reflexes, RR, SpO2 (and serum Mg if available)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2011-case1', 3, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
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
  values ('ME', 'passage', 'Case Study 1
Mr. Sonam is a 45-year-old man. He stays with his family in Paro. He is a chronic smoker and overweight. His father died of a chronic diabetic complication in JDWNRH Thimphu 10 years back.
His wife, Pema Choden, is 39 years old. She has conceived for the first time after their marriage and is at 39 weeks of gestation. She has been referred from Paro hospital to JDWNRH Thimphu because her blood pressure reading was 150/100 mmHg. Her baseline BP during the pregnancy was 100-120/60-90. She denies any headache, visual changes or abdominal pain. She has oedema of the legs. Her CTG is reactive and indicates irregular uterine contractions. Her P/V findings are 2-3 cm dilated, 50% effaced, station 0. Her repeat BP is 160/90 mmHg. Haematocrit is 34.0, platelets 160,000, SGOT 22, SGPT 15, and urine is negative for protein.

4. Mr. Sonam, on seeing his wife''s condition in the casualty, develops acute chest pain with diaphoresis and tachycardia. The duty doctor orders baseline investigations and an ECG, which shows sinus tachycardia. The duty doctor then gives Mr. Sonam a shot of injection morphine and oxygen through a nasal cannula and orders complete bed rest, while awaiting investigation reports and specialist consultation.
Explain with reasons why the casualty doctor''s action is justified, and elaborate on the further course of management for Mr. Sonam. (20 marks)', 'Why the doctor''s action is justified:
Mr. Sonam is a 45-year-old male smoker, overweight, with a family history of diabetes, who develops acute chest pain with sweating and tachycardia under severe emotional stress. This must be treated as an acute coronary syndrome (ACS) until proved otherwise. A first ECG showing only sinus tachycardia does not exclude ACS: early myocardial infarction and unstable angina may have a normal or non-diagnostic ECG, so repeated ECGs and cardiac markers are needed.
- Morphine relieves pain and anxiety, reduces sympathetic stimulation, heart rate and blood pressure, and causes venodilatation (lower preload), all of which reduce myocardial oxygen demand. (Current guidance gives it for pain not relieved by nitrates, with an antiemetic.)
- Oxygen improves myocardial oxygen supply if he is hypoxic; current guidelines give oxygen only when SpO2 is below 90% or there is respiratory distress, since routine oxygen gives no benefit.
- Complete bed rest reduces the workload of the heart and the risk of arrhythmia while the diagnosis is made.
- Awaiting reports and calling the specialist is correct. However, he should also have received aspirin immediately.
Further management:
1. Immediate: chewable aspirin 300 mg; sublingual glyceryl trinitrate if systolic BP is above 90 mmHg and no right ventricular infarction is suspected; a loading dose of a second antiplatelet (clopidogrel 300-600 mg or ticagrelor 180 mg); continuous cardiac monitoring, IV access and defibrillator ready.
2. Investigations: serial 12-lead ECGs every 15-30 minutes and with any new pain; cardiac troponin at presentation and at 3-6 hours (CK-MB if troponin not available); blood glucose and HbA1c (family history of diabetes), lipid profile, renal function, electrolytes, CBC, chest X-ray, echocardiography. Consider and exclude differentials: aortic dissection, pulmonary embolism, pneumothorax, pericarditis, oesophageal reflux or spasm, and an anxiety/ panic attack.
3. Definitive treatment by diagnosis:
- STEMI (ST elevation or new LBBB): immediate reperfusion - primary PCI if available within about 120 minutes; otherwise fibrinolysis (tenecteplase or streptokinase) within 12 hours of onset, then transfer for angiography.
- NSTEMI/ unstable angina: anticoagulation with enoxaparin or unfractionated heparin, dual antiplatelets, risk stratification (GRACE/ TIMI score) and early angiography for high-risk patients.
- Both: beta-blocker (if no heart failure, hypotension or bradycardia), high-intensity statin (atorvastatin 40-80 mg), ACE inhibitor (especially with LV dysfunction, diabetes, hypertension); watch for complications (arrhythmias, heart failure, cardiogenic shock).
4. Secondary prevention and long term: stop smoking completely (counselling, nicotine replacement), lose weight, heart-healthy diet, graded exercise and cardiac rehabilitation, screen for and treat diabetes, control BP and lipids, aspirin lifelong plus a P2Y12 inhibitor for 12 months after ACS, stress management and family counselling (his wife''s illness). If ACS is excluded, he still needs these risk-factor measures and follow-up.', null, '[{"point": "Justification: chest pain with sweating and tachycardia in a 45-year-old smoker, overweight, family history of diabetes, under acute stress = suspected acute coronary syndrome until proved otherwise; a first ECG with only sinus tachycardia does not exclude ACS", "marks": 3}, {"point": "Morphine relieves pain and anxiety, lowers sympathetic drive, heart rate and preload (less myocardial O2 demand); oxygen if hypoxic (now only if SpO2 <90%); bed rest reduces cardiac workload; awaiting tests and specialist is correct - (note: aspirin should also be given at once)", "marks": 4}, {"point": "Immediate further care: aspirin 300 mg chewed, sublingual nitrate if SBP >90 and no RV infarct, second antiplatelet (clopidogrel/ ticagrelor loading), cardiac monitor, IV access; serial ECGs every 15-30 min and with pain; troponin at 0 and 3-6 h (CK-MB), glucose, lipids, renal function, electrolytes, CXR; exclude differentials (aortic dissection, PE, pneumothorax, pericarditis, GERD, anxiety/ panic)", "marks": 5}, {"point": "Definitive: STEMI - reperfusion: primary PCI if available within 120 min, otherwise fibrinolysis (streptokinase/ tenecteplase) within 12 h; NSTEMI/ unstable angina - anticoagulant (enoxaparin/ heparin), risk score (GRACE/ TIMI), angiography for high risk; plus beta-blocker, high-intensity statin, ACE inhibitor", "marks": 5}, {"point": "Secondary prevention and long term: stop smoking, weight loss, diet, exercise/ cardiac rehabilitation, screen and treat diabetes (family history), BP and lipid control, long-term aspirin (+ P2Y12 for 12 months), stress counselling; if ACS excluded, still address risk factors", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Oxygen only if SpO2 <90% and morphine only for pain not relieved by nitrates (current guidance vs 2011 MONA); PCI availability in Bhutan not confirmed: clinician to confirm."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2011-case1', 4, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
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
  values ('ME', 'passage', 'Case Study 2
Mr. Tashi has had breathing difficulty on and off seasonally since his childhood. Today he is driving on a cold winter morning to the labour and delivery room of JDWNRH Thimphu, as his wife, Mrs. Tandin Pem, is pregnant and having some bleeding problem. Mr. Tashi is also experiencing some tightness in the chest and difficulty in breathing. He has been off his medicines for some time now.
Mrs. Tandin Pem, a healthy 42-year-old G2P1 (TPAL 1001), presents to the labour and delivery room at 30 weeks'' gestation complaining of a small amount of bright red blood per vaginum earlier in the day. The bleeding occurred shortly after intercourse. It started off as spotting and then progressed to a light menses. By the time she arrived in the labour and delivery room, the bleeding had completely resolved. The patient denies any regular uterine contractions, but admits to occasional abdominal cramping. She reports good fetal movements. She denies any complications during the pregnancy. She had a normal sonogram at 20 weeks as a part of her routine prenatal care. Her obstetric history is significant for a previous low transverse caesarean section at term for a fetus that was footling breech. She wants to have an elective repeat caesarean section with a tubal ligation for delivery of this baby when she gets to term.

1. All of the following should be included in the list of differential diagnoses for the bleeding except one. Explain with reasons for each (1.5 marks each):
(i) Cervicitis
(ii) Preterm labour
(iii) Placental abruption
(iv) Placenta previa
(v) Subserous pedunculated uterine fibroid
(vi) Uterine rupture (9 marks)', '(i) Cervicitis - include: an inflamed, friable cervix (infection, ectropion) bleeds on contact, and bleeding soon after intercourse is typical.
(ii) Preterm labour - include: at 30 weeks with occasional cramping, a ''show'' (blood-stained mucus) from cervical change may be the first sign of preterm labour.
(iii) Placental abruption - include: separation of a normally placed placenta causes bleeding with abdominal pain or cramps; age over 40 is a risk factor, and a small abruption can present with light bleeding that stops.
(iv) Placenta previa - include: painless, bright red bleeding in the third trimester, often provoked by intercourse, is classic; her age and previous caesarean section are risk factors. It must be excluded by ultrasound before any digital vaginal examination.
(v) Subserous pedunculated uterine fibroid - the exception: a subserosal fibroid grows on the outer (serosal) surface of the uterus, away from the endometrial cavity, so it does not cause vaginal bleeding. It may cause pain if it twists or degenerates, but not bleeding. (Submucous fibroids cause bleeding.)
(vi) Uterine rupture - include: she has a uterine scar from a previous caesarean section; scar dehiscence or rupture can cause bleeding and pain, although it is unlikely in the absence of labour and with good fetal movements.', null, '[{"point": "(i) Include: inflamed, friable cervix bleeds on contact - post-coital spotting is typical", "marks": 1.5}, {"point": "(ii) Include: occasional cramping at 30 weeks; ''show'' (bloody mucus) with cervical change can be the first sign", "marks": 1.5}, {"point": "(iii) Include: bleeding with abdominal cramping/ pain, age 42 is a risk factor; can be concealed or small at first", "marks": 1.5}, {"point": "(iv) Include: painless bright red bleeding after intercourse in the third trimester, previous caesarean scar and age - classic; must be excluded before any vaginal examination", "marks": 1.5}, {"point": "(v) The exception: a subserous (subserosal) pedunculated fibroid lies on the outer surface of the uterus, away from the cavity - it does not cause vaginal bleeding (it may twist and cause pain)", "marks": 1.5}, {"point": "(vi) Include: previous caesarean scar - scar rupture/ dehiscence can present with bleeding and pain, though unlikely without labour", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 9,
    972, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2011-case2', 1, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.5, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case Study 2
Mr. Tashi has had breathing difficulty on and off seasonally since his childhood. Today he is driving on a cold winter morning to the labour and delivery room of JDWNRH Thimphu, as his wife, Mrs. Tandin Pem, is pregnant and having some bleeding problem. Mr. Tashi is also experiencing some tightness in the chest and difficulty in breathing. He has been off his medicines for some time now.
Mrs. Tandin Pem, a healthy 42-year-old G2P1 (TPAL 1001), presents to the labour and delivery room at 30 weeks'' gestation complaining of a small amount of bright red blood per vaginum earlier in the day. The bleeding occurred shortly after intercourse. It started off as spotting and then progressed to a light menses. By the time she arrived in the labour and delivery room, the bleeding had completely resolved. The patient denies any regular uterine contractions, but admits to occasional abdominal cramping. She reports good fetal movements. She denies any complications during the pregnancy. She had a normal sonogram at 20 weeks as a part of her routine prenatal care. Her obstetric history is significant for a previous low transverse caesarean section at term for a fetus that was footling breech. She wants to have an elective repeat caesarean section with a tubal ligation for delivery of this baby when she gets to term.

2. Explain with reasons what is the next appropriate step in the management of Mrs. Tandin (2 marks each):
(i) Send her home, since the bleeding has completely resolved and she is experiencing good fetal movements
(ii) Perform a sterile digital examination
(iii) Perform an amniocentesis to rule out infection
(iv) Perform a sterile speculum examination
(v) Perform an ultrasound examination (10 marks)', '(i) Sending her home is wrong. Any bleeding in the third trimester (antepartum haemorrhage) needs evaluation and observation in hospital, because placenta previa and abruption can recur with heavy bleeding even after a ''sentinel'' bleed has stopped.
(ii) A digital vaginal examination must not be done until placenta previa has been excluded, because a finger passed through the cervix can disturb a low-lying placenta and cause torrential haemorrhage.
(iii) Amniocentesis is not indicated: she has no fever, uterine tenderness or ruptured membranes to suggest infection, and the procedure is invasive and may cause bleeding or labour.
(iv) A sterile speculum examination is useful - to see a cervical cause (cervicitis, polyp, ectropion), the amount and source of bleeding, cervical dilatation and rupture of membranes - but it is done after the placenta has been located; a gentle speculum examination is then safe.
(v) Ultrasound examination is the next appropriate step. It locates the placenta (placenta previa) before any vaginal examination, and assesses fetal heart activity, growth, presentation and liquor volume, and sometimes shows a retroplacental clot. Meanwhile she is admitted, her vital signs are checked, an IV line is set up, blood is sent for haemoglobin and grouping, and a CTG is run.', null, '[{"point": "(i) No: any antepartum haemorrhage at 30 weeks needs admission/ observation and a cause found; previa or abruption can rebleed heavily", "marks": 2}, {"point": "(ii) No: digital examination is contraindicated until placenta previa is excluded - it can provoke torrential bleeding", "marks": 2}, {"point": "(iii) No: no sign of infection (no fever, tenderness, ruptured membranes); invasive, risky and not indicated", "marks": 2}, {"point": "(iv) Not the first step: gentle speculum examination is useful (cervical lesion, amount of bleeding, cervical dilatation, ruptured membranes) and is safe once the placenta is located - done after the scan", "marks": 2}, {"point": "(v) Yes - the next step: ultrasound to locate the placenta (previa), check fetal wellbeing, growth, presentation, liquor, and signs of abruption; with CTG and maternal observations", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["''Next step'' keyed as ultrasound first, with gentle speculum examination once the placenta is located: clinician to confirm."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2011-case2', 2, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case Study 2
Mr. Tashi has had breathing difficulty on and off seasonally since his childhood. Today he is driving on a cold winter morning to the labour and delivery room of JDWNRH Thimphu, as his wife, Mrs. Tandin Pem, is pregnant and having some bleeding problem. Mr. Tashi is also experiencing some tightness in the chest and difficulty in breathing. He has been off his medicines for some time now.
Mrs. Tandin Pem, a healthy 42-year-old G2P1 (TPAL 1001), presents to the labour and delivery room at 30 weeks'' gestation complaining of a small amount of bright red blood per vaginum earlier in the day. The bleeding occurred shortly after intercourse. It started off as spotting and then progressed to a light menses. By the time she arrived in the labour and delivery room, the bleeding had completely resolved. The patient denies any regular uterine contractions, but admits to occasional abdominal cramping. She reports good fetal movements. She denies any complications during the pregnancy. She had a normal sonogram at 20 weeks as a part of her routine prenatal care. Her obstetric history is significant for a previous low transverse caesarean section at term for a fetus that was footling breech. She wants to have an elective repeat caesarean section with a tubal ligation for delivery of this baby when she gets to term.

3. Mrs. Tandin is placed on an external monitor after an ultrasound examination revealed a partial placenta previa. No uterine contractions are demonstrated, but she starts to bleed heavily. All of the following are appropriate next steps except one. Explain with reasons (1.5 marks each):
(i) Administer intramuscular terbutaline as soon as possible
(ii) Type and cross-match four units of packed red blood cells
(iii) Administer an intravenous fluid bolus
(iv) Place a Foley''s catheter
(v) Call anaesthesia (7.5 marks)', '(i) Intramuscular terbutaline is the exception (not appropriate). Terbutaline is a beta-agonist tocolytic used to stop contractions; she has no contractions, so it has no role. In a woman who is bleeding heavily it causes maternal tachycardia and vasodilatation, which mask the signs of hypovolaemia and worsen hypotension. Tocolysis is contraindicated in heavy antepartum haemorrhage.
(ii) Typing and cross-matching four units of packed red cells is appropriate: bleeding from placenta previa can become massive quickly, so blood must be ready; send CBC and coagulation tests too.
(iii) An intravenous fluid bolus is appropriate: through two large-bore cannulae, crystalloid restores circulating volume and maintains perfusion of the mother and placenta while blood is arranged.
(iv) A Foley''s catheter is appropriate: hourly urine output shows whether resuscitation is adequate (renal perfusion), and a catheter is needed for the caesarean section that will probably follow.
(v) Calling anaesthesia is appropriate: with heavy bleeding she is likely to need an urgent caesarean section, and early involvement of the anaesthetist helps with resuscitation, airway and choice of anaesthesia.', null, '[{"point": "(i) The exception: terbutaline is a tocolytic - there are no contractions to stop; in heavy bleeding it causes maternal tachycardia and hypotension that mask and worsen hypovolaemia; tocolysis is contraindicated in active heavy haemorrhage", "marks": 1.5}, {"point": "(ii) Appropriate: heavy bleeding from previa can be massive - blood ready (4 units), CBC, coagulation profile", "marks": 1.5}, {"point": "(iii) Appropriate: restore circulating volume through two large-bore IV lines with crystalloid while blood is prepared", "marks": 1.5}, {"point": "(iv) Appropriate: hourly urine output monitors renal perfusion/ resuscitation; needed for caesarean section", "marks": 1.5}, {"point": "(v) Appropriate: likely urgent caesarean section - anaesthetist needed early (airway, resuscitation, choice of anaesthesia)", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 7.5,
    810, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2011-case2', 3, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 4.5, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case Study 2
Mr. Tashi has had breathing difficulty on and off seasonally since his childhood. Today he is driving on a cold winter morning to the labour and delivery room of JDWNRH Thimphu, as his wife, Mrs. Tandin Pem, is pregnant and having some bleeding problem. Mr. Tashi is also experiencing some tightness in the chest and difficulty in breathing. He has been off his medicines for some time now.
Mrs. Tandin Pem, a healthy 42-year-old G2P1 (TPAL 1001), presents to the labour and delivery room at 30 weeks'' gestation complaining of a small amount of bright red blood per vaginum earlier in the day. The bleeding occurred shortly after intercourse. It started off as spotting and then progressed to a light menses. By the time she arrived in the labour and delivery room, the bleeding had completely resolved. The patient denies any regular uterine contractions, but admits to occasional abdominal cramping. She reports good fetal movements. She denies any complications during the pregnancy. She had a normal sonogram at 20 weeks as a part of her routine prenatal care. Her obstetric history is significant for a previous low transverse caesarean section at term for a fetus that was footling breech. She wants to have an elective repeat caesarean section with a tubal ligation for delivery of this baby when she gets to term.

4. Mrs. Tandin continues to bleed, and you observe persistent late decelerations on the fetal heart monitor with loss of variability in the baseline. Her blood pressure and pulse are normal. You explain to the patient that she needs to be delivered. You counsel her regarding all of the following except one. Explain with reasons for each (1.5 marks each):
(i) She may require a blood transfusion
(ii) She may require a caesarean hysterectomy
(iii) Tubal ligation is recommended at the time of the caesarean section
(iv) The baby may require resuscitative measures at delivery (6 marks)', '(i) Blood transfusion - she should be counselled: she is still bleeding, and bleeding from the placental bed in the lower segment can be heavy at caesarean section because the lower segment contracts poorly; transfusion may be needed and consent should be obtained.
(ii) Caesarean hysterectomy - she should be counselled: placenta previa over a previous caesarean scar carries a high risk of placenta accreta spectrum and of haemorrhage that cannot be controlled by other means; removal of the uterus may be necessary to save her life.
(iii) Tubal ligation is the exception: it should not be recommended at an emergency caesarean section. Consent given under the stress of an emergency is not fully free and informed, and the baby is premature (30 weeks) with fetal distress, so its survival and health are uncertain; she might later regret sterilisation. Her earlier wish for tubal ligation can be respected only if she freely and clearly confirms it after counselling, but the doctor should not advise it now; it can be done later.
(iv) Neonatal resuscitation - she should be counselled: a 30-week baby showing fetal distress (persistent late decelerations and loss of variability) may need resuscitation at birth and neonatal intensive care (breathing support, warmth, surfactant); a paediatrician should be present.', null, '[{"point": "(i) Counsel: continuing bleeding from previa, and more at surgery (lower segment contracts poorly) - transfusion may be needed; consent", "marks": 1.5}, {"point": "(ii) Counsel: previa over a previous caesarean scar carries a high risk of placenta accreta spectrum and uncontrollable bleeding - hysterectomy may be life-saving", "marks": 1.5}, {"point": "(iii) The exception: sterilisation should not be ''recommended'' in an emergency - consent under stress is not truly free; the baby is preterm (30 weeks) with uncertain outcome, so she may regret it; she may choose it, but it should not be advised now", "marks": 1.5}, {"point": "(iv) Counsel: 30-week preterm baby with fetal distress (late decelerations, loss of variability) - may need resuscitation and neonatal intensive care; paediatrician present", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 6,
    648, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2011-case2', 4, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'C2Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C2Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.5, 1 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.5, 2 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case Study 2
Mr. Tashi has had breathing difficulty on and off seasonally since his childhood. Today he is driving on a cold winter morning to the labour and delivery room of JDWNRH Thimphu, as his wife, Mrs. Tandin Pem, is pregnant and having some bleeding problem. Mr. Tashi is also experiencing some tightness in the chest and difficulty in breathing. He has been off his medicines for some time now.
Mrs. Tandin Pem, a healthy 42-year-old G2P1 (TPAL 1001), presents to the labour and delivery room at 30 weeks'' gestation complaining of a small amount of bright red blood per vaginum earlier in the day. The bleeding occurred shortly after intercourse. It started off as spotting and then progressed to a light menses. By the time she arrived in the labour and delivery room, the bleeding had completely resolved. The patient denies any regular uterine contractions, but admits to occasional abdominal cramping. She reports good fetal movements. She denies any complications during the pregnancy. She had a normal sonogram at 20 weeks as a part of her routine prenatal care. Her obstetric history is significant for a previous low transverse caesarean section at term for a fetus that was footling breech. She wants to have an elective repeat caesarean section with a tubal ligation for delivery of this baby when she gets to term.

5. The patient is delivered by caesarean section under general anaesthesia. The baby and the placenta are easily delivered, but the uterus is noted to be boggy and atonic despite intravenous infusion of oxytocin. All of the following are appropriate agents to use except one. Give reasons (0.5 mark each):
(i) Methergine (methylergometrine) intramuscularly
(ii) Prostaglandin F2-alpha
(iii) Misoprostol suppositories
(iv) Terbutaline administered intravenously
(v) Prostaglandin E2 suppositories (2.5 marks)', '(i) Methergine (methylergometrine) 0.2 mg IM - appropriate: an ergot alkaloid that causes sustained tetanic contraction of the uterus; it is avoided in hypertension, but she is normotensive.
(ii) Prostaglandin F2-alpha (carboprost, 250 micrograms IM or into the myometrium, repeated every 15 minutes up to 8 doses) - appropriate: a strong uterotonic; it is contraindicated in asthma (bronchospasm).
(iii) Misoprostol suppositories (800-1000 micrograms rectally) - appropriate: a prostaglandin E1 analogue that contracts the uterus, cheap and heat-stable.
(iv) Terbutaline IV is the exception: it is a beta-2 agonist tocolytic that relaxes the uterus, so it would worsen atony and haemorrhage.
(v) Prostaglandin E2 suppositories (dinoprostone 20 mg rectally) - appropriate as a second-line uterotonic (avoid if she is hypotensive).', null, '[{"point": "(i) Appropriate: ergot alkaloid causes sustained uterine contraction (0.2 mg IM); avoid in hypertension - she is normotensive", "marks": 0.5}, {"point": "(ii) Appropriate: carboprost (15-methyl PGF2-alpha) 250 micrograms IM or intramyometrial, repeat every 15 min (max 8 doses); avoid in asthma", "marks": 0.5}, {"point": "(iii) Appropriate: misoprostol (PGE1) 800-1000 micrograms rectally/ 600-800 sublingually - uterotonic", "marks": 0.5}, {"point": "(iv) The exception: terbutaline is a beta-agonist tocolytic - it RELAXES the uterus and would worsen atony and bleeding", "marks": 0.5}, {"point": "(v) Appropriate: dinoprostone (PGE2) 20 mg rectal suppository causes uterine contraction (second-line; avoid if hypotensive)", "marks": 0.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["PGF2-alpha (carboprost) is given IM/ intramyometrially, not as a suppository (printed word dropped), and is avoided in asthma: clinician to confirm."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2011-case2', 5, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'C2Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C2Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C2Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case Study 2
Mr. Tashi has had breathing difficulty on and off seasonally since his childhood. Today he is driving on a cold winter morning to the labour and delivery room of JDWNRH Thimphu, as his wife, Mrs. Tandin Pem, is pregnant and having some bleeding problem. Mr. Tashi is also experiencing some tightness in the chest and difficulty in breathing. He has been off his medicines for some time now.
Mrs. Tandin Pem, a healthy 42-year-old G2P1 (TPAL 1001), presents to the labour and delivery room at 30 weeks'' gestation complaining of a small amount of bright red blood per vaginum earlier in the day. The bleeding occurred shortly after intercourse. It started off as spotting and then progressed to a light menses. By the time she arrived in the labour and delivery room, the bleeding had completely resolved. The patient denies any regular uterine contractions, but admits to occasional abdominal cramping. She reports good fetal movements. She denies any complications during the pregnancy. She had a normal sonogram at 20 weeks as a part of her routine prenatal care. Her obstetric history is significant for a previous low transverse caesarean section at term for a fetus that was footling breech. She wants to have an elective repeat caesarean section with a tubal ligation for delivery of this baby when she gets to term.

6. Mr. Tashi is extremely worried by the operation and the post-operative condition of his wife. His breathing problem has increased and he is barely able to speak in full sentences. He has become bluish and tachypnoeic. His chest pain has also increased. The doctor has ordered relevant investigations.
Discuss and explain what Mr. Tashi''s likely diagnosis is and what indicates that he is seriously ill. Outline the immediate and long-term management for Mr. Tashi. (15 marks)', 'Likely diagnosis: an acute severe (probably life-threatening) exacerbation of bronchial asthma. He has had seasonal breathing difficulty since childhood (asthma), and today''s attack was triggered by cold winter air, emotional stress and stopping his medicines. The increasing chest pain may be due to chest tightness and muscle strain, but a complication such as pneumothorax (or pneumomediastinum) must be excluded, and a cardiac cause considered.
Indicators of serious illness: inability to complete sentences in one breath, cyanosis (SpO2 below 92%), tachypnoea (respiratory rate 25/min or more), tachycardia (110/min or more), peak expiratory flow below 50% of best (below 33% is life-threatening), use of accessory muscles; life-threatening features are a silent chest, cyanosis, poor respiratory effort, exhaustion, confusion or drowsiness, bradycardia, hypotension, and a normal or rising PaCO2 on blood gas.
Immediate management:
1. Sit him upright and give high-flow oxygen to keep SpO2 at 93-95%.
2. Nebulised salbutamol 5 mg (oxygen-driven), repeated every 15-20 minutes or continuously, plus ipratropium bromide 0.5 mg every 4-6 hours.
3. Corticosteroid: prednisolone 40-50 mg orally or hydrocortisone 100 mg IV 6-hourly.
4. If poor response: IV magnesium sulphate 1.2-2 g over 20 minutes; IV aminophylline or IV salbutamol only on senior advice.
5. Investigations: PEF, pulse oximetry, arterial blood gases, chest X-ray (pneumothorax, infection), ECG, CBC, electrolytes (potassium falls with salbutamol and steroids).
6. Monitor closely; if he tires, becomes drowsy, PaCO2 rises or SpO2 falls despite treatment, transfer to ICU for possible intubation and ventilation. Treat a pneumothorax if found. No sedatives; antibiotics only if there is evidence of bacterial infection.
Long-term management: continue oral prednisolone for 5-7 days; start regular controller therapy with an inhaled corticosteroid (for example ICS-formoterol as maintenance and reliever per GINA), stepping up or down to the lowest dose that controls symptoms - never short-acting beta-agonist alone; explain the importance of adherence (his attack followed stopping medicines) and check inhaler technique (spacer); give a written asthma action plan and teach peak flow monitoring; avoid triggers - cold air (cover nose and mouth with a scarf), smoke, dust and allergens; annual influenza vaccination; treat rhinitis; stress management; and regular follow-up in the asthma clinic.', null, '[{"point": "Diagnosis: acute severe/ life-threatening exacerbation of bronchial asthma (seasonal childhood history, cold air trigger, stress, stopped medicines); consider complications - pneumothorax (chest pain), and exclude cardiac cause", "marks": 3}, {"point": "Signs of severity: cannot complete sentences, cyanosis, tachypnoea (RR ≥25), tachycardia (≥110), PEF <50% (life-threatening <33%), SpO2 <92%, silent chest, exhaustion, confusion, bradycardia/ hypotension, rising or normal PaCO2", "marks": 3}, {"point": "Immediate: sit upright, high-flow oxygen to SpO2 93-95%, nebulised salbutamol 5 mg repeated/ back-to-back (oxygen-driven) + ipratropium 0.5 mg, prednisolone 40-50 mg orally or hydrocortisone 100 mg IV, IV magnesium sulphate 1.2-2 g over 20 min if no response; ABG, CXR (pneumothorax), ECG, PEF; ICU/ intubation if deteriorating; no sedatives", "marks": 5}, {"point": "Long term: controller therapy - inhaled corticosteroid (ICS-formoterol per GINA) stepwise, never SABA alone; adherence (he stopped medicines), inhaler technique, written asthma action plan, avoid triggers (cold air - scarf/ mask, smoke, dust), influenza vaccination, regular review and PEF monitoring, oral steroid course 5-7 days after attack", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2011-case2', 6, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'C2Q6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C2Q6' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'C2Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C2Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C2Q6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The first-line oral chelating agent traditionally used to treat Wilson''s disease is', null, 'D-penicillamine (or trientine) chelates copper and increases its urinary excretion in Wilson''s disease; zinc is used for maintenance. Desferrioxamine chelates iron; naloxone reverses opioids.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2011, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Naloxone', false, 1), ('B', 'Dimercaprol (BAL) by intramuscular injection only', false, 2), ('C', 'D-penicillamine', true, 3), ('D', 'Desferrioxamine', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which nutrient yields the most energy per gram when oxidised in the body?', null, 'Fat yields about 9 kcal/g, alcohol about 7 kcal/g, and carbohydrate and protein about 4 kcal/g each.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2011, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Alcohol', false, 1), ('B', 'Carbohydrate', false, 2), ('C', 'Fat', true, 3), ('D', 'Protein', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A chest X-ray finding that supports acute pulmonary oedema due to left ventricular failure (''cardiac asthma'') is', null, 'Left ventricular failure shows upper lobe blood diversion, Kerley B (septal) lines, bat-wing alveolar oedema, cardiomegaly and effusions; hyperinflation suggests asthma/ COPD; the pleural line is pneumothorax.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2011, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Kerley B lines with upper lobe diversion', true, 1), ('B', 'Bilateral hilar lymphadenopathy', false, 2), ('C', 'A clear unilateral pleural line with no lung markings beyond it', false, 3), ('D', 'Hyperinflated lungs with flat diaphragms', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In Eisenmenger syndrome, a long-standing left-to-right shunt (such as a VSD) becomes', null, 'Increased pulmonary blood flow causes pulmonary vascular disease and pulmonary hypertension; when right-sided pressure exceeds left, the shunt reverses and central cyanosis and clubbing appear.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2011, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'N4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Closed spontaneously', false, 1), ('B', 'A shunt between the aorta and the vena cava', false, 2), ('C', 'Larger because of falling pulmonary pressure', false, 3), ('D', 'A right-to-left shunt because of raised pulmonary vascular resistance', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'During resuscitation of a patient in shock, the simplest bedside indicator of adequate organ (renal) perfusion is', null, 'Hourly urine output via a catheter (at least 0.5 mL/kg/h in adults) reflects renal and thus organ perfusion; lactate clearance, mental state, capillary refill and blood pressure are also followed.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2011, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'N5', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Return of the radial pulse only', false, 1), ('B', 'Skin temperature of the forehead', false, 2), ('C', 'Urine output of at least 0.5 mL/kg/hour', true, 3), ('D', 'Size of the pupils', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The usual test to confirm that ovulation has occurred in a woman with a regular 28-day cycle is', null, 'A day-21 (about 7 days before the expected period) serum progesterone above about 30 nmol/L confirms ovulation; FSH assesses ovarian reserve and HSG tubal patency.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2011, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'N6', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Hysterosalpingography', false, 1), ('B', 'Day 2 serum FSH', false, 2), ('C', 'Serum prolactin', false, 3), ('D', 'Mid-luteal (day 21) serum progesterone', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'According to current adult basic life support guidelines (AHA/ ERC), chest compressions should be given at a rate of', null, 'Compress the centre of the chest (lower half of the sternum) at 100-120/min to a depth of 5-6 cm, allowing full recoil, with a 30:2 compression-ventilation ratio without an advanced airway.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2011, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'N7', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '140-160 per minute', false, 1), ('B', '80-90 per minute', false, 2), ('C', '60-80 per minute', false, 3), ('D', '100-120 per minute', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Compared with mature breast milk, colostrum is especially rich in', null, 'Colostrum, produced in the first few days after birth, is yellow and rich in secretory IgA, lactoferrin, white cells, protein and vitamin A; it has less fat and lactose than mature milk.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2011, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'N8', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Lactose', false, 1), ('B', 'Secretory IgA and other protective proteins', true, 2), ('C', 'Fat', false, 3), ('D', 'Water', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N8';
commit;
