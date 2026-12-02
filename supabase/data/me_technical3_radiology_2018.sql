-- ME Paper III (Technical, Radiology): BCSE 2018, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'radiology', 'Radiology' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'radiology') is null then raise exception 'unknown specialisation radiology'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The atomic number of an atom is', null, 'The atomic number (Z) is the number of protons in the nucleus.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'radiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Radiology): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Radiology", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'radiology'), null)
  returning id
)
insert into me_q select 'M1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'the number of protons added to the number of neutrons.', false, 1), ('B', 'the number of protons.', true, 2), ('C', 'negatively charged.', false, 3), ('D', 'the mass of the atom.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The SI unit of absorbed dose is the', null, 'The gray (Gy = 1 J/kg) is the SI unit of absorbed dose; the rad is the old unit.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'radiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Radiology): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Radiology", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'radiology'), null)
  returning id
)
insert into me_q select 'M2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'roentgen', false, 1), ('B', 'rad', false, 2), ('C', 'gray', true, 3), ('D', 'rem', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which one of the following is NOT one of the cardinal principles of radiation protection?', null, 'The three cardinal principles are time, distance and shielding.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'radiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Radiology): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Radiology", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'radiology'), null)
  returning id
)
insert into me_q select 'M4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Frequency', true, 1), ('B', 'Time', false, 2), ('C', 'Shielding', false, 3), ('D', 'Distance', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'All of the following are key principles of radiation protection and safety EXCEPT', null, 'The ICRP principles are justification, optimisation (ALARA) and dose limitation; occupational exposure is a category of exposure, not a principle.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'radiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Radiology): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Radiology", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'radiology'), null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Justification - whether the benefit of the use of radiation outweighs the risk.', false, 1), ('B', 'Dose limits - exposures should be within the prescribed dose limits.', false, 2), ('C', 'Optimisation - keeping exposure as low as reasonably achievable.', false, 3), ('D', 'Occupational exposure - all exposures of workers incurred during the course of their work.', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A wave that consists of two perpendicular transverse components, one a vibrating electric field and the other a corresponding magnetic field, is called', null, 'An electromagnetic wave has oscillating electric and magnetic fields at right angles to each other and to the direction of travel.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'radiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Radiology): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Radiology", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'radiology'), null)
  returning id
)
insert into me_q select 'M7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'a sound wave.', false, 1), ('B', 'a radiation wave.', false, 2), ('C', 'an electromagnetic wave.', true, 3), ('D', 'an induction wave.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following has the shortest wavelength?', null, 'Gamma rays have the highest frequency and energy, so the shortest wavelength.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'radiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Radiology): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Radiology", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'radiology'), null)
  returning id
)
insert into me_q select 'M9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Radio waves', false, 1), ('B', 'Microwaves', false, 2), ('C', 'Light waves', false, 3), ('D', 'Gamma rays', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The target of an X-ray tube is usually made of', null, 'Tungsten is used for its high atomic number (74) and very high melting point.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'radiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Radiology): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Radiology", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'radiology'), null)
  returning id
)
insert into me_q select 'M10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'cobalt', false, 1), ('B', 'wood', false, 2), ('C', 'aluminium', false, 3), ('D', 'tungsten', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'If a radiographic image is over-exposed, which of the following exposure factor changes should be used to correct the problem?', null, 'Radiographic density is controlled mainly by mAs: halve the mAs to correct an over-exposed image.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'radiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Radiology): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Radiology", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'radiology'), null)
  returning id
)
insert into me_q select 'M12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M12' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Increase kVp', false, 1), ('B', 'Decrease mAs', true, 2), ('C', 'Decrease kVp', false, 3), ('D', 'Increase mAs', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The SID for the lateral projection of the cervical spine is', null, 'The lateral cervical spine is taken at 180 cm (72 in) SID to reduce magnification from the large object-image distance.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'radiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Radiology): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Radiology", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'radiology'), null)
  returning id
)
insert into me_q select 'M13', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M13' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '180 cm', true, 1), ('B', '130 cm', false, 2), ('C', '110 cm', false, 3), ('D', '100 cm', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In children with recurrent urinary tract infection, a micturating cystourethrogram is done to detect', null, 'MCU is done in children with recurrent UTI mainly to detect and grade vesico-ureteric reflux.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'radiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Radiology): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Radiology", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'radiology'), null)
  returning id
)
insert into me_q select 'M15', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M15' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'posterior urethral valves.', false, 1), ('B', 'vesico-ureteric reflux.', true, 2), ('C', 'bladder tumours.', false, 3), ('D', 'bladder infection.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Magnets that retain their magnetic property once they are magnetised are', null, 'Permanent magnets keep their magnetism once magnetised.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'radiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Radiology): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Radiology", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'radiology'), null)
  returning id
)
insert into me_q select 'M18', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M18' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'temporary magnets.', false, 1), ('B', 'super magnets.', false, 2), ('C', 'permanent magnets.', true, 3), ('D', 'electromagnets.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'All of the following are true regarding the use of protons in MR imaging EXCEPT', null, 'Other nuclei with an odd number of nucleons (e.g. 31P, 23Na, 13C, 19F) can be imaged; hydrogen is used because it is abundant and gives the strongest signal.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'radiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Radiology): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Radiology", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'radiology'), null)
  returning id
)
insert into me_q select 'M19', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M19' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'they are present in abundance in body water.', false, 1), ('B', 'other atoms cannot be used at all.', true, 2), ('C', 'the hydrogen atom has only one proton.', false, 3), ('D', 'they give the best and most intense signal among all nuclei.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'All of the following are true for a T2-weighted image, EXCEPT', null, '''Long T1 tissues are dark'' describes T1 weighting; on T2-weighted images tissues with long T2 (e.g. water) are bright.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'radiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Radiology): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Radiology", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'radiology'), null)
  returning id
)
insert into me_q select 'M20', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M20' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'tissues with long T1 relaxation times are dark.', true, 1), ('B', 'contrast is mainly due to the difference in the T2 decay times of tissues.', false, 2), ('C', 'water is bright.', false, 3), ('D', 'it uses a long TE.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M20';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Regarding diffusion-weighted imaging, all statements are true EXCEPT', null, 'Diffusion is directionally dependent (anisotropic, e.g. in white matter); DWI is acquired in several directions for this reason.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'radiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Radiology): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Radiology", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'radiology'), null)
  returning id
)
insert into me_q select 'M22', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M22' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'hyper-acute infarcts show bright signal.', false, 1), ('B', 'it has the property of directional independence.', true, 2), ('C', 'it exploits the random motion of water molecules.', false, 3), ('D', 'the ADC map shows the opposite signal to DWI.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M22';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The following are common CT artefacts, EXCEPT', null, 'Reverberation is an ultrasound artefact; motion, beam hardening and partial volume are CT artefacts.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'radiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Radiology): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Radiology", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'radiology'), null)
  returning id
)
insert into me_q select 'M24', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M24' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'motion artefact', false, 1), ('B', 'partial volume averaging artefact', false, 2), ('C', 'beam-hardening artefact', false, 3), ('D', 'reverberation artefact', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M24';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Regarding MDCT, all the following are true, EXCEPT', null, 'In MDCT the gantry rotates continuously (slip-ring technology) while the table moves.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'radiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Radiology): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Radiology", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'radiology'), null)
  returning id
)
insert into me_q select 'M25', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M25' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'faster acquisition and scanning time.', false, 1), ('B', 'larger anatomic coverage.', false, 2), ('C', 'the gantry is fixed.', true, 3), ('D', 'use of multiple rows of detectors.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M25';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'All the following statements about why interventional radiology is done are true, EXCEPT', null, 'Interventional procedures are minimally invasive and usually mean SHORTER hospital stays.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'radiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Radiology): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Radiology", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'radiology'), null)
  returning id
)
insert into me_q select 'M28', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M28' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'longer hospital stays after the intervention.', true, 1), ('B', 'structures are typically accessed through a tiny nick in the skin.', false, 2), ('C', 'better quality of life for patients.', false, 3), ('D', 'high-intensity localised treatment.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M28';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which artery is NOT part of the circle of Willis?', null, 'The middle cerebral artery is a branch of the internal carotid but is not part of the circle; the circle comprises the anterior communicating, anterior cerebral, internal carotid, posterior communicating and posterior cerebral arteries.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'radiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Radiology): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Radiology", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'radiology'), null)
  returning id
)
insert into me_q select 'M29', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M29' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Middle cerebral artery', true, 1), ('B', 'Internal carotid artery', false, 2), ('C', 'Posterior cerebral artery', false, 3), ('D', 'Anterior cerebral artery', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M29';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The superior vena cava drains blood into the', null, 'The superior vena cava returns blood from the upper body to the right atrium.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'radiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Radiology): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Radiology", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'radiology'), null)
  returning id
)
insert into me_q select 'M30', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M30' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'left atrium.', false, 1), ('B', 'right ventricle.', false, 2), ('C', 'right atrium.', true, 3), ('D', 'inferior vena cava.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M30';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on radiographic projections.

a) Write the part position, centring and FFD for a chest X-ray PA view with the air-gap technique. (4 marks)', 'a) Chest PA with the air-gap technique:
Patient position: erect, facing the image receptor, chin raised and resting so it is out of the lung fields; the median sagittal plane is perpendicular to the receptor with no rotation (sternoclavicular joints equidistant); the backs of the hands are placed on the hips (or arms around the stand) and the shoulders rolled forward to move the scapulae clear of the lung fields; exposure on full arrested inspiration (second breath).
Air gap: instead of using a grid, the patient stands about 10-15 cm away from the image receptor. Scattered radiation leaving the patient at an angle mostly misses the receptor across this gap, so image contrast is improved without a grid. Because the larger object-image distance increases magnification and unsharpness, the FFD is increased to about 300 cm (10 ft) compared with the usual 180 cm; a high kVp technique is used.
Centring: horizontal central ray, perpendicular to the receptor, to the level of T7 (about the inferior angles of the scapulae, roughly 18-20 cm below the vertebra prominens); collimate to include both lung apices, costophrenic angles and lateral rib margins. Apply markers and protect the patient (collimation, lead where appropriate).', null, '[{"point": "Patient erect facing the detector, chin raised, shoulders rotated forward (scapulae out of lung fields), hands on hips/ back of hands, arms forward; MSP perpendicular, no rotation; full inspiration", "marks": 1.5}, {"point": "Centring: horizontal central ray at T7 (about 18-20 cm below vertebra prominens / inferior angle of scapula), collimated to lung fields", "marks": 1}, {"point": "Air gap: patient placed about 10-15 cm away from the detector, no grid; FFD increased (about 300 cm/ 10 ft) to offset magnification; high kVp; scatter falls off across the gap", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'radiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Radiology): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Radiology", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-radio2018-s1', 1, null, null, (select id from public.specialisations where code = 'radiology'), null)
  returning id
)
insert into me_q select 'S1a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'S1a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 2.5, 1 from me_q where key = 'S1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S1a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on radiographic projections.

b) What is Towne''s view (projection)? (1 mark)', 'b) Towne''s view is the AP axial (fronto-occipital) projection of the skull: with the patient supine and the orbito-meatal line perpendicular to the receptor, the central ray is angled 30 degrees caudally (37 degrees to the infra-orbito-meatal line), entering about 6 cm above the glabella and passing through the foramen magnum. It shows the occipital bone, the foramen magnum with the dorsum sellae and posterior clinoids within it, and the petrous ridges symmetrically.', null, '[{"point": "Towne''s: AP axial projection of the skull/ occiput, central ray 30 degrees caudal to OML (37 degrees to IOML) through about 6 cm above the glabella to the foramen magnum; shows occipital bone, foramen magnum, dorsum sellae, petrous ridges", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'radiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Radiology): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Radiology", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-radio2018-s1', 2, null, null, (select id from public.specialisations where code = 'radiology'), null)
  returning id
)
insert into me_q select 'S1b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'S1b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S1b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on medical radiation.

a) What are the sources of medical radiation? (3 marks)', 'a) Sources of medical radiation:
1. Diagnostic radiology - X-ray tubes used for plain radiography, fluoroscopy, mobile radiography, CT, mammography, dental radiography, angiography and interventional radiology, and bone densitometry (DEXA).
2. Nuclear medicine - radioactive substances (radiopharmaceuticals such as technetium-99m, iodine-131, fluorine-18) given to patients for imaging (gamma camera, SPECT, PET) and therapy; the patient becomes a source too.
3. Radiotherapy - linear accelerators, cobalt-60 units, and sealed sources used in brachytherapy.
(Sealed calibration sources and radioactive waste are minor sources in hospitals.)', null, '[{"point": "Diagnostic radiology: radiography, fluoroscopy, CT, mammography, dental, interventional/ angiography, DEXA (X-ray tubes)", "marks": 1.5}, {"point": "Nuclear medicine (radiopharmaceuticals, gamma camera/ SPECT/ PET) and radiotherapy (linear accelerators, cobalt-60, brachytherapy sources)", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'radiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Radiology): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Radiology", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-radio2018-s3', 1, null, null, (select id from public.specialisations where code = 'radiology'), null)
  returning id
)
insert into me_q select 'S3a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'S3a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S3a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S3a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S3a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on medical radiation.

b) Write briefly how you would practise radiation protection for patients. (2 marks)', 'b) Radiation protection for patients:
- Justification: do the examination only when the referral is clinically justified; consider ultrasound or MRI instead; avoid repeat examinations by checking previous images.
- Optimisation (ALARA): correct patient identification and positioning to avoid repeats; tight collimation; proper filtration; high kVp and low mAs where suitable; fast image receptors and correct exposure charts/ automatic exposure control; low-dose and paediatric CT protocols.
- Shielding of the gonads, thyroid or breasts where it does not hide the area of interest.
- Pregnancy: ask women of reproductive age about pregnancy (10-day rule/ last menstrual period) before abdominal and pelvic examinations.
- Immobilisation for children; record doses and compare with diagnostic reference levels; regular quality control of equipment.', null, '[{"point": "Justification of each request; optimisation (ALARA): correct technique, collimation, filtration, high kVp/ low mAs, fast detectors, avoid repeats, gonad/ thyroid shielding where useful, pregnancy check (10-day rule/ LMP), immobilisation, dose records/ DRLs; use non-ionising alternatives (US, MRI)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'radiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Radiology): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Radiology", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-radio2018-s3', 2, null, null, (select id from public.specialisations where code = 'radiology'), null)
  returning id
)
insert into me_q select 'S3b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'S3b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S3b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S3b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S3b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'What are the advantages and disadvantages of ultrasonography?', 'Advantages:
1. No ionising radiation - safe in pregnancy and for children, and can be repeated as often as needed.
2. Real-time, dynamic imaging: movement of the heart, fetus and bowel can be seen; it guides biopsies, aspirations and drainage.
3. Portable - can be done at the bedside, in the emergency room, ICU or theatre.
4. Relatively cheap, widely available and quick; usually needs no contrast and little preparation.
5. Doppler shows blood flow and its direction and velocity.
6. Very good at telling cystic from solid lesions and at showing soft tissue organs such as the liver, gallbladder, kidneys, thyroid, uterus and ovaries.
Disadvantages:
1. Highly operator dependent - quality depends on the skill of the person scanning, and static images are hard to review later.
2. Cannot pass through bone or gas, so the brain in adults, lungs, bowel behind gas and bone interiors are poorly seen.
3. Limited penetration in obese patients and for deep structures.
4. Small field of view, so overall anatomy is less clear than on CT or MRI.
5. Prone to artefacts (reverberation, shadowing, mirror image), which can mislead.', null, '[{"point": "Advantages: no ionising radiation - safe in pregnancy/ children, repeatable; real-time/ dynamic imaging and guidance for procedures; portable/ bedside; cheap, widely available; Doppler for blood flow; good soft tissue/ fluid-solid distinction; no contrast or preparation usually", "marks": 3}, {"point": "Disadvantages: operator dependent; poor penetration of bone and gas (bowel gas, lungs), limited in obesity; limited field of view; artefacts; poorer for deep structures and overall anatomy; images harder to review later", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'radiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Radiology): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Radiology", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'radiology'), null)
  returning id
)
insert into me_q select 'S4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'S4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Write the normal CSF flow pathway of the brain.', 'Cerebrospinal fluid is produced mainly by the choroid plexus in the lateral ventricles (also in the third and fourth ventricles) - about 500 ml a day, with about 150 ml present at any time.
Pathway:
Lateral ventricles -> interventricular foramina (foramina of Monro) -> third ventricle -> cerebral aqueduct (aqueduct of Sylvius) -> fourth ventricle -> out through the median aperture (foramen of Magendie) and the two lateral apertures (foramina of Luschka) -> subarachnoid space, via the cisterns (cisterna magna, pontine and other basal cisterns) -> around the brain and spinal cord (a small amount enters the central canal of the cord) -> up over the cerebral convexities -> absorbed through the arachnoid villi and granulations into the dural venous sinuses, mainly the superior sagittal sinus, and so into the venous blood.
A block anywhere along this path (e.g. aqueduct stenosis) causes obstructive hydrocephalus; poor absorption causes communicating hydrocephalus.', null, '[{"point": "Production: choroid plexus of the lateral ventricles (mainly), also third and fourth ventricles; about 500 ml/day, volume about 150 ml", "marks": 1}, {"point": "Lateral ventricles -> interventricular foramina (of Monro) -> third ventricle -> cerebral aqueduct (of Sylvius) -> fourth ventricle", "marks": 2}, {"point": "Fourth ventricle -> median aperture (foramen of Magendie) and two lateral apertures (foramina of Luschka) -> subarachnoid space/ cisterns (cisterna magna), around brain and spinal cord (central canal)", "marks": 1}, {"point": "Absorption: arachnoid villi/ granulations into the dural venous sinuses (superior sagittal sinus) -> venous blood", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'radiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Radiology): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Radiology", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'radiology'), null)
  returning id
)
insert into me_q select 'S5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'S5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I
A 55-year-old man, a known case of hypertension, diabetes mellitus and peptic ulcer disease, presented to the emergency department with shortness of breath, generalised abdominal pain with distension, and generalised weakness. His vital signs show a high pulse rate and hypotension. The emergency physician advised urgent bedside ultrasonography, an urgent X-ray of the abdomen, CT abdomen and MRI brain. In this case scenario, answer the following.

Q1. Answer the following.
(i) What radiological imaging is required for this patient? (8 marks)
(ii) What are the probable findings? (8 marks) (16 marks)', '(i) The likely problem is an acute abdomen with shock in a patient with peptic ulcer disease - most probably a perforated peptic ulcer with peritonitis (other causes such as acute pancreatitis, mesenteric ischaemia or a leaking aortic aneurysm must be excluded). Imaging in order:
1. Bedside ultrasound (eFAST) - quick, no transfer of an unstable patient: free fluid, aorta, gallbladder, pancreas, kidneys, pleural effusion.
2. Erect chest X-ray - the best plain film for free intraperitoneal gas under the diaphragm; also shows the lungs (cause of breathlessness, aspiration, effusion).
3. Abdominal X-ray - supine; if the patient cannot sit or stand, a left lateral decubitus view with a horizontal beam to show free gas.
4. CT abdomen and pelvis with IV contrast (after resuscitation, checking renal function and metformin use; water-soluble oral contrast if needed) - the most accurate test for perforation, its site and complications, and for other causes.
5. MRI brain is not a first-line test in an acute abdomen with hypotension; generalised weakness is more likely due to shock, sepsis or hypo-/hyperglycaemia. If there are focal neurological signs, a CT brain is quicker and safer; MRI can follow when the patient is stable.
(ii) Probable findings:
- Pneumoperitoneum: crescent of air under the right hemidiaphragm on the erect chest X-ray; on supine films Rigler''s (double wall) sign, falciform ligament sign or the ''football'' sign; on CT, free gas anterior to the liver and around the stomach/ duodenum.
- Free fluid in the peritoneal cavity (Morison''s pouch, paracolic gutters, pelvis), possibly with fat stranding and peritoneal enhancement (peritonitis).
- At the ulcer site: thickened gastric antrum or duodenal wall, a focal wall defect, extraluminal gas bubbles or leak of oral contrast.
- Paralytic ileus: dilated small and large bowel loops with air-fluid levels.
- Chest: basal atelectasis or pleural effusion.
- Findings of alternative diagnoses if present: swollen pancreas with peripancreatic fluid; bowel wall thickening and poor enhancement in ischaemia; aortic aneurysm with retroperitoneal haematoma.', null, '[{"point": "(i) Bedside ultrasound/ eFAST first (unstable patient): free fluid, aorta, gallbladder, kidneys, pleura", "marks": 2}, {"point": "(i) Erect chest X-ray (free gas under diaphragm; lungs for SOB) and abdominal X-ray (supine; left lateral decubitus if cannot stand)", "marks": 2.5}, {"point": "(i) CT abdomen and pelvis with IV contrast when stable and renal function allows (oral water-soluble contrast if needed) - best to show perforation site, peritonitis, other causes", "marks": 2.5}, {"point": "(i) MRI brain not first-line for an acute abdomen in shock; CT brain if focal neurology; ECG/ echo for SOB (non-radiological note)", "marks": 1}, {"point": "(ii) Perforated peptic ulcer: pneumoperitoneum (air under diaphragm, Rigler''s sign, football sign), free fluid, thickened duodenum/ antrum, extraluminal gas/ contrast leak", "marks": 4}, {"point": "(ii) Other possible findings/ differentials: dilated bowel loops/ ileus or obstruction, pancreatitis, mesenteric ischaemia, ruptured AAA, pleural effusion/ basal consolidation", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'radiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 16,
    1728, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Case re-marked to total 50 after repeat parts were dropped; model answers assume a suspected perforated peptic ulcer with shock - a radiographer/ radiologist should check."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Radiology): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Radiology", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-radio2018-case1', 1, null, null, (select id from public.specialisations where code = 'radiology'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.5, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.5, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I
A 55-year-old man, a known case of hypertension, diabetes mellitus and peptic ulcer disease, presented to the emergency department with shortness of breath, generalised abdominal pain with distension, and generalised weakness. His vital signs show a high pulse rate and hypotension. The emergency physician advised urgent bedside ultrasonography, an urgent X-ray of the abdomen, CT abdomen and MRI brain. In this case scenario, answer the following.

Q2. What are the probable ultrasound findings of the abdomen in this case? Describe what you would look for and the significance of each finding. (14 marks)', 'Bedside ultrasound in this patient would look for:
1. Free fluid - anechoic or, with infection or food debris, echogenic fluid with septations in Morison''s pouch, the splenorenal recess, the paracolic gutters and the pelvis (pouch of Douglas/ rectovesical pouch). It indicates peritonitis from a perforation (or blood if there is bleeding).
2. Free intraperitoneal gas - a bright echogenic line with reverberation (''dirty'' shadowing) between the anterior abdominal wall and the liver that moves with patient position, an enhanced peritoneal stripe, and a liver that cannot be seen clearly from the front. This strongly suggests a hollow viscus perforation.
3. Bowel changes - dilated, fluid-filled small bowel loops with reduced or absent peristalsis (paralytic ileus); thickening of the gastric antrum or duodenal wall near the ulcer; localised collections or abscess near the stomach/ duodenum or under the diaphragm.
4. Other causes of an acute abdomen with shock - the abdominal aorta (aneurysm, rupture with retroperitoneal haematoma); gallbladder (stones, wall thickening, pericholecystic fluid); pancreas (enlargement, peripancreatic fluid in pancreatitis); kidneys (hydronephrosis).
5. Volume status - a small, collapsing IVC suggests hypovolaemia.
6. Chest - pleural effusion or lung consolidation at the bases (may explain breathlessness).
Limits: gas, pain, distension and obesity limit the scan, and ultrasound cannot reliably show the site of perforation, so CT is needed once the patient is stable.', null, '[{"point": "Free fluid: anechoic/ echogenic (complex, debris) fluid in Morison''s pouch, splenorenal recess, paracolic gutters, pelvis - peritonitis/ blood", "marks": 3}, {"point": "Free intraperitoneal gas: bright echogenic line with reverberation/ dirty shadowing anterior to the liver, enhanced peritoneal stripe sign, obscures liver - suggests perforation", "marks": 3}, {"point": "Bowel: dilated fluid-filled loops, reduced/ absent peristalsis (ileus); thickened gastric antrum/ duodenal wall; collections/ abscess", "marks": 3}, {"point": "Exclude other causes: aorta (AAA/ rupture), gallbladder (cholecystitis, stones), pancreas (pancreatitis), kidneys/ obstruction, IVC (collapsed = hypovolaemia)", "marks": 3}, {"point": "Chest/ others: pleural effusion, limitations (gas, pain, obesity) and need for CT", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'radiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 14,
    1512, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Case re-marked to total 50 after repeat parts were dropped; model answers assume a suspected perforated peptic ulcer with shock - a radiographer/ radiologist should check."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Radiology): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Radiology", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-radio2018-case1', 2, null, null, (select id from public.specialisations where code = 'radiology'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 8.5, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 3.5, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I
A 55-year-old man, a known case of hypertension, diabetes mellitus and peptic ulcer disease, presented to the emergency department with shortness of breath, generalised abdominal pain with distension, and generalised weakness. His vital signs show a high pulse rate and hypotension. The emergency physician advised urgent bedside ultrasonography, an urgent X-ray of the abdomen, CT abdomen and MRI brain. In this case scenario, answer the following.

Q3. Answer the following on the X-ray examination.
(i) Explain how you would perform the urgent abdominal X-ray in this case. (10 marks)
(ii) What are the disadvantages of portable (mobile) X-ray? (10 marks) (20 marks)', '(i) Performing the urgent abdominal X-ray:
Preparation: check the request and the patient''s identity; explain the procedure; remove metal objects and clothing over the area; since the patient is unstable (tachycardia, hypotension), keep monitoring and resuscitation in place, work with the nursing staff, and do the examination at the bedside or with a doctor accompanying the patient; follow infection control.
Views:
1. Erect chest X-ray (PA if he can stand, otherwise AP sitting) - the most sensitive plain film for free gas under the diaphragm. Keep the patient upright for 5-10 minutes before the exposure so that free gas rises.
2. Supine AP abdomen - patient supine, median sagittal plane centred to the midline of the table/ receptor, no rotation; receptor to include from the diaphragm to the symphysis pubis; central ray vertical to the level of the iliac crests (L3-L4); exposure on arrested expiration; about 70-80 kVp with a grid.
3. If he cannot sit or stand: left lateral decubitus abdomen - lying on the left side for 5-10 minutes, right side up, horizontal beam, centred so that the right flank and the edge of the liver (where free gas collects) are included; or an erect AP abdomen including the diaphragm.
Use correct markers (including ''erect'' or ''decubitus'' and the side), collimate, protect staff and other people (aprons, 2 m distance), check the image quality before the patient leaves and report urgently to the radiologist/ physician.
(ii) Disadvantages of portable X-ray:
Image quality - lower-output generators limit kVp and mAs, so long exposure times and motion blur; grids are hard to align, causing grid cut-off, or are not used, so more scatter; difficult positioning and alignment of the beam and receptor in bed (rotation, angulation, incorrect SID); artefacts from the bed, monitoring leads, tubes and clothing; horizontal beam views are difficult. Overall diagnostic quality is lower than in the department, with more repeats.
Radiation safety - scatter is produced in an open ward, exposing staff, other patients and visitors who cannot be fully shielded; staff must wear aprons and keep 2 m away.
Practical - the machines are heavy and hard to move in small rooms and lifts; battery charge and power supply problems; limited range of views and projections; infection control risk when the machine moves between wards; discomfort and risk for the patient when lifting onto the receptor; higher maintenance cost.', null, '[{"point": "(i) Preparation: check request and identity, explain, remove metal; pregnancy not relevant (male); monitor unstable patient, staff help, infection control; keep patient in position for 5-10 min before horizontal beam view so free gas rises", "marks": 2.5}, {"point": "(i) Erect chest X-ray PA/ AP (best for free gas) and supine AP abdomen: patient supine, MSP centred, receptor from diaphragm to symphysis pubis, central ray to iliac crests (L3-L4), exposure on expiration", "marks": 3}, {"point": "(i) If patient cannot sit/ stand: left lateral decubitus (right side up) with horizontal beam centred to include right flank/ liver edge; or erect AP abdomen including diaphragm", "marks": 2.5}, {"point": "(i) Exposure factors (about 70-80 kVp, grid), collimation, markers incl. erect/ decubitus marker, radiation protection of staff and others, image check", "marks": 2}, {"point": "(ii) Image quality: lower output generators, limited kV/ mAs, no/ misaligned grid, poor positioning, difficult SID and alignment (horizontal beam), more scatter/ grid cut-off, artefacts from lines and bed", "marks": 4}, {"point": "(ii) Radiation safety: scatter to staff, other patients and visitors in the ward; need for 2 m distance/ aprons", "marks": 2.5}, {"point": "(ii) Practical: limited views, heavy machine/ space, battery and power, infection control, patient discomfort, more repeats, cost/ maintenance", "marks": 3.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'radiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Case re-marked to total 50 after repeat parts were dropped; model answers assume a suspected perforated peptic ulcer with shock - a radiographer/ radiologist should check."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Radiology): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Radiology", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-radio2018-case1', 3, null, null, (select id from public.specialisations where code = 'radiology'), null)
  returning id
)
insert into me_q select 'C1Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C1Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 12.0, 1 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.0, 2 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.0, 3 from me_q where key = 'C1Q3';
commit;
