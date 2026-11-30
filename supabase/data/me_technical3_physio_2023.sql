-- ME Paper III (Technical, Physiotherapy): BCSE 2023, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'physiotherapy', 'Physiotherapy' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'physiotherapy') is null then raise exception 'unknown specialisation physiotherapy'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A 46 years old patient was diagnosed with ARDS. The patient is on lung protective ventilation. ABG shows pH-7.1, paO2 – 47mmHg, paCO2 – 60mmHg, HCO3 – 18 mEq/L. What type of respiratory failure does the patient show?', null, 'Low PaO₂ (hypoxaemia) and high PaCO₂ (hypercapnia) together: mixed (type I and II) failure.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'physiotherapy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Physiotherapy): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Physiotherapy", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'physiotherapy'), null)
  returning id
)
insert into me_q select 'M1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Hypoxic respiratory failure', false, 1), ('B', 'Mixed respiratory failure', true, 2), ('C', 'Hypercapnic respiratory failure', false, 3), ('D', 'COPD', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'This type of spinal cord injury is most associated with increased upper limb functional impairments compared to lower limbs.', null, 'Central cord syndrome affects the arms more than the legs.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'physiotherapy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Physiotherapy): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Physiotherapy", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'physiotherapy'), null)
  returning id
)
insert into me_q select 'M4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Posterior cord syndrome', false, 1), ('B', 'Anterior cord syndrome', false, 2), ('C', 'Brown-Sequard syndrome', false, 3), ('D', 'Central cord syndrome', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A physiotherapist chooses to use therapeutic ultrasound for deep heating of the quadriceps muscle. Which set of ultrasound parameters will be MOST effective at increasing the temperature of tissue 3.0 centimeters deep?', null, '1 MHz reaches deep tissue (3-5 cm); continuous (100%) mode gives thermal effects.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'physiotherapy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Physiotherapy): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Physiotherapy", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'physiotherapy'), null)
  returning id
)
insert into me_q select 'M5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '1.0 MHz, 1.5 W/cm², 100% duty cycle', true, 1), ('B', '3.0 MHz, 1.5 W/cm², 100% duty cycle', false, 2), ('C', '3.0 MHz, 1.5 W/cm², 50% duty cycle', false, 3), ('D', '1.0 MHz, 1.5 W/cm², 50% duty cycle', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following tendons are inflamed or involved in the De Quervains tenosynovitis?', null, 'APL and EPB in the first dorsal compartment.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'physiotherapy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Physiotherapy): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Physiotherapy", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'physiotherapy'), null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ECRL and APB', false, 1), ('B', 'APL and EPB', true, 2), ('C', 'FPL and APL', false, 3), ('D', 'FPL and EPB', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'You are assessing a traumatic brain injury patient and notes that the patient is very agitated, moving around his bed almost non-stop, requiring restraints at times. The patient is also very confused and follows very few one-step commands. According to the Rancho Los Amigos Levels of Cognitive Function Scale, your patient is at:', null, 'Rancho level IV: confused-agitated.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'physiotherapy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Physiotherapy): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Physiotherapy", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'physiotherapy'), null)
  returning id
)
insert into me_q select 'M7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Level IV', true, 1), ('B', 'Level V', false, 2), ('C', 'Level III', false, 3), ('D', 'Level II', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A 17-year-old male athlete is being evaluated by a physiotherapist. The patient reports pain with running and has a sharp pain over the patellar tendon, particularly on the tibial tubercle. Which of the following disorders is MOST likely present?', null, 'Osgood-Schlatter: tibial tubercle apophysitis in adolescent athletes.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'physiotherapy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Physiotherapy): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Physiotherapy", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'physiotherapy'), null)
  returning id
)
insert into me_q select 'M9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Legg-Calvé-Perthes’ disease', false, 1), ('B', 'Pes anserine bursitis', false, 2), ('C', 'Osgood-Schlatter disease', true, 3), ('D', 'Chondromalacia patellae', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A physiotherapist is planning a treatment program for a patient who is recently diagnosed with lumbar spinal stenosis. The program would consist of conservative treatment modalities, including exercise and activity. Which of the following is LEAST likely included in the exercise program?', null, 'Lumbar extension narrows the canal and worsens stenosis symptoms; flexion-based exercises are used.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'physiotherapy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Physiotherapy): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Physiotherapy", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'physiotherapy'), null)
  returning id
)
insert into me_q select 'M12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M12' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Inclined treadmill testing', false, 1), ('B', 'Lumbar extension exercise', true, 2), ('C', 'Abdominal muscle strengthening', false, 3), ('D', 'Spinal flexion exercise', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'You are assessing a comatosed patient who is breathing independently in the intensive care unit. During the assessment of the range of motion of the right upper extremity, you notice that the patient is breathing unusually. The pattern is an increase in breathing rate and depth followed by brief pauses in breathing. You should notify the appropriate personnel that the patient is exhibiting which of the following patterns?', null, 'Cheyne-Stokes: waxing-waning breathing with apnoeic pauses.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'physiotherapy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Physiotherapy): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Physiotherapy", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'physiotherapy'), null)
  returning id
)
insert into me_q select 'M13', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M13' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Kussmaul respiration', false, 1), ('B', 'Paroxysmal nocturnal dyspnea', false, 2), ('C', 'Biot’s respiration', false, 3), ('D', 'Cheyne-Stokes respiration', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A 35 years old patient was found unconscious on the medical floor. The nurse on the floor called for your help. You have checked for pulse and it was present. Patient has no chest movement and no lung sounds on auscultation, what intervention do you do next instantly?', null, 'Pulse present but no breathing: give rescue ventilation with a bag-mask.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'physiotherapy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Physiotherapy): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Physiotherapy", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'physiotherapy'), null)
  returning id
)
insert into me_q select 'M14', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M14' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Bag mask ventilation', true, 1), ('B', 'CPR', false, 2), ('C', 'Defibrillate', false, 3), ('D', 'Wait for physician to arrive', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Healing of injuries occurs in three phases: inflammation phase, proliferation phase, and remodelling phase. Which of the following occurs during the inflammation phase?', null, 'Neutrophil migration happens in the inflammatory phase.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'physiotherapy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Physiotherapy): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Physiotherapy", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'physiotherapy'), null)
  returning id
)
insert into me_q select 'M15', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M15' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Increased proteoglycans', false, 1), ('B', 'Increased extracellular collagen synthesis', false, 2), ('C', 'Neutrophil migration', true, 3), ('D', 'Wound contraction', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A female patient reveals that there are times when her hands usually fall asleep. On history taking, the patient says that things usually slip from her fingers, without her noticing. The numbness is usually severe at night. Which of the following statements relate to these symptoms?', null, 'Night numbness and dropping objects: carpal tunnel syndrome (median nerve).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'physiotherapy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Physiotherapy): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Physiotherapy", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'physiotherapy'), null)
  returning id
)
insert into me_q select 'M16', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M16' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Radial groove syndrome', false, 1), ('B', 'Guyon’s tunnel syndrome', false, 2), ('C', 'Carpal tunnel syndrome', true, 3), ('D', 'Cubital tunnel syndrome', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A 40-year-old female patient receiving treatment in the therapy gym begins to have a great increase in pain in her left arm which she describes as an “intense burning.” The arm also swells, turns slightly blue, and is extremely sensitive. The pain does not subside, despite several days’ rest. Which of the following is the MOST likely source of the pain?', null, 'Burning pain, swelling, colour change and hypersensitivity: CRPS/ reflex sympathetic dystrophy.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'physiotherapy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Physiotherapy): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Physiotherapy", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'physiotherapy'), null)
  returning id
)
insert into me_q select 'M18', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M18' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Reflex sympathetic dystrophy', true, 1), ('B', 'Systemic Lupus Erythematosus', false, 2), ('C', 'Rheumatoid arthritis', false, 3), ('D', 'Myocardial infarction', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is the appropriate depth of chest compression for an adult in BLS?', null, 'Adult compressions about 2 inches (5-6 cm).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'physiotherapy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Physiotherapy): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Physiotherapy", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'physiotherapy'), null)
  returning id
)
insert into me_q select 'M20', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M20' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '4 inches', false, 1), ('B', '3 inches', false, 2), ('C', '2 inches', true, 3), ('D', '1 inch', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M20';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A physiotherapist is treating an elderly patient after a prolonged admission in an acute care facility. The patient is maintained on pain medications and diuretics. Before starting an exercise session, the patient complains of fatigue, leg cramps and palpitations. The therapist suspects that these signs and symptoms are indicative of:', null, 'Diuretics cause hypokalaemia: fatigue, cramps, palpitations.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'physiotherapy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Physiotherapy): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Physiotherapy", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'physiotherapy'), null)
  returning id
)
insert into me_q select 'M21', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M21' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Hyperglycemia', false, 1), ('B', 'Hypokalemia', true, 2), ('C', 'Arterial claudication', false, 3), ('D', 'Deep vein thrombosis', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which muscle of the rotator cuff is the primary muscle force for external rotation of the shoulder?', null, 'Infraspinatus is the main external rotator.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'physiotherapy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Physiotherapy): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Physiotherapy", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'physiotherapy'), null)
  returning id
)
insert into me_q select 'M22', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M22' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Supraspinatus', false, 1), ('B', 'Teres minor', false, 2), ('C', 'Infraspinatus', true, 3), ('D', 'Subscapularis', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M22';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The presence of increased amount of reduced Hb in blood causes:', null, 'More than 5 g/dL reduced Hb causes cyanosis.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'physiotherapy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Physiotherapy): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Physiotherapy", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'physiotherapy'), null)
  returning id
)
insert into me_q select 'M23', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M23' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Anorexia', false, 1), ('B', 'Asphyxia', false, 2), ('C', 'Anoxia', false, 3), ('D', 'Cyanosis', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M23';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Usually dry, leathery and painless are the characteristic features of ____burns', null, 'Full-thickness burns are dry, leathery and painless.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'physiotherapy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Physiotherapy): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Physiotherapy", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'physiotherapy'), null)
  returning id
)
insert into me_q select 'M24', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M24' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'First degree burn', false, 1), ('B', 'Fourth degree burn', false, 2), ('C', 'Partial thickness burn', false, 3), ('D', 'Full thickness burn', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M24';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Dorsal subluxation of the lower end of the ulna due to the retarded growth of the lower end of radius is called:', null, 'Madelung''s deformity.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'physiotherapy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Physiotherapy): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Physiotherapy", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'physiotherapy'), null)
  returning id
)
insert into me_q select 'M25', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M25' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Haglund’s deformity', false, 1), ('B', 'Madelung’s deformity', true, 2), ('C', 'Gun stock deformity', false, 3), ('D', 'Dinner fork deformity', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M25';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which statement is NOT TRUE about the International Classification of Functioning and Disability (ICF) model?', null, 'The ICF does include environmental factors.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'physiotherapy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Physiotherapy): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Physiotherapy", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'physiotherapy'), null)
  returning id
)
insert into me_q select 'M26', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M26' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Body function and structure impairments can limit a person’s ability to complete activities, such as sitting, walking, transferring in and out of bed.', false, 1), ('B', 'The ICF model does not include environmental factors because the environment is not important in people’s functioning.', true, 2), ('C', 'Activity limitations can affect a person’s ability to participate in life such as working, going to school or playing.', false, 3), ('D', 'The ICF model can describe a person’s level of functioning no matter what type of health condition or disease they have.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M26';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'When the capsuloligamentous tension is sufficient and articular surfaces are drawn into full contact, it is called', null, 'Close-packed position.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'physiotherapy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Physiotherapy): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Physiotherapy", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'physiotherapy'), null)
  returning id
)
insert into me_q select 'M27', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M27' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Strain', false, 1), ('B', 'Sprain', false, 2), ('C', 'Closed packing of joint', true, 3), ('D', 'Closed kinematic chain', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M27';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'TFCC is found in', null, 'The triangular fibrocartilage complex is at the wrist.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'physiotherapy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Physiotherapy): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Physiotherapy", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'physiotherapy'), null)
  returning id
)
insert into me_q select 'M28', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M28' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'shoulder', false, 1), ('B', 'wrist', true, 2), ('C', 'Hip', false, 3), ('D', 'ankle', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M28';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Formation of nodules on the tendons of flexors and thickening of annular pulleys due to repeated trauma is', null, 'Trigger finger (stenosing tenosynovitis).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'physiotherapy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Physiotherapy): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Physiotherapy", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'physiotherapy'), null)
  returning id
)
insert into me_q select 'M29', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M29' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'VISI', false, 1), ('B', 'DISI', false, 2), ('C', 'Bursitis', false, 3), ('D', 'Trigger Finger', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M29';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Pema Choden, a 25-year-old archer, visited the physiotherapy clinic complaining of persistent pain in her right shoulder. She described the pain as a dull ache that was exacerbated when she reached overhead or performed repetitive movements. She also noticed difficulty raising her arm fully and clicking sensation in her shoulder during certain movements. Upon examination, you noted tenderness around her right shoulder joint, particularly in the front and outer aspects. You also observed limited ROM, especially during abduction and flexion, the Neer and Hawkins-Kennedy tests were positive.

a) What is your diagnosis for Pema Choden''s shoulder pain complaint? (1 mark)', 'a) Subacromial impingement syndrome with rotator cuff (supraspinatus) tendinopathy.', null, '[{"point": "Subacromial (shoulder) impingement syndrome / rotator cuff tendinopathy", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'physiotherapy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Physiotherapy): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Physiotherapy", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-physio2023-s1', 1, null, null, (select id from public.specialisations where code = 'physiotherapy'), null)
  returning id
)
insert into me_q select 'S1a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'S1a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S1a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Pema Choden, a 25-year-old archer, visited the physiotherapy clinic complaining of persistent pain in her right shoulder. She described the pain as a dull ache that was exacerbated when she reached overhead or performed repetitive movements. She also noticed difficulty raising her arm fully and clicking sensation in her shoulder during certain movements. Upon examination, you noted tenderness around her right shoulder joint, particularly in the front and outer aspects. You also observed limited ROM, especially during abduction and flexion, the Neer and Hawkins-Kennedy tests were positive.

b) Give two differential diagnoses for her condition. (1 mark)', 'b) Rotator cuff tear; subacromial bursitis (also biceps tendinopathy, labral/ SLAP lesion, adhesive capsulitis).', null, '[{"point": "Any two: rotator cuff tear, subacromial bursitis, biceps tendinopathy, SLAP/ labral lesion, adhesive capsulitis, AC joint pathology, cervical radiculopathy", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'physiotherapy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Physiotherapy): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Physiotherapy", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-physio2023-s1', 2, null, null, (select id from public.specialisations where code = 'physiotherapy'), null)
  returning id
)
insert into me_q select 'S1b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'S1b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S1b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Pema Choden, a 25-year-old archer, visited the physiotherapy clinic complaining of persistent pain in her right shoulder. She described the pain as a dull ache that was exacerbated when she reached overhead or performed repetitive movements. She also noticed difficulty raising her arm fully and clicking sensation in her shoulder during certain movements. Upon examination, you noted tenderness around her right shoulder joint, particularly in the front and outer aspects. You also observed limited ROM, especially during abduction and flexion, the Neer and Hawkins-Kennedy tests were positive.

c) Name two muscles that can potentially be involved with your diagnosis. (1 mark)', 'c) Supraspinatus and the long head of biceps (infraspinatus may also be involved).', null, '[{"point": "Supraspinatus and biceps long head (also infraspinatus)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'physiotherapy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Physiotherapy): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Physiotherapy", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-physio2023-s1', 3, null, null, (select id from public.specialisations where code = 'physiotherapy'), null)
  returning id
)
insert into me_q select 'S1c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'S1c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S1c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Pema Choden, a 25-year-old archer, visited the physiotherapy clinic complaining of persistent pain in her right shoulder. She described the pain as a dull ache that was exacerbated when she reached overhead or performed repetitive movements. She also noticed difficulty raising her arm fully and clicking sensation in her shoulder during certain movements. Upon examination, you noted tenderness around her right shoulder joint, particularly in the front and outer aspects. You also observed limited ROM, especially during abduction and flexion, the Neer and Hawkins-Kennedy tests were positive.

d) Write the origin, insertion, nerve supply and action of one of those muscles involved in your diagnosis. (1 mark)', 'd) Supraspinatus - origin: supraspinous fossa of the scapula; insertion: superior facet of the greater tubercle of the humerus; nerve: suprascapular nerve (C5, C6); action: initiates abduction (first 15°) and stabilises the humeral head in the glenoid.', null, '[{"point": "Supraspinatus: origin supraspinous fossa; insertion superior facet of greater tubercle; suprascapular nerve (C5-C6); action initiates abduction (first 15°), stabilises humeral head", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'physiotherapy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Physiotherapy): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Physiotherapy", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-physio2023-s1', 4, null, null, (select id from public.specialisations where code = 'physiotherapy'), null)
  returning id
)
insert into me_q select 'S1d', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'S1d' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S1d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Pema Choden, a 25-year-old archer, visited the physiotherapy clinic complaining of persistent pain in her right shoulder. She described the pain as a dull ache that was exacerbated when she reached overhead or performed repetitive movements. She also noticed difficulty raising her arm fully and clicking sensation in her shoulder during certain movements. Upon examination, you noted tenderness around her right shoulder joint, particularly in the front and outer aspects. You also observed limited ROM, especially during abduction and flexion, the Neer and Hawkins-Kennedy tests were positive.

e) What is your treatment/management for her shoulder condition? (1 mark)', 'e) Relative rest from aggravating overhead activity and archery load, ice and NSAIDs for pain; manual therapy and joint mobilisation, posterior capsule stretching; posture correction and scapular stabilisation (serratus anterior, lower trapezius); progressive rotator cuff strengthening; technique review and gradual return to archery.', null, '[{"point": "Relative rest/ activity modification (archery load), ice/ NSAIDs, manual therapy, posture and scapular stabilisation, rotator cuff strengthening, stretching posterior capsule, gradual return to archery", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'physiotherapy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Physiotherapy): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Physiotherapy", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-physio2023-s1', 5, null, null, (select id from public.specialisations where code = 'physiotherapy'), null)
  returning id
)
insert into me_q select 'S1e', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'S1e' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S1e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Mr. Dophu, a 42-year-old farmer comes to you with his MRI reports. You observe that he can hardly bear weight on his left leg and his trunk is bent on to the right side. You find that there is a massive prolapse of disc at the level of L4 and L5.

a) Make a detailed assessment of Mr. Dophu. (2 marks)', 'a) Subjective: onset and mechanism, pain location and radiation down the left leg, numbness or tingling, aggravating (sitting, bending, coughing) and easing factors, 24-hour pattern, work demands; red flags - bladder/ bowel changes, saddle anaesthesia, progressive weakness. Objective: posture (lateral shift of the trunk to the right - sciatic scoliosis), gait and weight bearing, lumbar range of motion, neurological examination of L4-S1 (power of ankle dorsiflexion and great toe extension, sensation over the dorsum of the foot, knee and ankle reflexes), palpation, outcome measures (pain score, Oswestry Disability Index).', null, '[{"point": "Subjective (pain history, radiation, paraesthesia, aggravating/ easing, red flags - bowel/ bladder, saddle anaesthesia), objective: posture (sciatic scoliosis/ lateral shift), ROM, neuro exam (L5 myotome - EHL, dermatome, reflexes), palpation, gait, outcome measures", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'physiotherapy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Physiotherapy): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Physiotherapy", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-physio2023-s2', 1, null, null, (select id from public.specialisations where code = 'physiotherapy'), null)
  returning id
)
insert into me_q select 'S2a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'S2a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S2a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S2a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S2a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Mr. Dophu, a 42-year-old farmer comes to you with his MRI reports. You observe that he can hardly bear weight on his left leg and his trunk is bent on to the right side. You find that there is a massive prolapse of disc at the level of L4 and L5.

b) Name two special tests that you will perform on him. (1 mark)', 'b) Straight leg raise test and slump test (also crossed SLR).', null, '[{"point": "Straight leg raise (Lasègue), slump test (also crossed SLR, femoral nerve stretch)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'physiotherapy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Physiotherapy): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Physiotherapy", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-physio2023-s2', 2, null, null, (select id from public.specialisations where code = 'physiotherapy'), null)
  returning id
)
insert into me_q select 'S2b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'S2b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S2b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Mr. Dophu, a 42-year-old farmer comes to you with his MRI reports. You observe that he can hardly bear weight on his left leg and his trunk is bent on to the right side. You find that there is a massive prolapse of disc at the level of L4 and L5.

c) Describe your management plan for him. (2 marks)', 'c) If cauda equina signs or progressive weakness, urgent referral for surgery. Otherwise: pain relief (rest in comfortable positions, ice/ heat, TENS, medicines by the doctor), correction of the lateral shift and directional preference exercises (McKenzie), neural mobilisation, core and lumbar stabilisation exercises, gradual return to activity, education on lifting and bending in farm work, and review for surgery if no improvement in 6-12 weeks.', null, '[{"point": "Red flags → urgent surgical referral; pain relief, positioning, correction of lateral shift (McKenzie), core stabilisation, nerve mobilisation, graded activity, ergonomic advice for farming, surgery if progressive deficit", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'physiotherapy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Physiotherapy): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Physiotherapy", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-physio2023-s2', 3, null, null, (select id from public.specialisations where code = 'physiotherapy'), null)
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
  values ('ME', 'short_answer', 'Define cerebral palsy. Describe briefly the causes and types of cerebral palsy. (5 marks)', 'Cerebral palsy is a group of permanent but non-progressive disorders of movement and posture, caused by damage to the developing brain before, during or shortly after birth, often accompanied by problems with sensation, cognition, communication, behaviour and epilepsy. Causes: prenatal - maternal infections (rubella, CMV), placental insufficiency, malformations; perinatal - birth asphyxia, prematurity and low birth weight, neonatal jaundice (kernicterus), difficult labour; postnatal - meningitis, encephalitis, head injury, near-drowning. Types: spastic (most common - hemiplegic, diplegic, quadriplegic) from cortical/ pyramidal damage; dyskinetic (athetoid, dystonic) from basal ganglia damage; ataxic from cerebellar damage; and mixed types.', null, '[{"point": "Definition: group of permanent, non-progressive disorders of movement and posture caused by injury to the developing brain (before, during or soon after birth), often with sensory/ cognitive/ communication problems", "marks": 1.5}, {"point": "Causes: prenatal (infection, hypoxia, maternal disease), perinatal (birth asphyxia, prematurity, low birth weight, kernicterus), postnatal (meningitis, head injury)", "marks": 1.5}, {"point": "Types: spastic (hemiplegic, diplegic, quadriplegic), dyskinetic/ athetoid, ataxic, mixed", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'physiotherapy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Physiotherapy): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Physiotherapy", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'physiotherapy'), null)
  returning id
)
insert into me_q select 'S3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'S3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Explain biopsychosocial model of pain. (5 marks)', 'The biopsychosocial model (Engel) sees pain as a personal experience produced by the interaction of biological, psychological and social factors, not just tissue damage. Biological: tissue injury and inflammation, nociception, nerve damage, central sensitisation, genetics and general health. Psychological: thoughts and beliefs about pain, fear-avoidance, catastrophising, anxiety, depression, stress and coping style. Social: family and work situation, cultural meaning of pain, social support, compensation and economic factors. These interact - for example fear of movement leads to inactivity, deconditioning and more pain. For physiotherapists it means holistic assessment, pain neuroscience education, graded activity and exposure, cognitive-behavioural approaches, and addressing work and social barriers, especially in chronic pain.', null, '[{"point": "Pain is an individual experience shaped by interacting biological, psychological and social factors (Engel), not tissue damage alone", "marks": 1.5}, {"point": "Biological: tissue injury, nociception, central sensitisation, genetics; psychological: beliefs, fear-avoidance, catastrophising, mood, coping; social: family, work, culture, support", "marks": 2.5}, {"point": "Implications for physiotherapy: holistic assessment, pain education, graded activity, CBT approaches, addressing work/ social factors", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'physiotherapy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Physiotherapy): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Physiotherapy", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'physiotherapy'), null)
  returning id
)
insert into me_q select 'S4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'S4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
Patient information: Name: Tshering Penjor; Age: 32; Gender: Male; Occupation: Construction worker; Date of injury: June 15, 2023; Level of injury: T6 complete spinal cord injury; Cause: fall from height at a construction site.
Initial assessment: Tshering Penjor was admitted to the hospital with a spinal cord injury resulting from a fall at work. He sustained a T6 level complete spinal cord injury. He is currently wheelchair-bound and experiences paralysis from the waist down. The initial assessment also revealed muscle weakness, decreased sensation, and impaired balance. Answer all questions. Illustrate with diagrams wherever necessary.

(i) Describe the level and completeness of Tshering Penjor''s cord injury. (4)
(ii) Identify four potential complications associated with spinal cord injuries. (2)
(iii) Explain the importance of proper positioning and transfer techniques for Tshering Penjor. (3) (9 marks)', '(i) T6 is the neurological level of injury - the lowest segment with normal sensation and antigravity motor function on both sides. Complete (ASIA A) means no motor or sensory function preserved in the sacral segments S4-S5. He has paraplegia: arms, shoulders and upper chest are normal, but there is loss of control of the lower trunk and abdominal muscles and both legs; injuries at or above T6 also carry the risk of autonomic dysreflexia and reduced cough. (ii) Pressure ulcers, deep vein thrombosis and pulmonary embolism, autonomic dysreflexia, neurogenic bladder and bowel with UTIs (also orthostatic hypotension, chest infection, spasticity and contractures, osteoporosis and depression). (iii) Correct positioning and 2-hourly turning prevent pressure ulcers and contractures, keep the spine aligned during healing, help breathing and control spasticity. Safe transfer techniques (sliding board, depression lifts) prevent falls, skin shearing and shoulder overuse injury, build independence, and protect carers'' backs.', null, '[{"point": "(i) T6: neurological level - lowest segment with normal sensory and motor function bilaterally; complete (ASIA A) - no sensory or motor function in S4-S5; paraplegia, arms and upper trunk spared, loss of trunk/ abdominal control below T6, at risk of autonomic dysreflexia", "marks": 4}, {"point": "(ii) Any four: pressure ulcers, DVT/ PE, autonomic dysreflexia, orthostatic hypotension, respiratory infection, neurogenic bladder/ bowel, UTI, spasticity, contractures, osteoporosis/ heterotopic ossification, pain, depression", "marks": 2}, {"point": "(iii) Positioning: prevent pressure ulcers, contractures, maintain alignment, respiratory function, regular turning 2-hourly; transfers: safe independence, prevent shear/ skin damage and shoulder overuse, sliding board, protect skin", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'physiotherapy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 9,
    972, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Physiotherapy): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Physiotherapy", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-physio2023-case1', 1, null, null, (select id from public.specialisations where code = 'physiotherapy'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.5, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
Patient information: Name: Tshering Penjor; Age: 32; Gender: Male; Occupation: Construction worker; Date of injury: June 15, 2023; Level of injury: T6 complete spinal cord injury; Cause: fall from height at a construction site.
Initial assessment: Tshering Penjor was admitted to the hospital with a spinal cord injury resulting from a fall at work. He sustained a T6 level complete spinal cord injury. He is currently wheelchair-bound and experiences paralysis from the waist down. The initial assessment also revealed muscle weakness, decreased sensation, and impaired balance. Answer all questions. Illustrate with diagrams wherever necessary.

(iv) Discuss two goals of wheelchair mobility training during the rehabilitation process. (4)
(v) Provide two examples of exercises to improve upper body strength for Tshering Penjor. (2)
(vi) What is functional electrical stimulation (FES) and how can it benefit him? (2)
(vii) Describe two benefits of aquatic therapy for individuals with spinal cord injuries. (4) (12 marks)', '(iv) Goals: (1) independent, safe mobility indoors and in the community - efficient propulsion, turning, ramps, kerbs, rough ground, wheelie balance and getting back into the chair after a fall; (2) correct seating, posture and regular pressure relief to prevent pressure sores and deformity, enabling return to work and social life. (v) Depression push-ups/ dips in the wheelchair, resistance band rows and latissimus pull-downs, shoulder presses with weights, arm ergometer. (vi) FES applies electrical pulses to paralysed muscles to produce useful contractions such as cycling, standing or stepping; it maintains muscle bulk, improves circulation and cardiovascular fitness, may reduce bone loss and spasticity, and helps prevent pressure sores. (vii) Buoyancy supports the body so he can move, sit and even stand and practise walking movements more easily; warm water reduces spasticity and pain; hydrostatic pressure helps circulation and strengthens breathing muscles; it improves fitness, balance and confidence and mood.', null, '[{"point": "(iv) Independent, safe mobility in home and community (propulsion, turning, kerbs, ramps, wheelies, falls recovery); pressure relief and posture/ seating; return to work and participation", "marks": 4}, {"point": "(v) Any two: shoulder press/ depression push-ups, triceps dips, latissimus pull-downs, resistance band rows, arm ergometer", "marks": 2}, {"point": "(vi) FES: electrical stimulation of paralysed muscles to produce functional movement (cycling, standing); benefits - muscle bulk, circulation, bone density, cardiovascular fitness, reduce spasticity/ pressure sores", "marks": 2}, {"point": "(vii) Buoyancy allows movement and standing/ walking practice, warmth reduces spasticity/ pain, hydrostatic pressure aids circulation/ breathing, cardiovascular fitness, psychological wellbeing", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'physiotherapy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 12,
    1296, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Physiotherapy): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Physiotherapy", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-physio2023-case1', 2, null, null, (select id from public.specialisations where code = 'physiotherapy'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 7.0, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 3.0, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
Patient information: Name: Tshering Penjor; Age: 32; Gender: Male; Occupation: Construction worker; Date of injury: June 15, 2023; Level of injury: T6 complete spinal cord injury; Cause: fall from height at a construction site.
Initial assessment: Tshering Penjor was admitted to the hospital with a spinal cord injury resulting from a fall at work. He sustained a T6 level complete spinal cord injury. He is currently wheelchair-bound and experiences paralysis from the waist down. The initial assessment also revealed muscle weakness, decreased sensation, and impaired balance. Answer all questions. Illustrate with diagrams wherever necessary.

(viii) What are the key components of a home exercise program for Tshering Penjor to maintain and further improve his functional abilities? (4)
(ix) Describe the stage wise physiotherapy treatment plan for Tshering Penjor. (8) (12 marks)', '(viii) A simple, safe daily programme taught to him and his family: upper limb strengthening (bands, weights, push-ups), trunk and sitting balance exercises, passive range-of-motion and stretching of the legs to prevent contractures, cardiovascular exercise (wheeling, arm ergometer), practice of transfers and pressure relief every 15-30 minutes, breathing exercises, standing in a frame if available, and daily skin checks - with clear progression and follow-up. (ix) Acute stage: spinal precautions, positioning and 2-hourly turning, chest physiotherapy (breathing exercises, assisted cough), passive ROM of all joints, DVT prevention, orthostatic hypotension management with tilt table. Rehabilitation stage: sitting balance and mat activities (rolling, long sitting), transfers, wheelchair skills, progressive upper limb and trunk strengthening, standing in a frame or with orthoses, FES cycling, bladder and bowel routine with the team. Community stage: home modification, return-to-work planning, fitness and adapted sports, peer support, education on complications and lifelong follow-up.', null, '[{"point": "(viii) Upper limb strengthening, trunk balance, passive ROM/ stretching of legs, cardiovascular (arm ergometer/ wheeling), transfers and pressure relief practice, skin checks, respiratory exercises; safe, simple, progressed, carer training", "marks": 4}, {"point": "(ix) Acute: positioning, turning, chest physio, PROM, DVT prevention, spinal precautions; sub-acute/ rehabilitation: sitting balance, mat skills, transfers, wheelchair skills, upper limb strengthening, standing in frame/ tilt table, FES; community: home/ work reintegration, fitness, sport, education and follow-up", "marks": 8}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'physiotherapy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 12,
    1296, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Physiotherapy): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Physiotherapy", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-physio2023-case1', 3, null, null, (select id from public.specialisations where code = 'physiotherapy'), null)
  returning id
)
insert into me_q select 'C1Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'C1Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 7.0, 1 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 3.0, 2 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
Patient information: Name: Tshering Penjor; Age: 32; Gender: Male; Occupation: Construction worker; Date of injury: June 15, 2023; Level of injury: T6 complete spinal cord injury; Cause: fall from height at a construction site.
Initial assessment: Tshering Penjor was admitted to the hospital with a spinal cord injury resulting from a fall at work. He sustained a T6 level complete spinal cord injury. He is currently wheelchair-bound and experiences paralysis from the waist down. The initial assessment also revealed muscle weakness, decreased sensation, and impaired balance. Answer all questions. Illustrate with diagrams wherever necessary.

(x) What is an autonomic dysreflexia? State 4 symptoms of autonomic dysreflexia. (3)
(xi) Illustrate with diagram the ascending and descending pathways. (5)
(xii) What is neurological level? (1) (9 marks)', '(x) Autonomic dysreflexia is a medical emergency in injuries at or above T6: a noxious stimulus below the lesion (full bladder, constipation, tight clothing, pressure sore) triggers an uncontrolled sympathetic reflex causing sudden severe hypertension that the brain cannot control. Symptoms: pounding headache, sweating and flushing above the lesion, blurred vision, nasal stuffiness, slow heart rate, goosebumps. (xi) Diagram of a spinal cord cross-section: ascending tracts - dorsal columns (fasciculus gracilis and cuneatus: fine touch, vibration, proprioception), lateral and anterior spinothalamic tracts (pain, temperature, crude touch), spinocerebellar tracts; descending tracts - lateral and anterior corticospinal (voluntary movement), rubrospinal, reticulospinal, vestibulospinal and tectospinal. (xii) The neurological level is the most caudal segment of the spinal cord with normal sensory and motor function on both sides of the body.', null, '[{"point": "(x) Uncontrolled sympathetic reflex response to a noxious stimulus below the injury in lesions at/ above T6, causing dangerous hypertension; symptoms - pounding headache, sweating and flushing above lesion, blurred vision, nasal congestion, bradycardia, goosebumps", "marks": 3}, {"point": "(xi) Diagram: ascending - dorsal column-medial lemniscus (fine touch, proprioception), spinothalamic (pain, temperature), spinocerebellar; descending - lateral/ anterior corticospinal, rubrospinal, vestibulospinal, reticulospinal; positions in cord cross-section", "marks": 5}, {"point": "(xii) Most caudal segment of the cord with normal sensory and motor function on both sides", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'physiotherapy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 9,
    972, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Physiotherapy): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Physiotherapy", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-physio2023-case1', 4, null, null, (select id from public.specialisations where code = 'physiotherapy'), null)
  returning id
)
insert into me_q select 'C1Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'C1Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.5, 1 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
Patient information: Name: Tshering Penjor; Age: 32; Gender: Male; Occupation: Construction worker; Date of injury: June 15, 2023; Level of injury: T6 complete spinal cord injury; Cause: fall from height at a construction site.
Initial assessment: Tshering Penjor was admitted to the hospital with a spinal cord injury resulting from a fall at work. He sustained a T6 level complete spinal cord injury. He is currently wheelchair-bound and experiences paralysis from the waist down. The initial assessment also revealed muscle weakness, decreased sensation, and impaired balance. Answer all questions. Illustrate with diagrams wherever necessary.

(xiii) Describe ASIA impairment scale. (4)
(xiv) Describe briefly the types of neurological bladder dysfunctions. (4) (8 marks)', '(xiii) ASIA Impairment Scale: A - complete: no sensory or motor function in the sacral segments S4-S5; B - sensory incomplete: sensory but no motor function below the neurological level, including S4-S5; C - motor incomplete: motor function preserved below the level and more than half of key muscles below the level have grade less than 3; D - motor incomplete: at least half of key muscles below the level have grade 3 or more; E - normal sensory and motor function. (xiv) Neurogenic bladder types: (1) upper motor neuron (reflex, spastic) bladder - lesion above the sacral micturition centre (S2-S4), as in T6 injury: detrusor overactivity with small capacity, reflex emptying and often detrusor-sphincter dyssynergia (risk of high pressure and kidney damage); (2) lower motor neuron (areflexic, flaccid) bladder - lesion of the conus or cauda equina: large atonic bladder with retention and overflow incontinence; (3) uninhibited (cortical) bladder in brain lesions; and mixed types. Managed with clean intermittent catheterisation, medicines and regular urological review.', null, '[{"point": "(xiii) A - complete (no motor/ sensory in S4-S5); B - sensory incomplete (sensation but no motor below level incl. S4-S5); C - motor incomplete, more than half key muscles below level grade <3; D - motor incomplete, at least half grade ≥3; E - normal", "marks": 4}, {"point": "(xiv) Upper motor neuron/ reflex (spastic) bladder - lesions above S2-S4, detrusor overactivity, detrusor-sphincter dyssynergia; lower motor neuron/ areflexic (flaccid) bladder - conus/ cauda equina, retention with overflow; also uninhibited (cortical) and mixed; management (CIC)", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'physiotherapy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 8,
    864, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Physiotherapy): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Physiotherapy", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-physio2023-case1', 5, null, null, (select id from public.specialisations where code = 'physiotherapy'), null)
  returning id
)
insert into me_q select 'C1Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'C1Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.0, 1 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
Kinley Tshering, a 58-year-old male, was admitted to the medical ward with multiple issues. He had a history of below knee amputation on his left leg due to peripheral vascular disease. Additionally, he had a history of chronic obstructive pulmonary disease and had recently suffered a stroke resulting in right side hemiparesis. Answer all questions. Illustrate with diagrams wherever necessary.

(i) Define peripheral vascular disease and briefly explain its underlying pathophysiology. (3)
(ii) Discuss some measures to prevent PVD/PAD. (2) (5 marks)', '(i) Peripheral vascular (arterial) disease is narrowing or blockage of arteries outside the heart and brain, mostly in the legs, usually due to atherosclerosis: damage to the arterial lining allows cholesterol, inflammatory cells and calcium to form plaques that narrow the lumen and may cause thrombosis, reducing blood flow - leading to intermittent claudication, rest pain, non-healing ulcers and gangrene (as in Kinley''s amputation). (ii) Stop smoking; control diabetes, blood pressure and cholesterol; regular walking exercise; healthy diet and weight; daily foot care; antiplatelet and statin therapy as prescribed.', null, '[{"point": "(i) Narrowing/ occlusion of peripheral arteries (mainly legs) usually from atherosclerosis: endothelial damage, lipid plaque, narrowing, ischaemia → claudication, rest pain, ulcers, gangrene", "marks": 3}, {"point": "(ii) Stop smoking, control diabetes/ BP/ lipids, exercise (walking), healthy diet and weight, foot care, antiplatelets", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'physiotherapy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Physiotherapy): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Physiotherapy", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-physio2023-case2', 1, null, null, (select id from public.specialisations where code = 'physiotherapy'), null)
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
Kinley Tshering, a 58-year-old male, was admitted to the medical ward with multiple issues. He had a history of below knee amputation on his left leg due to peripheral vascular disease. Additionally, he had a history of chronic obstructive pulmonary disease and had recently suffered a stroke resulting in right side hemiparesis. Answer all questions. Illustrate with diagrams wherever necessary.

(iii) Enumerate the differences between emphysema and chronic bronchitis. (5)
(iv) What is obstructive and restrictive lung disease? Give two examples each. (5) (10 marks)', '(iii) Emphysema: permanent enlargement of air spaces with destruction of alveolar walls; ''pink puffer'' - thin, marked breathlessness, pursed-lip breathing, little cough or sputum, barrel chest and hyperinflation, reduced gas transfer (DLCO), late cyanosis. Chronic bronchitis: productive cough for at least 3 months in 2 consecutive years from mucus gland hypertrophy and airway inflammation; ''blue bloater'' - often overweight, cyanosed, with peripheral oedema and cor pulmonale, frequent infections, DLCO near normal. (iv) Obstructive lung disease reduces airflow out of the lungs - FEV1/FVC below 0.7 - e.g. COPD, asthma, bronchiectasis. Restrictive lung disease reduces lung expansion and volumes with a normal or high FEV1/FVC - e.g. pulmonary fibrosis/ interstitial lung disease, kyphoscoliosis, obesity, neuromuscular weakness.', null, '[{"point": "(iii) Emphysema: alveolar wall destruction, ''pink puffer'', thin, marked dyspnoea, little cough/ sputum, hyperinflation, reduced DLCO; chronic bronchitis: productive cough ≥3 months for 2 years, ''blue bloater'', cyanosis, oedema, mucus gland hypertrophy, normal DLCO", "marks": 5}, {"point": "(iv) Obstructive: airflow limitation, reduced FEV1/FVC (<0.7) - COPD, asthma, bronchiectasis; restrictive: reduced lung volumes/ compliance, normal or high FEV1/FVC - interstitial lung disease/ pulmonary fibrosis, kyphoscoliosis, obesity, neuromuscular disease", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'physiotherapy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Physiotherapy): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Physiotherapy", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-physio2023-case2', 2, null, null, (select id from public.specialisations where code = 'physiotherapy'), null)
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
Kinley Tshering, a 58-year-old male, was admitted to the medical ward with multiple issues. He had a history of below knee amputation on his left leg due to peripheral vascular disease. Additionally, he had a history of chronic obstructive pulmonary disease and had recently suffered a stroke resulting in right side hemiparesis. Answer all questions. Illustrate with diagrams wherever necessary.

(v) Discuss the primary risk factors for COPD, including both modifiable and non-modifiable factors. How does smoking play a significant role in the development and progression of the disease? (5)
(vi) What are the potential risk factors for the development of pressure ulcer with Kinley Tshering and what measures can be taken to prevent it? (5) (10 marks)', '(v) Modifiable: tobacco smoking (main cause), indoor smoke from wood stoves (bukhari), occupational dust and fumes, outdoor air pollution, repeated childhood chest infections. Non-modifiable: older age, alpha-1 antitrypsin deficiency and other genetics, poor lung growth (low birth weight). Smoking causes chronic airway inflammation, increases proteases that destroy alveolar walls (emphysema), causes mucus hypersecretion and paralyses cilia (bronchitis), and makes FEV1 decline much faster; stopping smoking at any stage slows the decline and is the most effective intervention. (vi) Kinley''s risk factors: reduced mobility from hemiparesis and amputation, possible sensory loss, poor peripheral circulation, older age, possible poor nutrition, incontinence and hypoxia from COPD. Prevention: reposition at least every 2 hours, pressure-relieving mattress and wheelchair cushion, daily skin and stump inspection, keep skin clean and dry, good nutrition and hydration, avoid friction and shear in transfers, risk assessment (Braden scale), and early mobilisation.', null, '[{"point": "(v) Modifiable: smoking, biomass/ indoor smoke (bukhari), occupational dust, air pollution, infections; non-modifiable: age, alpha-1 antitrypsin deficiency, genetics, low birth weight; smoking - inflammation, protease imbalance, mucus hypersecretion, ciliary damage, accelerated FEV1 decline; quitting slows decline", "marks": 5}, {"point": "(vi) Risk factors: immobility/ hemiparesis, amputation and stump, sensory loss, poor circulation (PVD), age, malnutrition, incontinence, COPD hypoxia; prevention - 2-hourly repositioning, pressure-relieving mattress/ cushions, skin inspection, nutrition, moisture control, Braden scale, mobilisation", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'physiotherapy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Physiotherapy): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Physiotherapy", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-physio2023-case2', 3, null, null, (select id from public.specialisations where code = 'physiotherapy'), null)
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
Kinley Tshering, a 58-year-old male, was admitted to the medical ward with multiple issues. He had a history of below knee amputation on his left leg due to peripheral vascular disease. Additionally, he had a history of chronic obstructive pulmonary disease and had recently suffered a stroke resulting in right side hemiparesis. Answer all questions. Illustrate with diagrams wherever necessary.

(vii) Describe corticospinal tract with a diagram. (5)
(viii) Illustrate a labelled diagram of circle of Willis. (3) (8 marks)', '(vii) The corticospinal tract starts from pyramidal (Betz) cells of the primary motor cortex (area 4) and premotor areas, descends through the corona radiata and the posterior limb of the internal capsule, the cerebral peduncles of the midbrain and the pons, and forms the pyramids of the medulla; about 85-90% of fibres cross at the pyramidal decussation to form the lateral corticospinal tract, while the rest descend as the anterior corticospinal tract and cross at spinal level; they synapse on anterior horn cells to control voluntary, skilled movement, especially of the distal limbs. A diagram shows this path and the decussation. (viii) Circle of Willis diagram: anterior communicating artery joining the two anterior cerebral arteries; internal carotid arteries giving middle cerebral arteries; posterior communicating arteries linking to the posterior cerebral arteries from the basilar artery (formed by the vertebral arteries).', null, '[{"point": "(vii) Origin motor cortex (Betz cells, area 4/6), corona radiata, posterior limb of internal capsule, cerebral peduncle, pons, medullary pyramids, decussation (~85-90%) → lateral corticospinal tract; uncrossed anterior tract; synapse on anterior horn cells; function voluntary skilled movement; diagram", "marks": 5}, {"point": "(viii) Labelled: anterior communicating, anterior cerebral arteries, internal carotid arteries, middle cerebral, posterior communicating, posterior cerebral, basilar (vertebral) arteries", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'physiotherapy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 8,
    864, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Physiotherapy): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Physiotherapy", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-physio2023-case2', 4, null, null, (select id from public.specialisations where code = 'physiotherapy'), null)
  returning id
)
insert into me_q select 'C2Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'C2Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.0, 1 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
Kinley Tshering, a 58-year-old male, was admitted to the medical ward with multiple issues. He had a history of below knee amputation on his left leg due to peripheral vascular disease. Additionally, he had a history of chronic obstructive pulmonary disease and had recently suffered a stroke resulting in right side hemiparesis. Answer all questions. Illustrate with diagrams wherever necessary.

(ix) Describe Modified Rankin Scale (mRS). Expand the acronym: FMA and ARAT. (5)
(x) Expand the Acronym FAST in stroke. How does timely recognition impact patient outcomes? (3)
(xi) Explain the difference between an ischemic and a hemorrhagic stroke including their underlying causes and potential treatments. (4) (12 marks)', '(ix) The modified Rankin Scale measures global disability after stroke: 0 no symptoms; 1 no significant disability despite symptoms; 2 slight disability, independent; 3 moderate disability, needs some help but walks unaided; 4 moderately severe, cannot walk or attend to bodily needs without help; 5 severe, bedridden, incontinent, constant care; 6 dead. FMA = Fugl-Meyer Assessment; ARAT = Action Research Arm Test. (x) FAST = Face drooping, Arm weakness, Speech difficulty, Time to call emergency services. Quick recognition allows treatment within the time window (thrombolysis within 4.5 hours, thrombectomy) - ''time is brain'' - reducing brain damage, disability and death. (xi) Ischaemic stroke (about 85%) is caused by a blocked artery from thrombosis (atherosclerosis) or embolism (e.g. atrial fibrillation); treatment: thrombolysis with alteplase, mechanical thrombectomy, antiplatelets, statins, risk factor control. Haemorrhagic stroke is bleeding into or around the brain from a ruptured vessel - hypertension, aneurysm, AVM, anticoagulant use; treatment: blood pressure control, reversal of anticoagulation, neurosurgery or aneurysm clipping/ coiling.', null, '[{"point": "(ix) mRS 0-6: 0 no symptoms, 1 no significant disability, 2 slight, 3 moderate (walks unassisted), 4 moderately severe, 5 severe (bedridden), 6 dead; FMA = Fugl-Meyer Assessment, ARAT = Action Research Arm Test", "marks": 5}, {"point": "(x) Face drooping, Arm weakness, Speech difficulty, Time to call emergency; early recognition → thrombolysis/ thrombectomy within time window, less brain damage (''time is brain''), lower disability and death", "marks": 3}, {"point": "(xi) Ischaemic (~85%): thrombosis/ embolism (atherosclerosis, AF) - thrombolysis (alteplase), thrombectomy, antiplatelets, statins; haemorrhagic: rupture of vessel (hypertension, aneurysm, AVM, anticoagulants) - BP control, reverse anticoagulation, surgery/ coiling", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'physiotherapy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 12,
    1296, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Physiotherapy): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Physiotherapy", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-physio2023-case2', 5, null, null, (select id from public.specialisations where code = 'physiotherapy'), null)
  returning id
)
insert into me_q select 'C2Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'C2Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 7.0, 1 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 3.0, 2 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C2Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
Kinley Tshering, a 58-year-old male, was admitted to the medical ward with multiple issues. He had a history of below knee amputation on his left leg due to peripheral vascular disease. Additionally, he had a history of chronic obstructive pulmonary disease and had recently suffered a stroke resulting in right side hemiparesis. Answer all questions. Illustrate with diagrams wherever necessary.

(xii) Draw a comprehensive physiotherapy management plan for Kinley Tshering. (5) (5 marks)', 'Assessment and problem list with short- and long-term goals. Respiratory care for COPD: breathing control, pursed-lip breathing, airway clearance (ACBT), energy conservation, monitoring SpO2 during exercise. Stroke rehabilitation: positioning to prevent shoulder pain and contractures, bed mobility, sitting balance, task-specific training, upper limb rehabilitation (e.g. constraint-induced movement therapy), spasticity management. Amputee care: stump bandaging and care, preventing hip and knee flexion contractures, strengthening of both legs and the upper limbs, transfers, wheelchair skills and prosthetic gait training with aids when suitable (considering hemiparesis). Pressure ulcer prevention, gradual cardiovascular conditioning within PVD and COPD limits, education of patient and family, home modification and multidisciplinary follow-up.', null, '[{"point": "Assessment and goals (problem list: hemiparesis, amputation, COPD, PVD)", "marks": 1}, {"point": "Respiratory: breathing exercises, airway clearance, pacing, oxygen monitoring", "marks": 1}, {"point": "Stroke rehab: positioning, task-specific training, balance, upper limb function (CIMT), spasticity management", "marks": 1}, {"point": "Amputee: stump care/ bandaging, contracture prevention, strengthening, prosthetic training/ gait with aids, transfers", "marks": 1}, {"point": "Pressure care, cardiovascular safety, education, home/ community reintegration, MDT", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'physiotherapy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Physiotherapy): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Physiotherapy", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-physio2023-case2', 6, null, null, (select id from public.specialisations where code = 'physiotherapy'), null)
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
  values ('ME', 'mcq', 'A typically developing child usually starts walking independently at about', null, 'Independent walking usually begins around 12 months (normal range about 9-18 months).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'physiotherapy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Physiotherapy): BCSE 2023, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'physiotherapy'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '12 months', true, 1), ('B', '30 months', false, 2), ('C', '24 months', false, 3), ('D', '6 months', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In the Brunnstrom stages of motor recovery after stroke, stage I is characterised by', null, 'Stage I is flaccid; spasticity develops in stage II and peaks in stage III.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'physiotherapy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Physiotherapy): BCSE 2023, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'physiotherapy'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'flaccidity with no voluntary movement', true, 1), ('B', 'normal coordination', false, 2), ('C', 'full isolated movement', false, 3), ('D', 'spasticity at its peak', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In adults, a resting respiratory rate above which value is considered tachypnoea?', null, 'Normal adult RR is about 12-20/min; above 20 is tachypnoea.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'physiotherapy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Physiotherapy): BCSE 2023, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'physiotherapy'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '8 breaths/min', false, 1), ('B', '16 breaths/min', false, 2), ('C', '12 breaths/min', false, 3), ('D', '20 breaths/min', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Myasthenia gravis is caused by', null, 'Antibodies block and destroy post-synaptic ACh receptors, causing fatigable weakness.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'physiotherapy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Physiotherapy): BCSE 2023, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'physiotherapy'), null)
  returning id
)
insert into me_q select 'N4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'degeneration of anterior horn cells', false, 1), ('B', 'demyelination of peripheral nerves', false, 2), ('C', 'loss of dopamine in the substantia nigra', false, 3), ('D', 'autoantibodies against acetylcholine receptors at the neuromuscular junction', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Heel walking is used to screen the strength of the', null, 'Heel walking tests tibialis anterior/ dorsiflexors (L4-L5); toe walking tests the calf (S1).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'physiotherapy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Physiotherapy): BCSE 2023, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'physiotherapy'), null)
  returning id
)
insert into me_q select 'N5', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ankle dorsiflexors (L4-L5)', true, 1), ('B', 'plantar flexors (S1)', false, 2), ('C', 'hip abductors', false, 3), ('D', 'quadriceps', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In Maitland''s grades of joint mobilisation, grade IV is a', null, 'Grade IV: small-amplitude oscillation at the limit of available range.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'physiotherapy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Physiotherapy): BCSE 2023, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'physiotherapy'), null)
  returning id
)
insert into me_q select 'N6', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'small-amplitude movement at the limit of range', true, 1), ('B', 'high-velocity thrust', false, 2), ('C', 'large-amplitude movement at the start of range', false, 3), ('D', 'sustained stretch beyond the anatomical limit', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The recommended adult chest compression rate in BLS is', null, '100-120 compressions per minute, depth 5-6 cm, full recoil.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'physiotherapy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Physiotherapy): BCSE 2023, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'physiotherapy'), null)
  returning id
)
insert into me_q select 'N7', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '130-150 per minute', false, 1), ('B', '100-120 per minute', true, 2), ('C', '80-100 per minute', false, 3), ('D', '60-80 per minute', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Spina bifida occulta is characterised by', null, 'Occulta is a hidden vertebral defect, sometimes with a tuft of hair or dimple over it.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'physiotherapy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Physiotherapy): BCSE 2023, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'physiotherapy'), null)
  returning id
)
insert into me_q select 'N8', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'protrusion of meninges and spinal cord', false, 1), ('B', 'protrusion of meninges only', false, 2), ('C', 'a bony defect of the vertebral arch without protrusion of meninges or cord', true, 3), ('D', 'an open neural plate', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N8';
commit;
