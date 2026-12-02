-- ME Paper III (Technical, Physiotherapy): BCSE 2016, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'physiotherapy', 'Physiotherapy' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'physiotherapy') is null then raise exception 'unknown specialisation physiotherapy'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A patient with a stroke affecting the right middle cerebral artery has difficulty walking, especially over uneven surfaces. Which of the following describes the MOST appropriate initial treatment to improve the patient''s ability to walk over uneven surfaces?', null, 'A right MCA stroke gives left hemiparesis: the cane goes in the unaffected right hand, and a step-to gait is the most stable pattern to start with on uneven ground.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'physiotherapy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Physiotherapy): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Physiotherapy", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'physiotherapy'), null)
  returning id
)
insert into me_q select 'M1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Fit the patient with a 4-wheeled walker and instruct him to use a 4-point gait pattern.', false, 1), ('B', 'Place a single point cane in the patient''s right hand and train him to use a step-to gait pattern.', true, 2), ('C', 'Fit the patient with axillary crutches and instruct him to use a 4-point gait pattern.', false, 3), ('D', 'Place a single point cane in the patient''s left hand and train him to use a step-to gait pattern.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A physiotherapist is evaluating a 66 year old female who has a history of severe head trauma following a motor vehicle accident. The patient has difficulty with rapid alternating movements while performing neurologic testing. The BEST term to describe this specific impairment is', null, 'Inability to perform rapid alternating movements (e.g. pronation-supination) is dysdiadochokinesia, a sign of cerebellar dysfunction.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'physiotherapy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Physiotherapy): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Physiotherapy", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'physiotherapy'), null)
  returning id
)
insert into me_q select 'M2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Dysmetria', false, 1), ('B', 'Ataxia', false, 2), ('C', 'Dysdiadochokinesia', true, 3), ('D', 'Dysarthria', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A 30 year old male presents to outpatient rehabilitation with numbness and tingling on the 4th and 5th fingers of the left hand consistent with nerve entrapment symptoms. Upon further examination, it is noted that the patient has normal sensation on the dorsum of the hand on the ulnar side. Where is the MOST likely source of nerve entrapment?', null, 'The dorsal cutaneous branch of the ulnar nerve leaves the nerve above the wrist; normal dorsal-ulnar sensation with ring and little finger symptoms places the entrapment distal to it, in Guyon''s canal.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'physiotherapy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Physiotherapy): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Physiotherapy", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'physiotherapy'), null)
  returning id
)
insert into me_q select 'M3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Guyon''s Canal', true, 1), ('B', 'Carpal Tunnel', false, 2), ('C', 'Cubital Tunnel', false, 3), ('D', '1st Rib', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A 45 year old male presents to the burn unit with partial thickness burns over the entire right arm, left arm, front of head, and front of chest. Approximately what percentage of his body is burned?', null, 'Rule of nines: each whole arm 9% (18%), front of head 4.5%, front of chest (upper anterior trunk) 9% = 31.5%.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'physiotherapy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Physiotherapy): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Physiotherapy", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'physiotherapy'), null)
  returning id
)
insert into me_q select 'M4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '40.5%', false, 1), ('B', '31.5%', true, 2), ('C', '45%', false, 3), ('D', '36%', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A patient presents to the inpatient rehabilitation unit who has suffered a vertebro-basilar CVA and has difficulty depressing the eye from an adducted position. Which cranial nerve is the MOST likely cause of this impairment?', null, 'Depressing the adducted eye is the action of the superior oblique, supplied by the trochlear nerve (CN IV).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'physiotherapy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Physiotherapy): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Physiotherapy", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'physiotherapy'), null)
  returning id
)
insert into me_q select 'M5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'CN II', false, 1), ('B', 'CN III', false, 2), ('C', 'CN IV', true, 3), ('D', 'CN I', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A physiotherapist is evaluating a 50 year old patient with a generally swollen right leg. The patient does not report any trauma to the leg and describes the swelling as increasing gradually over the last 12 months. The swelling is non-pitting, primarily below the knee. The leg is not red or hot, and the patient indicates that his leg just feels "heavy." What is the MOST likely origin of the swelling?', null, 'Gradual, non-pitting, heavy swelling without redness, heat or trauma is typical of lymphoedema.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'physiotherapy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Physiotherapy): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Physiotherapy", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'physiotherapy'), null)
  returning id
)
insert into me_q select 'M8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Lymphedema', true, 1), ('B', 'Congestive heart failure', false, 2), ('C', 'Systemic infection', false, 3), ('D', 'Chronic inflammation', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A patient with cystic fibrosis is receiving postural drainage and percussion for the right lung''s middle lobe. What is the MOST appropriate patient position?', null, 'Right middle lobe: lying supine-ish, rotated a quarter turn onto the left side with the right side (shoulder) supported on pillows, foot of the bed raised (head down).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'physiotherapy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Physiotherapy): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Physiotherapy", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'physiotherapy'), null)
  returning id
)
insert into me_q select 'M10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Supine on a wedge with the right shoulder elevated on pillows with the head lower than the pelvis.', true, 1), ('B', 'Supine on a wedge with the left shoulder elevated on pillows with the head lower than the pelvis.', false, 2), ('C', 'Prone with the right shoulder elevated on pillows and the head on the same plane as the pelvis.', false, 3), ('D', 'Prone with the left shoulder elevated on pillows and the head on the same plane as the pelvis.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A patient presents with rheumatoid arthritis and finger pain. The 2nd digit has a flexed metacarpophalangeal joint, hyperextended proximal interphalangeal joint, and a flexed distal interphalangeal joint. Which of the following is the MOST accurate description of the position?', null, 'Swan neck deformity: MCP flexion, PIP hyperextension and DIP flexion (boutonniere is the reverse at the PIP and DIP).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'physiotherapy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Physiotherapy): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Physiotherapy", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'physiotherapy'), null)
  returning id
)
insert into me_q select 'M14', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M14' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Boutonniere deformity', false, 1), ('B', 'Mallet finger deformity', false, 2), ('C', 'Swan neck deformity', true, 3), ('D', 'De Quervain syndrome', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'While auscultating a patient''s lungs, the therapist notes a harsh, high-pitched wheezing sound emanating from the patient''s upper bronchi during inspiration. Which of the following abnormal breath sounds is MOST likely present?', null, 'Stridor is a harsh, high-pitched sound from the upper airway/ large airways, heard mainly on inspiration.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'physiotherapy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Physiotherapy): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Physiotherapy", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'physiotherapy'), null)
  returning id
)
insert into me_q select 'M17', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M17' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Crackle', false, 1), ('B', 'Wheeze', false, 2), ('C', 'Rhonchi', false, 3), ('D', 'Stridor', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A 30 year old patient recovering from an ankle fracture has instructions from the surgeon to ambulate with partial weight bearing on the involved extremity. Which of the following assistive devices would be MOST appropriate for this patient to facilitate ambulation?', null, 'Forearm (Lofstrand) crutches let the patient take part of the body weight through the arms and control partial weight bearing; a cane unloads too little and a knee scooter is for non-weight bearing.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'physiotherapy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Physiotherapy): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Physiotherapy", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'physiotherapy'), null)
  returning id
)
insert into me_q select 'M20', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M20' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Knee scooter', false, 1), ('B', 'Four wheeled-walker', false, 2), ('C', 'Lofstrand crutches', true, 3), ('D', 'Single point cane', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M20';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following activities MUST be performed by a licensed physiotherapist?', null, 'Modifying the plan of care needs the physiotherapist''s clinical judgement; carrying out interventions, adjusting them within the plan and documenting progress may be delegated to assistants.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'physiotherapy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Physiotherapy): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Physiotherapy", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'physiotherapy'), null)
  returning id
)
insert into me_q select 'M22', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M22' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Document progress made by the patient', false, 1), ('B', 'Implement components of patient interventions', false, 2), ('C', 'Make modifications to patient interventions', false, 3), ('D', 'Modification of the plan of care', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M22';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A patient is having difficulty maintaining his balance during static standing, especially in crowded environments. Which of the following balance strategies is the most active during this activity?', null, 'In quiet (static) standing, small sways are controlled mainly by the ankle strategy; hip and stepping strategies come in with larger or faster perturbations.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'physiotherapy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Physiotherapy): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Physiotherapy", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'physiotherapy'), null)
  returning id
)
insert into me_q select 'M24', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M24' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Ankle strategy', true, 1), ('B', 'Hip strategy', false, 2), ('C', 'Stepping strategy', false, 3), ('D', 'Suspensory strategy', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M24';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'When treating a patient with Human Immunodeficiency Virus (HIV), which of the following is the MOST important consideration?', null, 'HIV is transmitted through blood and body fluids: standard precautions (gloves and protective equipment when contact with blood is possible) are what matter; isolation is not needed.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'physiotherapy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Physiotherapy): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Physiotherapy", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'physiotherapy'), null)
  returning id
)
insert into me_q select 'M27', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M27' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Treat the patient in a private room and avoid contact with other patients.', false, 1), ('B', 'Reduce workloads and use primarily low-impact drills to avoid stress on weight-bearing joints.', false, 2), ('C', 'Thoroughly disinfect all surfaces touched by the individual.', false, 3), ('D', 'Use protective equipment when in contact with blood products.', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M27';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'During an exercise stress test, a patient begins to display large, irregular ECG signals that are turbulent and asynchronous. Which of the following conditions is MOST likely present?', null, 'Chaotic, irregular, asynchronous waves with no recognisable QRS complexes are ventricular fibrillation - a cardiac arrest rhythm.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'physiotherapy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Physiotherapy): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Physiotherapy", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'physiotherapy'), null)
  returning id
)
insert into me_q select 'M29', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M29' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Ventricular asystole', false, 1), ('B', 'Ventricular fibrillation', true, 2), ('C', 'Ventricular tachycardia', false, 3), ('D', 'Premature ventricular contraction', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M29';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on contracture, deformity and the rocker bottom foot.

a) Write the difference between contracture and deformity. (2 marks)', 'a) A contracture is a loss of full passive range of motion of a joint caused by adaptive shortening of the soft tissues around it - muscle, tendon, joint capsule, ligaments or skin (for example a tight calf giving a plantarflexion contracture). In its early stage it can often be corrected by stretching, positioning, splinting or serial casting.
A deformity is an abnormal shape or alignment of a body part or joint. It may be mobile (correctable) or fixed, and soft-tissue or bony. A contracture is one cause of deformity; when it persists, the bones and joints adapt and a fixed structural deformity develops.', null, '[{"point": "Contracture: loss of full passive range of motion from adaptive shortening of soft tissues (muscle, tendon, capsule, skin) around a joint, often reversible early (stretching, casting) (1); deformity: abnormal shape or alignment of a body part/ joint, soft-tissue or bony, mobile or fixed - a long-standing contracture can lead to a fixed structural deformity (1)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'physiotherapy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Physiotherapy): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Physiotherapy", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-physio2016-s1', 1, null, null, (select id from public.specialisations where code = 'physiotherapy'), null)
  returning id
)
insert into me_q select 'S1a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'S1a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S1a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on contracture, deformity and the rocker bottom foot.

b) Explain the pathomechanics of a rocker bottom foot deformity in a child with cerebral palsy. (3 marks)', 'b) Rocker bottom foot in cerebral palsy: spasticity and shortening of the triceps surae (tendo-Achilles) keep the calcaneus in plantarflexion (equinus) and the ankle cannot dorsiflex. When dorsiflexion is forced - by standing and walking, by vigorous stretching, or by casts and orthoses that do not hold the heel down - the force passes to the weaker midfoot. The midtarsal (talonavicular and calcaneocuboid) joints give way into dorsiflexion while the hindfoot stays in equinus: the foot ''breaks'' in the middle. The talus becomes plantarflexed with its head prominent on the sole, the longitudinal arch is reversed and the sole becomes convex (rocker bottom); the forefoot is dorsiflexed and abducted, often with valgus (muscle imbalance, e.g. overactive peroneals against weak tibialis posterior). The heel does not reach the ground and weight is taken through the midfoot, causing pain and callus. To prevent it, the calf is stretched with the heel held down and the subtalar joint in neutral or slight inversion, and a fixed contracture is treated by casting or tendo-Achilles lengthening.', null, '[{"point": "Spastic/ tight triceps surae (tendo-Achilles) holds the calcaneus in equinus (1); dorsiflexion forced by weight bearing, stretching or casting with the heel not held down cannot occur at the ankle, so it occurs through the midfoot (midtarsal/ talonavicular joints) - the midfoot ''breaks'' (1); talus plantarflexed with its head prominent on the sole, the longitudinal arch reverses into a convex sole, forefoot dorsiflexed/ abducted, often with valgus; prevention - stretch with the heel held down and subtalar joint in neutral, lengthen a fixed contracture (1)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'physiotherapy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Physiotherapy): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Physiotherapy", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-physio2016-s1', 2, null, null, (select id from public.specialisations where code = 'physiotherapy'), null)
  returning id
)
insert into me_q select 'S1b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'S1b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S1b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on Brown-Sequard syndrome.

a) Draw a diagram of two to three levels of spinal cord segments showing the main motor and sensory tracts. (2.5 marks)', 'a) The diagram shows three cross-sections of the spinal cord one above the other (e.g. T9, T10, T11) with a hemisection of one side at the middle level. Labelled: the lateral corticospinal tract descending on the same side (its fibres crossed earlier in the pyramidal decussation of the medulla) to the anterior horn cells; the dorsal columns (fasciculus gracilis and cuneatus) ascending on the same side; and the lateral spinothalamic tract - a pain and temperature fibre enters through the dorsal root, synapses in the dorsal horn, and the second-order fibre crosses in the anterior white commissure within 1-2 segments to ascend on the opposite side. Arrows show the direction of each pathway and shading shows the lesion.', null, '[{"point": "Diagram of 2-3 cord segments with a hemisection: lateral corticospinal tract (crossed in the medulla, descending on the same side), dorsal columns (ascending on the same side), lateral spinothalamic tract with fibres entering the dorsal horn and crossing in the anterior white commissure within 1-2 segments; lesion and level marked; labels and arrows", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'physiotherapy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Physiotherapy): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Physiotherapy", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-physio2016-s2', 1, null, null, (select id from public.specialisations where code = 'physiotherapy'), null)
  returning id
)
insert into me_q select 'S2a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'S2a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S2a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S2a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S2a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on Brown-Sequard syndrome.

b) Using the diagram, explain why there is ipsilateral motor loss and contralateral pain and temperature loss in Brown-Sequard syndrome. (2.5 marks)', 'b) In Brown-Sequard syndrome one half of the cord is damaged (e.g. a stab wound or tumour).
1. Motor: the corticospinal fibres crossed in the medulla, so in the cord they run on the same side as the muscles they supply. A hemisection interrupts them, giving ipsilateral upper motor neuron paralysis (spastic weakness, brisk reflexes, extensor plantar) below the lesion.
2. Pain and temperature: these fibres cross to the opposite spinothalamic tract within one or two segments of entering the cord. The lesion therefore cuts fibres that come from the opposite side of the body, giving contralateral loss of pain and temperature starting one to two segments below the level of the lesion.
3. The dorsal columns do not cross until the medulla, so proprioception, vibration and fine touch are lost on the same side. At the level of the lesion there may be ipsilateral lower motor neuron signs and a narrow band of complete sensory loss.', null, '[{"point": "Corticospinal fibres have already crossed in the medulla - hemisection gives ipsilateral UMN paralysis below the lesion (1); pain and temperature fibres cross within 1-2 segments of entry and ascend in the opposite spinothalamic tract - contralateral loss starting 1-2 segments below the lesion (1); dorsal columns uncrossed - ipsilateral loss of proprioception, vibration, fine touch; ipsilateral LMN signs/ band of anaesthesia at the level (0.5)", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'physiotherapy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Physiotherapy): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Physiotherapy", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-physio2016-s2', 2, null, null, (select id from public.specialisations where code = 'physiotherapy'), null)
  returning id
)
insert into me_q select 'S2b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'S2b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S2b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S2b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S2b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on the forced expiration technique (FET).

a) What is the forced expiration technique, and how is it performed? (2.5 marks)', 'a) The forced expiration technique is one or two forced expirations (huffs), done with the mouth and glottis open, from mid to low lung volume, always followed by a period of breathing control (relaxed, gentle tidal breathing using the lower chest). It is the main secretion-moving part of the active cycle of breathing techniques (breathing control, thoracic expansion exercises and FET).
Method: the patient sits upright or lies in the postural drainage position. After breathing control, they take a medium-sized breath in and then huff out actively but not violently through an open mouth, tightening the abdominal muscles, as if misting a mirror. Huffing from a low lung volume (a long huff after a small breath) moves peripheral secretions; huffing from a high lung volume (a short huff after a deep breath) clears secretions that have reached the larger airways. Breathing control follows each huff, and the patient coughs or huffs the secretions out when they reach the upper airways.', null, '[{"point": "FET = one or two forced expirations (huffs) with an open glottis from mid to low lung volume, combined with periods of relaxed breathing control; part of the active cycle of breathing techniques (ACBT) (1); performed sitting or in a drainage position: breathing control, a medium breath in, huff out actively through an open mouth (''fogging a mirror'') with abdominal contraction, then breathing control; huff from low volume for peripheral and high volume for proximal secretions, then cough when secretions reach the upper airways (1.5)", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'physiotherapy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Physiotherapy): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Physiotherapy", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-physio2016-s4', 1, null, null, (select id from public.specialisations where code = 'physiotherapy'), null)
  returning id
)
insert into me_q select 'S4a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'S4a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S4a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S4a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S4a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on the forced expiration technique (FET).

b) Explain how it assists removal of excess bronchial secretions from the airways. (2.5 marks)', 'b) How it works: during a forced expiration the pressure inside the airways falls along their length until, at the equal pressure point, it equals the pressure around them. Downstream of this point (towards the mouth) the airways are dynamically compressed and narrowed, so the airflow velocity increases sharply. This fast, turbulent flow shears mucus off the airway wall and moves it towards the mouth. As the lung volume falls, the equal pressure point moves further into the smaller peripheral airways, so huffing down to low lung volume clears secretions from more distal airways. Because the glottis stays open and pressure changes are smaller than in a cough, there is less airway collapse, less bronchospasm and less fatigue, and breathing control between huffs prevents bronchospasm and desaturation. It is used in COPD, cystic fibrosis, bronchiectasis and after surgery.', null, '[{"point": "Huff creates an equal pressure point; airway downstream compresses and airflow velocity increases, shearing secretions towards the mouth (1); at lower lung volume the equal pressure point moves peripherally, so secretions move from smaller, more distal airways (1); open glottis and breathing control - less airway collapse, bronchospasm and fatigue than repeated coughing; effective in COPD, CF, bronchiectasis (0.5)", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'physiotherapy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Physiotherapy): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Physiotherapy", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-physio2016-s4', 2, null, null, (select id from public.specialisations where code = 'physiotherapy'), null)
  returning id
)
insert into me_q select 'S4b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'S4b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S4b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S4b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S4b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1
A 32 year-old female participated in a party during a cold evening that brought on the first frost of the winter season. A candlelight party was held until the wee hours of the morning during which the wind intensified the cold. She wore no scarf or earmuffs. At dawn she went home to sleep for 5 hours and woke up with a pain in her left cheek. Upon looking in the mirror she was horrified to view her face grossly misshapen on one side. She immediately went to the emergency room at the local hospital. The physician diagnosed her as having Bell''s palsy and referred her for therapy. When asked, the patient admits waking up in the morning and finding her pillow wet from saliva having drooled out of the left side of her mouth during sleep. Obvious facial asymmetry is observed, and the ipsilateral forehead appears flattened and lacking normal skin creases. Muscle testing revealed less than fair strength in the following muscles: occipitofrontalis, frontalis, orbicularis oculi, zygomaticus major, corrugator, buccinator, mentalis, and platysma. Sensory testing revealed loss of sweet and salty taste in the anterior two thirds of the tongue. There is a positive Bell''s sign.

1. What is acute idiopathic facial palsy? (5 marks)', 'Acute idiopathic facial palsy (Bell''s palsy) is a sudden, usually one-sided, lower motor neuron paralysis or weakness of the muscles supplied by the facial nerve (cranial nerve VII), for which no specific cause is found - it is a diagnosis made after excluding other causes (stroke, tumour, trauma, Ramsay Hunt syndrome, otitis media, Lyme disease).
Pathophysiology: inflammation and swelling of the nerve inside the narrow bony facial canal, especially its narrowest labyrinthine segment, compress the nerve and its blood supply, causing conduction block (neurapraxia) and, in severe cases, axonal degeneration. Reactivation of herpes simplex virus type 1 in the geniculate ganglion is the most likely cause; cold exposure, viral infections and stress are common triggers, and pregnancy, diabetes and hypertension increase the risk.
Course: the weakness develops over hours and peaks within about 72 hours. Most patients (about 70-85%) recover fully within 3-6 months, especially when treated early with corticosteroids; the rest are left with some weakness, synkinesis, muscle tightness or ''crocodile tears''.', null, '[{"point": "Definition: acute, usually unilateral lower motor neuron (peripheral) paralysis/ weakness of the facial nerve (CN VII) of unknown cause = Bell''s palsy, diagnosis of exclusion (1.5)", "marks": 1.5}, {"point": "Cause/ pathophysiology: inflammation and oedema of the nerve in the narrow facial (fallopian) canal, especially the labyrinthine segment - compression, ischaemia, demyelination/ axonal loss; reactivation of herpes simplex (HSV-1) suspected; triggers - cold exposure, viral illness; risk - pregnancy, diabetes, hypertension (2)", "marks": 2}, {"point": "Course: onset over hours to 72 hours, peaks within 3 days; most (about 70-85%) recover fully within 3-6 months, better with early steroids; incomplete recovery - synkinesis, contracture, crocodile tears (1.5)", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'physiotherapy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Physiotherapy): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Physiotherapy", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-physio2016-case1', 1, null, null, (select id from public.specialisations where code = 'physiotherapy'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1
A 32 year-old female participated in a party during a cold evening that brought on the first frost of the winter season. A candlelight party was held until the wee hours of the morning during which the wind intensified the cold. She wore no scarf or earmuffs. At dawn she went home to sleep for 5 hours and woke up with a pain in her left cheek. Upon looking in the mirror she was horrified to view her face grossly misshapen on one side. She immediately went to the emergency room at the local hospital. The physician diagnosed her as having Bell''s palsy and referred her for therapy. When asked, the patient admits waking up in the morning and finding her pillow wet from saliva having drooled out of the left side of her mouth during sleep. Obvious facial asymmetry is observed, and the ipsilateral forehead appears flattened and lacking normal skin creases. Muscle testing revealed less than fair strength in the following muscles: occipitofrontalis, frontalis, orbicularis oculi, zygomaticus major, corrugator, buccinator, mentalis, and platysma. Sensory testing revealed loss of sweet and salty taste in the anterior two thirds of the tongue. There is a positive Bell''s sign.

2. Mention five clinical characteristics of Bell''s palsy. (5 marks)', '1. Sudden onset (hours) of weakness of the whole of one side of the face, including the forehead (lower motor neuron pattern), with obvious asymmetry.
2. Smooth forehead with loss of creases; she cannot raise the eyebrow or frown on the affected side.
3. Incomplete eye closure: the eyeball rolls up and out on trying to close (positive Bell''s phenomenon), with watering or dryness of the eye and risk of corneal damage.
4. Drooping of the corner of the mouth and a flattened nasolabial fold; drooling of saliva, difficulty whistling, blowing out the cheek, and food collecting between the cheek and gums (buccinator weakness).
5. Loss of taste in the anterior two-thirds of the tongue (chorda tympani).
Other features: hyperacusis (sounds abnormally loud, from stapedius paralysis), pain behind the ear or in the cheek at onset, and reduced tear or saliva production.', null, '[{"point": "Any five (1 each): sudden one-sided weakness of the whole half of the face (forehead included - LMN); loss of forehead creases, cannot raise eyebrow; incomplete eye closure with Bell''s phenomenon, epiphora/ dry eye; drooping mouth corner, flattened nasolabial fold, drooling, food collecting in the cheek (buccinator); loss of taste anterior two-thirds of tongue; hyperacusis (stapedius); pain behind the ear/ in the face; reduced tearing/ salivation; facial asymmetry worse on expression", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'physiotherapy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Physiotherapy): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Physiotherapy", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-physio2016-case1', 2, null, null, (select id from public.specialisations where code = 'physiotherapy'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1
A 32 year-old female participated in a party during a cold evening that brought on the first frost of the winter season. A candlelight party was held until the wee hours of the morning during which the wind intensified the cold. She wore no scarf or earmuffs. At dawn she went home to sleep for 5 hours and woke up with a pain in her left cheek. Upon looking in the mirror she was horrified to view her face grossly misshapen on one side. She immediately went to the emergency room at the local hospital. The physician diagnosed her as having Bell''s palsy and referred her for therapy. When asked, the patient admits waking up in the morning and finding her pillow wet from saliva having drooled out of the left side of her mouth during sleep. Obvious facial asymmetry is observed, and the ipsilateral forehead appears flattened and lacking normal skin creases. Muscle testing revealed less than fair strength in the following muscles: occipitofrontalis, frontalis, orbicularis oculi, zygomaticus major, corrugator, buccinator, mentalis, and platysma. Sensory testing revealed loss of sweet and salty taste in the anterior two thirds of the tongue. There is a positive Bell''s sign.

3. Write a note on the anatomy of the facial nerve. (5 marks)', 'The facial nerve (cranial nerve VII) is a mixed nerve.
Components and nuclei: (1) motor fibres from the facial motor nucleus in the pons, supplying the muscles of facial expression, the stapedius, the posterior belly of the digastric and the stylohyoid; inside the pons these fibres loop around the abducens nucleus, forming the facial colliculus; (2) the nervus intermedius, carrying parasympathetic fibres from the superior salivatory nucleus to the lacrimal, nasal, submandibular and sublingual glands, and taste fibres from the anterior two-thirds of the tongue to the nucleus of the tractus solitarius (cell bodies in the geniculate ganglion).
Course: the nerve leaves the brainstem at the cerebellopontine angle (lower border of the pons), runs with the vestibulocochlear nerve into the internal acoustic meatus, then enters the facial canal in the petrous temporal bone. In the canal it has a labyrinthine segment (narrowest part), turns sharply at the geniculate ganglion (the genu), runs back in the medial wall of the middle ear (tympanic segment) and then down in the mastoid segment, leaving the skull through the stylomastoid foramen. It then enters the parotid gland.
Branches: in the canal - the greater petrosal nerve (tear glands), the nerve to stapedius and the chorda tympani (taste to the anterior two-thirds of the tongue and secretomotor fibres to the submandibular and sublingual glands); after the stylomastoid foramen - the posterior auricular nerve and branches to the posterior belly of the digastric and the stylohyoid; within the parotid it divides into five terminal branches: temporal, zygomatic, buccal, marginal mandibular and cervical. The level of a lesion can be worked out from which functions (tears, hearing, taste) are lost.', null, '[{"point": "Nuclei and components: mixed nerve - motor nucleus in the pons (muscles of facial expression, stapedius, posterior belly of digastric, stylohyoid); nervus intermedius - superior salivatory nucleus (lacrimal, submandibular, sublingual glands) and nucleus of tractus solitarius (taste anterior 2/3 tongue); motor fibres loop round the abducens nucleus (facial colliculus) (1.5)", "marks": 1.5}, {"point": "Course: leaves the brainstem at the cerebellopontine angle - internal acoustic meatus - facial canal in the temporal bone (labyrinthine, tympanic, mastoid segments) with geniculate ganglion - exits the stylomastoid foramen - enters the parotid gland (2)", "marks": 2}, {"point": "Branches: greater petrosal (lacrimal), nerve to stapedius, chorda tympani (taste, submandibular/ sublingual); after the stylomastoid foramen - posterior auricular, digastric, stylohyoid; five terminal branches in the parotid - temporal, zygomatic, buccal, marginal mandibular, cervical (1.5)", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'physiotherapy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Physiotherapy): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Physiotherapy", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-physio2016-case1', 3, null, null, (select id from public.specialisations where code = 'physiotherapy'), null)
  returning id
)
insert into me_q select 'C1Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C1Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1
A 32 year-old female participated in a party during a cold evening that brought on the first frost of the winter season. A candlelight party was held until the wee hours of the morning during which the wind intensified the cold. She wore no scarf or earmuffs. At dawn she went home to sleep for 5 hours and woke up with a pain in her left cheek. Upon looking in the mirror she was horrified to view her face grossly misshapen on one side. She immediately went to the emergency room at the local hospital. The physician diagnosed her as having Bell''s palsy and referred her for therapy. When asked, the patient admits waking up in the morning and finding her pillow wet from saliva having drooled out of the left side of her mouth during sleep. Obvious facial asymmetry is observed, and the ipsilateral forehead appears flattened and lacking normal skin creases. Muscle testing revealed less than fair strength in the following muscles: occipitofrontalis, frontalis, orbicularis oculi, zygomaticus major, corrugator, buccinator, mentalis, and platysma. Sensory testing revealed loss of sweet and salty taste in the anterior two thirds of the tongue. There is a positive Bell''s sign.

4. How does facial palsy of the upper motor neuron type differ from Bell''s palsy, which is of the lower motor neuron type? Illustrate with diagrams. (5 marks)', 'Upper motor neuron (central) facial palsy: the lesion is above the facial nucleus, in the corticobulbar fibres (e.g. stroke in the internal capsule or cortex). The weakness is on the side opposite the lesion and affects only the lower part of the face (drooping mouth corner, flattened nasolabial fold). The forehead is spared - she can still wrinkle the forehead and close the eye - because the part of the facial nucleus that supplies the upper face receives fibres from both cerebral hemispheres. Emotional movements (spontaneous smiling) may be preserved because they use a separate extrapyramidal pathway. Taste, tears and hearing are normal, and there is usually an associated hemiparesis or aphasia.
Lower motor neuron (Bell''s) palsy: the lesion is in the facial nucleus or nerve. The weakness is on the same side and affects the whole half of the face, including the forehead and eye closure (Bell''s phenomenon); both voluntary and emotional movements are lost; depending on the level there may be loss of taste, hyperacusis and reduced tears; there is no hemiplegia.
Diagrams: (1) the motor cortex of both hemispheres sending fibres to the facial nucleus in the pons - the upper-face part of the nucleus receiving fibres from both sides, the lower-face part only from the opposite cortex - with an UMN lesion marked above the nucleus and the resulting face showing weakness of the opposite lower quadrant only; (2) the same pathway with a lesion of the facial nerve after the nucleus and the resulting face showing weakness of the whole half on the same side.', null, '[{"point": "UMN: lesion above the facial nucleus (corticobulbar fibres, e.g. stroke); contralateral; lower face only - forehead spared because the upper part of the nucleus receives fibres from both cortices; emotional movements (smiling) may be preserved; no taste/ lacrimation loss; often with hemiplegia (2)", "marks": 2}, {"point": "LMN (Bell''s): lesion of the nucleus or nerve; ipsilateral; whole half of the face including forehead; voluntary and emotional movement both lost; may have taste loss, hyperacusis, reduced tearing; Bell''s phenomenon (2)", "marks": 2}, {"point": "Diagrams: motor cortex of both sides to the facial nucleus - upper face part with bilateral supply, lower face part with crossed supply only; lesion sites marked and the resulting face (lower quadrant v whole half) (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'physiotherapy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Physiotherapy): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Physiotherapy", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-physio2016-case1', 4, null, null, (select id from public.specialisations where code = 'physiotherapy'), null)
  returning id
)
insert into me_q select 'C1Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C1Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1
A 32 year-old female participated in a party during a cold evening that brought on the first frost of the winter season. A candlelight party was held until the wee hours of the morning during which the wind intensified the cold. She wore no scarf or earmuffs. At dawn she went home to sleep for 5 hours and woke up with a pain in her left cheek. Upon looking in the mirror she was horrified to view her face grossly misshapen on one side. She immediately went to the emergency room at the local hospital. The physician diagnosed her as having Bell''s palsy and referred her for therapy. When asked, the patient admits waking up in the morning and finding her pillow wet from saliva having drooled out of the left side of her mouth during sleep. Obvious facial asymmetry is observed, and the ipsilateral forehead appears flattened and lacking normal skin creases. Muscle testing revealed less than fair strength in the following muscles: occipitofrontalis, frontalis, orbicularis oculi, zygomaticus major, corrugator, buccinator, mentalis, and platysma. Sensory testing revealed loss of sweet and salty taste in the anterior two thirds of the tongue. There is a positive Bell''s sign.

5. If a patient had sustained a right cerebrovascular accident with an upper motor neuron injury to the fibres going to the facial nerve nucleus, which quadrant of the face would be paralysed, and why? (1 + 1) (2 marks)', 'The lower quadrant of the left side of the face (the opposite side) would be paralysed - the mouth and cheek - while the forehead and eye closure are spared.
Why: the corticobulbar fibres from the right motor cortex cross to the opposite (left) facial nucleus. The part of the nucleus supplying the upper face receives fibres from both hemispheres, so the intact left hemisphere still drives the forehead; the part supplying the lower face receives fibres mainly from the opposite hemisphere only, so its supply is lost.', null, '[{"point": "Lower quadrant of the LEFT (opposite) side of the face (1)", "marks": 1}, {"point": "Why: corticobulbar fibres cross before reaching the facial nucleus, so the right cortex controls the left face; the upper-face part of the nucleus has bilateral cortical supply, so the forehead/ eye are spared, while the lower-face part gets only crossed (contralateral) fibres (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'physiotherapy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Physiotherapy): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Physiotherapy", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-physio2016-case1', 5, null, null, (select id from public.specialisations where code = 'physiotherapy'), null)
  returning id
)
insert into me_q select 'C1Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C1Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C1Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1
A 32 year-old female participated in a party during a cold evening that brought on the first frost of the winter season. A candlelight party was held until the wee hours of the morning during which the wind intensified the cold. She wore no scarf or earmuffs. At dawn she went home to sleep for 5 hours and woke up with a pain in her left cheek. Upon looking in the mirror she was horrified to view her face grossly misshapen on one side. She immediately went to the emergency room at the local hospital. The physician diagnosed her as having Bell''s palsy and referred her for therapy. When asked, the patient admits waking up in the morning and finding her pillow wet from saliva having drooled out of the left side of her mouth during sleep. Obvious facial asymmetry is observed, and the ipsilateral forehead appears flattened and lacking normal skin creases. Muscle testing revealed less than fair strength in the following muscles: occipitofrontalis, frontalis, orbicularis oculi, zygomaticus major, corrugator, buccinator, mentalis, and platysma. Sensory testing revealed loss of sweet and salty taste in the anterior two thirds of the tongue. There is a positive Bell''s sign.

6. Write a note on the corneal blink test.
(i) What is it? (1 mark)
(ii) What are the afferent and efferent nerves involved in the reflex? (2 marks)
(iii) How do you elicit it? (1 mark)
(iv) What will be the response in Bell''s palsy and in upper motor neuron facial palsy? (2 marks) (6 marks)', '(i) The corneal (blink) reflex is a protective brainstem reflex: when the cornea is touched, both eyelids close quickly - a direct response in the touched eye and a consensual response in the other eye.
(ii) Afferent limb: the ophthalmic division of the trigeminal nerve (V1, nasociliary branch) carrying sensation from the cornea to the trigeminal sensory nucleus in the pons. Efferent limb: the facial nerve (VII) from both facial nuclei to the orbicularis oculi muscles.
(iii) Method: explain the test, ask the patient to look up and away to the opposite side, bring a fine wisp of cotton wool in from the side (out of view) and lightly touch the edge of the cornea (not the sclera or eyelashes). Watch both eyes for blinking, then repeat on the other side and compare.
(iv) In Bell''s palsy (lower motor neuron lesion) the patient feels the touch, but the eye on the paralysed side does not close or closes only weakly (the eyeball may roll upward - Bell''s phenomenon), while the other eye blinks normally (consensual response present). In upper motor neuron facial palsy the reflex is preserved on both sides, because the facial nucleus and nerve are intact and the upper face, including eye closure, has bilateral cortical supply.', null, '[{"point": "(i) A protective brainstem reflex: touching the cornea causes blinking (closure) of both eyes - direct and consensual (1)", "marks": 1}, {"point": "(ii) Afferent: ophthalmic division (nasociliary branch) of the trigeminal nerve (CN V1) (1); efferent: facial nerve (CN VII) to orbicularis oculi (1)", "marks": 2}, {"point": "(iii) Patient looks up and away; a wisp of cotton wool is brought in from the side and lightly touches the edge of the cornea (not the sclera/ eyelash); watch both eyes, compare sides (1)", "marks": 1}, {"point": "(iv) Bell''s palsy: sensation felt, but the affected eye does not blink (or weakly), the other eye blinks normally (consensual present) (1); UMN facial palsy: reflex present on both sides - eye closure preserved (forehead/ upper face spared) (1)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'physiotherapy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 6,
    648, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Physiotherapy): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Physiotherapy", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-physio2016-case1', 6, null, null, (select id from public.specialisations where code = 'physiotherapy'), null)
  returning id
)
insert into me_q select 'C1Q6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C1Q6' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.5, 1 from me_q where key = 'C1Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.5, 2 from me_q where key = 'C1Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1
A 32 year-old female participated in a party during a cold evening that brought on the first frost of the winter season. A candlelight party was held until the wee hours of the morning during which the wind intensified the cold. She wore no scarf or earmuffs. At dawn she went home to sleep for 5 hours and woke up with a pain in her left cheek. Upon looking in the mirror she was horrified to view her face grossly misshapen on one side. She immediately went to the emergency room at the local hospital. The physician diagnosed her as having Bell''s palsy and referred her for therapy. When asked, the patient admits waking up in the morning and finding her pillow wet from saliva having drooled out of the left side of her mouth during sleep. Obvious facial asymmetry is observed, and the ipsilateral forehead appears flattened and lacking normal skin creases. Muscle testing revealed less than fair strength in the following muscles: occipitofrontalis, frontalis, orbicularis oculi, zygomaticus major, corrugator, buccinator, mentalis, and platysma. Sensory testing revealed loss of sweet and salty taste in the anterior two thirds of the tongue. There is a positive Bell''s sign.

7. What is the medical management of Bell''s palsy? (1 + 1) (2 marks)', '1. Oral corticosteroids (e.g. prednisolone about 50-60 mg a day for about 10 days, or a tapering course) started within 72 hours of onset - they reduce nerve swelling and improve the chance of full recovery.
2. Eye care to protect the cornea: lubricating eye drops by day and ointment at night, taping the eye closed or a protective patch at night, and glasses outdoors. An antiviral drug (aciclovir or valaciclovir) may be added to steroids in severe cases (evidence of extra benefit is weak), with simple analgesics for pain and referral if there is no improvement in 3 weeks or features are atypical.', null, '[{"point": "Oral corticosteroids (prednisolone, e.g. about 1 mg/kg or 50-60 mg daily for about 10 days, tapering) started within 72 hours of onset (1)", "marks": 1}, {"point": "Eye protection - artificial tears/ lubricating ointment, taping or eye patch at night, sunglasses; antiviral (aciclovir/ valaciclovir) may be added with steroids in severe palsy; analgesics; refer if no recovery/ atypical (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'physiotherapy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Physiotherapy): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Physiotherapy", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-physio2016-case1', 7, null, null, (select id from public.specialisations where code = 'physiotherapy'), null)
  returning id
)
insert into me_q select 'C1Q7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C1Q7' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'C1Q7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'C1Q7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C1Q7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1
A 32 year-old female participated in a party during a cold evening that brought on the first frost of the winter season. A candlelight party was held until the wee hours of the morning during which the wind intensified the cold. She wore no scarf or earmuffs. At dawn she went home to sleep for 5 hours and woke up with a pain in her left cheek. Upon looking in the mirror she was horrified to view her face grossly misshapen on one side. She immediately went to the emergency room at the local hospital. The physician diagnosed her as having Bell''s palsy and referred her for therapy. When asked, the patient admits waking up in the morning and finding her pillow wet from saliva having drooled out of the left side of her mouth during sleep. Obvious facial asymmetry is observed, and the ipsilateral forehead appears flattened and lacking normal skin creases. Muscle testing revealed less than fair strength in the following muscles: occipitofrontalis, frontalis, orbicularis oculi, zygomaticus major, corrugator, buccinator, mentalis, and platysma. Sensory testing revealed loss of sweet and salty taste in the anterior two thirds of the tongue. There is a positive Bell''s sign.

8. Describe the physiotherapy management plan for this patient, with the clinical reason for each part. (5 marks)', '1. Education and reassurance: explain that most patients recover well within weeks to months, what to expect, and why to avoid exposure to cold wind (scarf, covering the face). Reason: reduces anxiety and helps her follow the programme.
2. Eye protection: lubricant drops as prescribed, taping or a patch at night, glasses outdoors, and gently closing the lid with a finger several times a day. Reason: incomplete eye closure risks corneal drying, abrasion and ulcer.
3. Facial exercises in front of a mirror: active-assisted, then active, slow and controlled movements of each muscle group (raising the eyebrows, frowning, gentle eye closure, wrinkling the nose, smiling, pursing the lips, puffing the cheeks), small in range and kept symmetrical with the good side, several short sessions a day. Reason: maintains muscle and cortical representation of movement and helps reinnervation without encouraging mass movement.
4. Gentle massage (upward stroking of the paralysed side towards the ear and forehead) and moist warmth before exercise; taping to support the mouth corner if drooping is marked. Reason: improves circulation and comfort and prevents over-stretching of the weak muscles.
5. Function: eating on the unaffected side, small bites, a straw for drinking, mouth care after meals; regular reassessment (House-Brackmann or Sunnybrook grading) and progression to neuromuscular retraining. Reason: prevents complications and allows early detection of synkinesis; forceful gross exercises, chewing gum and strong electrical stimulation are avoided because they may encourage synkinesis.', null, '[{"point": "Education and reassurance - good prognosis, eye care, avoid cold wind exposure (scarf), explain exercise plan - reduces anxiety, protects cornea (1)", "marks": 1}, {"point": "Eye protection and support: taping, eye patch, sunglasses; helping eye closure - prevents corneal abrasion/ ulcer (1)", "marks": 1}, {"point": "Facial exercises: active-assisted then active, slow, small, symmetrical movements in front of a mirror for each muscle (frontalis, orbicularis oculi/ oris, zygomaticus, buccinator) - maintain muscle and promote reinnervation without mass action (1)", "marks": 1}, {"point": "Massage (gentle upward stroking), moist heat to the face, taping/ support to the mouth corner - circulation, reduce stretch of paralysed muscles (1)", "marks": 1}, {"point": "Functional training (eating on the unaffected side, drinking with a straw, oral hygiene), monitor recovery (House-Brackmann/ Sunnybrook), neuromuscular retraining, prevent synkinesis - avoid gross forceful movements and chewing gum (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'physiotherapy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Physiotherapy): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Physiotherapy", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-physio2016-case1', 8, null, null, (select id from public.specialisations where code = 'physiotherapy'), null)
  returning id
)
insert into me_q select 'C1Q8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C1Q8' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C1Q8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1
A 32 year-old female participated in a party during a cold evening that brought on the first frost of the winter season. A candlelight party was held until the wee hours of the morning during which the wind intensified the cold. She wore no scarf or earmuffs. At dawn she went home to sleep for 5 hours and woke up with a pain in her left cheek. Upon looking in the mirror she was horrified to view her face grossly misshapen on one side. She immediately went to the emergency room at the local hospital. The physician diagnosed her as having Bell''s palsy and referred her for therapy. When asked, the patient admits waking up in the morning and finding her pillow wet from saliva having drooled out of the left side of her mouth during sleep. Obvious facial asymmetry is observed, and the ipsilateral forehead appears flattened and lacking normal skin creases. Muscle testing revealed less than fair strength in the following muscles: occipitofrontalis, frontalis, orbicularis oculi, zygomaticus major, corrugator, buccinator, mentalis, and platysma. Sensory testing revealed loss of sweet and salty taste in the anterior two thirds of the tongue. There is a positive Bell''s sign.

9. Gross facial exercises are found inadequate to manage Bell''s palsy. What neuromuscular retraining (NMR) will you use for this patient? (5 marks)', 'Facial neuromuscular retraining is an individualised programme of specific, slow, controlled, small-amplitude movements instead of gross, maximal facial exercises. For this patient:
1. Mirror biofeedback: she practises each movement slowly in front of a mirror, comparing with the normal side and aiming for symmetry, so that weak muscles are activated without the normal side over-pulling.
2. Surface EMG biofeedback (where available): electrodes over the weak muscle (e.g. frontalis, zygomaticus) give a visual or sound signal to strengthen weak activation, and over other muscles to show unwanted co-contraction.
3. Selected movement exercises: gentle eyebrow raise, soft eye closure, nose wrinkle, closed-lip smile, lip pucker and cheek puff - with the strong side held or controlled.
4. Control of synkinesis: e.g. keeping the eye open while smiling or keeping the mouth still while closing the eye, together with relaxation and stretching of tight muscles.
5. Soft tissue mobilisation and massage of the facial muscles, and functional practice of speaking, eating and emotional expressions, with a short home programme several times a day.', null, '[{"point": "Facial NMR: individualised, specific, slow, small-amplitude movements of selected muscles with emphasis on symmetry and control, not maximum effort (1)", "marks": 1}, {"point": "Mirror biofeedback and/ or surface EMG biofeedback - visual/ auditory feedback to activate weak muscles and recognise unwanted movement (1.5)", "marks": 1.5}, {"point": "Selected exercises: eyebrow raising, gentle eye closure, nose wrinkle, closed-lip smile, lip pucker - with the unaffected side controlled (1)", "marks": 1}, {"point": "Soft tissue mobilisation/ massage and stretching of tight muscles, relaxation; inhibition of synkinesis (e.g. keep eye open while smiling); functional/ emotional expression practice; home programme (1.5)", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'physiotherapy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Physiotherapy): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Physiotherapy", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-physio2016-case1', 9, null, null, (select id from public.specialisations where code = 'physiotherapy'), null)
  returning id
)
insert into me_q select 'C1Q9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C1Q9' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C1Q9';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q9';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1
A 32 year-old female participated in a party during a cold evening that brought on the first frost of the winter season. A candlelight party was held until the wee hours of the morning during which the wind intensified the cold. She wore no scarf or earmuffs. At dawn she went home to sleep for 5 hours and woke up with a pain in her left cheek. Upon looking in the mirror she was horrified to view her face grossly misshapen on one side. She immediately went to the emergency room at the local hospital. The physician diagnosed her as having Bell''s palsy and referred her for therapy. When asked, the patient admits waking up in the morning and finding her pillow wet from saliva having drooled out of the left side of her mouth during sleep. Obvious facial asymmetry is observed, and the ipsilateral forehead appears flattened and lacking normal skin creases. Muscle testing revealed less than fair strength in the following muscles: occipitofrontalis, frontalis, orbicularis oculi, zygomaticus major, corrugator, buccinator, mentalis, and platysma. Sensory testing revealed loss of sweet and salty taste in the anterior two thirds of the tongue. There is a positive Bell''s sign.

10. What is the method of NMR? (3 marks)', '1. Assessment: grade facial function (House-Brackmann or Sunnybrook scale, photographs or video), identify weak muscles and any over-active or synkinetic muscles, and set goals with the patient.
2. Treatment session: the patient sits relaxed in front of a mirror; soft tissue massage or stretching first. Each target movement is done slowly, in a small range, with attention to symmetry and quality rather than strength, held for a few seconds, then relaxed. Feedback is given by the mirror, surface EMG or the therapist, and unwanted movements are consciously inhibited. Only a few repetitions are done, several times a day, avoiding fatigue and maximal effort.
3. Progression: from isolated movements to combined, functional (speech, eating) and emotional expressions, with feedback gradually reduced so that control becomes automatic; a written home programme and regular review.', null, '[{"point": "Assessment and grading first (House-Brackmann/ Sunnybrook, photographs), identify weak and over-active muscles and goals (1)", "marks": 1}, {"point": "Method: relaxed posture; warm-up/ soft tissue massage; slow, small, isolated, symmetrical movements with mirror or EMG feedback, holding a few seconds; avoid maximal effort; few repetitions, several times a day; inhibit unwanted movement (1)", "marks": 1}, {"point": "Progression: from isolated to combined, functional and emotional expressions, reduce feedback over time; home programme and regular review (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'physiotherapy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Physiotherapy): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Physiotherapy", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-physio2016-case1', 10, null, null, (select id from public.specialisations where code = 'physiotherapy'), null)
  returning id
)
insert into me_q select 'C1Q10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C1Q10' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'C1Q10';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q10';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C1Q10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1
A 32 year-old female participated in a party during a cold evening that brought on the first frost of the winter season. A candlelight party was held until the wee hours of the morning during which the wind intensified the cold. She wore no scarf or earmuffs. At dawn she went home to sleep for 5 hours and woke up with a pain in her left cheek. Upon looking in the mirror she was horrified to view her face grossly misshapen on one side. She immediately went to the emergency room at the local hospital. The physician diagnosed her as having Bell''s palsy and referred her for therapy. When asked, the patient admits waking up in the morning and finding her pillow wet from saliva having drooled out of the left side of her mouth during sleep. Obvious facial asymmetry is observed, and the ipsilateral forehead appears flattened and lacking normal skin creases. Muscle testing revealed less than fair strength in the following muscles: occipitofrontalis, frontalis, orbicularis oculi, zygomaticus major, corrugator, buccinator, mentalis, and platysma. Sensory testing revealed loss of sweet and salty taste in the anterior two thirds of the tongue. There is a positive Bell''s sign.

11. Facial paralysis is classified into two categories of motor disturbance.
(i) Name the two categories. (2 marks)
(ii) What will be your goals for each? (2 marks) (4 marks)', '(i) 1. Flaccid (hypokinetic) paralysis - reduced or absent voluntary movement, seen in the early stage, as in this patient. 2. Synkinetic (hyperkinetic or aberrant) dysfunction - after imperfect regeneration, there are involuntary co-movements (e.g. the eye closes on smiling), increased tone, tightness and contracture of facial muscles.
(ii) Goals - flaccid stage: protect the eye; keep the muscles and facial symmetry at rest; facilitate and gradually strengthen voluntary movement; maintain function (eating, speaking). Synkinetic stage: inhibit unwanted movements; improve selective, controlled and symmetrical movement; relax and lengthen tight muscles; improve facial expression and quality of life.', null, '[{"point": "(i) Flaccid (hypokinetic) paralysis - reduced or absent movement in the early stage (1); synkinesis/ hyperkinetic (aberrant) dysfunction - abnormal involuntary co-movement, hypertonicity and contracture after aberrant reinnervation (1)", "marks": 2}, {"point": "(ii) Flaccid: protect the eye, maintain muscle and symmetry at rest, facilitate/ initiate and strengthen voluntary movement (1); synkinesis: inhibit unwanted movement, improve selective control and symmetry, relax/ lengthen tight muscles, improve functional and emotional expression (1)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'physiotherapy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Physiotherapy): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Physiotherapy", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-physio2016-case1', 11, null, null, (select id from public.specialisations where code = 'physiotherapy'), null)
  returning id
)
insert into me_q select 'C1Q11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C1Q11' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 2.5, 1 from me_q where key = 'C1Q11';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q11';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C1Q11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1
A 32 year-old female participated in a party during a cold evening that brought on the first frost of the winter season. A candlelight party was held until the wee hours of the morning during which the wind intensified the cold. She wore no scarf or earmuffs. At dawn she went home to sleep for 5 hours and woke up with a pain in her left cheek. Upon looking in the mirror she was horrified to view her face grossly misshapen on one side. She immediately went to the emergency room at the local hospital. The physician diagnosed her as having Bell''s palsy and referred her for therapy. When asked, the patient admits waking up in the morning and finding her pillow wet from saliva having drooled out of the left side of her mouth during sleep. Obvious facial asymmetry is observed, and the ipsilateral forehead appears flattened and lacking normal skin creases. Muscle testing revealed less than fair strength in the following muscles: occipitofrontalis, frontalis, orbicularis oculi, zygomaticus major, corrugator, buccinator, mentalis, and platysma. Sensory testing revealed loss of sweet and salty taste in the anterior two thirds of the tongue. There is a positive Bell''s sign.

12. Will you use electrical stimulation for this patient? Give your reasons. (3 marks)', 'In general, no - electrical stimulation is not used routinely for this patient.
Reasons: most patients with Bell''s palsy recover spontaneously; reviews and clinical guidelines find no good evidence that electrical stimulation speeds or improves recovery; strong, repeated stimulation of whole groups of muscles may encourage mass movement and synkinesis rather than selective control; and it is uncomfortable near the eye. Neuromuscular retraining with feedback is preferred.
It may be considered cautiously (low intensity, selected muscles, monitored) only for a patient with prolonged denervation and no signs of recovery, and electrodiagnostic tests (electroneurography, EMG) are useful to judge the degree of nerve damage and the prognosis.', null, '[{"point": "Answer: generally not routinely/ no (1)", "marks": 1}, {"point": "Reasons: no good evidence that it speeds recovery or improves outcome in Bell''s palsy; most patients recover spontaneously; strong repetitive stimulation of denervated muscle may encourage synkinesis and mass movement; discomfort near the eye (1.5)", "marks": 1.5}, {"point": "Exception: may be considered with caution (low intensity, selected muscles) only in prolonged denervation with no recovery, or for diagnostic electrophysiology (ENoG, EMG) to predict prognosis (0.5)", "marks": 0.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'physiotherapy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Physiotherapy): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Physiotherapy", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-physio2016-case1', 12, null, null, (select id from public.specialisations where code = 'physiotherapy'), null)
  returning id
)
insert into me_q select 'C1Q12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C1Q12' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'C1Q12';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q12';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C1Q12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2
A 28-year-old female complains of severe left ischial pain with sciatic radiation for 5 months duration. Her ischial pain has not decreased in intensity since the onset of symptoms nor has pain radiation progressed further distally than when symptoms appeared. She gives a history of a fall, recalled only after much prompting, in which she struck her left buttock along the edge of a carpeted stairway 2 months before onset while carrying a heavy object. She describes in detail how she was "black and blue" for 3 weeks on her left buttock. Since the onset of symptoms she has undergone an extensive medical work-up, including magnetic resonance imaging and computerized tomography, which were negative for lumbosacral radiculopathy. The patient reports exacerbation of pain on sitting or standing, and relief when lying. Despite her pain, the patient consistently exercises on a stair-climbing machine for 30 minutes per day.
Observation - a miserable malalignment of the lower extremities is observed in both lower extremities as excessive femoral internal rotation, lateral tibial torsion, and over-pronated feet.
Palpation - extreme tenderness over the buttock area between the ischium and greater trochanter.
Active range of motion - within functional limits.
Passive range of motion - painless internal rotation.
Strength - hamstring muscle strength is graded at G- (less than good).
Flexibility - mild to moderate tightness of left medial hamstrings.
Selective tension - pain on resistive external rotation and hip extension on the left.
Girth measurement - left calf muscles atrophied by one third compared to the other side.
Sensation - decreased sensation over the entire peripheral sciatic distribution.
Deep tendon reflexes - 1+ for patellar, hamstrings, and calcaneal tendon reflexes.
Special tests - positive straight leg raise test.

1. What is the cause of this woman''s symptoms? (1 marks)', 'Piriformis syndrome: the sciatic nerve is compressed or irritated by the piriformis muscle in the buttock (after direct trauma to the muscle), giving buttock pain with sciatic radiation, while MRI and CT show no lumbosacral radiculopathy.', null, '[{"point": "Piriformis syndrome - compression/ irritation of the sciatic nerve by the (injured, scarred or tight) piriformis muscle after trauma to the buttock (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'physiotherapy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Physiotherapy): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Physiotherapy", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-physio2016-case2', 1, null, null, (select id from public.specialisations where code = 'physiotherapy'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2
A 28-year-old female complains of severe left ischial pain with sciatic radiation for 5 months duration. Her ischial pain has not decreased in intensity since the onset of symptoms nor has pain radiation progressed further distally than when symptoms appeared. She gives a history of a fall, recalled only after much prompting, in which she struck her left buttock along the edge of a carpeted stairway 2 months before onset while carrying a heavy object. She describes in detail how she was "black and blue" for 3 weeks on her left buttock. Since the onset of symptoms she has undergone an extensive medical work-up, including magnetic resonance imaging and computerized tomography, which were negative for lumbosacral radiculopathy. The patient reports exacerbation of pain on sitting or standing, and relief when lying. Despite her pain, the patient consistently exercises on a stair-climbing machine for 30 minutes per day.
Observation - a miserable malalignment of the lower extremities is observed in both lower extremities as excessive femoral internal rotation, lateral tibial torsion, and over-pronated feet.
Palpation - extreme tenderness over the buttock area between the ischium and greater trochanter.
Active range of motion - within functional limits.
Passive range of motion - painless internal rotation.
Strength - hamstring muscle strength is graded at G- (less than good).
Flexibility - mild to moderate tightness of left medial hamstrings.
Selective tension - pain on resistive external rotation and hip extension on the left.
Girth measurement - left calf muscles atrophied by one third compared to the other side.
Sensation - decreased sensation over the entire peripheral sciatic distribution.
Deep tendon reflexes - 1+ for patellar, hamstrings, and calcaneal tendon reflexes.
Special tests - positive straight leg raise test.

2. Answer the following on the causes of piriformis syndrome.
(i) From the case history, what is the potential cause of piriformis syndrome for this woman? (1 mark)
(ii) Mention three additional aetiologies of piriformis syndrome. (3 marks) (4 marks)', '(i) The direct blow to her left buttock when she fell onto the edge of the stairway: the heavy bruising suggests a haematoma in and around the piriformis, followed by scarring (fibrosis), adhesions and muscle spasm that compress the sciatic nerve as it passes beneath the muscle.
(ii) Other causes: 1. Anatomical variation - the sciatic nerve, or its common peroneal division, passes through or above the piriformis. 2. Hypertrophy, overuse or spasm of the piriformis - from repetitive activity such as running or stair climbing, or from abnormal hip mechanics (excessive femoral internal rotation, over-pronation, leg length discrepancy). 3. Prolonged sitting on a hard surface or on a wallet in the back pocket (''wallet neuritis''). Others: an intramuscular injection into the buttock, myositis ossificans, a tumour or pseudoaneurysm, and hip surgery.', null, '[{"point": "(i) Direct (blunt) trauma to the left buttock - fall onto the stair edge with heavy bruising - haematoma, scarring/ fibrosis, spasm of piriformis compressing the sciatic nerve (1)", "marks": 1}, {"point": "(ii) Any three (1 each): anatomical variation (nerve or its peroneal division passing through the muscle); piriformis hypertrophy/ overuse (running, stair climbing, hip IR malalignment); prolonged sitting on a hard surface (''wallet neuritis''); gluteal injection; leg length discrepancy/ hyperlordosis/ abnormal gait, over-pronation; myositis ossificans, tumour, pseudoaneurysm; after hip surgery; sacroiliac dysfunction", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'physiotherapy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Physiotherapy): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Physiotherapy", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-physio2016-case2', 2, null, null, (select id from public.specialisations where code = 'physiotherapy'), null)
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 2.5, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2
A 28-year-old female complains of severe left ischial pain with sciatic radiation for 5 months duration. Her ischial pain has not decreased in intensity since the onset of symptoms nor has pain radiation progressed further distally than when symptoms appeared. She gives a history of a fall, recalled only after much prompting, in which she struck her left buttock along the edge of a carpeted stairway 2 months before onset while carrying a heavy object. She describes in detail how she was "black and blue" for 3 weeks on her left buttock. Since the onset of symptoms she has undergone an extensive medical work-up, including magnetic resonance imaging and computerized tomography, which were negative for lumbosacral radiculopathy. The patient reports exacerbation of pain on sitting or standing, and relief when lying. Despite her pain, the patient consistently exercises on a stair-climbing machine for 30 minutes per day.
Observation - a miserable malalignment of the lower extremities is observed in both lower extremities as excessive femoral internal rotation, lateral tibial torsion, and over-pronated feet.
Palpation - extreme tenderness over the buttock area between the ischium and greater trochanter.
Active range of motion - within functional limits.
Passive range of motion - painless internal rotation.
Strength - hamstring muscle strength is graded at G- (less than good).
Flexibility - mild to moderate tightness of left medial hamstrings.
Selective tension - pain on resistive external rotation and hip extension on the left.
Girth measurement - left calf muscles atrophied by one third compared to the other side.
Sensation - decreased sensation over the entire peripheral sciatic distribution.
Deep tendon reflexes - 1+ for patellar, hamstrings, and calcaneal tendon reflexes.
Special tests - positive straight leg raise test.

3. What is the anatomy of the sciatic nerve in relation to the piriformis? (3 marks)', 'The sciatic nerve (L4-S3, the largest nerve in the body) leaves the pelvis through the greater sciatic foramen. In most people (about 80-90%) the undivided nerve emerges below (inferior to) the piriformis, deep to gluteus maximus; it then passes down over the superior gemellus, obturator internus tendon, inferior gemellus and quadratus femoris, midway between the ischial tuberosity and the greater trochanter - exactly where this patient is tender.
Variations (Beaton and Anson): the nerve may divide early, so that the common peroneal division passes through the piriformis (the most common variant) or above it while the tibial division passes below; rarely the undivided nerve pierces the muscle. When the muscle is tight, swollen or scarred, these relations make the nerve easy to compress.', null, '[{"point": "Sciatic nerve (L4-S3) leaves the pelvis through the greater sciatic foramen, usually emerging below (inferior to) the piriformis, deep to gluteus maximus, then runs over the gemelli, obturator internus and quadratus femoris between the ischial tuberosity and greater trochanter (1.5)", "marks": 1.5}, {"point": "Variations (about 10-20%): the common peroneal division passes through the piriformis (most common variant) or above it, the tibial division below; rarely the whole nerve through the muscle - predisposes to compression (1.5)", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'physiotherapy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Physiotherapy): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Physiotherapy", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-physio2016-case2', 3, null, null, (select id from public.specialisations where code = 'physiotherapy'), null)
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2
A 28-year-old female complains of severe left ischial pain with sciatic radiation for 5 months duration. Her ischial pain has not decreased in intensity since the onset of symptoms nor has pain radiation progressed further distally than when symptoms appeared. She gives a history of a fall, recalled only after much prompting, in which she struck her left buttock along the edge of a carpeted stairway 2 months before onset while carrying a heavy object. She describes in detail how she was "black and blue" for 3 weeks on her left buttock. Since the onset of symptoms she has undergone an extensive medical work-up, including magnetic resonance imaging and computerized tomography, which were negative for lumbosacral radiculopathy. The patient reports exacerbation of pain on sitting or standing, and relief when lying. Despite her pain, the patient consistently exercises on a stair-climbing machine for 30 minutes per day.
Observation - a miserable malalignment of the lower extremities is observed in both lower extremities as excessive femoral internal rotation, lateral tibial torsion, and over-pronated feet.
Palpation - extreme tenderness over the buttock area between the ischium and greater trochanter.
Active range of motion - within functional limits.
Passive range of motion - painless internal rotation.
Strength - hamstring muscle strength is graded at G- (less than good).
Flexibility - mild to moderate tightness of left medial hamstrings.
Selective tension - pain on resistive external rotation and hip extension on the left.
Girth measurement - left calf muscles atrophied by one third compared to the other side.
Sensation - decreased sensation over the entire peripheral sciatic distribution.
Deep tendon reflexes - 1+ for patellar, hamstrings, and calcaneal tendon reflexes.
Special tests - positive straight leg raise test.

4. Answer the following on the short rotators of the hip.
(i) What are the short rotators of the hip joint? (2.5 marks)
(ii) What is their functional anatomy during open and closed kinetic chain function? (2.5 marks) (5 marks)', '(i) The short (deep) lateral rotators of the hip are piriformis, superior gemellus, obturator internus, inferior gemellus, quadratus femoris and obturator externus. They arise from the sacrum and pelvis (piriformis from the anterior sacrum, obturators from the obturator membrane, gemelli from the ischial spine and tuberosity, quadratus femoris from the ischial tuberosity) and insert on or near the greater trochanter and the trochanteric fossa.
(ii) Open kinetic chain (foot free): they laterally rotate the femur, mainly with the hip extended; the piriformis also abducts the flexed hip, and above about 60-90 degrees of flexion its line of pull changes so that it becomes an internal rotator. Like a ''rotator cuff'' of the hip, they also compress and stabilise the femoral head in the acetabulum.
Closed kinetic chain (foot fixed, as in walking and stair climbing): they work eccentrically to control femoral internal rotation, adduction and flexion during loading, rotate the pelvis over the fixed femur, and help stabilise the pelvis in single-leg stance. In this patient, excessive femoral internal rotation and over-pronation on the stair-climbing machine make the piriformis work hard eccentrically in every step, overloading the injured muscle.', null, '[{"point": "(i) Piriformis, superior gemellus, obturator internus, inferior gemellus, quadratus femoris, obturator externus (deep six lateral rotators), with attachments to the greater trochanter/ trochanteric fossa (2.5)", "marks": 2.5}, {"point": "(ii) Open chain: laterally rotate the femur (with the hip extended); piriformis abducts the flexed hip and becomes an internal rotator above about 60-90 degrees of flexion; compress and stabilise the femoral head in the acetabulum (1.25); closed chain: eccentrically control femoral internal rotation, adduction and flexion during loading/ stance, rotate the pelvis over the fixed femur, stabilise the pelvis in single-leg stance - weakness/ overuse with femoral IR and pronation overloads piriformis (1.25)", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'physiotherapy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Physiotherapy): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Physiotherapy", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-physio2016-case2', 4, null, null, (select id from public.specialisations where code = 'physiotherapy'), null)
  returning id
)
insert into me_q select 'C2Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C2Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2
A 28-year-old female complains of severe left ischial pain with sciatic radiation for 5 months duration. Her ischial pain has not decreased in intensity since the onset of symptoms nor has pain radiation progressed further distally than when symptoms appeared. She gives a history of a fall, recalled only after much prompting, in which she struck her left buttock along the edge of a carpeted stairway 2 months before onset while carrying a heavy object. She describes in detail how she was "black and blue" for 3 weeks on her left buttock. Since the onset of symptoms she has undergone an extensive medical work-up, including magnetic resonance imaging and computerized tomography, which were negative for lumbosacral radiculopathy. The patient reports exacerbation of pain on sitting or standing, and relief when lying. Despite her pain, the patient consistently exercises on a stair-climbing machine for 30 minutes per day.
Observation - a miserable malalignment of the lower extremities is observed in both lower extremities as excessive femoral internal rotation, lateral tibial torsion, and over-pronated feet.
Palpation - extreme tenderness over the buttock area between the ischium and greater trochanter.
Active range of motion - within functional limits.
Passive range of motion - painless internal rotation.
Strength - hamstring muscle strength is graded at G- (less than good).
Flexibility - mild to moderate tightness of left medial hamstrings.
Selective tension - pain on resistive external rotation and hip extension on the left.
Girth measurement - left calf muscles atrophied by one third compared to the other side.
Sensation - decreased sensation over the entire peripheral sciatic distribution.
Deep tendon reflexes - 1+ for patellar, hamstrings, and calcaneal tendon reflexes.
Special tests - positive straight leg raise test.

5. Mention three components of miserable malalignment syndrome. (3 marks)', '1. Increased femoral anteversion, with excessive internal rotation of the femur.
2. Inward-facing (''squinting'') patellae, often with genu valgum.
3. External (lateral) tibial torsion with compensatory over-pronation of the feet (flat feet).', null, '[{"point": "Any three (1 each): increased femoral anteversion (excessive femoral internal rotation); inward-facing ''squinting'' patellae/ genu valgum; external (lateral) tibial torsion; over-pronated feet (pes planus)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'physiotherapy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Physiotherapy): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Physiotherapy", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-physio2016-case2', 5, null, null, (select id from public.specialisations where code = 'physiotherapy'), null)
  returning id
)
insert into me_q select 'C2Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C2Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C2Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2
A 28-year-old female complains of severe left ischial pain with sciatic radiation for 5 months duration. Her ischial pain has not decreased in intensity since the onset of symptoms nor has pain radiation progressed further distally than when symptoms appeared. She gives a history of a fall, recalled only after much prompting, in which she struck her left buttock along the edge of a carpeted stairway 2 months before onset while carrying a heavy object. She describes in detail how she was "black and blue" for 3 weeks on her left buttock. Since the onset of symptoms she has undergone an extensive medical work-up, including magnetic resonance imaging and computerized tomography, which were negative for lumbosacral radiculopathy. The patient reports exacerbation of pain on sitting or standing, and relief when lying. Despite her pain, the patient consistently exercises on a stair-climbing machine for 30 minutes per day.
Observation - a miserable malalignment of the lower extremities is observed in both lower extremities as excessive femoral internal rotation, lateral tibial torsion, and over-pronated feet.
Palpation - extreme tenderness over the buttock area between the ischium and greater trochanter.
Active range of motion - within functional limits.
Passive range of motion - painless internal rotation.
Strength - hamstring muscle strength is graded at G- (less than good).
Flexibility - mild to moderate tightness of left medial hamstrings.
Selective tension - pain on resistive external rotation and hip extension on the left.
Girth measurement - left calf muscles atrophied by one third compared to the other side.
Sensation - decreased sensation over the entire peripheral sciatic distribution.
Deep tendon reflexes - 1+ for patellar, hamstrings, and calcaneal tendon reflexes.
Special tests - positive straight leg raise test.

6. What is the clinical presentation of piriformis syndrome? (5 marks)', 'Symptoms: deep, often one-sided buttock pain radiating down the back of the thigh and sometimes into the leg and foot along the sciatic distribution, with tingling or numbness. Pain is worse with sitting (especially on hard surfaces), getting up from sitting, climbing stairs, squatting and prolonged standing or hip flexion with adduction, and is eased by lying down or walking. Pain during bowel movements or intercourse (dyspareunia) may occur in women, in whom the condition is more common.
Signs: tenderness over the piriformis between the sciatic notch/ ischium and the greater trochanter, sometimes a palpable tight, sausage-shaped muscle; pain on stretch and on contraction - positive FAIR test (flexion, adduction, internal rotation), Freiberg sign (pain on passive forced internal rotation of the extended hip), Pace sign (pain and weakness on resisted abduction and external rotation in sitting) and Beatty test; the straight leg raise may be positive. Neurological signs are usually minor, but severe compression can cause sensory loss, weakness, wasting and reduced reflexes, as in this patient. Imaging of the lumbar spine is normal, which separates it from disc radiculopathy.', null, '[{"point": "Deep buttock pain (often unilateral) with radiation down the back of the thigh/ leg in the sciatic distribution; pain worse with sitting (especially on hard surfaces), climbing stairs, squatting, prolonged standing; relief on lying/ walking (1.5)", "marks": 1.5}, {"point": "Tenderness over the piriformis between the sciatic notch/ ischium and greater trochanter, sometimes palpable tight ''sausage-shaped'' mass; tenderness on rectal/ vaginal exam (1)", "marks": 1}, {"point": "Positive provocation tests: FAIR (flexion, adduction, internal rotation), Freiberg (passive forced IR), Pace (resisted abduction-ER in sitting), Beatty; pain on resisted ER/ abduction; SLR may be positive (1.5)", "marks": 1.5}, {"point": "Neurological signs usually few, but paraesthesia, weakness, reduced reflexes possible if compression is severe; imaging of spine normal; more common in women (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'physiotherapy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Physiotherapy): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Physiotherapy", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-physio2016-case2', 6, null, null, (select id from public.specialisations where code = 'physiotherapy'), null)
  returning id
)
insert into me_q select 'C2Q6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C2Q6' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2
A 28-year-old female complains of severe left ischial pain with sciatic radiation for 5 months duration. Her ischial pain has not decreased in intensity since the onset of symptoms nor has pain radiation progressed further distally than when symptoms appeared. She gives a history of a fall, recalled only after much prompting, in which she struck her left buttock along the edge of a carpeted stairway 2 months before onset while carrying a heavy object. She describes in detail how she was "black and blue" for 3 weeks on her left buttock. Since the onset of symptoms she has undergone an extensive medical work-up, including magnetic resonance imaging and computerized tomography, which were negative for lumbosacral radiculopathy. The patient reports exacerbation of pain on sitting or standing, and relief when lying. Despite her pain, the patient consistently exercises on a stair-climbing machine for 30 minutes per day.
Observation - a miserable malalignment of the lower extremities is observed in both lower extremities as excessive femoral internal rotation, lateral tibial torsion, and over-pronated feet.
Palpation - extreme tenderness over the buttock area between the ischium and greater trochanter.
Active range of motion - within functional limits.
Passive range of motion - painless internal rotation.
Strength - hamstring muscle strength is graded at G- (less than good).
Flexibility - mild to moderate tightness of left medial hamstrings.
Selective tension - pain on resistive external rotation and hip extension on the left.
Girth measurement - left calf muscles atrophied by one third compared to the other side.
Sensation - decreased sensation over the entire peripheral sciatic distribution.
Deep tendon reflexes - 1+ for patellar, hamstrings, and calcaneal tendon reflexes.
Special tests - positive straight leg raise test.

7. Answer the following on myotomes.
(i) What is a myotome? (1 mark)
(ii) Write or illustrate the myotome supply from L1 to S1. (4 marks) (5 marks)', '(i) A myotome is the group of muscles (or the movement) supplied mainly by the motor fibres of a single spinal nerve root; testing these movements helps localise a nerve root lesion.
(ii) Lower limb myotomes (tested with resisted isometric movements):
L1-L2 - hip flexion (iliopsoas);
L3 - knee extension (quadriceps);
L4 - ankle dorsiflexion (tibialis anterior), with inversion;
L5 - great toe extension (extensor hallucis longus), also hip abduction;
S1 - ankle plantarflexion (gastrocnemius-soleus) and eversion (peronei), also hip extension and knee flexion.', null, '[{"point": "(i) A group of muscles (muscle movement) supplied mainly by a single spinal nerve root/ segment (1)", "marks": 1}, {"point": "(ii) L1-L2: hip flexion; L3: knee extension; L4: ankle dorsiflexion (and inversion); L5: great toe extension (EHL); S1: ankle plantarflexion/ eversion (also hip extension, knee flexion) - 0.8 each", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'physiotherapy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Physiotherapy): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Physiotherapy", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-physio2016-case2', 7, null, null, (select id from public.specialisations where code = 'physiotherapy'), null)
  returning id
)
insert into me_q select 'C2Q7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C2Q7' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2
A 28-year-old female complains of severe left ischial pain with sciatic radiation for 5 months duration. Her ischial pain has not decreased in intensity since the onset of symptoms nor has pain radiation progressed further distally than when symptoms appeared. She gives a history of a fall, recalled only after much prompting, in which she struck her left buttock along the edge of a carpeted stairway 2 months before onset while carrying a heavy object. She describes in detail how she was "black and blue" for 3 weeks on her left buttock. Since the onset of symptoms she has undergone an extensive medical work-up, including magnetic resonance imaging and computerized tomography, which were negative for lumbosacral radiculopathy. The patient reports exacerbation of pain on sitting or standing, and relief when lying. Despite her pain, the patient consistently exercises on a stair-climbing machine for 30 minutes per day.
Observation - a miserable malalignment of the lower extremities is observed in both lower extremities as excessive femoral internal rotation, lateral tibial torsion, and over-pronated feet.
Palpation - extreme tenderness over the buttock area between the ischium and greater trochanter.
Active range of motion - within functional limits.
Passive range of motion - painless internal rotation.
Strength - hamstring muscle strength is graded at G- (less than good).
Flexibility - mild to moderate tightness of left medial hamstrings.
Selective tension - pain on resistive external rotation and hip extension on the left.
Girth measurement - left calf muscles atrophied by one third compared to the other side.
Sensation - decreased sensation over the entire peripheral sciatic distribution.
Deep tendon reflexes - 1+ for patellar, hamstrings, and calcaneal tendon reflexes.
Special tests - positive straight leg raise test.

8. Write or illustrate the root values of the deep tendon reflexes: patellar, adductor, posterior tibial and Achilles tendon. (4 marks)', 'Patellar (knee) reflex - L3-L4 (mainly L4), femoral nerve.
Adductor reflex - L2-L4 (mainly L3), obturator nerve.
Posterior tibial (tibialis posterior) reflex - L4-L5 (mainly L5), tibial nerve.
Achilles (ankle) reflex - S1-S2 (mainly S1), tibial nerve.', null, '[{"point": "Patellar (knee) jerk: L3-L4, mainly L4 (1)", "marks": 1}, {"point": "Adductor reflex: L2-L4, mainly L3 (1)", "marks": 1}, {"point": "Posterior tibial (tibialis posterior) reflex: L4-L5, mainly L5 (1)", "marks": 1}, {"point": "Achilles (ankle) jerk: S1-S2, mainly S1 (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'physiotherapy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Physiotherapy): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Physiotherapy", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-physio2016-case2', 8, null, null, (select id from public.specialisations where code = 'physiotherapy'), null)
  returning id
)
insert into me_q select 'C2Q8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C2Q8' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 2.5, 1 from me_q where key = 'C2Q8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C2Q8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2
A 28-year-old female complains of severe left ischial pain with sciatic radiation for 5 months duration. Her ischial pain has not decreased in intensity since the onset of symptoms nor has pain radiation progressed further distally than when symptoms appeared. She gives a history of a fall, recalled only after much prompting, in which she struck her left buttock along the edge of a carpeted stairway 2 months before onset while carrying a heavy object. She describes in detail how she was "black and blue" for 3 weeks on her left buttock. Since the onset of symptoms she has undergone an extensive medical work-up, including magnetic resonance imaging and computerized tomography, which were negative for lumbosacral radiculopathy. The patient reports exacerbation of pain on sitting or standing, and relief when lying. Despite her pain, the patient consistently exercises on a stair-climbing machine for 30 minutes per day.
Observation - a miserable malalignment of the lower extremities is observed in both lower extremities as excessive femoral internal rotation, lateral tibial torsion, and over-pronated feet.
Palpation - extreme tenderness over the buttock area between the ischium and greater trochanter.
Active range of motion - within functional limits.
Passive range of motion - painless internal rotation.
Strength - hamstring muscle strength is graded at G- (less than good).
Flexibility - mild to moderate tightness of left medial hamstrings.
Selective tension - pain on resistive external rotation and hip extension on the left.
Girth measurement - left calf muscles atrophied by one third compared to the other side.
Sensation - decreased sensation over the entire peripheral sciatic distribution.
Deep tendon reflexes - 1+ for patellar, hamstrings, and calcaneal tendon reflexes.
Special tests - positive straight leg raise test.

9. Mention five differential diagnoses for this patient with piriformis syndrome. (5 marks)', '1. Lumbar disc herniation with nerve root compression (L5/ S1 radiculopathy).
2. Lumbar spinal or lateral recess stenosis.
3. Sacroiliac joint dysfunction.
4. Proximal hamstring tendinopathy or partial avulsion (''hamstring syndrome'') or ischiogluteal bursitis - she has ischial pain and hamstring weakness and tightness.
5. Greater trochanteric pain syndrome (trochanteric bursitis/ gluteal tendinopathy).
Others: lumbar facet joint syndrome, spondylolisthesis, other deep gluteal entrapments (obturator internus-gemelli, quadratus femoris), hip joint pathology, and tumours or vascular lesions compressing the nerve.', null, '[{"point": "Any five (1 each): lumbar disc herniation with radiculopathy; lumbar spinal (lateral recess) stenosis; sacroiliac joint dysfunction; lumbar facet joint syndrome; proximal hamstring tendinopathy/ avulsion or ''hamstring syndrome''; ischial (ischiogluteal) bursitis; greater trochanteric pain syndrome; deep gluteal syndrome from other structures (gemelli-obturator, quadratus femoris); spondylolisthesis; pelvic/ nerve tumour, pseudoaneurysm; hip joint pathology", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'physiotherapy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Physiotherapy): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Physiotherapy", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-physio2016-case2', 9, null, null, (select id from public.specialisations where code = 'physiotherapy'), null)
  returning id
)
insert into me_q select 'C2Q9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C2Q9' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q9';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q9';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2
A 28-year-old female complains of severe left ischial pain with sciatic radiation for 5 months duration. Her ischial pain has not decreased in intensity since the onset of symptoms nor has pain radiation progressed further distally than when symptoms appeared. She gives a history of a fall, recalled only after much prompting, in which she struck her left buttock along the edge of a carpeted stairway 2 months before onset while carrying a heavy object. She describes in detail how she was "black and blue" for 3 weeks on her left buttock. Since the onset of symptoms she has undergone an extensive medical work-up, including magnetic resonance imaging and computerized tomography, which were negative for lumbosacral radiculopathy. The patient reports exacerbation of pain on sitting or standing, and relief when lying. Despite her pain, the patient consistently exercises on a stair-climbing machine for 30 minutes per day.
Observation - a miserable malalignment of the lower extremities is observed in both lower extremities as excessive femoral internal rotation, lateral tibial torsion, and over-pronated feet.
Palpation - extreme tenderness over the buttock area between the ischium and greater trochanter.
Active range of motion - within functional limits.
Passive range of motion - painless internal rotation.
Strength - hamstring muscle strength is graded at G- (less than good).
Flexibility - mild to moderate tightness of left medial hamstrings.
Selective tension - pain on resistive external rotation and hip extension on the left.
Girth measurement - left calf muscles atrophied by one third compared to the other side.
Sensation - decreased sensation over the entire peripheral sciatic distribution.
Deep tendon reflexes - 1+ for patellar, hamstrings, and calcaneal tendon reflexes.
Special tests - positive straight leg raise test.

10. Answer the following on intervertebral disc prolapse and spinal canal stenosis.
(i) Write the clinical features that differentiate intervertebral disc prolapse from spinal canal stenosis. (4 marks)
(ii) How will your intervention differ for the two? (2 marks) (6 marks)', '(i) Intervertebral disc prolapse: usually younger adults (30-50 years); often sudden onset after bending or lifting; leg pain usually one-sided and follows a dermatome (sciatica), often worse than the back pain; worse with sitting, flexion, coughing and sneezing, often eased by lying or extension; straight leg raise positive (limited) with clear root signs (myotome weakness, reflex and dermatome changes).
Spinal canal stenosis: older people (over 60) with degenerative change; gradual onset; often both legs, with diffuse aching, heaviness, numbness or cramping (neurogenic claudication) brought on by walking or standing and relieved by sitting or bending forward (e.g. leaning on a shopping trolley); worse in extension; cycling is tolerated better than walking; straight leg raise often negative, and neurological signs may appear only after walking.
(ii) Intervention: for a disc prolapse - extension-biased exercises (McKenzie) if they centralise the pain, avoiding prolonged sitting and flexion early, mechanical traction in selected cases, then core stabilisation and safe lifting education. For stenosis - flexion-biased exercises (knees to chest, posterior pelvic tilt, Williams-type exercises) that widen the canal, cycling or body-weight-supported treadmill walking for fitness, stretching of hip flexors and abdominal strengthening to reduce lordosis, and advice on posture and pacing.', null, '[{"point": "(i) Disc prolapse: younger (30-50), acute onset often after lifting/ bending, unilateral dermatomal radicular pain, worse with sitting/ flexion/ coughing, eased by lying/ extension (often), positive SLR, specific root signs (2)", "marks": 2}, {"point": "(i) Stenosis: older (>60), gradual onset, bilateral/ diffuse leg pain, neurogenic claudication with walking/ standing, worse in extension, relieved by sitting/ bending forward (shopping trolley sign), SLR usually negative, cycling tolerated better than walking (2)", "marks": 2}, {"point": "(ii) Disc: extension-biased (McKenzie) exercises, avoid prolonged sitting/ flexion early, traction, core stability, education (1); stenosis: flexion-biased exercises (knees to chest, posterior pelvic tilt), cycling/ unloaded walking, stretching hip flexors, strengthening abdominals, posture in slight flexion (1)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'physiotherapy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 6,
    648, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Physiotherapy): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Physiotherapy", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-physio2016-case2', 10, null, null, (select id from public.specialisations where code = 'physiotherapy'), null)
  returning id
)
insert into me_q select 'C2Q10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C2Q10' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.5, 1 from me_q where key = 'C2Q10';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.5, 2 from me_q where key = 'C2Q10';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2
A 28-year-old female complains of severe left ischial pain with sciatic radiation for 5 months duration. Her ischial pain has not decreased in intensity since the onset of symptoms nor has pain radiation progressed further distally than when symptoms appeared. She gives a history of a fall, recalled only after much prompting, in which she struck her left buttock along the edge of a carpeted stairway 2 months before onset while carrying a heavy object. She describes in detail how she was "black and blue" for 3 weeks on her left buttock. Since the onset of symptoms she has undergone an extensive medical work-up, including magnetic resonance imaging and computerized tomography, which were negative for lumbosacral radiculopathy. The patient reports exacerbation of pain on sitting or standing, and relief when lying. Despite her pain, the patient consistently exercises on a stair-climbing machine for 30 minutes per day.
Observation - a miserable malalignment of the lower extremities is observed in both lower extremities as excessive femoral internal rotation, lateral tibial torsion, and over-pronated feet.
Palpation - extreme tenderness over the buttock area between the ischium and greater trochanter.
Active range of motion - within functional limits.
Passive range of motion - painless internal rotation.
Strength - hamstring muscle strength is graded at G- (less than good).
Flexibility - mild to moderate tightness of left medial hamstrings.
Selective tension - pain on resistive external rotation and hip extension on the left.
Girth measurement - left calf muscles atrophied by one third compared to the other side.
Sensation - decreased sensation over the entire peripheral sciatic distribution.
Deep tendon reflexes - 1+ for patellar, hamstrings, and calcaneal tendon reflexes.
Special tests - positive straight leg raise test.

11. Answer the following on modalities.
(i) What is your choice of modality to treat piriformis syndrome? (1 mark)
(ii) Why? (2 marks) (3 marks)', '(i) Continuous therapeutic ultrasound at 1 MHz over the piriformis (moist heat or shortwave diathermy are alternatives, and TENS can be added for pain), followed immediately by stretching.
(ii) The piriformis lies deep beneath the gluteus maximus, so a deep-heating modality is needed: 1 MHz ultrasound reaches about 3-5 cm. Heating the muscle increases the extensibility of collagen and the scar tissue left by the old haematoma, increases blood flow and reduces muscle spasm and pain, so that the stretching and soft tissue release that follow are more effective and the pressure on the sciatic nerve is reduced.', null, '[{"point": "(i) Therapeutic ultrasound, 1 MHz continuous (deep heating) over the piriformis (or moist heat/ shortwave diathermy; TENS for pain) before stretching (1)", "marks": 1}, {"point": "(ii) Piriformis lies deep under gluteus maximus - 1 MHz reaches 3-5 cm; heat increases collagen extensibility and blood flow, reduces muscle spasm and pain, so stretching and soft tissue release are more effective; helps resolve post-traumatic fibrosis (2)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'physiotherapy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Physiotherapy): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Physiotherapy", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-physio2016-case2', 11, null, null, (select id from public.specialisations where code = 'physiotherapy'), null)
  returning id
)
insert into me_q select 'C2Q11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C2Q11' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'C2Q11';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q11';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C2Q11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2
A 28-year-old female complains of severe left ischial pain with sciatic radiation for 5 months duration. Her ischial pain has not decreased in intensity since the onset of symptoms nor has pain radiation progressed further distally than when symptoms appeared. She gives a history of a fall, recalled only after much prompting, in which she struck her left buttock along the edge of a carpeted stairway 2 months before onset while carrying a heavy object. She describes in detail how she was "black and blue" for 3 weeks on her left buttock. Since the onset of symptoms she has undergone an extensive medical work-up, including magnetic resonance imaging and computerized tomography, which were negative for lumbosacral radiculopathy. The patient reports exacerbation of pain on sitting or standing, and relief when lying. Despite her pain, the patient consistently exercises on a stair-climbing machine for 30 minutes per day.
Observation - a miserable malalignment of the lower extremities is observed in both lower extremities as excessive femoral internal rotation, lateral tibial torsion, and over-pronated feet.
Palpation - extreme tenderness over the buttock area between the ischium and greater trochanter.
Active range of motion - within functional limits.
Passive range of motion - painless internal rotation.
Strength - hamstring muscle strength is graded at G- (less than good).
Flexibility - mild to moderate tightness of left medial hamstrings.
Selective tension - pain on resistive external rotation and hip extension on the left.
Girth measurement - left calf muscles atrophied by one third compared to the other side.
Sensation - decreased sensation over the entire peripheral sciatic distribution.
Deep tendon reflexes - 1+ for patellar, hamstrings, and calcaneal tendon reflexes.
Special tests - positive straight leg raise test.

12. What therapeutic exercises will you administer to correct miserable malalignment syndrome in this woman? (3 marks)', '1. Hip: strengthen the hip external rotators and abductors (gluteus medius and maximus - clamshells, side-lying hip abduction, bridging, resisted external rotation with a band) to control femoral internal rotation; stretch tight internal rotators, tensor fasciae latae, hamstrings and calf (also gentle piriformis stretching once pain allows).
2. Knee and foot: quadriceps and vastus medialis obliquus strengthening (closed-chain mini-squats), strengthening of tibialis posterior and the foot intrinsics (short-foot exercise, towel curls, heel raises with the foot in neutral) to reduce over-pronation.
3. Neuromuscular control: single-leg stance, step-downs and squats keeping the pelvis level and the knee over the second toe, balance and proprioceptive training; replace the stair-climbing machine with less provocative aerobic exercise (cycling, swimming) until symptoms settle.', null, '[{"point": "Strengthen hip external rotators and abductors (gluteus maximus and medius - clams, side-lying abduction, bridging), and stretch tight hip internal rotators/ TFL, hamstrings, calf (1)", "marks": 1}, {"point": "Quadriceps/ VMO strengthening, foot intrinsic and tibialis posterior strengthening (short foot exercise, towel curls) to control pronation (1)", "marks": 1}, {"point": "Neuromuscular control: single-leg stance, mini-squats, step-downs keeping knee over toes and pelvis level, balance/ proprioception; replace stair-climber with less provocative exercise (cycling, swimming) (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'physiotherapy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Physiotherapy): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Physiotherapy", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-physio2016-case2', 12, null, null, (select id from public.specialisations where code = 'physiotherapy'), null)
  returning id
)
insert into me_q select 'C2Q12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C2Q12' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'C2Q12';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q12';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C2Q12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2
A 28-year-old female complains of severe left ischial pain with sciatic radiation for 5 months duration. Her ischial pain has not decreased in intensity since the onset of symptoms nor has pain radiation progressed further distally than when symptoms appeared. She gives a history of a fall, recalled only after much prompting, in which she struck her left buttock along the edge of a carpeted stairway 2 months before onset while carrying a heavy object. She describes in detail how she was "black and blue" for 3 weeks on her left buttock. Since the onset of symptoms she has undergone an extensive medical work-up, including magnetic resonance imaging and computerized tomography, which were negative for lumbosacral radiculopathy. The patient reports exacerbation of pain on sitting or standing, and relief when lying. Despite her pain, the patient consistently exercises on a stair-climbing machine for 30 minutes per day.
Observation - a miserable malalignment of the lower extremities is observed in both lower extremities as excessive femoral internal rotation, lateral tibial torsion, and over-pronated feet.
Palpation - extreme tenderness over the buttock area between the ischium and greater trochanter.
Active range of motion - within functional limits.
Passive range of motion - painless internal rotation.
Strength - hamstring muscle strength is graded at G- (less than good).
Flexibility - mild to moderate tightness of left medial hamstrings.
Selective tension - pain on resistive external rotation and hip extension on the left.
Girth measurement - left calf muscles atrophied by one third compared to the other side.
Sensation - decreased sensation over the entire peripheral sciatic distribution.
Deep tendon reflexes - 1+ for patellar, hamstrings, and calcaneal tendon reflexes.
Special tests - positive straight leg raise test.

13. What type of orthosis will you recommend to correct a forefoot varus deformity? (1 marks)', 'A custom foot orthosis with a medial (varus) forefoot post - a wedge under the medial forefoot (first metatarsal side) that brings the ground up to the inverted forefoot, so the subtalar joint no longer has to over-pronate to bring the first metatarsal head to the floor (a medial rearfoot post may be added).', null, '[{"point": "Foot orthosis (insole) with a medial forefoot post/ wedge (varus post) under the first metatarsal area, bringing the floor up to the forefoot, to limit compensatory subtalar pronation (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'physiotherapy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Physiotherapy): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Physiotherapy", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-physio2016-case2', 13, null, null, (select id from public.specialisations where code = 'physiotherapy'), null)
  returning id
)
insert into me_q select 'C2Q13', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C2Q13' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'C2Q13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2
A 28-year-old female complains of severe left ischial pain with sciatic radiation for 5 months duration. Her ischial pain has not decreased in intensity since the onset of symptoms nor has pain radiation progressed further distally than when symptoms appeared. She gives a history of a fall, recalled only after much prompting, in which she struck her left buttock along the edge of a carpeted stairway 2 months before onset while carrying a heavy object. She describes in detail how she was "black and blue" for 3 weeks on her left buttock. Since the onset of symptoms she has undergone an extensive medical work-up, including magnetic resonance imaging and computerized tomography, which were negative for lumbosacral radiculopathy. The patient reports exacerbation of pain on sitting or standing, and relief when lying. Despite her pain, the patient consistently exercises on a stair-climbing machine for 30 minutes per day.
Observation - a miserable malalignment of the lower extremities is observed in both lower extremities as excessive femoral internal rotation, lateral tibial torsion, and over-pronated feet.
Palpation - extreme tenderness over the buttock area between the ischium and greater trochanter.
Active range of motion - within functional limits.
Passive range of motion - painless internal rotation.
Strength - hamstring muscle strength is graded at G- (less than good).
Flexibility - mild to moderate tightness of left medial hamstrings.
Selective tension - pain on resistive external rotation and hip extension on the left.
Girth measurement - left calf muscles atrophied by one third compared to the other side.
Sensation - decreased sensation over the entire peripheral sciatic distribution.
Deep tendon reflexes - 1+ for patellar, hamstrings, and calcaneal tendon reflexes.
Special tests - positive straight leg raise test.

14. Mention the clinical features of cauda equina syndrome. (2 marks)', 'Saddle anaesthesia (numbness of the perineum, perianal area and inner thighs); bladder dysfunction (retention, loss of the sensation of a full bladder, overflow incontinence); loss of anal tone and faecal incontinence; sexual dysfunction; severe low back pain with bilateral or alternating sciatica; and bilateral, often progressive, lower motor neuron weakness with reduced or absent ankle reflexes. It is a surgical emergency needing urgent referral and MRI.', null, '[{"point": "Any four (0.5 each): saddle (perineal/ perianal) anaesthesia; bladder dysfunction - retention, overflow incontinence, loss of sensation of filling; bowel incontinence/ loss of anal tone; sexual dysfunction; bilateral (or alternating) sciatica/ leg pain; bilateral leg weakness, LMN signs, reduced/ absent ankle reflexes; severe back pain - surgical emergency", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'physiotherapy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Physiotherapy): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Physiotherapy", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-physio2016-case2', 14, null, null, (select id from public.specialisations where code = 'physiotherapy'), null)
  returning id
)
insert into me_q select 'C2Q14', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C2Q14' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'C2Q14';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'C2Q14';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C2Q14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A patient with right lower lobe pneumonia has low oxygen saturation while lying in bed. Which position will MOST likely improve oxygenation?', null, 'In one-sided lung disease, lying with the healthy lung dependent (''good lung down'') sends more blood flow and ventilation to the healthy lung and improves ventilation-perfusion matching; left side-lying also helps drainage of the right lower lobe.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'physiotherapy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Physiotherapy): BCSE 2016, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'physiotherapy'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Prone with the head tilted down', false, 1), ('B', 'Flat supine', false, 2), ('C', 'Left side-lying (healthy lung down)', true, 3), ('D', 'Right side-lying (affected lung down)', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'According to Maslow''s hierarchy of needs, which needs must be met first, at the base of the hierarchy?', null, 'Maslow''s pyramid from the base: physiological, safety, love/ belonging, esteem, then self-actualisation at the top.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'physiotherapy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Physiotherapy): BCSE 2016, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'physiotherapy'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Esteem needs', false, 1), ('B', 'Physiological needs', true, 2), ('C', 'Safety needs', false, 3), ('D', 'Love and belonging needs', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Children with myelomeningocele (spina bifida) have a high risk of allergy to which material, so it should be avoided in therapy equipment?', null, 'Repeated early exposure to latex (surgery, catheters) makes latex allergy very common in spina bifida; latex-free gloves, balls, bands and equipment are used.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'physiotherapy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Physiotherapy): BCSE 2016, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'physiotherapy'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Cotton', false, 1), ('B', 'Latex', true, 2), ('C', 'Silicone', false, 3), ('D', 'Nickel', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'When a standard single-point cane is fitted correctly, the handle is level with the patient''s', null, 'The cane top is at the level of the greater trochanter (or the wrist crease with the arm hanging), so the elbow is slightly flexed, about 20-30 degrees, allowing an effective push.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'physiotherapy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Physiotherapy): BCSE 2016, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'physiotherapy'), null)
  returning id
)
insert into me_q select 'N4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Lower ribs, with the elbow flexed about 60 degrees', false, 1), ('B', 'Knee joint line, with the elbow fully straight', false, 2), ('C', 'Iliac crest, with the elbow fully straight', false, 3), ('D', 'Greater trochanter (wrist crease), giving about 20-30 degrees of elbow flexion', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Before exercise, which blood glucose finding in a person with type 1 diabetes means that vigorous exercise should be postponed?', null, 'High glucose with ketosis shows insulin deficiency; exercise can raise glucose and ketones further, so vigorous exercise is postponed until it is corrected (glucose below about 70 mg/dL also needs carbohydrate first).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'physiotherapy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Physiotherapy): BCSE 2016, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'physiotherapy'), null)
  returning id
)
insert into me_q select 'N5', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Above 250 mg/dL with ketones in the urine or blood', true, 1), ('B', '120 mg/dL', false, 2), ('C', '150 mg/dL one hour after a meal', false, 3), ('D', '180 mg/dL with no ketones', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N5';
commit;
