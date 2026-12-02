-- ME Paper III (Technical, Radiology): BCSE 2019, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'radiology', 'Radiology' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'radiology') is null then raise exception 'unknown specialisation radiology'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'X-rays are produced by', null, 'X-rays are produced when fast electrons from the cathode strike (bombard) the target and are slowed (bremsstrahlung) or knock out inner-shell electrons (characteristic radiation).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'radiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Radiology): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Radiology", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'radiology'), null)
  returning id
)
insert into me_q select 'M2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'bombarding a target with electrons.', true, 1), ('B', 'moving orbital electrons from an "L" shell.', false, 2), ('C', 'heating a tungsten filament.', false, 3), ('D', 'heating a molybdenum anode.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Regarding radiation protection in the X-ray room:', null, 'If staff keep out of the primary beam, their main exposure is radiation scattered from the patient; doubling distance cuts exposure to a quarter (inverse square law).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'radiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Radiology): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Radiology", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'radiology'), null)
  returning id
)
insert into me_q select 'M3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'If distance from the source of radiation doubles, then radiation exposure is reduced by a factor of 2.', false, 1), ('B', 'Lead aprons are useless for radiation protection.', false, 2), ('C', 'Providing exposure to primary radiation is avoided, the major source for the staff will be scattered radiation.', true, 3), ('D', 'Radiation protection in a fluoroscopy room can be minimal as the dose exposure is less.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following does not affect the quality of the primary X-ray beam?', null, 'Tube current (mA) changes the number of photons (quantity), not their energy (quality); kVp, target material and filtration change quality.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'radiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Radiology): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Radiology", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'radiology'), null)
  returning id
)
insert into me_q select 'M4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Anode target material', false, 1), ('B', 'Tube fixed filtration.', false, 2), ('C', 'Tube kilo-voltage', false, 3), ('D', 'Tube current', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The probability of a photoelectric reaction', null, 'Photoelectric absorption per unit length rises with the density of the material (and steeply with Z, about Z³); it is high for low-energy photons and is the basis of contrast media.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'radiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Radiology): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Radiology", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'radiology'), null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'is low for low energy photons in soft tissue.', false, 1), ('B', 'is independent of the atomic number.', false, 2), ('C', 'has no effect with use of contrast media.', false, 3), ('D', 'is directly proportional to the material density.', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Filtration in X-ray', null, 'Filtration removes low-energy photons, hardening the beam: its effective (mean) energy rises and skin dose falls; contrast falls slightly.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'radiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Radiology): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Radiology", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'radiology'), null)
  returning id
)
insert into me_q select 'M8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'increases the effective energy.', true, 1), ('B', 'increases patient dose.', false, 2), ('C', 'increases the contrast.', false, 3), ('D', 'decreases MAS.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Exposure is measured as', null, 'Exposure is the charge produced by ionisation per unit mass of air: coulombs per kilogram (C/kg); the old unit is the roentgen.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'radiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Radiology): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Radiology", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'radiology'), null)
  returning id
)
insert into me_q select 'M9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'the photon reflux.', false, 1), ('B', 'Coulombs per kilogram.', true, 2), ('C', 'the energy deposited in tissue.', false, 3), ('D', 'Sieverts.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The digital subtraction angiography (DSA) is', null, 'In DSA a mask image taken before contrast is subtracted from the later contrast images, leaving only the contrast-filled vessels.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'radiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Radiology): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Radiology", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'radiology'), null)
  returning id
)
insert into me_q select 'M12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M12' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'performed even with simple X-ray machine.', false, 1), ('B', 'the increase in image brightness that results from reduction in image size from the input phosphor to the output phosphor.', false, 2), ('C', 'continued luminescence after X-ray stimulation has stopped.', false, 3), ('D', 'the subtraction from subsequent frames following contrast administration to generate a subtracted image showing only the contrast filled vessels.', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'When discussing radiation damage to the cell, which statement is FALSE?', null, 'Mammalian cell survival curves have a shoulder (linear-quadratic), not a straight line; the other statements are true.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'radiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Radiology): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Radiology", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'radiology'), null)
  returning id
)
insert into me_q select 'M14', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M14' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Indirect damage is caused by free radical.', false, 1), ('B', 'Water is major source of free radical.', false, 2), ('C', 'Mammalian cells have a linear survival response.', true, 3), ('D', 'Direct & indirect damage events can form chain events.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Standard protective body aprons', null, 'Standard aprons are about 0.25-0.35 mm lead equivalent (0.5 mm for fluoroscopy and interventional work); they protect against scatter, not the primary beam or high-energy gamma rays.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'radiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Radiology): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Radiology", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'radiology'), null)
  returning id
)
insert into me_q select 'M17', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M17' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'are used to protect the wearer from primary beam.', false, 1), ('B', 'should be about 0.25 mm lead equivalent.', true, 2), ('C', 'are effective against gamma radiation.', false, 3), ('D', 'are not used in children.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'All of the following are examples of EM waves, EXCEPT', null, 'Ultrasound is a mechanical (sound) wave that needs a medium; radio waves, gamma rays and microwaves are electromagnetic.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'radiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Radiology): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Radiology", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'radiology'), null)
  returning id
)
insert into me_q select 'M19', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M19' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Gamma rays', false, 1), ('B', 'Radio waves', false, 2), ('C', 'Microwaves', false, 3), ('D', 'Ultrasound waves', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Following are interactions between ultrasound & matter, EXCEPT', null, 'Acoustic impedance (density x speed of sound) is a property of tissue; reflection, absorption and refraction are interactions.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'radiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Radiology): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Radiology", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'radiology'), null)
  returning id
)
insert into me_q select 'M22', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M22' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Refraction.', false, 1), ('B', 'Acoustic Impedance', true, 2), ('C', 'Reflection', false, 3), ('D', 'Absorption', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M22';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following regarding Computed Tomography (CT) is TRUE?', null, 'Thinner slices reduce partial volume averaging and improve spatial (z-axis) resolution; longer scans do not reduce dose, fat is about -100 HU and barium is not used for obese patients.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'radiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Radiology): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Radiology", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'radiology'), null)
  returning id
)
insert into me_q select 'M25', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M25' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Reducing slice thickness increases spatial resolution.', true, 1), ('B', 'Increasing scanning time reduces patient dose.', false, 2), ('C', 'CT number is zero for fat.', false, 3), ('D', 'Barium contrast can be used for obese patients.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M25';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The CT X-ray generator supply', null, 'Modern CT uses compact high-frequency generators that can be mounted within the gantry (on the rotating part); not single-phase rectified units.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'radiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Radiology): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Radiology", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'radiology'), null)
  returning id
)
insert into me_q select 'M27', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M27' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'have special long leads.', false, 1), ('B', 'can be sited within the gantry with high frequency circuit.', true, 2), ('C', 'requires single-phase main supply.', false, 3), ('D', 'is commonly single-phase full wave rectified.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M27';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which following statement regarding MRI is INCORRECT?', null, 'STIR (short tau inversion recovery) suppresses FAT, not fluid; FLAIR suppresses fluid. The other statements are true.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'radiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Radiology): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Radiology", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'radiology'), null)
  returning id
)
insert into me_q select 'M28', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M28' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'STIR images are used to suppress the fluid signal.', true, 1), ('B', 'T1W image show water as dark signal.', false, 2), ('C', 'T2W image show CSF as bright signal.', false, 3), ('D', 'Fat signal is bright in both T1 & T2 images.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M28';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Contrast radiography of the genito-urinary system.

a) List the contrast radiographic studies of the genito-urinary system. (2 marks)', 'a) Contrast radiographic studies of the genito-urinary system: intravenous urography (IVU/ IVP); retrograde pyelography (contrast through ureteric catheters at cystoscopy); antegrade pyelography/ nephrostogram (through a nephrostomy); cystography; micturating cystourethrography (MCU/ VCUG); retrograde (ascending) urethrography (RGU); loopogram (ileal conduit); CT urography; and for the female genital tract hysterosalpingography (in males, vasography and cavernosography are rare studies).', null, '[{"point": "IVU/ IVP, retrograde pyelography, antegrade pyelography (nephrostogram), retrograde urethrogram (RGU/ ascending urethrogram), MCU, cystogram, hysterosalpingography (female genital), CT urography; loopogram", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'radiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Radiology): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Radiology", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-radio2019-s2', 1, null, null, (select id from public.specialisations where code = 'radiology'), null)
  returning id
)
insert into me_q select 'S2a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'S2a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S2a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S2a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S2a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Contrast radiography of the genito-urinary system.

b) Write a short note on the micturating cystourethrogram (MCU). (3 marks)', 'b) Micturating cystourethrogram (MCU): a fluoroscopic study of the bladder and urethra during filling and voiding. Indications: vesico-ureteric reflux (VUR) in children with urinary tract infection or hydronephrosis, posterior urethral valves in boys, urethral strictures and diverticula, bladder outlet obstruction, neurogenic bladder. Contraindication: active urinary infection (treat first), contrast allergy is relative. Preparation: explain the procedure (sedation not usual in children), consent, check pregnancy in women, antibiotic cover as per protocol. Technique: under aseptic precautions a fine urethral (feeding) catheter is passed into the bladder (or suprapubic puncture), urine is drained, and diluted water-soluble iodinated contrast (about 15-30%) is run in by gravity under intermittent pulsed fluoroscopy until the patient feels the urge to void (bladder capacity in children about (age + 2) x 30 mL). Images: early filling (ureteroceles), full bladder (frontal and oblique for reflux), voiding images with the catheter removed - oblique/ lateral views of the urethra (whole urethra in males), and a post-void image of residual urine and renal areas for reflux. VUR is graded I-V. Radiation protection: pulsed low-dose fluoroscopy, last-image hold, tight collimation, gonad shielding where possible.', null, '[{"point": "Indications (VUR in children, posterior urethral valves, recurrent UTI, urethral stricture/ bladder outlet), preparation/ consent, sterile catheter, contrast (diluted water-soluble iodinated) filled under fluoroscopy until urge to void", "marks": 1.5}, {"point": "Images: filling (bladder, reflux), oblique views of urethra during voiding (posterior urethra in males), post-void film; grade reflux; contraindication active UTI; radiation protection (pulsed fluoro, gonads)", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'radiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Radiology): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Radiology", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-radio2019-s2', 2, null, null, (select id from public.specialisations where code = 'radiology'), null)
  returning id
)
insert into me_q select 'S2b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'S2b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S2b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S2b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S2b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Ultrasound.

a) Briefly describe the ultrasound transducer. (3 marks)', 'a) The ultrasound transducer (probe) both produces and receives ultrasound using the piezoelectric effect: an electrical pulse makes the crystal vibrate and emit sound, and returning echoes make it vibrate and produce a voltage. Parts: (1) piezoelectric element(s) - usually lead zirconate titanate (PZT) with thin electrodes on each face; the resonant frequency depends on crystal thickness (half a wavelength - a thinner crystal gives a higher frequency); (2) backing (damping) block of epoxy with tungsten powder behind the crystal - absorbs backward sound and shortens the pulse, improving axial resolution; (3) matching layer(s) in front (quarter-wavelength thick) - reduce the impedance mismatch between crystal and skin; (4) acoustic lens and protective face - focus the beam; (5) acoustic insulator, plastic housing and cable. Modern probes are arrays of many small elements fired electronically to steer and focus the beam. Types: linear array (high frequency 7-15 MHz; thyroid, breast, vessels, musculoskeletal), curvilinear/ convex (2-6 MHz; abdomen, obstetrics), phased array/ sector (heart, between ribs), endocavity (transvaginal, transrectal). Higher frequency gives better resolution but less penetration. Coupling gel removes air between probe and skin.', null, '[{"point": "Converts electrical energy to sound and back (piezoelectric effect, PZT crystal); parts: crystal with electrodes, backing/ damping block, matching layer, acoustic lens, insulation, housing, cable", "marks": 2}, {"point": "Frequency set by crystal thickness (thinner = higher); types: linear, curvilinear/ convex, phased/ sector, endocavity; high frequency - superficial/ better resolution, low frequency - deeper", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'radiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Radiology): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Radiology", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-radio2019-s3', 1, null, null, (select id from public.specialisations where code = 'radiology'), null)
  returning id
)
insert into me_q select 'S3a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'S3a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S3a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S3a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S3a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Ultrasound.

b) What are the artefacts of USG? (2 marks)', 'b) Ultrasound artefacts: reverberation (repeated parallel lines between strong reflectors; comet-tail and ring-down artefacts from gas or metal); acoustic shadowing behind strongly reflecting or attenuating structures (gallstones, bone, calcification, gas); posterior acoustic enhancement behind fluid-filled structures (cysts, bladder); mirror-image artefact (e.g. liver seen above the diaphragm); refraction and edge (lateral) shadowing at curved margins; side-lobe and beam-width (slice thickness) artefacts giving false echoes in cysts or bladder; speed-propagation error (wrong depth or broken outline); anisotropy in tendons; and in Doppler, aliasing and blooming.', null, '[{"point": "Reverberation (comet tail, ring-down), acoustic shadowing, posterior acoustic enhancement, mirror image, refraction/ edge shadow, side lobe/ beam width, speed-propagation error, anisotropy; Doppler aliasing", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'radiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Radiology): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Radiology", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-radio2019-s3', 2, null, null, (select id from public.specialisations where code = 'radiology'), null)
  returning id
)
insert into me_q select 'S3b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'S3b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S3b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S3b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S3b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'How will you perform the dynamic MRI of the pituitary gland?', 'Dynamic contrast-enhanced MRI of the pituitary is done mainly to find small (micro-) adenomas (less than 10 mm) in Cushing''s disease, prolactinoma or acromegaly when routine images are normal.
Preparation: check the request and indication; complete MRI safety screening (pacemaker, implants, metal); explain, get consent; check renal function/ eGFR and allergy history for gadolinium; insert an IV cannula (antecubital) connected to the pressure injector; remove metal.
Positioning: supine, head first in the head coil, immobilised with pads; laser centred on the nasion (sella region).
Pre-contrast sequences: localiser; sagittal T1 and coronal T1 (thin slices 2-3 mm, small field of view about 16-20 cm, high matrix) through the sella; coronal T2 (fast spin echo); optional sagittal T2.
Dynamic series: a fast coronal T1-weighted sequence (fast spin echo or 3D gradient echo) of a few thin slices covering the gland is repeated every 10-30 seconds for about 2-3 minutes; gadolinium (half or standard dose, 0.05-0.1 mmol/kg) is injected as a bolus at the start of the second acquisition, followed by a saline flush.
Post-contrast: delayed coronal and sagittal T1-weighted images (with fat suppression if needed).
Review: images are viewed in sequence (cine) and as subtraction images or time-intensity curves. The normal pituitary (posterior lobe and infundibulum first, then the anterior lobe) enhances early and uniformly, while a microadenoma enhances more slowly and appears as a hypointense focus on early dynamic images (sometimes hyperintense on delayed images). The cavernous sinus, optic chiasm and stalk deviation are also assessed.', null, '[{"point": "Indication and preparation: suspected microadenoma (Cushing''s, prolactinoma, acromegaly); safety screening, consent, IV cannula, renal function; head coil, supine, centre on nasion/ sella", "marks": 1}, {"point": "Pre-contrast: sagittal and coronal thin (2-3 mm) T1 and coronal T2 through the sella, small FOV, high matrix", "marks": 1.5}, {"point": "Dynamic: coronal T1 (fast spin echo/ gradient) repeated every 10-30 s for about 2-3 min during and after a half-dose/ standard dose gadolinium bolus by injector, then delayed post-contrast coronal and sagittal T1", "marks": 1.5}, {"point": "Interpretation: normal gland enhances early and uniformly (posterior pituitary, infundibulum first); microadenoma enhances later/ less - hypointense on early dynamic images; review in cine, subtraction", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'radiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Printed as Section B Case I Q4 (10 marks); moved to Part II and re-marked to 5 because the rest of Case I repeats live questions."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Radiology): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Radiology", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'radiology'), null)
  returning id
)
insert into me_q select 'S5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'S5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
An Indian labourer was brought to the Emergency Department with a history of a fall from height while working at a construction site. He is confused and gives a history of loss of consciousness, vomiting and bleeding from the nose. On examination there is a rapid pulse rate, increased respiration, a few cut wounds and tenderness of the head, chest and abdomen. The ER physician says he is a case of polytrauma. You are the technologist attending the case. In this context, answer the following questions.

1. (i) What are the radiological imaging modalities required for this patient? (8 marks)
(ii) What are your preliminary findings? (6 marks) (14 marks)', '(i) Imaging modalities: in a polytrauma patient imaging follows the ATLS primary survey and his haemodynamic state.
- In the resuscitation bay (portable, quick): supine AP chest X-ray (pneumothorax, haemothorax, rib fractures, tube positions), AP pelvis (pelvic fractures), lateral cervical spine where CT is not immediately available, and eFAST ultrasound (free fluid in the abdomen and pericardium, pneumothorax, haemothorax).
- CT: urgent non-contrast CT head (loss of consciousness, confusion, vomiting and bleeding from the nose suggest a significant head injury and possible skull base or facial fracture) with CT cervical spine; once stable, contrast-enhanced CT of chest, abdomen and pelvis (whole-body trauma CT) for solid organ, vascular, spinal and pelvic injury; CT angiography when vascular injury is suspected.
- Others: X-rays of injured limbs and spine; MRI later for spinal cord or ligament injury and diffuse axonal injury; catheter angiography for embolisation of active bleeding.
The choice depends on stability (an unstable patient with a positive FAST goes to theatre), and every request is justified and done with ALARA.
(ii) Preliminary (expected) findings: head - scalp lacerations and haematoma, skull vault or base fracture (fluid in sphenoid sinus/ mastoid, pneumocephalus), nasal/ facial fractures, extradural or subdural haematoma, subarachnoid haemorrhage, contusions, cerebral oedema with mass effect; chest - rib fractures, pneumothorax or haemothorax, lung contusion, possibly widened mediastinum; abdomen - free fluid (haemoperitoneum) in Morison''s pouch, splenorenal recess and pelvis, liver, spleen or kidney laceration, free intraperitoneal gas if bowel is perforated; also vertebral, pelvic and limb fractures. Critical findings are reported immediately to the trauma team.', null, '[{"point": "(i) Resuscitation-room imaging: chest X-ray (supine AP), pelvis AP, (lateral C-spine), eFAST ultrasound - portable, done during primary survey", "marks": 3}, {"point": "(i) CT: non-contrast CT head and cervical spine (LOC, vomiting, epistaxis - base of skull/ facial fractures), whole-body contrast CT chest/ abdomen/ pelvis when stable; CT angiography if vascular injury", "marks": 3}, {"point": "(i) Others: limb/ spine X-rays, MRI later (spinal cord, diffuse axonal injury, ligaments), angiography/ embolisation for bleeding; choose by haemodynamic stability, ALARA", "marks": 2}, {"point": "(ii) Head: scalp lacerations, skull vault/ base fracture, facial (nasal) fractures, extradural/ subdural/ subarachnoid haemorrhage, contusion, oedema, pneumocephalus", "marks": 2}, {"point": "(ii) Chest: rib fractures, pneumothorax/ haemothorax, lung contusion, widened mediastinum; abdomen: free fluid (haemoperitoneum), liver/ spleen/ kidney laceration, free gas", "marks": 2}, {"point": "(ii) Spine and pelvis fractures, limb fractures; signs of shock (flat IVC); report critical findings at once", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'radiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 14,
    1512, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Radiology): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Radiology", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-radio2019-case2', 1, null, null, (select id from public.specialisations where code = 'radiology'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 8.5, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 3.5, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
An Indian labourer was brought to the Emergency Department with a history of a fall from height while working at a construction site. He is confused and gives a history of loss of consciousness, vomiting and bleeding from the nose. On examination there is a rapid pulse rate, increased respiration, a few cut wounds and tenderness of the head, chest and abdomen. The ER physician says he is a case of polytrauma. You are the technologist attending the case. In this context, answer the following questions.

2. (i) What is the role of an abdominal X-ray in this patient? (4 marks)
(ii) Describe the technique and positioning for the abdominal X-ray (AXR). (10 marks) (14 marks)', '(i) Role of the abdominal X-ray in this patient: in blunt abdominal trauma it has a limited role because FAST and contrast CT show solid organ injury and bleeding far better. It can still be done quickly with a mobile unit to show free intraperitoneal gas (bowel perforation - best on an erect chest X-ray or a left lateral decubitus view), fractures of the lower ribs, lumbar spine, transverse processes and pelvis, loss of the psoas shadow or organ outlines (retroperitoneal or intraperitoneal haematoma), displacement of bowel loops, foreign bodies and the position of tubes. It must never delay CT in an unstable or seriously injured patient.
(ii) Technique and positioning:
Preparation: check the request and the patient''s identity; explain the procedure; remove clothing with metal, belts and objects from the abdomen; ask female patients about pregnancy; keep spinal precautions - move the patient by log-rolling or slide the detector under him on the trolley; keep him monitored and accompanied by the nurse.
Supine AP abdomen (KUB): patient supine with arms by the sides away from the abdomen; median sagittal plane perpendicular to and centred on the detector/ table midline; no rotation (anterior superior iliac spines equidistant); detector (35 x 43 cm, lengthwise) positioned so that the symphysis pubis is at the lower border (and the diaphragm included in a second film or the erect chest X-ray if the patient is large); vertical central ray to the midline at the level of the iliac crests (L4); source-image distance 100 cm; exposure on arrested expiration.
Exposure: about 70-80 kVp with a grid (Bucky or grid cassette) to reduce scatter; short exposure time to reduce motion blur; collimate to the abdomen; gonad shielding for men where it does not hide the area of interest; right/ left anatomical markers.
Additional views: erect chest X-ray or erect abdomen (sitting 5-10 minutes first) for free gas under the diaphragm and air-fluid levels; if the patient cannot sit up - left lateral decubitus abdomen with a horizontal beam (free gas over the liver); cross-table lateral if needed.
Image quality: whole abdomen from diaphragm to symphysis, no rotation (spinous processes central), psoas margins and kidney outlines visible, no motion blur.', null, '[{"point": "(i) Limited role in blunt trauma (CT/ FAST better): pneumoperitoneum (perforation), fractures of lower ribs, spine, transverse processes and pelvis, loss of psoas/ organ outlines, displaced bowel, foreign bodies/ tubes; quick, portable", "marks": 4}, {"point": "(ii) Preparation: request/ identity, explain, remove metal/ clothing, pregnancy check if female, move carefully (spinal precautions, log-roll), monitor patient", "marks": 2}, {"point": "(ii) Supine AP: patient supine, MSP centred to table/ detector, no rotation, detector from diaphragm to symphysis pubis (pubic symphysis at lower border), central ray at iliac crests (L4), 100 cm SID, expiration", "marks": 4}, {"point": "(ii) Exposure about 70-80 kV with grid/ Bucky, short time, collimate, gonad shielding where it does not hide anatomy, markers; extra views: erect AP/ chest (free gas under diaphragm) or left lateral decubitus with horizontal beam when erect impossible; image criteria", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'radiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 14,
    1512, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Radiology): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Radiology", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-radio2019-case2', 2, null, null, (select id from public.specialisations where code = 'radiology'), null)
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 8.5, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 3.5, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
An Indian labourer was brought to the Emergency Department with a history of a fall from height while working at a construction site. He is confused and gives a history of loss of consciousness, vomiting and bleeding from the nose. On examination there is a rapid pulse rate, increased respiration, a few cut wounds and tenderness of the head, chest and abdomen. The ER physician says he is a case of polytrauma. You are the technologist attending the case. In this context, answer the following questions.

3. (i) What are the disadvantages of CT? (11 marks)
(ii) What are the contraindications of contrast in CT? (11 marks) (22 marks)', '(i) Disadvantages of CT:
1. Ionising radiation: the dose is much higher than plain radiography (CT head about 2 mSv, CT abdomen-pelvis about 8-10 mSv, whole-body trauma CT 15-20 mSv), increasing the lifetime risk of cancer; special care is needed in children and pregnancy, and repeat scans add up.
2. Contrast risks: iodinated contrast can cause allergic-like reactions, contrast-induced nephropathy, thyroid problems and extravasation injury.
3. Limited soft-tissue contrast compared with MRI: poor for the spinal cord, ligaments, posterior fossa, early ischaemic stroke, diffuse axonal injury, marrow and some liver lesions; not a functional study.
4. Artefacts: motion (a confused, restless patient), metal streaks (implants, foreign bodies, dental fillings), beam hardening (posterior fossa), partial volume and ring artefacts degrade images.
5. Practical limits: the patient must be moved to the scanner, so an unstable patient is at risk away from the resuscitation room; table weight and gantry size limits; high cost, need for trained staff, reliable power and maintenance; not available in every hospital in Bhutan, so referral delays may occur.
6. In this patient CT may miss injuries of ligaments, the spinal cord and some bowel and mesenteric injuries, and it is not used in an unstable patient (FAST and surgery first).
(ii) Contraindications to iodinated contrast in CT:
Absolute or strong contraindications: a previous severe (anaphylactoid) reaction to iodinated contrast; untreated hyperthyroidism or thyroid storm, and patients due for radioactive iodine treatment or thyroid scan (iodine load).
Relative contraindications/ risk factors (weigh risk against benefit and take precautions): renal impairment (eGFR below about 30 mL/min/1.73 m², acute kidney injury) and dehydration; diabetes, especially on metformin (withhold metformin for 48 hours after contrast when eGFR is low and check renal function); multiple myeloma and paraproteinaemia; previous mild reaction, asthma, multiple allergies (atopy); severe heart failure; phaeochromocytoma (hypertensive crisis risk mainly with ionic agents); myasthenia gravis; sickle cell disease; pregnancy (fetal thyroid) and breastfeeding (minor); poor venous access.
Precautions: in life-threatening trauma the scan is not delayed for blood results; use the lowest effective dose of non-ionic low- or iso-osmolar contrast; hydrate the patient; use premedication (steroid and antihistamine) only as per local protocol for a previous mild reaction; keep emergency drugs, oxygen and a resuscitation trolley ready; observe the patient for at least 30 minutes; document the contrast given.', null, '[{"point": "(i) Ionising radiation - higher dose than X-ray (e.g. CT abdomen about 8-10 mSv), cancer risk, care in children and pregnancy; repeated scans", "marks": 3}, {"point": "(i) Contrast-related risks (allergy, contrast nephropathy, extravasation); limited soft-tissue contrast compared with MRI (posterior fossa, spinal cord, ligaments, early infarct, diffuse axonal injury)", "marks": 3}, {"point": "(i) Artefacts (motion, metal streaks, beam hardening - posterior fossa, partial volume); unstable patient must be moved to the scanner; cost, availability, weight/ gantry limits, claustrophobia rare, needs trained staff and power", "marks": 3}, {"point": "(i) In this patient: may miss ligamentous/ cord injury, small bowel injury; not for an unstable patient (FAST/ surgery first)", "marks": 2}, {"point": "(ii) Absolute/ strong: previous severe (anaphylactoid) reaction to iodinated contrast; untreated hyperthyroidism/ thyroid storm or planned radioiodine therapy", "marks": 4}, {"point": "(ii) Relative/ risk factors: renal impairment (eGFR <30, acute kidney injury), dehydration, diabetes on metformin (stop after contrast if eGFR low), multiple myeloma, phaeochromocytoma (with ionic), severe asthma/ atopy, heart failure, pregnancy, myasthenia gravis, sickle cell disease", "marks": 4}, {"point": "(ii) Precautions: weigh benefit in trauma (do not delay life-saving scan), lowest dose of non-ionic low-osmolar contrast, hydration, premedication for previous mild reaction, resuscitation trolley ready, observe 30 min", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'radiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 22,
    2376, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Radiology): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Radiology", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-radio2019-case2', 3, null, null, (select id from public.specialisations where code = 'radiology'), null)
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 13.0, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.5, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.5, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The half-value layer (HVL) of an X-ray beam is the thickness of an absorber that', null, 'HVL is the thickness of material (usually mm of aluminium) that halves the intensity of the beam; it is a measure of beam quality.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'radiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Radiology): BCSE 2019, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'radiology'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Reduces the beam energy to half the kVp', false, 1), ('B', 'Absorbs all low-energy photons', false, 2), ('C', 'Reduces the beam intensity to half its original value', true, 3), ('D', 'Doubles the beam intensity', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following reduces the amount of scattered radiation produced in the patient?', null, 'Scatter rises with irradiated volume (field size and thickness) and with kVp; tight collimation reduces it.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'radiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Radiology): BCSE 2019, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'radiology'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Using a larger field size', false, 1), ('B', 'Increasing the kVp', false, 2), ('C', 'Increasing the thickness of the part examined', false, 3), ('D', 'Collimating the beam to a smaller field size', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The ''ten-day rule'' in radiation protection means that non-urgent X-ray examinations of the lower abdomen and pelvis of women of reproductive age are done within the first ten days', null, 'In the first ten days after the start of a period conception is very unlikely, so the risk of irradiating an early pregnancy is minimal.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'radiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Radiology): BCSE 2019, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'radiology'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'After the onset of menstruation', true, 1), ('B', 'After ovulation', false, 2), ('C', 'Before the expected menstrual period', false, 3), ('D', 'After the end of menstruation', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In helical (spiral) CT, pitch is defined as', null, 'Pitch = table feed per rotation / total collimated beam width; pitch above 1 lowers dose, below 1 overlaps the data.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'radiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Radiology): BCSE 2019, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'radiology'), null)
  returning id
)
insert into me_q select 'N4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Number of rotations per second', false, 1), ('B', 'Table movement per 360° rotation divided by the total beam collimation', true, 2), ('C', 'Slice thickness multiplied by the number of detector rows', false, 3), ('D', 'Total beam collimation divided by table movement per rotation', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Ring artefacts on a CT image are usually caused by', null, 'A detector element that reads wrongly gives a ring centred on the rotation axis (third-generation CT); motion and metal give streaks.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'radiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Radiology): BCSE 2019, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'radiology'), null)
  returning id
)
insert into me_q select 'N5', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Patient motion', false, 1), ('B', 'Metal implants', false, 2), ('C', 'A faulty or miscalibrated detector element', true, 3), ('D', 'Beam hardening by bone', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which tissue normally appears dark (low signal) on both T1- and T2-weighted MRI images?', null, 'Cortical bone has very few mobile protons and gives almost no signal on any sequence; CSF is bright on T2, fat is bright on T1.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'radiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Radiology): BCSE 2019, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'radiology'), null)
  returning id
)
insert into me_q select 'N6', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Cerebrospinal fluid', false, 1), ('B', 'Subcutaneous fat', false, 2), ('C', 'Cortical bone', true, 3), ('D', 'Grey matter', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N6';
commit;
