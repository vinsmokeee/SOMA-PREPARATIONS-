-- ME Paper III (Technical, Biomedical Engineering): BCSE 2019, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'biomedical-engineering', 'Biomedical Engineering' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'biomedical-engineering') is null then raise exception 'unknown specialisation biomedical-engineering'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The polarization voltage causes ________________.', null, 'Electrode polarisation (half-cell) voltage changes slowly and appears as baseline drift.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biomedical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biomedical Engineering): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Biomedical Engineering", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'biomedical-engineering'), null)
  returning id
)
insert into me_q select 'M3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'drift noise', true, 1), ('B', 'alternative noise', false, 2), ('C', 'polarized noise', false, 3), ('D', 'amplified noise', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'While autoclaving the curve showing the bacterial count of survivals at each processing (heat) time is known as the _______________________.', null, 'The bacterial survival curve plots the number of surviving organisms against heating time.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biomedical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biomedical Engineering): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Biomedical Engineering", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'biomedical-engineering'), null)
  returning id
)
insert into me_q select 'M7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'microbial sterilization curve', false, 1), ('B', 'zero survival curve', false, 2), ('C', 'bacterial survival curve', true, 3), ('D', 'mean sterilization curve', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Ethylene oxide in hospital is used for', null, 'Ethylene oxide gas is used as a low-temperature chemical sterilant for heat-sensitive items.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biomedical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biomedical Engineering): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Biomedical Engineering", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'biomedical-engineering'), null)
  returning id
)
insert into me_q select 'M10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'sterilization.', true, 1), ('B', 'respiratory therapy.', false, 2), ('C', 'disinfection.', false, 3), ('D', 'endoscopic surgery.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Tricuspid valve is also called _______________________.', null, 'The tricuspid valve lies between the right atrium and right ventricle (right atrio-ventricular valve).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biomedical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biomedical Engineering): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Biomedical Engineering", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'biomedical-engineering'), null)
  returning id
)
insert into me_q select 'M12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M12' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'cardiac valve', false, 1), ('B', 'pulmonary valve', false, 2), ('C', 'right atrio-ventricular valve', true, 3), ('D', 'left atrio-ventricular valve', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The basic functional unit of nervous system is _______________.', null, 'The neuron is the basic functional unit of the nervous system.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biomedical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biomedical Engineering): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Biomedical Engineering", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'biomedical-engineering'), null)
  returning id
)
insert into me_q select 'M13', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M13' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'axon', false, 1), ('B', 'dendrite', false, 2), ('C', 'nerves', false, 3), ('D', 'neuron', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In which of the following optic fiber sensor, the fiber is simply used to carry to and from an external optical device where the sensing takes place?', null, 'In an extrinsic fibre-optic sensor the fibre only carries light to and from the sensing region outside it.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biomedical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biomedical Engineering): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Biomedical Engineering", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'biomedical-engineering'), null)
  returning id
)
insert into me_q select 'M14', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M14' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Extrinsic fiber optic sensor.', true, 1), ('B', 'Energized fiber optic sensor.', false, 2), ('C', 'All fibers are used to simply carry light to and from external optical devices.', false, 3), ('D', 'Intrinsic fiber optic sensor.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The removal of waste products during dialysis is', null, 'Solute removal across the dialyser membrane by diffusion is proportional to the concentration gradient.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biomedical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biomedical Engineering): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Biomedical Engineering", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'biomedical-engineering'), null)
  returning id
)
insert into me_q select 'M15', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M15' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'proportional to the flow rate across the membrane.', false, 1), ('B', 'proportional to the concentration gradient across the membrane.', true, 2), ('C', 'inversely proportional to the flow rate across the membrane.', false, 3), ('D', 'inversely proportional to the concentration gradient across the membrane.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is used to convert movement of transducer due to an increase of tension in uterus into an electric signal?', null, 'A strain gauge (in a tocodynamometer) converts the movement from uterine tension into an electrical signal.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biomedical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biomedical Engineering): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Biomedical Engineering", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'biomedical-engineering'), null)
  returning id
)
insert into me_q select 'M16', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M16' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Piezoelectric crystal', false, 1), ('B', 'Strain gauge', true, 2), ('C', 'Synchronous detector', false, 3), ('D', 'AC amplifier', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is the PH of Arterial blood?', null, 'Arterial blood pH is 7.35-7.45, about 7.40.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biomedical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biomedical Engineering): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Biomedical Engineering", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'biomedical-engineering'), null)
  returning id
)
insert into me_q select 'M17', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M17' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '7.40', true, 1), ('B', '7.30', false, 2), ('C', '7.25', false, 3), ('D', '7.35', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Potentiometer works on which of the following principle?', null, 'A potentiometer is a variable resistor: its output changes with the wiper position.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biomedical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biomedical Engineering): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Biomedical Engineering", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'biomedical-engineering'), null)
  returning id
)
insert into me_q select 'M18', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M18' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'variable capacitance', false, 1), ('B', 'variable electromagnet', false, 2), ('C', 'variable resistance', true, 3), ('D', 'variable inductance', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Neutrophils are concerned with ___________ and lymphocytes are concerned with ___________.', null, 'Neutrophils ingest bacteria (phagocytosis); lymphocytes carry out immune responses.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biomedical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biomedical Engineering): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Biomedical Engineering", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'biomedical-engineering'), null)
  returning id
)
insert into me_q select 'M19', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M19' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'electrical responses; production of bacteria', false, 1), ('B', 'production of bacteria; electrical responses', false, 2), ('C', 'immunological responses; ingestion of bacteria', false, 3), ('D', 'ingestion of bacteria; immunological responses', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'How much blood is present in an average adult?', null, 'An average adult has about 5-6 litres of blood.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biomedical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biomedical Engineering): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Biomedical Engineering", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'biomedical-engineering'), null)
  returning id
)
insert into me_q select 'M21', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M21' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '2 - 3 L', false, 1), ('B', '5 - 6 L', true, 2), ('C', '10 - 12 L', false, 3), ('D', '20 - 25 L', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Where are potentials picked up by patient electrodes taken to?', null, 'Signals from the patient electrodes pass to the lead selector switch, then the preamplifier.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biomedical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biomedical Engineering): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Biomedical Engineering", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'biomedical-engineering'), null)
  returning id
)
insert into me_q select 'M22', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M22' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Instrumentational Amplifier', false, 1), ('B', 'Preamp', false, 2), ('C', 'Power Amplifier', false, 3), ('D', 'Lead Selector switch', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M22';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is used as a photodetector in pulse oximetry?', null, 'Pulse oximeters use a photodiode as the light detector.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biomedical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biomedical Engineering): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Biomedical Engineering", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'biomedical-engineering'), null)
  returning id
)
insert into me_q select 'M23', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M23' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Photographic plates', false, 1), ('B', 'Photodiode', true, 2), ('C', 'Solar cell', false, 3), ('D', 'Phototransistor', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M23';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Speech audiometry normally allows measurements to be made within the frequency range of_______________.', null, 'Speech audiometry uses the speech frequency range of about 300-3000 Hz.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biomedical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biomedical Engineering): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Biomedical Engineering", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'biomedical-engineering'), null)
  returning id
)
insert into me_q select 'M24', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M24' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '30 - 300 Hz', false, 1), ('B', '3 - 30K Hz', false, 2), ('C', '300 - 3000 Hz', true, 3), ('D', '300 - 3000 KHz', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M24';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'From the options given below, select the one that best describes: Transcutaneous.', null, 'Transcutaneous means through the skin.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biomedical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biomedical Engineering): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Biomedical Engineering", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'biomedical-engineering'), null)
  returning id
)
insert into me_q select 'M26', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M26' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'passing to the heart.', false, 1), ('B', 'passing to the skin.', true, 2), ('C', 'passing to the bones.', false, 3), ('D', 'passing to the lungs.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M26';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Explain three types of measurement of living body information. Name two devices used to measure the electrical impulses of the human body. (3+2 marks)', 'Measurements of the living body can be grouped by what is measured:
1. Bioelectric (biopotential) measurements - the electrical activity of the heart, brain, muscles and nerves, picked up by surface or needle electrodes (ECG, EEG, EMG).
2. Physical (mechanical, thermal, acoustic) measurements - blood pressure, blood flow, respiratory volumes, body temperature, heart and breath sounds, using transducers such as strain gauges, thermistors and microphones.
3. Chemical and biochemical measurements - concentration of blood gases (O2, CO2), pH, glucose, electrolytes and enzymes, using electrodes, biosensors, photometers and analysers.
(Measurements can also be described as invasive, minimally invasive or non-invasive according to how the body is entered.)
Devices that measure the electrical impulses of the body: the electrocardiograph (ECG) for the heart and the electroencephalograph (EEG) for the brain; also the electromyograph (EMG) for muscles.', null, '[{"point": "Three types of measurement explained, 1 mark each (e.g. bioelectric signals; physical/ mechanical quantities such as pressure, flow, volume, temperature, sound; chemical/ biochemical quantities such as blood gases, pH, glucose, electrolytes - or an equivalent valid classification such as invasive, minimally invasive and non-invasive)", "marks": 3}, {"point": "Two devices for the electrical impulses of the body, 1 mark each (ECG - heart; EEG - brain; EMG - muscles; also ERG/ EOG)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biomedical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biomedical Engineering): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Biomedical Engineering", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'biomedical-engineering'), null)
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
  values ('ME', 'short_answer', 'What are the two types of nebulizer? Explain with a diagram the working principle of an ultrasound nebulizer. (1+4 marks)', 'Two types of nebulizer: (1) the jet (pneumatic) nebulizer, which uses compressed air or oxygen forced through a narrow nozzle to break the liquid into a mist; (2) the ultrasonic nebulizer.
Working principle of the ultrasonic nebulizer: an electronic oscillator drives a piezoelectric crystal (transducer) at a high frequency, typically 1-3 MHz. The crystal vibrates and sends ultrasonic waves through a water couplant in the chamber to the medication cup above it. The vibrations form standing waves and a small fountain of liquid at the surface; at the peak the liquid breaks into droplets of about 1-5 micrometres (cavitation and capillary waves). A small fan or the patient''s inhalation carries the fine mist along tubing to the mask or mouthpiece, so that the medicine reaches the lower airways. No compressed gas is needed and the unit is quiet.
Diagram: a box with the power supply and oscillator at the bottom, the piezoelectric crystal in the water chamber, the medication cup floating on or above it, the fan and air inlet, and the outlet tube to the patient - all labelled.', null, '[{"point": "Two types: jet (pneumatic/ compressor) nebulizer and ultrasonic nebulizer (a mesh nebulizer is also acceptable)", "marks": 1}, {"point": "Working principle of the ultrasonic nebulizer: piezoelectric crystal driven at high frequency (about 1-3 MHz) by an oscillator, vibration transmitted through the water couplant to the medication cup, cavitation/ fountain breaks the liquid into a fine mist (1-5 micrometre droplets), a fan/ airflow carries the aerosol to the mask or mouthpiece", "marks": 3}, {"point": "Neat labelled diagram: power supply and oscillator, piezoelectric transducer, couplant water, medication chamber, fan/ air inlet, aerosol outlet to patient", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biomedical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biomedical Engineering): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Biomedical Engineering", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'biomedical-engineering'), null)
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
  values ('ME', 'short_answer', 'Name the kind of energy that each of the following devices produces. Answer all parts.

a) Defibrillator (1 mark)', 'a) Defibrillator - electrical energy: the energy stored in a capacitor is delivered through paddles as a brief electric shock (up to about 360 J).', null, '[{"point": "Defibrillator: electrical energy (a controlled electric shock, in joules, from a charged capacitor)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biomedical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biomedical Engineering): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Biomedical Engineering", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-biomed2019-s3', 1, null, null, (select id from public.specialisations where code = 'biomedical-engineering'), null)
  returning id
)
insert into me_q select 'S3a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'S3a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S3a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Name the kind of energy that each of the following devices produces. Answer all parts.

b) Infant incubator (1 mark)', 'b) Infant incubator - heat (thermal) energy from a heater, with fan circulation, to keep the baby warm.', null, '[{"point": "Infant incubator: heat (thermal) energy", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biomedical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biomedical Engineering): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Biomedical Engineering", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-biomed2019-s3', 2, null, null, (select id from public.specialisations where code = 'biomedical-engineering'), null)
  returning id
)
insert into me_q select 'S3b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'S3b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S3b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Name the kind of energy that each of the following devices produces. Answer all parts.

c) Ultrasound machine (1 mark)', 'c) Ultrasound machine - ultrasonic energy: high-frequency (MHz) mechanical sound waves from a piezoelectric transducer.', null, '[{"point": "Ultrasound machine: ultrasonic (mechanical sound wave) energy", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biomedical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biomedical Engineering): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Biomedical Engineering", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-biomed2019-s3', 3, null, null, (select id from public.specialisations where code = 'biomedical-engineering'), null)
  returning id
)
insert into me_q select 'S3c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'S3c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S3c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Name the kind of energy that each of the following devices produces. Answer all parts.

d) X-ray apparatus (1 mark)', 'd) X-ray apparatus - electromagnetic (ionising radiation) energy, X-rays produced when fast electrons hit the anode target.', null, '[{"point": "X-ray apparatus: electromagnetic radiation (ionising X-rays)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biomedical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biomedical Engineering): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Biomedical Engineering", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-biomed2019-s3', 4, null, null, (select id from public.specialisations where code = 'biomedical-engineering'), null)
  returning id
)
insert into me_q select 'S3d', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'S3d' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S3d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Name the kind of energy that each of the following devices produces. Answer all parts.

e) Lung ventilator (1 mark)', 'e) Lung ventilator - mechanical (pneumatic) energy: it moves gas into the lungs by pressure and flow.', null, '[{"point": "Lung ventilator: mechanical (pneumatic) energy - pressure and flow of gas", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biomedical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biomedical Engineering): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Biomedical Engineering", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-biomed2019-s3', 5, null, null, (select id from public.specialisations where code = 'biomedical-engineering'), null)
  returning id
)
insert into me_q select 'S3e', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'S3e' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S3e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Name the types of ECG recordings. How do you correct drift noise in an ECG machine? (2+3 marks)', 'Types of ECG recording: the resting 12-lead ECG; ambulatory (Holter) monitoring over 24-48 hours; exercise (stress) ECG on a treadmill or bicycle; event recorders and telemetry; a long rhythm strip; also signal-averaged ECG.
Drift noise (baseline wander) is a slow change in the ECG baseline. It is caused by electrode polarisation (the half-cell potential changing with time), poor skin-electrode contact, sweating, breathing and body movement, and temperature changes.
Correction: prepare the skin (clean, dry, light abrasion) and use good Ag/AgCl electrodes with fresh gel, all of the same type; fix the electrodes and cables firmly and keep the patient relaxed and still; use the machine''s high-pass filter or AC coupling (cut-off about 0.05-0.5 Hz) to remove the slow component without distorting the ST segment; use digital baseline-restoration filters, and let the amplifier settle after the electrodes are connected.', null, '[{"point": "Types of ECG recording (any valid, e.g. resting 12-lead ECG, ambulatory (Holter) ECG, exercise (stress) ECG, event recorder/ telemetry, rhythm strip, signal-averaged ECG)", "marks": 2}, {"point": "Causes of drift: electrode polarisation/ half-cell potential, poor skin contact, breathing and body movement, temperature", "marks": 1}, {"point": "Correction: skin preparation and good Ag/AgCl electrodes with gel, secure leads and a still patient, AC coupling/ high-pass filter (about 0.05-0.5 Hz) or digital baseline restoration, adequate warm-up", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biomedical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biomedical Engineering): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Biomedical Engineering", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'biomedical-engineering'), null)
  returning id
)
insert into me_q select 'S4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'S4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I
The ECG machine in Damphu hospital keeps breaking down. You as a biomedical engineer are assigned to investigate the cause of the problem and help the clinical staff in properly using the machine. Upon inspecting, you found that the main cause of frequent breakdown is due to mishandling by clinical staff. Train the biomedical technicians to reduce breakdown of the ECG machine and train both clinicians and BMED staff on proper handling of the machine.

Question 1. Explain the normal ECG waveform with a diagram. Tabulate the frequency range, duration and amplitude of a normal ECG bioelectric signal. (14 marks)', 'Diagram: one cardiac cycle drawn on a time axis (1 mm = 0.04 s, 1 mV = 10 mm) with the isoelectric baseline and the waves P, Q, R, S, T and (sometimes) U labelled, and the PR interval, QRS complex, ST segment and QT interval marked.
Explanation: the P wave is the depolarisation (activation) of the atria; the QRS complex is the depolarisation of the ventricles (atrial repolarisation is hidden in it); the ST segment is the plateau when the ventricles are fully depolarised; the T wave is ventricular repolarisation; the U wave (not always seen) follows repolarisation of the Purkinje fibres.
Typical values of a normal ECG:
- Frequency content of the signal: about 0.05-100 Hz (diagnostic quality); heart rate 60-100 beats per minute.
- P wave: duration 0.08-0.11 s, amplitude up to about 0.25 mV.
- PR interval: 0.12-0.20 s.
- QRS complex: duration 0.06-0.10 s, amplitude about 1 mV (R wave about 1-1.5 mV).
- ST segment: about 0.08-0.12 s, on the baseline.
- T wave: duration about 0.16 s, amplitude about 0.1-0.5 mV.
- QT interval: about 0.35-0.44 s.
(Textbook values differ slightly.)', null, '[{"point": "Labelled diagram of one cardiac cycle: P, Q, R, S, T (and U) waves, PR, QRS, ST, QT intervals, baseline", "marks": 4}, {"point": "Explanation of each wave: P atrial depolarisation, QRS ventricular depolarisation (atrial repolarisation hidden), T ventricular repolarisation", "marks": 4}, {"point": "Table with typical values: frequency range about 0.05-100 Hz (heart rate 60-100 per min); P 0.08-0.11 s, about 0.25 mV; PR interval 0.12-0.20 s; QRS 0.06-0.10 s, about 1 mV (up to 1.5 mV); T about 0.16 s, 0.1-0.5 mV; QT 0.35-0.44 s", "marks": 6}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biomedical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 14,
    1512, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show.", "Paper''s Q9 (why electrode paste is used) repeats a live question and is not loaded; Q1 re-marked to 14 and Q2, 3, 5, 6, 7, 8, 10, 11 grouped."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biomedical Engineering): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Biomedical Engineering", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-biomed2019-case1', 1, null, null, (select id from public.specialisations where code = 'biomedical-engineering'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 8.5, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 3.5, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I
The ECG machine in Damphu hospital keeps breaking down. You as a biomedical engineer are assigned to investigate the cause of the problem and help the clinical staff in properly using the machine. Upon inspecting, you found that the main cause of frequent breakdown is due to mishandling by clinical staff. Train the biomedical technicians to reduce breakdown of the ECG machine and train both clinicians and BMED staff on proper handling of the machine.

Question 4. How is the Einthoven triangle used in ECG measurement? Explain with a diagram. (20 marks)', 'The Einthoven triangle is an imaginary equilateral triangle formed by the lines joining the three standard limb electrode positions: the right arm (RA), the left arm (LA) and the left leg (LL). The heart is assumed to be at the centre, and the body is a volume conductor, so the electrical activity of the heart appears as a potential difference between these points.
Use in ECG measurement: the three sides of the triangle are the three standard bipolar limb leads. Lead I measures the potential difference between the left arm (positive) and the right arm (negative); Lead II between the left leg (positive) and the right arm (negative); Lead III between the left leg (positive) and the left arm (negative). The right leg electrode is the reference (ground) electrode and is used with the right-leg driven circuit to reduce noise. The electrical activity of the heart is a vector; each lead records the projection of this vector on one side of the triangle, so the three leads give three views of the same activity and allow the electrical axis of the heart to be calculated.
Einthoven''s law: at any instant Lead II = Lead I + Lead III (the potentials follow Kirchhoff''s law, if the polarities are as above). It is used as a check that the leads are connected correctly and to derive one lead from the other two. Augmented limb leads (aVR, aVL, aVF) use the same electrodes with a resistor network.
Diagram: draw an equilateral triangle with RA at the upper left, LA at the upper right and LL at the bottom; label the sides Lead I, II, III with + and - signs, put the heart (and its vector) in the middle and mark the RL reference electrode.', null, '[{"point": "Definition: imaginary equilateral triangle with the heart at its centre; vertices at the right arm (RA), left arm (LA) and left leg (LL); the body acts as a volume conductor", "marks": 5}, {"point": "Bipolar limb leads: Lead I (RA to LA), Lead II (RA to LL), Lead III (LA to LL), with polarity (positive at LA, LL, LL); right leg is the reference/ ground", "marks": 6}, {"point": "Einthoven''s law: Lead II = Lead I + Lead III (algebraic sum); use: electrodes placed on the limbs at the vertices, the heart''s electrical vector is projected on the three sides, so the cardiac axis can be found and the three views give a check", "marks": 5}, {"point": "Neat labelled diagram of the triangle with the electrodes, leads, polarities and the heart vector", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biomedical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show.", "Paper''s Q9 (why electrode paste is used) repeats a live question and is not loaded; Q1 re-marked to 14 and Q2, 3, 5, 6, 7, 8, 10, 11 grouped."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biomedical Engineering): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Biomedical Engineering", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-biomed2019-case1', 2, null, null, (select id from public.specialisations where code = 'biomedical-engineering'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 12.0, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.0, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.0, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I
The ECG machine in Damphu hospital keeps breaking down. You as a biomedical engineer are assigned to investigate the cause of the problem and help the clinical staff in properly using the machine. Upon inspecting, you found that the main cause of frequent breakdown is due to mishandling by clinical staff. Train the biomedical technicians to reduce breakdown of the ECG machine and train both clinicians and BMED staff on proper handling of the machine.

Question 2, 3, 5, 6, 7, 8, 10 and 11 (answer all parts). (i) List the important parts of an ECG recorder (2 marks). (ii) What are the different types of ECG lead configurations? (2 marks) (iii) What are the various sounds produced by the heart? (2 marks) (iv) Name the parts of the heart conduction system. (2 marks) (v) What is the colour coding of ECG leads? (2 marks) (vi) Mention four types of leakage current of an ECG machine. (2 marks) (vii) What are the different types of surface electrodes? (2 marks) (viii) What are the requirements of a physiological signal amplifier or biomedical pre-amplifier used in an ECG machine? (2 marks) (16 marks)', '(i) Parts of an ECG recorder: patient electrodes and lead wires (patient cable); lead selector switch; calibration signal (1 mV); pre-amplifier (differential input stage with protection); main (driver) amplifier with filters; the recording system - thermal writer/ printer or display; paper drive; power supply with isolation; control keys.
(ii) Lead configurations: bipolar standard limb leads (I, II, III); unipolar augmented limb leads (aVR, aVL, aVF); unipolar chest (precordial) leads V1-V6; together the 12-lead ECG.
(iii) Heart sounds: S1 (''lub'') from closure of the mitral and tricuspid valves; S2 (''dub'') from closure of the aortic and pulmonary valves; S3 from rapid ventricular filling (normal in the young) and S4 from atrial contraction (usually abnormal); murmurs from turbulent flow.
(iv) Conduction system: sinoatrial (SA) node, internodal pathways, atrioventricular (AV) node, bundle of His, right and left bundle branches, and Purkinje fibres.
(v) Colour coding (AHA): right arm white, left arm black, right leg green, left leg red, chest leads brown. (IEC: right arm red, left arm yellow, left leg green, right leg black, chest leads white or coloured.)
(vi) Leakage currents (IEC 60601): earth leakage current, enclosure (touch) leakage current, patient leakage current and patient auxiliary leakage current.
(vii) Surface electrodes: metal plate (limb) electrodes, suction-cup chest electrodes, disposable adhesive Ag/AgCl pre-gelled electrodes, floating electrodes, and flexible (carbon-rubber) electrodes.
(viii) Pre-amplifier requirements: very high input impedance (megohms) to avoid loading the source; high common-mode rejection ratio (above about 80-100 dB) to reject mains interference; high gain (about 1000) and low noise and drift; a bandwidth of about 0.05-100 Hz; electrical safety (isolation, low leakage current) and protection from defibrillation pulses.', null, '[{"point": "(i) Electrodes/ lead wires (patient cable), lead selector, calibration signal, pre-amplifier, main/ driver amplifier with filters, recorder/ writing system (thermal printer or display), paper drive, power supply (isolation), controls", "marks": 2}, {"point": "(ii) Bipolar limb leads I, II, III; unipolar augmented limb leads aVR, aVL, aVF; unipolar chest (precordial) leads V1-V6 (12-lead ECG)", "marks": 2}, {"point": "(iii) First heart sound S1 (''lub'', closure of mitral and tricuspid valves); second S2 (''dub'', closure of aortic and pulmonary valves); third S3 (rapid ventricular filling) and fourth S4 (atrial contraction); murmurs", "marks": 2}, {"point": "(iv) SA node, internodal pathways, AV node, bundle of His, right and left bundle branches, Purkinje fibres", "marks": 2}, {"point": "(v) AHA: RA white, LA black, RL green, LL red, chest brown; IEC: RA red, LA yellow, LL green, RL black, chest white (C1-C6 coloured)", "marks": 2}, {"point": "(vi) Earth leakage, enclosure (touch) leakage, patient leakage, patient auxiliary leakage current", "marks": 2}, {"point": "(vii) Metal plate (limb) electrodes, suction (chest) electrodes, disposable adhesive pre-gelled Ag/AgCl electrodes, floating electrodes, flexible/ carbon electrodes", "marks": 2}, {"point": "(viii) High input impedance, high CMRR (above 80-100 dB), high gain (about 1000), low noise and drift, suitable bandwidth (0.05-100 Hz), patient protection (isolation, low leakage, defibrillator protection)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biomedical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 16,
    1728, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show.", "Paper''s Q9 (why electrode paste is used) repeats a live question and is not loaded; Q1 re-marked to 14 and Q2, 3, 5, 6, 7, 8, 10, 11 grouped."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biomedical Engineering): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Biomedical Engineering", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-biomed2019-case1', 3, null, null, (select id from public.specialisations where code = 'biomedical-engineering'), null)
  returning id
)
insert into me_q select 'C1Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C1Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.5, 1 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.5, 3 from me_q where key = 'C1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II
You have been assigned to one of the district hospitals for setting up an x-ray unit at the hospital. The management has requested you to support the various activities pertaining to setting up the x-ray machine and your technical advice is critical in successfully completing the work. The hospital has asked you to work with doctors, technicians and the management and provide your inputs wherever necessary.

Question 1. (i) What is radiology? (3 marks) (ii) What is the medical term used for X-ray imaging after injection of contrast into the bile ducts? (2 marks) (5 marks)', '(i) Radiology is the branch of medicine that uses medical imaging - X-rays (radiography, fluoroscopy, CT), ultrasound, MRI and nuclear medicine - to diagnose disease and guide treatment (interventional radiology). It is carried out by radiologists, radiographers and technologists with the support of biomedical engineers who maintain the equipment.
(ii) X-ray imaging after the injection of contrast medium into the bile ducts is called cholangiography (for example operative or T-tube cholangiography, percutaneous transhepatic cholangiography, or ERCP).', null, '[{"point": "(i) Radiology: the branch of medicine that uses imaging (X-ray, CT, MRI, ultrasound, nuclear medicine) to diagnose and treat disease; radiologists/ radiographers", "marks": 3}, {"point": "(ii) Cholangiography (e.g. operative, T-tube, percutaneous transhepatic or ERCP cholangiography)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biomedical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biomedical Engineering): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Biomedical Engineering", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-biomed2019-case2', 1, null, null, (select id from public.specialisations where code = 'biomedical-engineering'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II
You have been assigned to one of the district hospitals for setting up an x-ray unit at the hospital. The management has requested you to support the various activities pertaining to setting up the x-ray machine and your technical advice is critical in successfully completing the work. The hospital has asked you to work with doctors, technicians and the management and provide your inputs wherever necessary.

Question 2. Explain in detail the step-by-step procedure for installing the X-ray machine at the hospital and your role in doing so. (10 marks)', 'Steps: 1. Site planning - agree the room with the radiologist, management and engineers: room large enough for the unit (usually at least about 4 m x 5 m), shielding of walls, door and observation window with lead or barium plaster (thickness decided by workload), a protected control area, entrance warning light and signs, and approval of the plan by the national radiation protection authority.
2. Services - a dedicated power supply of adequate rating with a voltage stabiliser and proper cables, a good earthing system (low resistance, as required by the manufacturer), lighting, ventilation or air conditioning.
3. Receiving - check the delivered items against the packing list and for transport damage, keep the manuals and warranty documents.
4. Installation - fix the tube stand/ ceiling suspension, table and bucky, mount the tube and collimator, install the generator and control console, connect the high-voltage and control cables, and connect the interlocks and earth.
5. Testing and calibration - power-up checks; test kVp, mA and exposure time accuracy; check beam alignment and collimator, half-value layer and tube leakage; do a radiation survey around the room and check the shielding; trial exposures with phantoms; acceptance testing together with the supplier.
6. Licensing, training and handover - register or licence the machine with the regulator, train the radiographers in operation and radiation protection, issue personal dosimeters, and hand over with a maintenance schedule.
My role: write the technical specification and site requirements, coordinate between the doctors, architect, electrician and supplier, supervise the installation and the tests, record everything, train users and give safety advice, and set up the inventory and maintenance plan.', null, '[{"point": "Site planning: room size, shielding (lead-lined walls/ door/ window or barium plaster), layout of the X-ray room, control area and dark room/ processing, warning signs; regulator approval", "marks": 2}, {"point": "Services: dedicated power supply with stabiliser/ proper cable size, earthing (low resistance), lighting, air conditioning/ ventilation", "marks": 2}, {"point": "Receiving and installation: check against the packing list, unpack and inspect, assemble the tube stand, table, tube, generator and console, cabling and connections, safety interlocks", "marks": 2}, {"point": "Testing and calibration: kVp, mA, timer accuracy, beam alignment and collimation, half-value layer, radiation leakage; radiation survey; acceptance tests with the supplier; trial exposures", "marks": 2}, {"point": "My role: prepare specifications and site requirements, coordinate with architect/ electrician/ supplier, supervise, document, train users and give radiation safety advice, handover and maintenance plan", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biomedical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biomedical Engineering): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Biomedical Engineering", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-biomed2019-case2', 2, null, null, (select id from public.specialisations where code = 'biomedical-engineering'), null)
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II
You have been assigned to one of the district hospitals for setting up an x-ray unit at the hospital. The management has requested you to support the various activities pertaining to setting up the x-ray machine and your technical advice is critical in successfully completing the work. The hospital has asked you to work with doctors, technicians and the management and provide your inputs wherever necessary.

Question 3. Define the following terms used in the radiology department: (i) CT; (ii) digital subtraction angiography; (iii) contrast studies; (iv) brachytherapy; (v) fluoroscopy. (10 marks)', '(i) CT (computed tomography) - a technique in which a rotating X-ray tube and detectors measure the transmission of X-rays through the body from many angles, and a computer reconstructs cross-sectional (slice) images.
(ii) Digital subtraction angiography - an imaging technique for blood vessels in which a "mask" image taken before the contrast is subtracted digitally from the images taken after injecting contrast, so that bones and soft tissue disappear and only the vessels remain.
(iii) Contrast studies - radiographic examinations in which a contrast medium (barium for the gut, iodine compounds for vessels, kidneys and bile ducts, or air) is given to make organs, vessels or cavities visible.
(iv) Brachytherapy - radiation treatment in which a sealed radioactive source (e.g. iridium-192, caesium-137) is placed inside or close to the tumour, giving a high dose locally and sparing surrounding tissue.
(v) Fluoroscopy - X-ray imaging that shows moving structures in real time on a monitor (using an image intensifier or flat-panel detector), used in barium studies, angiography and surgery.', null, '[{"point": "(i) CT: computed tomography - cross-sectional images made from X-ray transmission measured from many angles and reconstructed by computer", "marks": 2}, {"point": "(ii) DSA: fluoroscopic angiography in which a pre-contrast (mask) image is subtracted from images taken with contrast, leaving only the blood vessels", "marks": 2}, {"point": "(iii) Contrast studies: X-ray examinations using a contrast medium (barium, iodine compounds, air) to outline organs, vessels or cavities", "marks": 2}, {"point": "(iv) Brachytherapy: radiotherapy with a sealed radioactive source placed inside or next to the tumour", "marks": 2}, {"point": "(v) Fluoroscopy: real-time (moving) X-ray imaging on a monitor using an image intensifier or flat panel detector", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biomedical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biomedical Engineering): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Biomedical Engineering", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-biomed2019-case2', 3, null, null, (select id from public.specialisations where code = 'biomedical-engineering'), null)
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II
You have been assigned to one of the district hospitals for setting up an x-ray unit at the hospital. The management has requested you to support the various activities pertaining to setting up the x-ray machine and your technical advice is critical in successfully completing the work. The hospital has asked you to work with doctors, technicians and the management and provide your inputs wherever necessary.

Question 4. Draw a block diagram of an X-ray unit. Explain the essential components of an X-ray unit. (20 marks)', 'Block diagram (mains to image): mains supply -> autotransformer with kV selector -> high-voltage step-up transformer -> rectifier -> X-ray tube (anode and cathode); a separate filament circuit (filament transformer with mA control) heats the cathode; the timer and exposure switch (hand switch on the control console) switch the high voltage on for the set time; the beam passes through the filter and collimator to the patient, then the grid and the film cassette (bucky) or digital detector.
Components:
1. X-ray tube: a vacuum glass (or metal) tube with a cathode - a tungsten filament in a focusing cup - and an anode with a tungsten target (stationary in small units, rotating in modern ones to spread heat). Electrons boiled off the heated filament are accelerated across the tube by the high voltage and strike the target; less than 1% of the energy becomes X-rays, the rest heat, so the tube is in an oil-filled lead-lined housing with cooling.
2. Autotransformer and kVp control: varies the primary voltage to select the tube voltage (kVp), which sets the penetration (quality) of the X-rays.
3. High-voltage transformer: steps the voltage up to about 40-150 kV; rectifiers (diodes) convert it to DC (full-wave) for the tube.
4. Filament transformer and mA control: sets the filament heating and so the tube current (mA), which sets the quantity of X-rays.
5. Timer and exposure switch: control the exposure time with safety interlocks.
6. Filter and collimator: the filter removes soft X-rays, the collimator (with light localiser) limits the beam size.
7. Grid and bucky: the anti-scatter grid improves contrast; the bucky holds the cassette or detector.
8. Table, tube stand and control console: for positioning and operating; the console is behind a lead screen to protect the operator.', null, '[{"point": "Block diagram: mains supply, autotransformer/ kVp selector, high-voltage step-up transformer, rectifier, X-ray tube, filament transformer/ mA control, timer/ exposure switch, control console", "marks": 6}, {"point": "Explanation of the tube: cathode filament, focusing cup, rotating or stationary anode (tungsten target), glass/ metal envelope in vacuum, oil-filled housing with cooling, window, filter and collimator", "marks": 5}, {"point": "Explanation of the electrical parts: autotransformer, step-up transformer (40-150 kV), filament transformer, rectifier (full-wave, converts to DC), timer, mA and kV controls, exposure switch and safety interlocks", "marks": 5}, {"point": "Other components: collimator, anti-scatter grid, bucky/ cassette or digital detector, table and tube stand, control panel, protective apron/ screens", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biomedical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biomedical Engineering): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Biomedical Engineering", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-biomed2019-case2', 4, null, null, (select id from public.specialisations where code = 'biomedical-engineering'), null)
  returning id
)
insert into me_q select 'C2Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C2Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 12.0, 1 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.0, 2 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.0, 3 from me_q where key = 'C2Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II
You have been assigned to one of the district hospitals for setting up an x-ray unit at the hospital. The management has requested you to support the various activities pertaining to setting up the x-ray machine and your technical advice is critical in successfully completing the work. The hospital has asked you to work with doctors, technicians and the management and provide your inputs wherever necessary.

Question 5. What is your role as a biomedical engineer after completion of the assigned work? (5 marks)', 'After completion I should: (1) complete the acceptance tests and keep the manuals, test reports and warranty papers; (2) set up quality assurance - regular calibration, performance and radiation-safety checks; (3) make a planned preventive maintenance schedule and arrange spare parts and a service contract; (4) train the radiographers and doctors in correct use and radiation protection and keep records in the inventory and logbook; (5) monitor performance and downtime, attend to breakdowns quickly, and plan for the life-cycle replacement of the machine.', null, '[{"point": "Acceptance tests and handover documents (manuals, warranty, test reports)", "marks": 1}, {"point": "Quality assurance and calibration, radiation safety checks", "marks": 1}, {"point": "Preventive and corrective maintenance plan, spare parts, service contract", "marks": 1}, {"point": "Training of users and records (inventory, logbook)", "marks": 1}, {"point": "Monitoring performance/ downtime, dosimetry follow-up and reporting, planning for replacement", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biomedical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biomedical Engineering): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Biomedical Engineering", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-biomed2019-case2', 5, null, null, (select id from public.specialisations where code = 'biomedical-engineering'), null)
  returning id
)
insert into me_q select 'C2Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C2Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The sinoatrial (SA) node, the natural pacemaker of the heart, is located in the wall of the', null, 'The SA node lies in the upper wall of the right atrium.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biomedical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biomedical Engineering): BCSE 2019, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'biomedical-engineering'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'right atrium', true, 1), ('B', 'right ventricle', false, 2), ('C', 'left atrium', false, 3), ('D', 'left ventricle', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which blood vessel carries deoxygenated blood from the heart to the lungs?', null, 'The pulmonary artery takes deoxygenated blood from the right ventricle to the lungs.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biomedical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biomedical Engineering): BCSE 2019, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'biomedical-engineering'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Vena cava', false, 1), ('B', 'Pulmonary vein', false, 2), ('C', 'Pulmonary artery', true, 3), ('D', 'Aorta', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In a normal ECG the P wave represents', null, 'The P wave is the depolarisation of the atria; QRS is ventricular depolarisation and the T wave is ventricular repolarisation.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biomedical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biomedical Engineering): BCSE 2019, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'biomedical-engineering'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'atrial repolarisation only', false, 1), ('B', 'atrial depolarisation', true, 2), ('C', 'ventricular repolarisation', false, 3), ('D', 'ventricular depolarisation', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In an X-ray tube the electrons are emitted by the', null, 'The heated cathode filament emits electrons by thermionic emission; they strike the anode target.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biomedical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biomedical Engineering): BCSE 2019, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'biomedical-engineering'), null)
  returning id
)
insert into me_q select 'N4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'glass envelope', false, 1), ('B', 'collimator', false, 2), ('C', 'target (anode)', false, 3), ('D', 'heated filament (cathode)', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A standard steam autoclave cycle for wrapped instruments operates at about', null, 'Gravity-displacement steam sterilisation is normally 121 °C at about 15 psi (103 kPa) for 15-30 min.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biomedical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biomedical Engineering): BCSE 2019, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'biomedical-engineering'), null)
  returning id
)
insert into me_q select 'N5', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '60 °C and 1 psi for 5 minutes', false, 1), ('B', '80 °C and 5 psi for 2 minutes', false, 2), ('C', '200 °C and 50 psi for 1 minute', false, 3), ('D', '121 °C and 15 psi for 15-30 minutes', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The normal blood pressure of a healthy adult is about', null, '120 mmHg systolic and 80 mmHg diastolic is taken as normal.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biomedical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biomedical Engineering): BCSE 2019, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'biomedical-engineering'), null)
  returning id
)
insert into me_q select 'N6', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '80/40 mmHg', false, 1), ('B', '120/80 mmHg', true, 2), ('C', '200/120 mmHg', false, 3), ('D', '60/20 mmHg', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The normal oxygen saturation (SpO2) of a healthy person breathing room air is', null, 'Healthy people have SpO2 of about 95-100%.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biomedical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biomedical Engineering): BCSE 2019, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'biomedical-engineering'), null)
  returning id
)
insert into me_q select 'N7', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '100-120%', false, 1), ('B', '50-60%', false, 2), ('C', '70-75%', false, 3), ('D', '95-100%', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A thermistor is a resistor whose resistance changes mainly with', null, 'A thermistor is a temperature-sensitive resistor (NTC types decrease in resistance as temperature rises).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biomedical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biomedical Engineering): BCSE 2019, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'biomedical-engineering'), null)
  returning id
)
insert into me_q select 'N8', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'pressure only', false, 1), ('B', 'light', false, 2), ('C', 'temperature', true, 3), ('D', 'magnetic field', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The normal respiratory rate of a resting adult is about', null, 'A resting adult breathes about 12-20 times a minute.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biomedical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biomedical Engineering): BCSE 2019, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'biomedical-engineering'), null)
  returning id
)
insert into me_q select 'N9', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '12-20 breaths per minute', true, 1), ('B', '2-5 breaths per minute', false, 2), ('C', '80-100 breaths per minute', false, 3), ('D', '40-60 breaths per minute', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following imaging methods does NOT use ionising radiation?', null, 'MRI uses a strong magnetic field and radio waves; X-ray, CT and PET use ionising radiation.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biomedical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biomedical Engineering): BCSE 2019, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'biomedical-engineering'), null)
  returning id
)
insert into me_q select 'N10', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Magnetic resonance imaging', true, 1), ('B', 'X-ray radiography', false, 2), ('C', 'PET scanning', false, 3), ('D', 'Computed tomography', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The normal resting heart rate of an adult is about', null, 'The normal adult resting heart rate is 60-100 beats per minute.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biomedical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biomedical Engineering): BCSE 2019, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'biomedical-engineering'), null)
  returning id
)
insert into me_q select 'N11', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '120-160 beats per minute', false, 1), ('B', '20-30 beats per minute', false, 2), ('C', '60-100 beats per minute', true, 3), ('D', '200-220 beats per minute', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N11';
commit;
