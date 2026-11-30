-- ME Paper III (Technical, Radiology): BCSE 2021, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'radiology', 'Radiology' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'radiology') is null then raise exception 'unknown specialisation radiology'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In high KV radiography', null, 'High-kV technique uses a much lower mAs, so the heat produced in the tube (about kV x mAs) is less; skin dose falls, subject contrast is lower and relatively more scatter is produced.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'radiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Radiology): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Radiology", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'radiology'), null)
  returning id
)
insert into me_q select 'M2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'subject contrast is high.', false, 1), ('B', 'tube heat loading is less.', true, 2), ('C', 'skin dose is increased.', false, 3), ('D', 'amount of scattered radiation is relatively low.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The quality of an X-ray beam is', null, 'Beam quality (penetrating power, mean energy) depends on the kVp (and filtration); mAs changes only the quantity.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'radiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Radiology): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Radiology", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'radiology'), null)
  returning id
)
insert into me_q select 'M4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'controlled solely by the target material.', false, 1), ('B', 'dependent of the kVp setting.', true, 2), ('C', 'unaffected by the presence of characteristic X-rays.', false, 3), ('D', 'affected by the mAs setting.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In the Compton effect', null, 'Compton scattering is an interaction between a photon and a loosely bound (effectively free) outer-shell electron; it is almost independent of atomic number and the scattered photon has less energy.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'radiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Radiology): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Radiology", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'radiology'), null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'there is interaction between a photon & a free electron.', true, 1), ('B', 'it produces photoelectrons.', false, 2), ('C', 'the incident photon has the same energy as the scattered photon.', false, 3), ('D', 'it is dependent on the atomic number of the material.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The patient dose is reduced by', null, 'Compression in mammography reduces breast thickness, so less radiation is needed; grids, low kV and a short focus-skin distance all increase patient dose.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'radiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Radiology): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Radiology", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'radiology'), null)
  returning id
)
insert into me_q select 'M7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'a short focus to skin distance.', false, 1), ('B', 'usage of low voltages.', false, 2), ('C', 'using a compression paddle in mammography.', true, 3), ('D', 'usage of grids.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Acoustic impedance in tissue', null, 'Acoustic impedance Z = density x speed of sound, so it is related to propagation speed; it does not depend on frequency and is measured in rayls, not Hz.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'radiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Radiology): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Radiology", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'radiology'), null)
  returning id
)
insert into me_q select 'M12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M12' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'is measured in Hz.', false, 1), ('B', 'is independent of tissue density.', false, 2), ('C', 'depends on ultrasound frequency.', false, 3), ('D', 'is related to propagation of speed.', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In diagnostic ultrasound', null, 'Refraction is the change in direction of the beam as it crosses an interface between media with different sound speeds; diagnostic frequencies are 2-15 MHz, and partial reflection at interfaces is what forms the image.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'radiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Radiology): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Radiology", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'radiology'), null)
  returning id
)
insert into me_q select 'M14', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M14' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'dispersion is the loss of low frequencies in the sound beam.', false, 1), ('B', 'refraction is the change of beam direction when passing between different media.', true, 2), ('C', 'the frequency of the beam is between 15,000 to 20,000 Hz.', false, 3), ('D', 'partial reflection at interfaces reduces the image quality.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Spiral CT depends on', null, 'Slip rings let the tube and detectors rotate continuously while the table moves, which makes spiral (helical) scanning possible.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'radiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Radiology): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Radiology", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'radiology'), null)
  returning id
)
insert into me_q select 'M18', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M18' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'slip ring technology.', true, 1), ('B', 'a 360 degree detector ring.', false, 2), ('C', 'wide beam collimation.', false, 3), ('D', 'pulsed low-frequency power supply.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Patient CT dose', null, 'For fixed kV, pitch and slice settings, CT dose is directly proportional to the mAs; spiral studies with pitch > 1 can give less dose than sequential scans.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'radiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Radiology): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Radiology", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'radiology'), null)
  returning id
)
insert into me_q select 'M19', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M19' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'is the sum of the individual slice doses.', false, 1), ('B', 'spiral studies always give more dose than sequential studies.', false, 2), ('C', 'is proportional to mAs.', true, 3), ('D', 'fast scan time increases the dose.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Spatial resolution in CT is improved by', null, 'Smaller pixels (smaller field of view or larger matrix) improve spatial resolution; decreasing the matrix size or using thicker slices worsens it (of the filters, only a sharp reconstruction kernel would help).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'radiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Radiology): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Radiology", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'radiology'), null)
  returning id
)
insert into me_q select 'M20', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M20' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'increasing the slice thickness.', false, 1), ('B', 'decreasing pixel size.', true, 2), ('C', 'decreasing the matrix size.', false, 3), ('D', 'use of a filter.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M20';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The T1 relaxation value', null, 'T1 (spin-lattice) relaxation is the return of longitudinal magnetisation by exchange of energy between the spins and the surrounding lattice; water has a long T1 and fat a short T1.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'radiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Radiology): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Radiology", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'radiology'), null)
  returning id
)
insert into me_q select 'M21', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M21' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'is short for simple compound like water.', false, 1), ('B', 'depends on the exchange of energy between adjacent spins.', false, 2), ('C', 'depends on exchange of energy between spins and the material lattice.', true, 3), ('D', 'is long for more complex like fat.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'With regard to MRI artifacts', null, 'Aliasing (wrap-around) occurs when anatomy outside the field of view is mapped back into the image; chemical shift is seen in the frequency-encoding direction and is reduced by a wider bandwidth.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'radiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Radiology): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Radiology", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'radiology'), null)
  returning id
)
insert into me_q select 'M23', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M23' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'the aliasing artefacts can be generated from anatomy outside the field of view.', true, 1), ('B', 'the chemical shift artefacts are observed in the phase encoding direction.', false, 2), ('C', 'the chemical shift artifacts can be reduced using smallest possible field of view.', false, 3), ('D', 'the artifacts from ferromagnetic objects are reduced by reducing the bandwidth.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M23';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'All of the following statements regarding TLD is correct, EXCEPT', null, 'TLDs are read out by HEATING the crystal (thermoluminescence), not by ultraviolet light; they store their reading for a long time and are used as personal and area monitors.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'radiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Radiology): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Radiology", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'radiology'), null)
  returning id
)
insert into me_q select 'M25', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M25' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Hold their exposure information for a long time.', false, 1), ('B', 'Can be used as high sensitivity room monitors.', false, 2), ('C', 'Can be used as personal monitors.', false, 3), ('D', 'Require ultraviolet radiation for read out.', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M25';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The correct statement regarding effective doses for the following radiology imaging procedures is', null, 'A PA chest X-ray gives about 0.02 mSv; typical values are IVU about 2.5-3 mSv, CT abdomen about 8-10 mSv and barium enema about 7 mSv.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'radiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Radiology): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Radiology", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'radiology'), null)
  returning id
)
insert into me_q select 'M26', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M26' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'IVU-1 mSv', false, 1), ('B', 'CT abdomen-2 mSv', false, 2), ('C', 'Barium enema- 5 mSv', false, 3), ('D', 'CXR-0.02mSv', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M26';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In digital subtraction angiography', null, 'Conventional DSA uses an image intensifier-TV chain (now often flat-panel detectors); an analogue-to-digital converter digitises the signal and spatial resolution is only about 1-2 lp/mm.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'radiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Radiology): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Radiology", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'radiology'), null)
  returning id
)
insert into me_q select 'M28', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M28' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'image intensifiers are used to create the images.', true, 1), ('B', 'image archival on optical disc is impossible.', false, 2), ('C', 'spatial resolution is about 5 to 10 lines per mm.', false, 3), ('D', 'a digital-to-analog converter samples the video signal.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M28';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following statements is INCORRECT regarding radionuclide imaging?', null, 'Technetium-99m has a half-life of about 6 HOURS, not 6 minutes; the other statements are correct.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'radiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Radiology): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Radiology", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'radiology'), null)
  returning id
)
insert into me_q select 'M29', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M29' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Gamma rays are produced by radioactive decay.', false, 1), ('B', 'A gamma camera consists of large sodium iodide crystal.', false, 2), ('C', 'Technetium 99m has half-life of 6 minutes.', true, 3), ('D', 'The radionuclide most commonly used is Technetium-99m (99mTc).', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M29';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The suture that separates the parietal bones is called as', null, 'The sagittal suture lies in the midline between the two parietal bones; the coronal separates frontal and parietal, the lambdoid parietal and occipital.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'radiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Radiology): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Radiology", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'radiology'), null)
  returning id
)
insert into me_q select 'M30', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M30' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Metopic suture', false, 1), ('B', 'Lambdoid suture', false, 2), ('C', 'Coronal suture', false, 3), ('D', 'Sagittal suture', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M30';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Write short notes on CORADS and post COVID lung.', 'CO-RADS (COVID-19 Reporting and Data System) is a standardised scheme, proposed by the Dutch Radiological Society in 2020, for reporting the level of suspicion of COVID-19 lung involvement on non-contrast chest CT. It uses a 5-point scale with two extra categories:
CO-RADS 0 - scan not interpretable (incomplete or poor quality);
CO-RADS 1 - very low suspicion: normal CT or clearly non-infectious findings;
CO-RADS 2 - low: typical of another infection (e.g. bronchiolitis with tree-in-bud, lobar consolidation, cavitation);
CO-RADS 3 - equivocal: features compatible with COVID-19 but also with other diseases (e.g. diffuse or perihilar ground-glass, homogeneous consolidation);
CO-RADS 4 - high: features typical of COVID-19 but some overlap with other viral pneumonia or without the typical distribution;
CO-RADS 5 - very high: typical bilateral, multifocal, peripheral and posterior basal ground-glass opacities with or without consolidation, crazy paving, reverse halo sign, vascular thickening;
CO-RADS 6 - RT-PCR-proven COVID-19.
It improves consistency between radiologists, helps triage and isolation decisions and is usually reported with a CT severity score (extent of involvement in each lobe).
Post-COVID lung: after COVID-19 pneumonia (especially severe disease, ICU care or ventilation) some patients have persistent changes on HRCT: residual ground-glass opacities, reticulation, curvilinear subpleural and parenchymal bands, an organising pneumonia pattern, traction bronchiectasis and architectural distortion (fibrotic-like change; honeycombing is rare), mosaic attenuation and air-trapping on expiratory scans, and thrombo-embolic complications (pulmonary embolism, which needs CT pulmonary angiography). Most changes gradually improve over 3-12 months; HRCT (with prone and expiratory images) and lung function tests are used to follow patients with persistent breathlessness.', null, '[{"point": "CO-RADS: standardised CT reporting scheme (Dutch Radiological Society, 2020) for suspicion of COVID-19 lung involvement on non-contrast chest CT; categories 0 (not interpretable), 1 very low (normal/ non-infectious), 2 low (other infection), 3 equivocal, 4 high (typical features but some overlap), 5 very high (typical: bilateral, multifocal, peripheral/ posterior ground-glass opacities, crazy paving, consolidation, reverse halo), 6 PCR-proven; aids triage and communication", "marks": 3}, {"point": "Post-COVID lung: residual/ fibrotic changes after COVID pneumonia - persistent ground-glass, reticulation, parenchymal bands, traction bronchiectasis, organising pneumonia pattern, fibrosis (rarely honeycombing), also pulmonary embolism, air-trapping; HRCT (prone/ expiratory) for follow-up, most changes improve over months", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'radiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Radiology): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Radiology", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'radiology'), null)
  returning id
)
insert into me_q select 'S1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'S1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Classify arthritis. Give the radiological features of rheumatoid arthritis.', 'Classification of arthritis:
1. Inflammatory: rheumatoid arthritis; seronegative spondyloarthropathies (ankylosing spondylitis, psoriatic arthritis, reactive arthritis/ Reiter''s, enteropathic arthritis); juvenile idiopathic arthritis; connective tissue disease (SLE, scleroderma).
2. Degenerative: osteoarthritis (primary or secondary).
3. Crystal-induced: gout, calcium pyrophosphate deposition disease (pseudogout), hydroxyapatite deposition.
4. Infective: septic (pyogenic) arthritis, tuberculous arthritis.
5. Others: haemophilic arthropathy, neuropathic (Charcot) joint.
Radiological features of rheumatoid arthritis:
Distribution: bilateral and symmetrical, involving the small joints of the hands (MCP and PIP joints, sparing the DIP joints), wrists (early erosion of the ulnar styloid), feet (MTP joints, especially the 5th) and later large joints and the cervical spine.
Early plain-film signs: fusiform periarticular soft-tissue swelling, juxta-articular (periarticular) osteopenia, uniform (concentric) joint space narrowing, marginal erosions at the ''bare areas'' where synovium meets bone without cartilage cover, and subchondral cysts.
Late signs: severe erosions and joint destruction, subluxation and deformities - ulnar deviation at the MCP joints, swan-neck and boutonniere deformities, Z-deformity of the thumb - fibrous or bony ankylosis (especially carpal bones), atlanto-axial subluxation (atlanto-dens interval > 3 mm on flexion views) and protrusio acetabuli. There is characteristically no new bone formation (no osteophytes, no periostitis), unlike osteoarthritis and the seronegative arthritides.
Ultrasound and MRI show synovitis (thickened, hyperaemic synovium on power Doppler), joint effusions, tenosynovitis, bone marrow oedema and erosions earlier than X-rays.', null, '[{"point": "Classification: inflammatory (rheumatoid, seronegative spondyloarthropathies - ankylosing spondylitis, psoriatic, reactive, enteropathic; juvenile idiopathic), degenerative (osteoarthritis), crystal (gout, CPPD), infective (septic, tuberculous), others (haemophilic, neuropathic/ Charcot, SLE)", "marks": 2}, {"point": "RA X-ray: bilateral symmetrical involvement of small joints of hands (MCP, PIP), wrists (ulnar styloid), feet (MTP); soft-tissue swelling, periarticular osteopenia, uniform joint space narrowing, marginal erosions (bare areas), subchondral cysts", "marks": 2}, {"point": "Late/ other: deformities (ulnar deviation, swan-neck, boutonniere), subluxation, ankylosis (carpus), atlanto-axial subluxation (C1-C2 > 3 mm), protrusio acetabuli; no new bone formation; USG/ MRI show synovitis, effusion, early erosions, bone marrow oedema", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'radiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Radiology): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Radiology", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'radiology'), null)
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
  values ('ME', 'short_answer', 'What are the differential diagnosis of solitary pulmonary nodule? How will you evaluate solitary pulmonary nodule?', 'A solitary pulmonary nodule (SPN) is a single, round or oval opacity up to 3 cm in diameter, surrounded by lung tissue, with no associated collapse, pleural effusion or lymphadenopathy (lesions over 3 cm are ''masses'').
Differential diagnosis:
Malignant - primary bronchogenic carcinoma, solitary metastasis (e.g. kidney, colon, breast, sarcoma), carcinoid tumour, lymphoma.
Benign neoplasm - hamartoma (commonest benign), lipoma, fibroma.
Infective/ inflammatory - tuberculoma (important in Bhutan), fungal granuloma, round pneumonia, lung abscess, hydatid cyst, septic embolus.
Vascular - arteriovenous malformation, pulmonary infarct, haematoma.
Others - rheumatoid nodule, granulomatosis with polyangiitis, round atelectasis, bronchogenic cyst, mucoid impaction, sequestration.
Evaluation:
1. Clinical: age, smoking, previous malignancy, TB exposure and symptoms - these give the pre-test probability of cancer.
2. Old radiographs/ CT: a solid nodule unchanged for 2 years is almost always benign; growth (volume doubling time about 20-400 days) suggests malignancy.
3. CT chest (thin sections): size and volume; margins (smooth = more likely benign; lobulated, spiculated, corona radiata or pleural tail = malignant); calcification (central, diffuse, laminated or popcorn = benign; eccentric or stippled = indeterminate); fat density (-40 to -120 HU) = hamartoma; cavitation (thick irregular wall suggests carcinoma); density type (solid, part-solid, pure ground-glass - part-solid nodules carry the highest risk); air bronchogram; feeding vessel (AVM); contrast enhancement > 15-20 HU suggests malignancy.
4. Management by risk and size (Fleischner Society guidelines for incidental nodules; Lung-RADS for screening): small low-risk nodules - CT follow-up or none; solid nodules ≥ 8 mm - PET-CT (FDG uptake, SUV > 2.5 suggests malignancy, but TB also takes up FDG), CT-guided percutaneous biopsy or bronchoscopic biopsy (EBUS/ navigation), sputum for AFB where TB is possible, or surgical (VATS) excision for high-risk nodules.', null, '[{"point": "Definition: single round opacity ≤ 3 cm surrounded by lung, no atelectasis/ adenopathy; DD - malignant (bronchogenic carcinoma, metastasis, carcinoid), benign tumours (hamartoma), infection (tuberculoma, fungal granuloma, round pneumonia, abscess, hydatid), vascular (AVM, infarct), others (rheumatoid nodule, granulomatosis, round atelectasis, bronchogenic cyst, mucoid impaction)", "marks": 2}, {"point": "Evaluation: history and risk (age, smoking, prior cancer, TB), compare old films (stable 2 years solid = benign), CT features - size, margins (spiculated = malignant), calcification (central/ popcorn/ laminated/ diffuse = benign), fat (hamartoma), density (solid/ part-solid/ ground-glass), growth/ doubling time, enhancement", "marks": 2}, {"point": "Further: risk-based follow-up (Fleischner guidelines), PET-CT for solid nodules ≥ 8 mm, CT-guided biopsy or bronchoscopy, surgical excision", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'radiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Radiology): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Radiology", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'radiology'), null)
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
  values ('ME', 'short_answer', 'What are the causes of IUGR? How will you evaluate IUGR?', 'Intrauterine growth restriction (IUGR, fetal growth restriction) is failure of the fetus to reach its genetic growth potential, usually defined as an estimated fetal weight or abdominal circumference below the 10th centile for gestational age (severe below the 3rd centile) or a fall across centiles. Symmetrical IUGR (about 20-30%) starts early and affects all measurements (intrinsic fetal causes); asymmetrical IUGR is later, with a small abdomen and relative head sparing (placental insufficiency).
Causes:
Maternal - hypertension and pre-eclampsia, diabetes with vascular disease, chronic renal disease, autoimmune disease (SLE, antiphospholipid syndrome), severe anaemia, malnutrition and low pre-pregnancy weight, smoking, alcohol and drugs, chronic hypoxia (heart or lung disease, high altitude).
Placental/ cord - uteroplacental insufficiency, placental infarcts, abruption, placenta praevia, abnormal cord insertion, single umbilical artery.
Fetal - chromosomal abnormalities (trisomy 13, 18, 21), congenital malformations and syndromes, congenital infections (TORCH - toxoplasma, rubella, cytomegalovirus, herpes; malaria), multiple pregnancy.
Evaluation:
1. Confirm gestational age from the earliest scan (crown-rump length in the first trimester) - wrong dates are a common cause of ''small for dates''.
2. Ultrasound biometry - BPD, HC, AC and FL; estimated fetal weight (Hadlock) plotted on growth charts; serial scans every 2-3 weeks to assess growth velocity; HC/AC ratio (raised in asymmetrical IUGR) and FL/AC ratio.
3. Amniotic fluid - AFI or single deepest pocket (oligohydramnios supports placental insufficiency).
4. Detailed anomaly scan and placental assessment; karyotype or infection screening when IUGR is early or symmetrical.
5. Doppler studies - umbilical artery (raised pulsatility index, then absent or reversed end-diastolic flow), middle cerebral artery (low PI = ''brain sparing''; cerebro-placental ratio < 1), ductus venosus (absent or reversed a-wave = late, severe compromise) and maternal uterine arteries (high PI, notching).
6. Fetal well-being - biophysical profile and CTG; the findings guide the frequency of monitoring and timing of delivery.', null, '[{"point": "Definition: fetus fails to reach growth potential, EFW/ AC < 10th centile; types symmetrical (early, intrinsic) and asymmetrical (late, placental, head sparing)", "marks": 1}, {"point": "Causes: maternal (hypertension/ pre-eclampsia, diabetes with vasculopathy, renal disease, anaemia, malnutrition, smoking/ alcohol, drugs, high altitude), placental (insufficiency, infarcts, abruption, previa, single umbilical artery), fetal (chromosomal anomalies, congenital malformations, TORCH infections, multiple pregnancy)", "marks": 2}, {"point": "Evaluation: accurate dating (early CRL), serial biometry BPD/ HC/ AC/ FL, EFW and growth charts, HC/AC and FL/AC ratios, amniotic fluid (AFI/ deepest pocket - oligohydramnios), placenta, anomaly scan; Doppler - umbilical artery (raised PI, absent/ reversed end-diastolic flow), MCA (brain sparing, low PI, CPR), ductus venosus, uterine arteries; biophysical profile, CTG; timing of delivery", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'radiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Radiology): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Radiology", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'radiology'), null)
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
  values ('ME', 'passage', 'CASE I
A 45-year-old male came to ER and then to your department with trauma following motor vehicle accident. Preliminary examination showed injury to head, right shoulder, chest and abdomen. You will need to evaluate the case radiologically. Answer the following questions:

1. Describe the CT head/brain of the patient. (6 marks)', 'For this head-injured patient an urgent non-contrast CT head is done (the indications include reduced GCS, vomiting, suspected skull fracture, amnesia or a dangerous mechanism such as a motor vehicle accident). Axial images are taken from the skull base to the vertex (thin slices with multiplanar reformats) and viewed on brain, subdural and bone windows, with 3D bone reconstructions; the cervical spine is scanned at the same time because of the high-energy mechanism.
Possible findings:
- Extradural haematoma: biconvex (lentiform) hyperdense collection that does not cross suture lines, usually under a skull fracture (middle meningeal artery); may have a ''swirl sign'' of active bleeding.
- Acute subdural haematoma: crescentic hyperdense collection that crosses sutures but not the midline (falx), from torn bridging veins.
- Traumatic subarachnoid haemorrhage in sulci and cisterns, and intraventricular haemorrhage.
- Cerebral contusions (frontal and temporal poles, coup-contrecoup) and intracerebral haematoma.
- Diffuse axonal injury: small petechial haemorrhages at the grey-white junction, corpus callosum and brainstem (CT often under-shows it; MRI is better).
- Secondary effects: cerebral oedema, mass effect with midline shift, effacement of sulci and basal cisterns, subfalcine/ uncal/ tonsillar herniation, hydrocephalus.
- Bones and soft tissue: linear or depressed skull vault fractures, skull base fractures (fluid in the sphenoid sinus or mastoid air cells, pneumocephalus), facial fractures and scalp haematoma.
Critical findings are reported at once to the emergency and neurosurgical teams.', null, '[{"point": "Technique: urgent non-contrast CT head (axial, thin slices, brain and bone windows, subdural window, 3D bone reconstructions), include/ add CT cervical spine (trauma), check against NICE/ Canadian CT head rules", "marks": 2}, {"point": "Findings to look for: extradural haematoma (biconvex, limited by sutures, often with fracture), subdural (crescentic, crosses sutures), subarachnoid and intraventricular blood, contusions/ intracerebral haematoma, diffuse axonal injury (small haemorrhages at grey-white junction, corpus callosum)", "marks": 2}, {"point": "Secondary signs and bone: mass effect, midline shift, effacement of basal cisterns, herniation, cerebral oedema, hydrocephalus; skull vault and base fractures, pneumocephalus, fluid in sinuses/ mastoid, scalp haematoma; report urgently to neurosurgery", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'radiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 6,
    648, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Radiology): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Radiology", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-radio2021-case1', 1, null, null, (select id from public.specialisations where code = 'radiology'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.5, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.5, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
A 45-year-old male came to ER and then to your department with trauma following motor vehicle accident. Preliminary examination showed injury to head, right shoulder, chest and abdomen. You will need to evaluate the case radiologically. Answer the following questions:

2. Describe the MRI features of different ages of bleed in the brain. (12 marks)', 'The MRI signal of intracranial haemorrhage depends on the oxidation state of haemoglobin, whether the red cells are intact and the field strength. Paramagnetic deoxyhaemoglobin, intracellular methaemoglobin and haemosiderin cause T2 shortening; methaemoglobin also shortens T1. Gradient echo (T2*) and susceptibility-weighted imaging (SWI) are the most sensitive sequences - blood products ''bloom'' as dark areas at every stage after the hyperacute.
Stages (typical appearance at 1.5 T, relative to grey matter):
1. Hyperacute (less than 24 hours) - oxyhaemoglobin, intact red cells: T1 iso- to hypointense, T2 hyperintense (may have a thin dark rim).
2. Acute (1-3 days) - deoxyhaemoglobin, intact cells: T1 iso- to hypointense, T2 markedly hypointense.
3. Early subacute (3-7 days) - intracellular methaemoglobin: T1 hyperintense (starting at the periphery), T2 hypointense.
4. Late subacute (about 1-2 weeks up to 1 month or more) - extracellular methaemoglobin after red cell lysis: T1 hyperintense, T2 hyperintense.
5. Chronic (more than 1 month) - haemosiderin and ferritin in macrophages at the rim: T1 and T2 hypointense rim (''dark ring''), with a central cavity or slit (CSF-like signal) or complete resolution; the haemosiderin rim stays for life and is very dark on GRE/ SWI.
A useful memory aid for T1 then T2: ''It Be, Iddy Biddy Baby, Doo Doo'' - Isointense/ Bright, Isointense/ Dark, Bright/ Dark, Bright/ Bright, Dark/ Dark.
FLAIR is sensitive to acute subarachnoid blood (hyperintense sulci), DWI may show restricted diffusion in the hyperacute stage, and the surrounding vasogenic oedema (T2/ FLAIR bright) peaks at about 3-5 days. Knowing the stages helps date bleeds, detect repeated (non-accidental or amyloid) haemorrhage and differentiate haemorrhage from other T1-bright lesions.', null, '[{"point": "Principle: appearance depends on the state of haemoglobin (oxy-, deoxy-, intracellular and extracellular methaemoglobin, haemosiderin), the integrity of red cells and field strength; T2*/ GRE/ SWI show blooming", "marks": 2}, {"point": "Hyperacute (< 24 h, oxyHb): T1 iso/ hypo, T2 hyper; Acute (1-3 days, deoxyHb): T1 iso/ hypo, T2 hypo", "marks": 3}, {"point": "Early subacute (3-7 days, intracellular metHb): T1 hyper, T2 hypo; Late subacute (1-2 weeks to months, extracellular metHb): T1 hyper, T2 hyper", "marks": 4}, {"point": "Chronic (> 1 month, haemosiderin/ ferritin): T1 hypo, T2 hypo rim (dark ring), cavity/ cleft; mnemonic ''It Be, Iddy Biddy Baby, Doo Doo'' (I-B, I-D, B-D, B-B, D-D)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'radiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 12,
    1296, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Radiology): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Radiology", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-radio2021-case1', 2, null, null, (select id from public.specialisations where code = 'radiology'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 7.0, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 3.0, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
A 45-year-old male came to ER and then to your department with trauma following motor vehicle accident. Preliminary examination showed injury to head, right shoulder, chest and abdomen. You will need to evaluate the case radiologically. Answer the following questions:

3. Give the MR protocol and write in brief the findings of rotator cuff tear of the shoulder. (i) MR protocol (6 marks) (ii) findings of rotator cuff tear (6 marks) (12 marks)', '(i) MR protocol for the shoulder:
- Patient supine, arm by the side in neutral or slight external rotation (avoid internal rotation), dedicated shoulder surface coil, shoulder near the magnet centre; small field of view (about 14-16 cm), slice thickness 3-4 mm, matrix about 256-384.
- Planes: axial (from the AC joint to below the glenoid), oblique coronal (parallel to the supraspinatus tendon) and oblique sagittal (parallel to the glenoid face, perpendicular to the supraspinatus).
- Sequences: T1-weighted (oblique coronal, sagittal - anatomy, muscle fatty atrophy, marrow), fat-suppressed proton-density or T2-weighted (oblique coronal, oblique sagittal and axial - tears, oedema, fluid), T2* gradient echo or PD axial for the labrum and biceps tendon; STIR where fat suppression is poor.
- MR arthrography (dilute gadolinium injected into the joint, T1 fat-saturated images, ABER - abduction and external rotation - view) for labral tears and small partial-thickness articular-side tears.
(ii) Findings of rotator cuff tear (supraspinatus is most often involved):
- Full-thickness tear: a fluid-bright defect on T2/ fat-suppressed images extending from the articular to the bursal surface, with joint fluid passing into the subacromial-subdeltoid bursa; retraction of the torn tendon edge (measured and graded by its position relative to the humeral head and glenoid); in chronic tears, muscle atrophy and fatty infiltration (Goutallier grade on T1 sagittal) and a high-riding humeral head with reduced acromiohumeral distance (< 7 mm).
- Partial-thickness tear: focal fluid signal involving only the articular surface (commonest), the bursal surface or within the tendon substance (intrasubstance), without full-thickness extension.
- Tendinosis: tendon thickening and intermediate (not fluid) signal on PD/ T2.
- Associated findings: subacromial spur, acromial shape (type III hooked), AC joint osteoarthritis (impingement), subacromial bursitis, biceps tendon subluxation or tear, greater tuberosity cysts or fracture (important after trauma, as here).', null, '[{"point": "(i) Patient supine, arm by side in neutral/ slight external rotation, dedicated shoulder surface coil, small FOV (14-16 cm), thin slices (3-4 mm); planes - axial, oblique coronal (parallel to supraspinatus), oblique sagittal (perpendicular)", "marks": 3}, {"point": "(i) Sequences: T1 (anatomy), fat-suppressed PD/ T2 (oblique coronal, sagittal, axial), T2 or GRE axial for labrum; MR arthrography (intra-articular gadolinium, T1 fat-sat, ABER view) for labral/ partial tears", "marks": 3}, {"point": "(ii) Full-thickness tear: fluid-signal (bright on T2/ fat-sat) defect through whole tendon thickness, joint fluid communicates with subacromial-subdeltoid bursa, tendon retraction (grade by position), muscle atrophy and fatty infiltration (Goutallier), high-riding humeral head", "marks": 3}, {"point": "(ii) Partial tear: focal fluid signal involving articular or bursal surface or intrasubstance; tendinosis (intermediate signal, thickening without fluid signal), associated findings - subacromial spur, AC joint arthropathy, biceps tendon, bursal effusion; supraspinatus most commonly torn", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'radiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 12,
    1296, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Radiology): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Radiology", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-radio2021-case1', 3, null, null, (select id from public.specialisations where code = 'radiology'), null)
  returning id
)
insert into me_q select 'C1Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C1Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 7.0, 1 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 3.0, 2 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
A 45-year-old male came to ER and then to your department with trauma following motor vehicle accident. Preliminary examination showed injury to head, right shoulder, chest and abdomen. You will need to evaluate the case radiologically. Answer the following questions:

4. Discuss the MDCT imaging of the focal liver lesions. (10 marks)', 'MDCT technique for focal liver lesions: multiphasic contrast-enhanced CT. A non-contrast scan (calcification, haemorrhage, fat, baseline density), a late arterial phase at about 35-40 seconds using bolus tracking (hypervascular lesions such as HCC, FNH, adenoma and hypervascular metastases), a portal venous phase at about 60-70 seconds (hypovascular metastases, most lesions, vessels) and a delayed/ equilibrium phase at 3-5 minutes (washout, capsule, fill-in of haemangioma, fibrous tissue in cholangiocarcinoma and the FNH scar). Non-ionic contrast about 1.5-2 ml/kg at 3-5 ml/s, thin slices (1-2.5 mm) with multiplanar and MIP reconstructions. (In trauma, as in this patient, a portal venous phase with or without an arterial phase shows lacerations, haematomas and active extravasation.)
Characterisation:
- Simple cyst: well-defined, water density (0-20 HU), thin imperceptible wall, no enhancement.
- Haemangioma: hypodense on plain scan; peripheral, nodular, discontinuous enhancement in the arterial phase with progressive centripetal fill-in, following the blood pool in all phases (small ''flash-filling'' ones enhance fully at once).
- Focal nodular hyperplasia: intense homogeneous arterial enhancement, becomes isodense to liver in portal and delayed phases; central scar is hypodense early and enhances on delayed images.
- Hepatic adenoma: arterial enhancement, may contain fat or haemorrhage, little washout; young women on oral contraceptives.
- Abscess: hypodense lesion with rim enhancement, ''double target'' sign, clustered or septated (pyogenic), air in some; amoebic abscess usually single, right lobe.
- Hydatid cyst: cyst with daughter cysts, floating membranes, wall calcification.
- Hepatocellular carcinoma: usually in a cirrhotic liver; arterial phase hyperenhancement followed by washout in the portal or delayed phase and an enhancing capsule; mosaic pattern, portal vein tumour thrombus; graded by LI-RADS in at-risk patients.
- Metastases: often multiple; hypovascular metastases (colon, stomach, pancreas, lung) best seen as hypodense lesions with rim enhancement in the portal venous phase; hypervascular metastases (neuroendocrine, renal cell, thyroid, melanoma, breast) best seen in the arterial phase; calcified ones from mucinous colorectal or ovarian tumours.
- Intrahepatic cholangiocarcinoma: hypodense mass with peripheral enhancement and progressive delayed enhancement (fibrous stroma), capsular retraction, upstream biliary dilatation.
MDCT also gives the number, size, segmental location and relation to vessels for surgical or ablation planning, and guides biopsy.', null, '[{"point": "Technique: multiphasic MDCT - non-contrast, late arterial (about 35-40 s, bolus tracking), portal venous (60-70 s), delayed/ equilibrium (3-5 min); thin slices, IV contrast 1.5-2 ml/kg at 3-5 ml/s, multiplanar reformats", "marks": 3}, {"point": "Benign: simple cyst (water density, no enhancement), haemangioma (peripheral nodular discontinuous enhancement with centripetal fill-in, matches blood pool), FNH (homogeneous arterial enhancement, isodense later, central scar enhancing on delay), adenoma (arterial enhancement, fat/ haemorrhage), abscess (rim enhancement, double target/ cluster), hydatid (cyst with daughter cysts, calcified wall)", "marks": 4}, {"point": "Malignant: HCC (arterial phase hyperenhancement with portal/ delayed washout and capsule, cirrhotic liver, portal vein tumour thrombus - LI-RADS), metastases (hypovascular - colon/ stomach, best in portal phase, rim enhancement; hypervascular - neuroendocrine, renal, thyroid, melanoma in arterial phase), cholangiocarcinoma (delayed enhancement, capsular retraction, biliary dilatation); trauma - laceration/ haematoma", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'radiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Radiology): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Radiology", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-radio2021-case1', 4, null, null, (select id from public.specialisations where code = 'radiology'), null)
  returning id
)
insert into me_q select 'C1Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C1Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
A 45-year-old male came to ER and then to your department with trauma following motor vehicle accident. Preliminary examination showed injury to head, right shoulder, chest and abdomen. You will need to evaluate the case radiologically. Answer the following questions:

5. Enumerate the causes of osteonecrosis. Describe the MRI findings of avascular necrosis (AVN) of the hip. (i) causes of osteonecrosis (5 marks) (ii) MRI findings of AVN of the hip (5 marks) (10 marks)', '(i) Causes of osteonecrosis (avascular necrosis):
- Trauma: displaced fracture of the femoral neck, hip dislocation, fractures of the scaphoid and talus.
- Drugs and toxins: corticosteroids (commonest non-traumatic cause), alcohol abuse, chemotherapy, antiretroviral drugs.
- Haematological: sickle cell disease and other haemoglobinopathies, Gaucher disease, coagulation disorders (thrombophilia).
- Dysbaric (caisson) disease in divers.
- Connective tissue and vascular disease: SLE, vasculitis, antiphospholipid syndrome.
- Others: radiation, pancreatitis, pregnancy, hyperlipidaemia, chronic renal failure and transplantation, Legg-Calve-Perthes disease in children, and idiopathic cases.
(Mnemonic ''ASEPTIC'': Alcohol/ AIDS, Sickle cell, Steroids, Exogenous (radiation), Pancreatitis/ Pregnancy, Trauma, Idiopathic/ Infection, Caisson/ Collagen disease/ Gaucher.)
(ii) MRI findings in AVN of the hip: MRI is the most sensitive and specific test (abnormal when X-rays are still normal). Coronal T1 and STIR/ fat-suppressed T2 images of BOTH hips are used, because the disease is often bilateral.
- Early: bone marrow oedema of the femoral head and neck (low T1, high STIR signal), joint effusion.
- Typical lesion: a geographic, well-defined subchondral area in the anterosuperior femoral head outlined by a serpiginous low-signal line on T1 (the reactive interface).
- ''Double line sign'' on T2: an inner high-signal line (hyperaemic granulation tissue) next to an outer low-signal line (sclerosis) - characteristic of AVN.
- The centre of the lesion may keep fat signal (early) or become low signal (fibrosis, sclerosis).
- Later: subchondral fracture (crescent sign, fluid-like line under the cortex), flattening and collapse of the articular surface, then joint space narrowing and secondary osteoarthritis of the acetabulum.
- The size and site (percentage of the weight-bearing surface involved) and stage (Ficat-Arlet or ARCO) are reported, as they guide treatment (core decompression versus arthroplasty).', null, '[{"point": "(i) Causes: trauma (femoral neck fracture, hip dislocation), corticosteroids, alcohol, sickle cell and haemoglobinopathies, Gaucher disease, caisson (dysbaric) disease, SLE/ vasculitis, radiation, pancreatitis, pregnancy, HIV/ antiretrovirals, chemotherapy, Perthes disease, idiopathic (mnemonic ASEPTIC)", "marks": 5}, {"point": "(ii) MRI most sensitive; early marrow oedema; geographic subchondral lesion with serpiginous low-signal line on T1, ''double line sign'' on T2 (inner bright granulation tissue, outer dark sclerosis), anterosuperior femoral head", "marks": 3}, {"point": "(ii) Later: subchondral fracture (crescent), articular collapse, joint effusion, secondary osteoarthritis; often bilateral - image both hips; staging (Ficat/ ARCO), coronal T1 and STIR/ fat-sat T2", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'radiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Radiology): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Radiology", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-radio2021-case1', 5, null, null, (select id from public.specialisations where code = 'radiology'), null)
  returning id
)
insert into me_q select 'C1Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C1Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
An adult lady presented with sudden onset of confusion, disorientation and slurred speech. How will you proceed to diagnose the case radiologically? Answer the following questions based on the above case:

1. Write briefly about Digital Subtraction Angiography (DSA). (12 marks)', 'Digital subtraction angiography (DSA) is a fluoroscopic technique that shows blood vessels clearly by removing (subtracting) the overlying bone and soft tissue.
Principle: a ''mask'' image is acquired before contrast arrives; then a series of images is taken while iodinated contrast is injected into the vessel. The computer subtracts the mask from each contrast image pixel by pixel (after logarithmic amplification), so everything that is the same in both images (bone, soft tissue) disappears and only the contrast-filled vessels remain.
Equipment and technique: a C-arm angiography unit with an image intensifier-TV chain or (now) a flat-panel detector, an analogue-to-digital converter and image processor, high-resolution monitors and a pressure injector. Arterial access is gained by the Seldinger technique (usually common femoral or radial artery), a catheter is positioned selectively or superselectively, and contrast is injected while images are acquired at about 2-6 frames per second (faster for cardiac work). The patient must hold still and breath-hold, because movement causes misregistration.
Uses: diagnostic cerebral angiography (aneurysm, arteriovenous malformation, vascular stenosis), stroke thrombectomy, peripheral, renal, mesenteric and pulmonary angiography, and therapeutic interventions - angioplasty and stenting, embolisation (bleeding, tumours, fibroids), aneurysm coiling. Road mapping (using a subtracted contrast image as an overlay on live fluoroscopy) guides wires and catheters.
Advantages: excellent contrast resolution - vessels are seen with less and more dilute contrast, real-time and dynamic (flow, filling sequence), and diagnosis and treatment are done in the same session.
Limitations: misregistration artefacts from patient, bowel or cardiac motion (corrected by pixel shifting or re-masking), lower spatial resolution than film angiography, an invasive procedure (puncture-site haematoma, pseudoaneurysm, dissection, emboli and stroke), radiation dose to patient and staff, and contrast reactions or contrast-induced nephropathy. Non-invasive CT angiography and MR angiography are often used first, and DSA is kept for problem-solving and intervention.', null, '[{"point": "Principle: a mask (pre-contrast) image is digitally subtracted from post-contrast images so bone and soft tissue disappear and only contrast-filled vessels remain; logarithmic subtraction, real-time", "marks": 3}, {"point": "Equipment and technique: C-arm with image intensifier or flat-panel detector, digital processing, pressure injector; arterial access (Seldinger, usually femoral or radial), catheter selective/ superselective injection of iodinated contrast, 2-6 frames/s; patient must keep still", "marks": 3}, {"point": "Uses: cerebral angiography (aneurysm, AVM, stroke thrombectomy), peripheral and visceral angiography, coronary/ renal, interventions - embolisation, angioplasty, stenting, road mapping", "marks": 3}, {"point": "Advantages and limitations: high contrast resolution with less contrast, real-time, therapeutic; limitations - misregistration (motion) artefacts, invasive (haematoma, dissection, stroke), radiation, contrast reactions/ nephropathy; pixel shifting/ remasking corrects motion", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'radiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 12,
    1296, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Radiology): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Radiology", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-radio2021-case2', 1, null, null, (select id from public.specialisations where code = 'radiology'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 7.0, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 3.0, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
An adult lady presented with sudden onset of confusion, disorientation and slurred speech. How will you proceed to diagnose the case radiologically? Answer the following questions based on the above case:

2. Give an account of MR protocol & MR evaluation of epilepsy. (i) MR protocol (7 marks) (ii) MR evaluation (7 marks) (14 marks)', '(i) MR protocol for epilepsy: a dedicated epilepsy protocol (e.g. the ILAE ''HARNESS-MRI'' protocol), preferably at 3 T with a multichannel head coil:
- 3D T1-weighted volumetric gradient echo (MPRAGE), isotropic 1 mm - cortical anatomy, grey-white junction, reformats in any plane and volumetry.
- 3D FLAIR (isotropic 1 mm) - cortical dysplasia, hippocampal signal, gliosis.
- High-resolution coronal T2 (in-plane < 0.5 mm, 2-3 mm slices) angled perpendicular to the long axis of the hippocampus (oblique coronal), plus axial images parallel to it - hippocampal internal architecture.
- T2* gradient echo or susceptibility-weighted imaging - cavernoma, haemosiderin, calcification.
- DWI (post-ictal changes, acute lesions); contrast (gadolinium) only when a tumour, infection or vascular lesion is suspected.
Advanced techniques before surgery: MR spectroscopy (reduced NAA in the epileptogenic hippocampus), perfusion, functional MRI for language and motor mapping, DTI tractography (e.g. optic radiation, Meyer''s loop), and hippocampal volumetry.
(ii) MR evaluation - what to look for:
- Mesial temporal (hippocampal) sclerosis, the commonest cause of drug-resistant focal epilepsy in adults: hippocampal atrophy (small hippocampus), increased T2/ FLAIR signal, loss of the internal architecture (digitations), and secondary signs - dilated temporal horn, atrophy of the ipsilateral fornix and mammillary body, temporal lobe atrophy.
- Malformations of cortical development: focal cortical dysplasia (cortical thickening, blurring of the grey-white junction, T2/ FLAIR hyperintensity of the subcortical white matter, ''transmantle sign'' tapering to the ventricle), grey matter heterotopia, polymicrogyria, schizencephaly, lissencephaly.
- Tumours: low-grade epilepsy-associated tumours (DNET, ganglioglioma), gliomas, meningiomas, metastases.
- Vascular: cavernous malformation (popcorn lesion with a dark haemosiderin rim), arteriovenous malformation, old infarcts.
- Gliosis and encephalomalacia after trauma, infarction or infection.
- Infections: neurocysticercosis (cyst with scolex, calcified granulomas - common in South Asia including Bhutan), tuberculoma, encephalitis (limbic, herpes).
- Phakomatoses: tuberous sclerosis (cortical tubers, subependymal nodules), Sturge-Weber syndrome (leptomeningeal enhancement, cortical calcification, atrophy).
- Post-ictal changes: transient cortical/ hippocampal swelling with restricted diffusion, which must not be mistaken for infarction.
In this adult with sudden confusion and slurred speech, MRI also excludes stroke, tumour and encephalitis as the cause of seizures; findings are correlated with EEG and clinical seizure semiology.', null, '[{"point": "(i) Dedicated epilepsy protocol (HARNESS-MRI) at 3 T if possible: 3D T1 volumetric (isotropic 1 mm, MPRAGE), 3D FLAIR, high-resolution coronal T2 perpendicular to the long axis of the hippocampus, T2*/ SWI (blood, calcium), DWI; gadolinium only if tumour/ infection suspected", "marks": 4}, {"point": "(i) Thin slices (≤ 3 mm, no gap), oblique coronal and axial planes angled to hippocampus; advanced - MR spectroscopy, perfusion, fMRI (language/ motor mapping), DTI tractography, volumetry", "marks": 3}, {"point": "(ii) Mesial temporal sclerosis: hippocampal atrophy, T2/ FLAIR hyperintensity, loss of internal architecture, secondary signs (dilated temporal horn, atrophy of fornix/ mammillary body)", "marks": 3}, {"point": "(ii) Other causes: focal cortical dysplasia (cortical thickening, blurred grey-white junction, transmantle sign), tumours (DNET, ganglioglioma, glioma), vascular malformations (cavernoma - popcorn, haemosiderin rim; AVM), gliosis after trauma/ stroke, infection (neurocysticercosis, tuberculoma), developmental (heterotopia, polymicrogyria, schizencephaly), phakomatoses (tuberous sclerosis, Sturge-Weber), post-ictal changes", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'radiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 14,
    1512, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Radiology): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Radiology", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-radio2021-case2', 2, null, null, (select id from public.specialisations where code = 'radiology'), null)
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 8.5, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 3.5, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
An adult lady presented with sudden onset of confusion, disorientation and slurred speech. How will you proceed to diagnose the case radiologically? Answer the following questions based on the above case:

3. Describe the Seldinger technique of vascular access in Interventional Radiology (IR). (12 marks)', 'The Seldinger technique (Sven-Ivar Seldinger, 1953) is the standard method of percutaneous access to a vessel (or other lumen) over a guidewire, used for angiography and most interventional radiology procedures.
Preparation: confirm the indication and obtain informed consent; check coagulation (INR, platelets), renal function and contrast allergy; withhold anticoagulants as required; fasting and IV access; monitor vital signs. Select the site - usually the right common femoral artery, punctured over the medial third of the femoral head below the inguinal ligament (or the radial artery); ultrasound guidance reduces complications. Full aseptic technique, sterile drapes and local anaesthetic.
Steps:
1. Puncture the vessel with a hollow needle at about 30-45 degrees. In the classic technique both walls are punctured and the needle is withdrawn until pulsatile backflow appears; in the modified Seldinger technique only the anterior wall is punctured (preferred, especially with a micropuncture 21 G needle).
2. When bright red pulsatile blood flows, pass a flexible guidewire (soft J-tip) through the needle into the vessel lumen, checking under fluoroscopy that it moves freely.
3. Remove the needle while holding the wire in place, and compress the puncture site; make a small skin nick.
4. Pass a dilator and then a vascular sheath with a haemostatic valve (or the catheter itself) over the wire into the vessel.
5. Remove the dilator (and wire); aspirate and flush the sheath with heparinised saline. Catheters and wires are then exchanged through the sheath and guided under fluoroscopy to the target vessel for angiography (DSA) or intervention (angioplasty, stenting, embolisation).
After the procedure: remove the sheath and apply manual compression for about 10-15 minutes (or use a closure device), then bed rest and observation of the puncture site, distal pulses and vital signs.
Complications: puncture-site haematoma, retroperitoneal haemorrhage (high puncture), pseudoaneurysm, arteriovenous fistula, arterial dissection, thrombosis or distal embolism, vasovagal reaction, infection, and contrast reactions. The same over-the-wire principle is used for venous access, biliary drainage and nephrostomy.', null, '[{"point": "Preparation: indication, consent, coagulation profile/ platelets, renal function, allergy history, stop anticoagulants as needed, fasting, IV line; aseptic technique, local anaesthetic; ultrasound guidance and site selection (common femoral artery over femoral head, radial)", "marks": 3}, {"point": "Steps: puncture with hollow needle (single or double wall) at 30-45 degrees until pulsatile backflow; pass flexible guidewire (J-tip) through the needle under fluoroscopy; remove needle keeping wire in place; nick skin", "marks": 4}, {"point": "Pass dilator then sheath (with haemostatic valve) or catheter over the wire; remove wire, flush with heparinised saline; catheter manipulated under fluoroscopy for angiography/ intervention", "marks": 3}, {"point": "Removal and complications: manual compression 10-15 min or closure device, bed rest, check pulses; complications - haematoma, retroperitoneal bleed, pseudoaneurysm, AV fistula, dissection, thrombosis/ embolism, infection; modified Seldinger (single anterior-wall puncture), micropuncture set", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'radiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 12,
    1296, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Radiology): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Radiology", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-radio2021-case2', 3, null, null, (select id from public.specialisations where code = 'radiology'), null)
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 7.0, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 3.0, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
An adult lady presented with sudden onset of confusion, disorientation and slurred speech. How will you proceed to diagnose the case radiologically? Answer the following questions based on the above case:

4. What do you understand by functional MRI? (12 marks)', 'Functional MRI (fMRI) is an MRI technique that shows which areas of the brain are active during a task (or at rest) by detecting the small changes in blood oxygenation and flow that accompany neural activity. It is non-invasive and uses no ionising radiation or injected contrast.
Principle - BOLD (blood oxygen level dependent) contrast: when a brain area becomes active, local blood flow rises more than its oxygen consumption, so the venous blood there contains more oxyhaemoglobin and less deoxyhaemoglobin. Deoxyhaemoglobin is paramagnetic and causes T2* dephasing; when its concentration falls the T2* signal rises slightly (about 2-5% at 1.5-3 T). Fast T2*-weighted echo-planar imaging (EPI) of the whole brain every 2-3 seconds detects this change.
Technique: the patient performs a task in the scanner - a block design (e.g. 30 seconds of finger tapping alternating with 30 seconds of rest) or an event-related design - for motor (hand, foot, lips), language (word generation, comprehension), visual or memory functions; resting-state fMRI looks at spontaneous connected networks without a task. The images are corrected for head motion, analysed statistically to find voxels whose signal follows the task, and the activation map is shown in colour on a high-resolution 3D T1 image (often with DTI tractography of the white-matter tracts).
Uses: presurgical planning for brain tumours, arteriovenous malformations and epilepsy surgery - locating the motor cortex and language areas, language lateralisation (replacing the invasive Wada test) and memory assessment - so that the surgeon can remove the lesion while sparing eloquent cortex; also research in cognition, psychiatry, neurodegenerative disease and stroke recovery.
Limitations: it measures blood flow (an indirect measure of neuronal activity) and the signal change is small; sensitive to head motion and susceptibility artefacts (near sinuses, metal, blood); needs a cooperative patient who can do the task; neurovascular uncoupling near tumours can cause false negatives; and it needs specialised software and expertise.
(In a wider sense ''functional'' MRI also includes diffusion, perfusion and MR spectroscopy, which give physiological rather than purely anatomical information.)', null, '[{"point": "Definition: MRI technique that maps brain activity by detecting changes in blood oxygenation/ flow linked to neural activity (BOLD - blood oxygen level dependent contrast)", "marks": 3}, {"point": "Principle: active neurons - increased local blood flow exceeds oxygen use, so oxyHb rises and paramagnetic deoxyHb falls - less T2* dephasing, small signal increase (2-5%) in fast T2* echo-planar images", "marks": 3}, {"point": "Technique: task-based (block or event-related paradigms - finger tapping, language, visual) alternating with rest, or resting-state; EPI at 1.5/ 3 T, statistical analysis, activation maps overlaid on 3D T1; head motion correction", "marks": 3}, {"point": "Uses and limits: presurgical mapping of motor, language (lateralisation), memory, visual cortex near tumours/ epileptic foci, combined with DTI; research (cognition, psychiatry); limits - indirect, low signal, motion, susceptibility artefacts, patient cooperation, neurovascular uncoupling near tumours; other ''functional'' MR - DWI, perfusion, spectroscopy", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'radiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 12,
    1296, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Radiology): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Radiology", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-radio2021-case2', 4, null, null, (select id from public.specialisations where code = 'radiology'), null)
  returning id
)
insert into me_q select 'C2Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C2Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 7.0, 1 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 3.0, 2 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C2Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In an X-ray tube, the line-focus principle (an angled anode target) makes it possible to have', null, 'Angling the target makes the effective focal spot (seen from the patient) much smaller than the actual area hit by electrons, so sharpness improves while heat is spread over a larger area; it also causes the heel effect.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'radiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Radiology): BCSE 2021, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'radiology'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'A small effective focal spot while the actual focal area stays large for heat loading', true, 1), ('B', 'A stationary anode instead of a rotating anode', false, 2), ('C', 'A lower tube voltage for the same exposure', false, 3), ('D', 'A uniform X-ray intensity across the whole beam', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The probability of photoelectric absorption is approximately proportional to', null, 'Photoelectric absorption rises steeply with atomic number (about Z³) and falls steeply with photon energy (about 1/E³), which is why contrast media (iodine, barium) and low kV give high contrast.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'radiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Radiology): BCSE 2021, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'radiology'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Physical density only', false, 1), ('B', 'Z³/E³ (atomic number cubed divided by photon energy cubed)', true, 2), ('C', 'E³/Z³', false, 3), ('D', 'Z/E', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In Doppler ultrasound, the Doppler shift frequency INCREASES when', null, 'Doppler shift = 2 f v cos θ / c: it increases with blood velocity and transmitted frequency, falls to zero as the angle approaches 90 degrees and falls if the speed of sound is higher.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'radiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Radiology): BCSE 2021, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'radiology'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The speed of sound in tissue increases', false, 1), ('B', 'The transmitted frequency is decreased', false, 2), ('C', 'The velocity of the moving blood increases', true, 3), ('D', 'The angle of insonation approaches 90 degrees', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'CT image noise is DECREASED by', null, 'Noise falls as the number of photons rises: more mAs (or thicker slices, a smoother kernel, larger pixels) reduces noise, at the cost of dose or resolution.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'radiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Radiology): BCSE 2021, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'radiology'), null)
  returning id
)
insert into me_q select 'N4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Using a sharper (high-resolution) reconstruction kernel', false, 1), ('B', 'Decreasing the pixel size', false, 2), ('C', 'Decreasing the slice thickness', false, 3), ('D', 'Increasing the tube current-time product (mAs)', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which MRI sequence suppresses the signal from cerebrospinal fluid so that periventricular lesions are seen clearly?', null, 'FLAIR uses a long inversion time to null free water (CSF), leaving T2-bright lesions visible next to the ventricles; STIR nulls fat.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'radiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Radiology): BCSE 2021, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'radiology'), null)
  returning id
)
insert into me_q select 'N5', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'FLAIR (fluid-attenuated inversion recovery)', true, 1), ('B', 'STIR (short tau inversion recovery)', false, 2), ('C', 'T1-weighted spin echo with gadolinium', false, 3), ('D', 'Gradient echo (T2*)', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N5';
commit;
