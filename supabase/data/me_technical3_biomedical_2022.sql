-- ME Paper III (Technical, Biomedical Engineering): BCSE 2022, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'biomedical-engineering', 'Biomedical Engineering' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'biomedical-engineering') is null then raise exception 'unknown specialisation biomedical-engineering'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What does X stand for in the word ‘X-ray’?', null, 'Röntgen called the new rays ''X'' because their nature was unknown.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biomedical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biomedical Engineering): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Biomedical Engineering", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'biomedical-engineering'), null)
  returning id
)
insert into me_q select 'M2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'X-radiation used to signify extreme type of radiation.', false, 1), ('B', 'X-radiation used to signify extra powerful type of radiation.', false, 2), ('C', 'X-radiation used to signify extra wavelength of radiation.', false, 3), ('D', 'X-radiation used to signify unknown type of radiation.', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'EMG is an instrument used to measure electrical activity of _____________.', null, 'Electromyography records the electrical activity of muscles.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biomedical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biomedical Engineering): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Biomedical Engineering", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'biomedical-engineering'), null)
  returning id
)
insert into me_q select 'M4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'skin', false, 1), ('B', 'None of the above', false, 2), ('C', 'muscles', true, 3), ('D', 'brain', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which one of the following is an active element?', null, 'A voltage source supplies energy (active); inductors and capacitors only store it (passive).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biomedical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biomedical Engineering): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Biomedical Engineering", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'biomedical-engineering'), null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '10mH inductor', false, 1), ('B', 'None of the above', false, 2), ('C', '25 pF capacitor', false, 3), ('D', '10V power supply', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Palsied muscle means ______.', null, 'Palsy = paralysis.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biomedical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biomedical Engineering): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Biomedical Engineering", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'biomedical-engineering'), null)
  returning id
)
insert into me_q select 'M7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'involuntary muscle', false, 1), ('B', 'voluntary muscle', false, 2), ('C', 'active muscle', false, 3), ('D', 'paralyzed muscle', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Electrooculography (EOG/E.O.G) is a technique used for measuring_________________.', null, 'EOG measures the corneo-retinal standing potential (eye movement).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biomedical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biomedical Engineering): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Biomedical Engineering", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'biomedical-engineering'), null)
  returning id
)
insert into me_q select 'M8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'cornea-retinal standing potential.', true, 1), ('B', 'cornea pressure.', false, 2), ('C', 'abnormal functioning of retina.', false, 3), ('D', 'pupil dilation rate.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which one of the following metals is preferred for manufacturing of micro electrodes?', null, 'Metal microelectrodes are commonly made of tungsten (or stainless steel).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biomedical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biomedical Engineering): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Biomedical Engineering", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'biomedical-engineering'), null)
  returning id
)
insert into me_q select 'M9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Silver', false, 1), ('B', 'None of the above', false, 2), ('C', 'Tungsten', true, 3), ('D', 'Copper', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which one of the following instruments is used to record the sound of pumping of the heart?', null, 'Phonocardiography (PCG) records heart sounds.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biomedical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biomedical Engineering): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Biomedical Engineering", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'biomedical-engineering'), null)
  returning id
)
insert into me_q select 'M12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M12' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'PCG', true, 1), ('B', 'CTG', false, 2), ('C', 'VCG', false, 3), ('D', 'ECG', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which instrument is used for clinical detection of heart sound?', null, 'The stethoscope detects heart sounds clinically.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biomedical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biomedical Engineering): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Biomedical Engineering", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'biomedical-engineering'), null)
  returning id
)
insert into me_q select 'M13', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M13' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Proctoscope', false, 1), ('B', 'Endoscope', false, 2), ('C', 'Anoscope', false, 3), ('D', 'Stethoscope', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The method based on the absorption of radiation of a substance is known as ____________.', null, 'Methods based on absorption of radiation are called absorption photometry (colorimetry, spectrophotometry).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biomedical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biomedical Engineering): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Biomedical Engineering", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'biomedical-engineering'), null)
  returning id
)
insert into me_q select 'M16', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M16' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'absorption cytometry.', false, 1), ('B', 'absorption photometry.', true, 2), ('C', 'absorption spectrophotoscopy.', false, 3), ('D', 'absorption tonometry.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In photometers, the reading of a specimen is obtained initially in the form of which one of the following parameters?', null, 'A photometer first reads transmittance; absorbance is calculated from it (A = -log T).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biomedical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biomedical Engineering): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Biomedical Engineering", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'biomedical-engineering'), null)
  returning id
)
insert into me_q select 'M17', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M17' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Absorption', false, 1), ('B', 'Adsorption', false, 2), ('C', 'Transmittance', true, 3), ('D', 'Transcription', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The main five types of occupational hazards in hospitals are', null, 'Physical, chemical, biological, ergonomic and psychosocial hazards.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biomedical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biomedical Engineering): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Biomedical Engineering", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'biomedical-engineering'), null)
  returning id
)
insert into me_q select 'M18', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M18' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Physical, Psychological, Ergonomic, Biological, Dust', false, 1), ('B', 'Physical, Chemical, Fungal, Radiation, Dust', false, 2), ('C', 'Physical, Chemical, Biological, Ergonomic, Psychological', true, 3), ('D', 'Physical, Chemical, Electrical, social, Electronic', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The most common crystals used in recent times in ultrasound machine is', null, 'PZT (lead zirconate titanate) ceramic is the usual transducer crystal.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biomedical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biomedical Engineering): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Biomedical Engineering", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'biomedical-engineering'), null)
  returning id
)
insert into me_q select 'M19', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M19' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'titanium.', false, 1), ('B', 'PZT (Lead Zirconate Titanate).', true, 2), ('C', 'quartz.', false, 3), ('D', 'diamond.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The device that reverses the fibrillation of the heart is _____________.', null, 'A defibrillator shock stops fibrillation.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biomedical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biomedical Engineering): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Biomedical Engineering", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'biomedical-engineering'), null)
  returning id
)
insert into me_q select 'M20', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M20' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Defibrillator', true, 1), ('B', 'ventilator', false, 2), ('C', 'Holter machine', false, 3), ('D', 'ECG', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M20';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The types of pacemaker includes', null, 'Pacemakers are external (temporary) or internal (implanted).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biomedical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biomedical Engineering): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Biomedical Engineering", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'biomedical-engineering'), null)
  returning id
)
insert into me_q select 'M21', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M21' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'inferior and superior.', false, 1), ('B', 'manual and automatic.', false, 2), ('C', 'external and internal.', true, 3), ('D', 'basic and advance.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The average pressure exerted by the blood on the arteries during one complete cardiac cycle (ventricles contracting and relaxing) is called', null, 'This is the mean arterial pressure, which is not among the options (mean airway pressure is a ventilator term).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biomedical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biomedical Engineering): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Biomedical Engineering", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'biomedical-engineering'), null)
  returning id
)
insert into me_q select 'M22', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M22' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'mean airway pressure.', false, 1), ('B', 'average airway pressure.', false, 2), ('C', 'arterial ventricle pressure.', false, 3), ('D', 'None of the above', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M22';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The ability of the body to balance the heat produced in the body with the heat lost by the body thereby maintaining the body temperature in the normal range is called', null, 'This is thermoregulation; hypothermia and hyperthermia are abnormal body temperatures.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biomedical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biomedical Engineering): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Biomedical Engineering", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'biomedical-engineering'), null)
  returning id
)
insert into me_q select 'M23', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M23' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Hypo regulation', false, 1), ('B', 'Hyperthermia', false, 2), ('C', 'None of the above', true, 3), ('D', 'Hypothermia', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M23';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Method by which the anesthetic gases wastes and vapors are eliminated from the operating theatre room is called', null, 'Anaesthetic gas scavenging system (AGSS).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biomedical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biomedical Engineering): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Biomedical Engineering", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'biomedical-engineering'), null)
  returning id
)
insert into me_q select 'M24', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M24' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'medical gas waste scavenging system.', false, 1), ('B', 'anesthetic gas scavenging system.', true, 2), ('C', 'medical gas scavenging system.', false, 3), ('D', 'anesthetic gas waste scavenging system.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M24';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which one of the following instruments is used to measure blood flow in the skin?', null, 'Laser Doppler flowmetry measures skin (microvascular) blood flow.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biomedical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biomedical Engineering): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Biomedical Engineering", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'biomedical-engineering'), null)
  returning id
)
insert into me_q select 'M25', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M25' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Laser Doppler Blood Flowmeter', true, 1), ('B', 'NMR Blood Flowmeter', false, 2), ('C', 'Ultrasonic Blood Flowmeter', false, 3), ('D', 'Electromagnetic Blood Flowmeter', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M25';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The full form of ABG in ABG analyzer machine is', null, 'ABG = arterial blood gas.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biomedical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biomedical Engineering): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Biomedical Engineering", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'biomedical-engineering'), null)
  returning id
)
insert into me_q select 'M26', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M26' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Artificial Blood Gas.', false, 1), ('B', 'Artery Blood Gas.', false, 2), ('C', 'Arterial Blood Gas.', true, 3), ('D', 'None of the above', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M26';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What will happen if the patient electrode is not placed properly while using electrosurgical unit?', null, 'A poorly applied return (patient) electrode concentrates current and causes burns at the pad site.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biomedical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biomedical Engineering): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Biomedical Engineering", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'biomedical-engineering'), null)
  returning id
)
insert into me_q select 'M28', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M28' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Patient will suffer burn injury', true, 1), ('B', 'Machine will not work', false, 2), ('C', 'Machine will get spoilt', false, 3), ('D', 'Patient will die', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M28';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What device is used to test the electrical safety of a medical equipment?', null, 'An electrical safety analyser tests leakage current, earth resistance and insulation.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biomedical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biomedical Engineering): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Biomedical Engineering", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'biomedical-engineering'), null)
  returning id
)
insert into me_q select 'M30', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M30' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Electrical safety analyzer', true, 1), ('B', 'Electrical safety device', false, 2), ('C', 'Electrical safety multi-meter', false, 3), ('D', 'Electrical safety simulator', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M30';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Define assets management in biomedical engineering? What are the inclusions that are to be included while taking an inventory of medical equipment? (2+3 marks)', 'Medical equipment (asset) management in biomedical engineering is the systematic, documented management of medical equipment throughout its life cycle - needs assessment and planning, procurement, installation and commissioning, training, use, preventive and corrective maintenance, tracking, and finally decommissioning and disposal - so that equipment is safe, available and cost-effective. An inventory should include: a unique asset/ ID number; equipment name and type; manufacturer, model and serial number; location (hospital, department, room); date of purchase, installation and commissioning; purchase cost and funding source; supplier and local service agent contacts; warranty and service contract details; current condition/ working status; maintenance, repair and calibration history; accessories and consumables; and expected life or planned replacement/ disposal date.', null, '[{"point": "Definition: systematic management of medical equipment through its life cycle - planning, procurement, installation, use, maintenance, tracking and disposal - for safe, cost-effective use", "marks": 2}, {"point": "Inventory inclusions (any 6, 0.5 each): asset/ ID number, equipment name and type, manufacturer, model, serial number, location/ department, date of purchase/ installation, cost/ funding source, supplier and service contact, warranty/ contract details, condition/ working status, maintenance and calibration history, accessories, expected life/ disposal date", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biomedical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biomedical Engineering): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Biomedical Engineering", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'biomedical-engineering'), null)
  returning id
)
insert into me_q select 'S1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'S1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Wheel chair is an assistive device and not a medical equipment. True/False? Draw and label the components of a wheel chair. (1+4 marks)', 'True (the paper''s intended answer): a wheelchair is an assistive (mobility) product that helps a person with a disability move independently, and WHO lists it among priority assistive products rather than diagnostic or therapeutic medical equipment. (Note: some regulators, e.g. the US FDA, also classify wheelchairs as low-risk medical devices.) Drawing (labelled): frame with folding cross-brace; seat (sling or cushion); backrest; armrests; push handles; large rear (drive) wheels with hand rims and tyres; small front castor wheels; footrests/ footplates and legrests; brakes (wheel locks); tipping lever/ anti-tip bar.', null, '[{"point": "True (as intended): a wheelchair is an assistive (mobility) product; credit also an answer noting that some regulators class it as a medical device", "marks": 1}, {"point": "Labelled drawing (any 8, 0.5 each): frame (folding cross-brace), seat, backrest, armrests, push handles, rear (drive) wheels, hand rims, tyres, front castor wheels, footrests/ footplates, legrests, brakes (wheel locks), anti-tip lever/ tipping bar", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biomedical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["True/False: wheelchairs are assistive products (WHO) but are also classified as medical devices by some regulators - check the intended answer."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biomedical Engineering): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Biomedical Engineering", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'biomedical-engineering'), null)
  returning id
)
insert into me_q select 'S2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'S2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'What is the use of anesthesia machine? Name and explain three basic types of anesthesia categories? (2+3 marks)', 'An anaesthesia machine delivers an accurate and continuous supply of medical gases (oxygen, air, nitrous oxide) through flowmeters, mixed with a precise concentration of volatile anaesthetic agent from a vaporiser, to the patient through a breathing circuit; it lets the anaesthetist ventilate the patient manually or with its ventilator, removes CO2 with an absorber, monitors pressures and gases, and sends waste gases to the scavenging system. Types of anaesthesia: (1) general anaesthesia - a reversible state of unconsciousness, with no pain or memory, produced by inhaled and/or intravenous drugs, usually with airway support; (2) regional anaesthesia - local anaesthetic injected near a nerve or nerve plexus, or into the spinal or epidural space, to numb a large part of the body (e.g. spinal anaesthesia for caesarean section) while the patient is awake; (3) local anaesthesia - a small area is numbed by infiltration or topical application (e.g. suturing a wound); sedation (monitored anaesthesia care) may be added.', null, '[{"point": "Use: delivers an accurate, continuous supply of medical gases (O2, air, N2O) mixed with a set concentration of volatile anaesthetic agent to the patient, supports ventilation, monitors and removes CO2/ scavenges waste gas", "marks": 2}, {"point": "Three types (1 each): general anaesthesia - reversible unconsciousness of the whole body (inhaled/ IV agents); regional anaesthesia - nerve/ spinal/ epidural block numbs a large region, patient awake; local anaesthesia - small area numbed by infiltration/ topical (sedation may be added)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biomedical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biomedical Engineering): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Biomedical Engineering", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'biomedical-engineering'), null)
  returning id
)
insert into me_q select 'S3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'S3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer both parts on medical imaging.

a) What is medical imaging? (2 marks)', 'a) Medical imaging is the set of techniques and processes used to create visual representations of the inside of the body - its structure and function - for diagnosis, treatment planning, guiding procedures and monitoring disease, mostly without opening the body.', null, '[{"point": "Techniques and processes that create visual images of the inside of the body (organs, tissues, function) for diagnosis, treatment planning and monitoring, non-invasively or minimally invasively", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biomedical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biomedical Engineering): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Biomedical Engineering", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-biomedical2022-s4', 1, null, null, (select id from public.specialisations where code = 'biomedical-engineering'), null)
  returning id
)
insert into me_q select 'S4a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'S4a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S4a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S4a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S4a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer both parts on medical imaging.

b) What are the commonly used technologies in medical imaging? (3 marks)', 'b) X-ray radiography (conventional, CR/ DR, dental and mammography); fluoroscopy (real-time X-ray, e.g. C-arm, cath lab); computed tomography (CT); magnetic resonance imaging (MRI); ultrasound and Doppler; nuclear medicine imaging (gamma camera, SPECT, PET); also endoscopy, optical coherence tomography and thermography.', null, '[{"point": "Any six (0.5 each): X-ray radiography (incl. digital, mammography), fluoroscopy, CT, MRI, ultrasound/ Doppler, nuclear medicine (gamma camera, SPECT, PET), endoscopy, OCT, thermography", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biomedical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biomedical Engineering): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Biomedical Engineering", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-biomedical2022-s4', 2, null, null, (select id from public.specialisations where code = 'biomedical-engineering'), null)
  returning id
)
insert into me_q select 'S4b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'S4b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S4b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S4b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S4b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
You are newly appointed Biomedical Engineer at the Regional Referral Hospital in Bhutan. The hospital has plans to upgrade a dialysis unit at the hospital. As a technical expertise you are assigned to lead the project for Dialysis unit upgradation at the hospital. You are asked to work with the team comprising of Doctors, Nurses, Electrical Engineer, Civil Engineer, Administrative officer, Procurement officer, and Finance officer to come up with a complete structural and functional plan for dialysis unit.

1. Explain your role as a biomedical engineer in the hospital in detail? (10 marks)', 'In the dialysis upgrade project the biomedical engineer is the technical lead and adviser. Roles: assess needs with doctors and nurses (number of stations, patient load, existing equipment condition); plan the equipment and its utility needs (water treatment plant, electrical supply and earthing, drainage, space) with the electrical and civil engineers; prepare technical specifications and help the procurement and finance officers with tender evaluation; supervise pre-installation, installation, commissioning and acceptance testing; train users and technicians; set up preventive maintenance, calibration, water quality testing and electrical safety checks; keep the inventory and documentation; and liaise with suppliers and the ministry''s biomedical engineering division.', null, '[{"point": "Planning: needs assessment with clinicians, equipment and utility planning (water treatment, power, earthing, drainage, space), technical specifications, procurement support", "marks": 5}, {"point": "Implementation and after: installation and commissioning, acceptance testing, user training, maintenance and electrical safety, liaison with suppliers and other engineers", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biomedical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biomedical Engineering): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Biomedical Engineering", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-biomedical2022-case1', 1, null, null, (select id from public.specialisations where code = 'biomedical-engineering'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
You are newly appointed Biomedical Engineer at the Regional Referral Hospital in Bhutan. The hospital has plans to upgrade a dialysis unit at the hospital. As a technical expertise you are assigned to lead the project for Dialysis unit upgradation at the hospital. You are asked to work with the team comprising of Doctors, Nurses, Electrical Engineer, Civil Engineer, Administrative officer, Procurement officer, and Finance officer to come up with a complete structural and functional plan for dialysis unit.

2. What is pre-installation requirement? Is pre-installation required for dialysis machine? If yes, what are the pre-installation requirements for dialysis machine? (10 marks)', 'A pre-installation requirement is the set of site conditions and services that the manufacturer or supplier specifies must be ready before equipment is delivered and installed, such as space, power, water, drainage, environment and access. Yes, a dialysis machine needs careful pre-installation because it depends on large volumes of ultrapure water, drainage and stable power. Requirements: a reverse-osmosis water treatment plant (pre-filters, softener, carbon filter, RO, storage and a distribution loop) producing water that meets dialysis water standards (e.g. ISO 23500/ AAMI) with regular testing; a water inlet and a drain point at each dialysis station; a stable electrical supply with proper earthing, dedicated sockets, stabiliser/ UPS and backup generator; enough floor space per station (bed or chair, machine, access for staff), washable flooring, good lighting, temperature control and ventilation; separate isolation stations/ machines for hepatitis B and C patients; space for concentrate storage and dialyser reprocessing; hand-washing sinks, oxygen and suction, nurse station and emergency equipment.', null, '[{"point": "Definition: site conditions and services the supplier/ manufacturer specifies must be ready before equipment is delivered and installed (space, power, water, environment)", "marks": 2}, {"point": "Yes - dialysis machines depend on treated water, drainage and stable power", "marks": 1}, {"point": "Requirements: RO water treatment plant and distribution loop meeting AAMI/ ISO 23500 water quality; water inlet and drain points at each station; stable single-phase supply with earthing, UPS/ stabiliser, dedicated sockets; adequate space per station, room temperature/ ventilation, flooring; dialysate concentrate storage, reprocessing area, isolation area for HBV/ HCV; oxygen/ suction, nurse station, hand-washing; network/ furniture (dialysis chairs/ beds)", "marks": 7}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biomedical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biomedical Engineering): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Biomedical Engineering", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-biomedical2022-case1', 2, null, null, (select id from public.specialisations where code = 'biomedical-engineering'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
You are newly appointed Biomedical Engineer at the Regional Referral Hospital in Bhutan. The hospital has plans to upgrade a dialysis unit at the hospital. As a technical expertise you are assigned to lead the project for Dialysis unit upgradation at the hospital. You are asked to work with the team comprising of Doctors, Nurses, Electrical Engineer, Civil Engineer, Administrative officer, Procurement officer, and Finance officer to come up with a complete structural and functional plan for dialysis unit.

3. The procurement officer wants you to submit the requirements for the unit. (i) What will you do before submitting the list of dialysis machine? (ii) List down all the requirements in detail for submitting to the procurement officer? (5+5) (10 marks)', '(i) Before submitting the list I would: carry out a needs assessment with nephrologists and dialysis nurses (patient load, sessions per day, number of stations needed including isolation and backup machines); review the existing equipment inventory and condition; survey the site and utilities with the electrical and civil engineers; check the budget, national standards and approved equipment lists; do a market survey of available models and local service support; and then prepare clear, vendor-neutral technical specifications. (ii) Requirements to submit: number of haemodialysis machines (including isolation and spare); technical specifications (bicarbonate dialysis, volumetric ultrafiltration control, blood pump and heparin pump, air, pressure, conductivity, temperature and blood-leak alarms, heat/ chemical disinfection, HDF option if needed, battery backup); RO water treatment plant and distribution loop; dialysis chairs/ beds, patient monitors, weighing scale, emergency trolley; consumables (dialysers, blood lines, fistula needles, concentrates, disinfectants); spare parts and accessories; installation, commissioning and user/ technician training; warranty and comprehensive maintenance contract; service manuals; and compliance with international safety standards (IEC 60601, CE/ FDA).', null, '[{"point": "(i) Before submitting: needs assessment with clinicians (patient numbers, sessions, stations), check existing equipment and inventory, survey site/ utilities, check national standards/ approved lists and budget, market survey of models, consult users, prepare technical specifications", "marks": 5}, {"point": "(ii) Requirements list: number of dialysis machines (incl. isolation and backup), technical specifications (HD/ HDF, volumetric UF control, bicarbonate dialysis, safety alarms, disinfection), RO water plant, dialysis chairs/ beds, patient monitors, dialysers/ lines/ concentrates and consumables, accessories and spares, installation, training, warranty (e.g. 3-5 years), service/ maintenance contract and spare-part availability, manuals, compliance with IEC 60601/ CE/ FDA", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biomedical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biomedical Engineering): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Biomedical Engineering", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-biomedical2022-case1', 3, null, null, (select id from public.specialisations where code = 'biomedical-engineering'), null)
  returning id
)
insert into me_q select 'C1Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C1Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
You are newly appointed Biomedical Engineer at the Regional Referral Hospital in Bhutan. The hospital has plans to upgrade a dialysis unit at the hospital. As a technical expertise you are assigned to lead the project for Dialysis unit upgradation at the hospital. You are asked to work with the team comprising of Doctors, Nurses, Electrical Engineer, Civil Engineer, Administrative officer, Procurement officer, and Finance officer to come up with a complete structural and functional plan for dialysis unit.

4. Develop standard operating guideline for dialysis machine? (10 marks)', 'Standard operating guideline - haemodialysis machine. Purpose: safe and effective use. Responsibility: trained dialysis nurses/ technicians; biomedical engineer for maintenance. Before treatment: check that the RO plant is running and water quality records are up to date; switch on the machine and confirm disinfection was done and residual disinfectant test is negative; connect the correct acid and bicarbonate concentrates; let the machine complete its self-test and check alarms; mount the dialyser and blood lines and prime with saline, removing air. Treatment: assess the patient (weight, BP, pulse, access); enter the prescription - treatment time, ultrafiltration goal, blood flow, dialysate flow, temperature and conductivity, heparin dose; connect the patient aseptically; monitor arterial and venous pressures, TMP, vital signs and the patient regularly; respond promptly to alarms (air, pressure, blood leak, conductivity, temperature) and never bypass them. After treatment: return the blood, disconnect, dispose of sharps and waste safely, clean surfaces and run the heat or chemical disinfection programme; record the session and any faults. Maintenance and safety: follow the preventive maintenance and calibration schedule, test electrical safety, keep logbooks, report faults to the biomedical engineering unit, and keep separate machines for hepatitis-positive patients.', null, '[{"point": "Purpose/ scope and responsibilities (trained nurses/ technicians, biomedical engineer)", "marks": 1}, {"point": "Before use: check water treatment/ RO and water quality, power, disinfection completed and residual test negative, concentrates correct, self-test/ alarms passed, install and prime dialyser and lines", "marks": 3}, {"point": "During treatment: patient assessment, set prescription (UF goal, blood flow, time, dialysate flow/ temperature/ conductivity, heparin), connect, monitor vitals and pressures, respond to alarms", "marks": 3}, {"point": "After use: return blood, disconnect, dispose of sharps/ waste, clean and disinfect machine (heat/ chemical), record; preventive maintenance, calibration, electrical safety, troubleshooting and reporting faults; infection control", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biomedical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biomedical Engineering): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Biomedical Engineering", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-biomedical2022-case1', 4, null, null, (select id from public.specialisations where code = 'biomedical-engineering'), null)
  returning id
)
insert into me_q select 'C1Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C1Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
You are newly appointed Biomedical Engineer at the Regional Referral Hospital in Bhutan. The hospital has plans to upgrade a dialysis unit at the hospital. As a technical expertise you are assigned to lead the project for Dialysis unit upgradation at the hospital. You are asked to work with the team comprising of Doctors, Nurses, Electrical Engineer, Civil Engineer, Administrative officer, Procurement officer, and Finance officer to come up with a complete structural and functional plan for dialysis unit.

5. What is your role as biomedical engineer after completion of the assigned work? (10 marks)', 'After the unit is completed I would: complete acceptance testing and the handover with documentation (manuals, warranty, test reports); add all equipment to the inventory with asset numbers; train users and technicians; set up and follow the preventive maintenance and calibration schedule, including regular RO water quality testing (chemical, bacterial, endotoxin) and electrical safety tests; handle breakdowns and repairs quickly, keep spare parts and manage the warranty and service contract with the supplier; monitor equipment performance and downtime; report to management; and plan for future replacement and expansion.', null, '[{"point": "Handover: acceptance testing and documentation, update inventory, user and technician training", "marks": 4}, {"point": "Ongoing: preventive maintenance and calibration schedule, RO water quality monitoring, electrical safety tests, monitor breakdowns", "marks": 4}, {"point": "Management: service contracts/ warranty and spares, report to management, plan replacement", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biomedical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biomedical Engineering): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Biomedical Engineering", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-biomedical2022-case1', 5, null, null, (select id from public.specialisations where code = 'biomedical-engineering'), null)
  returning id
)
insert into me_q select 'C1Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C1Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
You are newly appointed at one of the hospitals in Bhutan as a Biomedical Engineer. You are the first engineer to be appointed at that hospital so the management and the staffs are not familiar with biomedical engineering services. You are asked to prepare a short presentation to introduce yourself and to familiarize the hospital with your roles and responsibilities. At the end of the presentation the hospital has arranged for a question-and-answer session to get to know your role in detail. Here are some of the questions asked;

1. What is biomedical engineering? What does the biomedical engineer do in a hospital? (2+5) (7 marks)', 'Biomedical engineering is the application of engineering principles and design concepts to medicine and biology for health care - developing, managing and maintaining diagnostic, therapeutic, monitoring and rehabilitation equipment and systems. In a hospital the biomedical engineer: plans equipment needs and writes technical specifications; helps with procurement and tender evaluation; supervises installation, commissioning and acceptance testing; carries out preventive and corrective maintenance; calibrates equipment and tests electrical safety; trains users; keeps the equipment inventory and service records; manages service contracts and spare parts; investigates equipment-related incidents; and advises on replacement and safe disposal.', null, '[{"point": "Definition: application of engineering principles and design to medicine and biology for health care - diagnostic, therapeutic and rehabilitation equipment", "marks": 2}, {"point": "Hospital work (any 5): equipment planning and specifications, procurement support, installation/ commissioning, preventive and corrective maintenance, calibration and electrical safety testing, user training, inventory/ asset management, technology assessment, decommissioning, safety and risk management", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biomedical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 7,
    756, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biomedical Engineering): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Biomedical Engineering", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-biomedical2022-case2', 1, null, null, (select id from public.specialisations where code = 'biomedical-engineering'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 4.0, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
You are newly appointed at one of the hospitals in Bhutan as a Biomedical Engineer. You are the first engineer to be appointed at that hospital so the management and the staffs are not familiar with biomedical engineering services. You are asked to prepare a short presentation to introduce yourself and to familiarize the hospital with your roles and responsibilities. At the end of the presentation the hospital has arranged for a question-and-answer session to get to know your role in detail. Here are some of the questions asked;

2. (i) What are the types of maintenance work that a biomedical engineer carryout? Explain in detail? (ii) List down the tools required for carrying out all types of maintenance? (6+4) (10 marks)', '(i) Preventive maintenance is planned, scheduled maintenance done before failure according to the manufacturer''s recommendations: inspection, cleaning, lubrication, replacing worn parts (filters, batteries, seals), calibration and performance and electrical safety testing; it reduces breakdowns and extends equipment life. Corrective maintenance is repair after a fault or breakdown: receiving the complaint, diagnosing the fault, replacing or repairing the part, testing and returning the equipment to service with records. Predictive (condition-based) maintenance monitors the condition of equipment (e.g. X-ray tube use, battery health, error logs) to act before failure. User (first-line) maintenance such as daily cleaning and checks is done by staff after training. (ii) Tools: screwdriver set, spanners, pliers, wire cutters and Allen keys; soldering station; digital multimeter and oscilloscope; electrical safety analyser; patient simulators (ECG, SpO2, NIBP); defibrillator and electrosurgical unit analysers; infusion pump analyser; gas flow and pressure analyser for ventilators and anaesthesia machines; thermometer and tachometer; anti-static mat; cleaning materials; laptop with service software.', null, '[{"point": "(i) Types: preventive (planned/ scheduled inspection, cleaning, lubrication, part replacement, calibration, performance and safety tests), corrective (breakdown repair, fault diagnosis, part replacement), predictive/ condition-based; also inspection and calibration, user maintenance", "marks": 6}, {"point": "(ii) Tools: screwdriver set, spanners, pliers, cutters, Allen keys, soldering station, digital multimeter, oscilloscope, electrical safety analyser, patient simulators (ECG/ SpO2/ NIBP), defibrillator and ESU analysers, infusion pump analyser, gas flow analyser, pressure meter, thermometer, tachometer, cleaning materials, laptop with service software", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biomedical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biomedical Engineering): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Biomedical Engineering", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-biomedical2022-case2', 2, null, null, (select id from public.specialisations where code = 'biomedical-engineering'), null)
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
You are newly appointed at one of the hospitals in Bhutan as a Biomedical Engineer. You are the first engineer to be appointed at that hospital so the management and the staffs are not familiar with biomedical engineering services. You are asked to prepare a short presentation to introduce yourself and to familiarize the hospital with your roles and responsibilities. At the end of the presentation the hospital has arranged for a question-and-answer session to get to know your role in detail. Here are some of the questions asked;

3. What is medical equipment life cycle? Explain in detail with a diagram? (15 marks)', 'The medical equipment life cycle is the series of stages that a medical device passes through from the time a need is identified until it is removed from service and replaced; managing every stage gives safe, available and cost-effective equipment. Diagram (drawn as a circle): planning and needs assessment → technology assessment and specification → budgeting and procurement → delivery, installation and commissioning (acceptance testing) → training of users → operation and use → maintenance (preventive and corrective) and monitoring → decommissioning and disposal → replacement (back to planning). Stages: (1) planning and needs assessment - identify the clinical need, workload and existing equipment; (2) technology assessment and specification - choose suitable technology and write vendor-neutral specifications; (3) budgeting and procurement - include running costs, consumables, spares and service contracts, tender and evaluation; (4) delivery, installation and commissioning - pre-installation, inventory entry and acceptance tests; (5) training - users and technicians; (6) operation - safe daily use following SOPs; (7) maintenance - preventive and corrective maintenance, calibration and safety testing, with records; (8) monitoring and evaluation of performance, downtime and cost; (9) decommissioning and disposal - when the equipment is obsolete, unsafe or too costly to repair, it is removed safely and environmentally soundly, and the replacement is planned.', null, '[{"point": "Definition: all stages of a medical device from planning to disposal, managed to give safe, cost-effective service", "marks": 3}, {"point": "Diagram: cycle of stages (drawn)", "marks": 3}, {"point": "Stages explained: needs assessment and planning, budgeting, technology assessment/ specification, procurement, delivery and installation/ commissioning/ acceptance, training, operation/ use, maintenance and repair, monitoring/ evaluation, decommissioning and disposal, then replacement (back to planning)", "marks": 9}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biomedical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biomedical Engineering): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Biomedical Engineering", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-biomedical2022-case2', 3, null, null, (select id from public.specialisations where code = 'biomedical-engineering'), null)
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
You are newly appointed at one of the hospitals in Bhutan as a Biomedical Engineer. You are the first engineer to be appointed at that hospital so the management and the staffs are not familiar with biomedical engineering services. You are asked to prepare a short presentation to introduce yourself and to familiarize the hospital with your roles and responsibilities. At the end of the presentation the hospital has arranged for a question-and-answer session to get to know your role in detail. Here are some of the questions asked;

4. What is an inventory? Why is it important to keep an inventory of medical equipment? What should be included in an inventory of medical equipment? (1+2+5) (8 marks)', 'An inventory is a complete, up-to-date record of all the medical equipment owned or used by a health facility. It is important because it shows what equipment the hospital has, where it is and its working condition; it is the basis for planning preventive maintenance, budgeting, spare parts and replacement; it helps track warranties and service contracts; it allows quick action on manufacturer recalls and safety alerts; and it supports accountability and audits. It should include: a unique asset/ ID number; equipment name and type; manufacturer; model; serial number; location and department; supplier and local service agent; date of purchase and cost; installation/ commissioning date; warranty and service contract details; current status (working, under repair, condemned); maintenance and calibration history; accessories; and expected life and planned replacement date.', null, '[{"point": "Inventory: complete, up-to-date record (list) of all medical equipment owned/ used by the facility", "marks": 1}, {"point": "Importance: know what equipment exists, where and its condition; plan maintenance, budget, replacement and procurement; track warranty/ contracts; recalls and safety alerts; accountability and audits", "marks": 2}, {"point": "Contents (any 10, 0.5 each): asset ID, name/ type, manufacturer, model, serial number, location/ department, supplier/ service agent, purchase date and cost, installation date, warranty/ contract, condition/ status, maintenance and calibration history, accessories, expected life/ replacement date", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biomedical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 8,
    864, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biomedical Engineering): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Biomedical Engineering", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-biomedical2022-case2', 4, null, null, (select id from public.specialisations where code = 'biomedical-engineering'), null)
  returning id
)
insert into me_q select 'C2Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C2Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.0, 1 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
You are newly appointed at one of the hospitals in Bhutan as a Biomedical Engineer. You are the first engineer to be appointed at that hospital so the management and the staffs are not familiar with biomedical engineering services. You are asked to prepare a short presentation to introduce yourself and to familiarize the hospital with your roles and responsibilities. At the end of the presentation the hospital has arranged for a question-and-answer session to get to know your role in detail. Here are some of the questions asked;

5. What type of energy is produced by each of the medical equipment listed below? (i) Defibrillator (ii) Ventilator (iii) X-ray apparatus (iv) Ultrasound machine (v) Infant Incubator (5×2) (10 marks)', '(i) Defibrillator - electrical energy: a capacitor stores energy (e.g. 150-360 J) and delivers it as a high-energy electric shock to the heart. (ii) Ventilator - mechanical (pneumatic) energy: pressurised gas flow that inflates the lungs. (iii) X-ray apparatus - electromagnetic energy as ionising X-ray radiation; about 99% of the electron beam''s energy becomes heat at the anode. (iv) Ultrasound machine - mechanical (acoustic) energy: high-frequency sound waves produced by a piezoelectric transducer. (v) Infant incubator - thermal (heat) energy that keeps the baby warm (with humidity control).', null, '[{"point": "(i) Defibrillator: electrical energy (stored in a capacitor, delivered as a shock, measured in joules)", "marks": 2}, {"point": "(ii) Ventilator: mechanical (pneumatic) energy - pressurised gas flow", "marks": 2}, {"point": "(iii) X-ray apparatus: electromagnetic (ionising) radiation energy; most of the electron energy becomes heat at the anode", "marks": 2}, {"point": "(iv) Ultrasound machine: mechanical (acoustic) energy - high-frequency sound waves", "marks": 2}, {"point": "(v) Infant incubator: thermal (heat) energy", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biomedical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biomedical Engineering): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Biomedical Engineering", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-biomedical2022-case2', 5, null, null, (select id from public.specialisations where code = 'biomedical-engineering'), null)
  returning id
)
insert into me_q select 'C2Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C2Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In an anaesthesia machine, the vaporiser is used to', null, 'Calibrated vaporisers (e.g. for sevoflurane, isoflurane) deliver a set percentage of agent.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biomedical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biomedical Engineering): BCSE 2022, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'biomedical-engineering'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'filter bacteria from the breathing circuit', false, 1), ('B', 'add a controlled concentration of volatile anaesthetic agent to the fresh gas flow', true, 2), ('C', 'measure the patient''s blood pressure', false, 3), ('D', 'remove carbon dioxide from exhaled gas', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In a haemodialysis machine, the blood leak detector senses', null, 'An optical sensor in the dialysate outlet detects red cells; the machine alarms and stops.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biomedical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biomedical Engineering): BCSE 2022, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'biomedical-engineering'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'the arterial line pressure', false, 1), ('B', 'blood leaking into the dialysate through a ruptured dialyser membrane', true, 2), ('C', 'air bubbles in the venous line', false, 3), ('D', 'the conductivity of the dialysate', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Strong 50 Hz mains interference on EEG channels is most often caused by', null, 'Poor electrode contact or grounding unbalances the differential amplifier inputs, so mains pick-up appears.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biomedical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biomedical Engineering): BCSE 2022, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'biomedical-engineering'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'high or unequal electrode-skin impedance or a poor ground connection', true, 1), ('B', 'a correctly applied electrode paste', false, 2), ('C', 'a high paper (sweep) speed', false, 3), ('D', 'the patient blinking', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Measuring blood pressure through a catheter placed in an artery and connected to a pressure transducer is called', null, 'Invasive arterial lines give continuous beat-to-beat pressure; the others are indirect methods.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biomedical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biomedical Engineering): BCSE 2022, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'biomedical-engineering'), null)
  returning id
)
insert into me_q select 'N4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'the oscillometric method', false, 1), ('B', 'direct (invasive) measurement', true, 2), ('C', 'the palpatory method', false, 3), ('D', 'the auscultatory method', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of these is a common cause of a false or unreliable pulse oximeter (SpO2) reading?', null, 'Cold, poorly perfused extremities and motion artefact weaken the pulsatile signal; nail polish and bright light also interfere.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biomedical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biomedical Engineering): BCSE 2022, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'biomedical-engineering'), null)
  returning id
)
insert into me_q select 'N5', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'A normal haemoglobin level', false, 1), ('B', 'A room temperature of 22 °C', false, 2), ('C', 'Placing the probe on a finger', false, 3), ('D', 'Poor peripheral perfusion or patient movement', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The relative centrifugal force (RCF) produced by a laboratory centrifuge increases with', null, 'RCF = 1.118 × 10⁻⁵ × r (cm) × rpm².', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biomedical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biomedical Engineering): BCSE 2022, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'biomedical-engineering'), null)
  returning id
)
insert into me_q select 'N6', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'lower rotor speed', false, 1), ('B', 'the sample volume', false, 2), ('C', 'the colour of the tubes', false, 3), ('D', 'the rotor radius and the square of the rotor speed', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Before measuring the resistance of a component with a digital multimeter, the equipment should be', null, 'Ohmmeters use their own small current; a live circuit gives wrong readings and can damage the meter.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biomedical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biomedical Engineering): BCSE 2022, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'biomedical-engineering'), null)
  returning id
)
insert into me_q select 'N7', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'connected to a patient', false, 1), ('B', 'switched off and the component isolated from the circuit', true, 2), ('C', 'connected to the mains supply', false, 3), ('D', 'switched on at full load', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N7';
commit;
