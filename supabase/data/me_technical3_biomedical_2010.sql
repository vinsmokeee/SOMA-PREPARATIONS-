-- ME Paper III (Technical, Biomedical Engineering): BCSE 2010, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'biomedical-engineering', 'Biomedical Engineering' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'biomedical-engineering') is null then raise exception 'unknown specialisation biomedical-engineering'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Instruments used to detect the arterial pulse and pulse pressure waveforms in the extremities are called:', null, 'A plethysmograph records volume (and so pulse) changes in a limb or finger, showing the arterial pulse waveform.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biomedical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biomedical Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Biomedical Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'biomedical-engineering'), null)
  returning id
)
insert into me_q select 'M2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Plethysmographs', true, 1), ('B', 'Flow meters', false, 2), ('C', 'Sphygmomanometers', false, 3), ('D', 'Electrocardiographs', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Type CF equipment is the degree of protection for the patient against electric shock for:', null, 'Type CF (cardiac floating) equipment has an isolated (F-type) applied part with the lowest allowed leakage currents, so it can be used in direct contact with the heart (IEC 60601-1).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biomedical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biomedical Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Biomedical Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'biomedical-engineering'), null)
  returning id
)
insert into me_q select 'M4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Allowable leakage current with earthing insulation', false, 1), ('B', 'Allowable leakage current and having an F-type applied part', true, 2), ('C', 'None of the above', false, 3), ('D', 'Applied parts', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The phases of CT image formation are:', null, 'CT imaging has three phases: data acquisition (scanning), image reconstruction (computer) and image display.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biomedical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biomedical Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Biomedical Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'biomedical-engineering'), null)
  returning id
)
insert into me_q select 'M5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'All of the above', true, 1), ('B', 'Image reconstruction', false, 2), ('C', 'Image display', false, 3), ('D', 'Data acquisition', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In a digital circuit, two inputs are 0 and 1. First the two inputs are fed into a NAND gate. Then the output is fed into a NOR gate with another input of 0. The final output is:', null, 'NAND(0, 1) = 1; NOR(1, 0) = 0.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biomedical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biomedical Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Biomedical Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'biomedical-engineering'), null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '1', false, 1), ('B', 'None of the above', false, 2), ('C', 'NA', false, 3), ('D', '0', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Given a time period of 100 seconds, what would be the equivalent frequency?', null, 'f = 1/T = 1/100 s = 0.01 Hz.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biomedical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biomedical Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Biomedical Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'biomedical-engineering'), null)
  returning id
)
insert into me_q select 'M7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '0.01 Hz', true, 1), ('B', '0.005 Hz', false, 2), ('C', '0.001 Hz', false, 3), ('D', '0.05 Hz', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Identify one of the golden rules of operational amplifiers.', null, 'Golden rules of an ideal op-amp with negative feedback: the inputs draw no current, and the output acts to make the input voltage difference zero.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biomedical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biomedical Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Biomedical Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'biomedical-engineering'), null)
  returning id
)
insert into me_q select 'M11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M11' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The inputs draw maximum current', false, 1), ('B', 'The output sits idle irrespective of the difference in input voltage', false, 2), ('C', 'The inputs draw no current', true, 3), ('D', 'The output attempts to stabilize the output voltage', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which memory can be selectively erased and reprogrammed electrically, while in circuit?', null, 'EEPROM can be erased and rewritten electrically, byte by byte, while in the circuit; EPROM needs UV light.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biomedical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biomedical Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Biomedical Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'biomedical-engineering'), null)
  returning id
)
insert into me_q select 'M12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M12' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'RAM', false, 1), ('B', 'ROM', false, 2), ('C', 'EPROM', false, 3), ('D', 'EEPROM', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'An oxygen sensor is a component of which of the following machines?', null, 'Ventilators use an oxygen (FiO2) sensor/ cell to measure and alarm on the delivered oxygen concentration.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biomedical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biomedical Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Biomedical Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'biomedical-engineering'), null)
  returning id
)
insert into me_q select 'M13', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M13' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Pulse oximeter', false, 1), ('B', 'Ventilator', true, 2), ('C', 'Cautery machine', false, 3), ('D', 'Capnograph', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Doppler ultrasound provides information about:', null, 'Doppler ultrasound uses the frequency shift of echoes from moving blood to show the direction and speed of flow.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biomedical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biomedical Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Biomedical Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'biomedical-engineering'), null)
  returning id
)
insert into me_q select 'M15', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M15' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Frequency generated by the transmitter and receiver transducers', false, 1), ('B', 'Shape, size and location of the organ being examined', false, 2), ('C', 'Blood flow - its direction and speed', true, 3), ('D', 'Two-dimensional image of the body area being examined', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following telemedicine applications is used to obtain an expert opinion on biopsy reports from specialists?', null, 'Telepathology sends pathology (biopsy/ slide) images to a specialist pathologist for an opinion.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biomedical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biomedical Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Biomedical Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'biomedical-engineering'), null)
  returning id
)
insert into me_q select 'M18', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M18' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Telecardiology', false, 1), ('B', 'Tele-education', false, 2), ('C', 'Teleradiology', false, 3), ('D', 'Telepathology', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Total Lung Capacity (TLC) is given by:', null, 'TLC = vital capacity + residual volume (about 6 L in an adult).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biomedical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biomedical Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Biomedical Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'biomedical-engineering'), null)
  returning id
)
insert into me_q select 'M21', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M21' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Functional Residual Capacity - Residual Volume', false, 1), ('B', 'Vital Capacity + Residual Volume', true, 2), ('C', 'Expiratory Reserve Volume + Residual Volume', false, 3), ('D', 'None of the above', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The human ear responds to vibrations ranging from:', null, 'The audible range of human hearing is about 20 Hz to 20 kHz.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biomedical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biomedical Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Biomedical Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'biomedical-engineering'), null)
  returning id
)
insert into me_q select 'M24', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M24' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '200 to 2000 Hz', false, 1), ('B', '20 to 20,000 Hz', true, 2), ('C', '20,000 to 200,000 Hz', false, 3), ('D', '2000 to 20,000 Hz', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M24';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of these is a type of leakage current?', null, 'IEC 60601 limits earth leakage, enclosure (touch) leakage and patient leakage currents.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biomedical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biomedical Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Biomedical Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'biomedical-engineering'), null)
  returning id
)
insert into me_q select 'M25', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M25' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Enclosure leakage current', false, 1), ('B', 'Earth leakage current', false, 2), ('C', 'All of the above', true, 3), ('D', 'Patient leakage current', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M25';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The target or the anode of an X-ray tube is made of:', null, 'Tungsten is used for the target: high atomic number and very high melting point (about 3400 °C).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biomedical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biomedical Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Biomedical Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'biomedical-engineering'), null)
  returning id
)
insert into me_q select 'M26', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M26' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Copper', false, 1), ('B', 'Nickel', false, 2), ('C', 'Steel', false, 3), ('D', 'Tungsten', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M26';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following batteries is preferred for use in current pacemakers?', null, 'Lithium-iodine cells are used in modern pacemakers: high energy density, long life (5-10 years) and predictable end of life.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biomedical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biomedical Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Biomedical Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'biomedical-engineering'), null)
  returning id
)
insert into me_q select 'M27', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M27' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Nickel cadmium rechargeable battery', false, 1), ('B', 'Lithium iodine battery', true, 2), ('C', 'Nuclear battery', false, 3), ('D', 'Mercury battery', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M27';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The fundamental wavelength of the Nd:YAG laser is:', null, 'The Nd:YAG laser emits at 1064 nm (near infrared).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biomedical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biomedical Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Biomedical Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'biomedical-engineering'), null)
  returning id
)
insert into me_q select 'M29', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M29' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '1064 nm', true, 1), ('B', '3456 nm', false, 2), ('C', '2342 nm', false, 3), ('D', '564 nm', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M29';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on replacing medical equipment.

a) What are the possible reasons to replace medical equipment? (3 marks)', 'a) Medical equipment is replaced when: it has reached the end of its useful (economic) life; it breaks down often and the cost of repairs is high compared with a new unit (a common rule is repair cost above about 50% of the replacement cost); spare parts, consumables and service support are no longer available because the model is obsolete; it fails electrical safety, performance or calibration tests and cannot be made safe; the technology is outdated and no longer meets clinical needs or new standards; it has been damaged beyond repair (accident, fire, flood); or it costs much more to run (energy, consumables) than a modern equivalent.', null, '[{"point": "Reasons: end of useful life/ age; frequent breakdown and high repair cost (repair cost more than about half the replacement cost); spare parts and service no longer available (obsolete, not supported); unsafe or fails safety/ calibration tests; outdated technology/ new clinical needs; damage (accident, flood, fire); higher running costs than new equipment; regulations/ standards changed", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biomedical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biomedical Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Biomedical Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-biomed2010-s1', 1, null, null, (select id from public.specialisations where code = 'biomedical-engineering'), null)
  returning id
)
insert into me_q select 'S1a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'S1a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S1a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on replacing medical equipment.

b) What would happen if there were no condemning and disposal policies in place? (2 marks)', 'b) Without condemning and disposal policies, broken and obsolete equipment collects in wards and stores, taking space; it stays in the inventory so planning, budgets and replacement decisions are wrong; unsafe items may be put back into use and harm patients; hazardous parts (mercury, lead, batteries, radioactive sources, CRTs) may be dumped or burnt, polluting the environment and harming people; items may be stolen or misused; and there is no transparent, accountable process for writing off government property.', null, '[{"point": "Without policies: unusable equipment piles up and occupies space; still counted in inventory so planning and budgets are wrong; unsafe equipment may be used on patients; hazardous waste (mercury, lead, batteries, radioactive sources) dumped unsafely - environmental and health harm; theft or misuse; no transparency/ accountability; delays in replacement", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biomedical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biomedical Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Biomedical Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-biomed2010-s1', 2, null, null, (select id from public.specialisations where code = 'biomedical-engineering'), null)
  returning id
)
insert into me_q select 'S1b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'S1b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S1b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on infant incubators.

a) What are the indications for the use of incubators? (3 marks)', 'a) Incubators provide a warm, controlled (thermoneutral) environment for newborns who cannot keep their own body temperature: premature and low-birth-weight babies (about less than 2 kg or born before about 34-36 weeks); babies with hypothermia; sick newborns that need close observation and a controlled environment - respiratory distress, sepsis, after surgery or with congenital problems; babies needing controlled humidity (very preterm infants lose much water through the skin) or added oxygen; and babies who must be protected from infection, draughts and noise or kept in isolation.', null, '[{"point": "Indications: preterm and low-birth-weight babies (e.g. below about 2 kg) who cannot keep their temperature; hypothermia; sick newborns needing a controlled warm, humid environment and observation (respiratory distress, sepsis, after surgery); protection from infection and noise; controlled oxygen and humidity; isolation", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biomedical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biomedical Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Biomedical Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-biomed2010-s2', 1, null, null, (select id from public.specialisations where code = 'biomedical-engineering'), null)
  returning id
)
insert into me_q select 'S2a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'S2a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S2a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S2a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S2a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on infant incubators.

b) How many types of incubators are available in the market? Name them. (2 marks)', 'b) Four main types are available: (1) closed (conventional or intensive-care) incubators with air or skin (servo) temperature control and humidity; (2) open care systems/ radiant warmers, with an overhead radiant heater, for easy access during resuscitation and procedures; (3) transport incubators, battery powered, with their own oxygen supply, for moving babies between hospitals; (4) hybrid (convertible) incubators that work as a closed incubator or an open radiant warmer.', null, '[{"point": "Main types: closed (conventional/ intensive care) incubators; open care systems/ radiant warmers; transport incubators; hybrid incubators (convertible between closed and open)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biomedical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biomedical Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Biomedical Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-biomed2010-s2', 2, null, null, (select id from public.specialisations where code = 'biomedical-engineering'), null)
  returning id
)
insert into me_q select 'S2b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'S2b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S2b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S2b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S2b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Medical equipment should be safe and reliable so that patients can be properly diagnosed and treated. What measures need to be taken so that users of medical equipment are not subject to legal, moral and ethical issues in their practice? (5 marks)', 'Users stay clear of legal, moral and ethical problems when the equipment and the way it is used can be shown to be safe. Measures: (1) Buy only approved, good-quality equipment that meets international standards (e.g. IEC 60601) through a proper procurement process, and do acceptance testing and commissioning before first use. (2) Train every user, allow only trained and authorised staff to operate the equipment, and follow the manufacturer''s instructions and written SOPs, including daily pre-use checks. (3) Biomedical engineering carries out planned preventive maintenance, calibration and electrical safety tests; equipment is labelled with its test status and next due date, and faulty or doubtful equipment is tagged and taken out of use at once. (4) Keep good records - inventory, maintenance and repair logs, user training records - and report adverse incidents and act on manufacturer recalls and safety notices. (5) Respect patients'' rights: explain procedures and get informed consent, protect privacy and confidentiality of patient data and images, follow infection control (cleaning, disinfection, sterilisation, single-use items), and work under clear hospital policies so that responsibility and accountability are known.', null, '[{"point": "Procurement and acceptance: buy approved, standard-compliant equipment (IEC 60601, registration); acceptance testing and commissioning before use", "marks": 1}, {"point": "User training and competence: only trained/ authorised users; follow manufacturer''s instructions and SOPs; daily checks", "marks": 1}, {"point": "Planned preventive maintenance, calibration and electrical safety testing by biomedical staff; labels showing status and next due date; remove faulty equipment from use", "marks": 1}, {"point": "Records and documentation: inventory, maintenance logs, incident/ adverse event reporting and recalls", "marks": 1}, {"point": "Patient rights and ethics: informed consent, privacy and confidentiality of data, infection control, accountability and policies/ guidelines", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biomedical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biomedical Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Biomedical Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'biomedical-engineering'), null)
  returning id
)
insert into me_q select 'S3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'S3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE 1
The Royal Institute of Health Sciences is developing the academic curriculum for its radiography technicians'' course. You, as a biomedical engineer, have been asked to submit the following to be introduced into their curriculum.

Question 1: The type of X-ray machines required at various levels of health centres. (14 marks)', 'X-ray equipment should match the level of care, workload, trained staff, power supply and maintenance capacity:
Primary level (Basic Health Units, sub-posts): usually no fixed X-ray; patients are referred. Where a dental unit exists, an intra-oral dental X-ray unit; a portable unit only where justified by workload and distance.
District hospitals: one fixed general-purpose radiography unit (about 300-500 mA, 125-150 kV) with a bucky table and chest (wall) stand; a mobile X-ray unit for wards, emergency and operating theatre; an intra-oral dental X-ray unit; image processing (darkroom/ automatic processor, or CR/ DR); lead aprons and radiation monitoring.
Regional referral hospitals: high-power general radiography (preferably DR), mobile units, a C-arm image intensifier for orthopaedic and surgical work, fluoroscopy for contrast studies, mammography, OPG (panoramic dental) unit, and CT where approved.
National referral hospital: all of the above plus CT, angiography/ cath lab (digital subtraction angiography), interventional fluoroscopy, advanced mammography and dental imaging, with PACS linking the images.
The choice should follow the national standard equipment list for each level, and each installation needs a shielded room, a stable power supply and maintenance support.', null, '[{"point": "Basic Health Units/ primary level: generally no X-ray or only basic needs referred; portable/ mobile unit where justified; dental X-ray where a dental unit exists", "marks": 3}, {"point": "District hospitals: fixed general radiography unit (about 300-500 mA) with bucky table and wall stand, mobile X-ray unit for wards/ OT, dental X-ray, film processing or CR/ DR", "marks": 4}, {"point": "Regional and national referral hospitals: high-power general radiography (DR), fluoroscopy/ C-arm, mammography, mobile units, OPG/ dental, CT and angiography at national level", "marks": 5}, {"point": "Justification: matched to workload, staff, power supply, radiation protection and maintenance capacity", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biomedical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 14,
    1512, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Printed part a) (block diagram of an X-ray machine) is a repeat of a live 2024 question and is left out; marks of b)-d) set by Claude (none printed) so the case totals 50. Question 2 is a drawing: uploaded as a photo."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biomedical Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Biomedical Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-biomed2010-case1', 1, null, null, (select id from public.specialisations where code = 'biomedical-engineering'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 8.5, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 3.5, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE 1
The Royal Institute of Health Sciences is developing the academic curriculum for its radiography technicians'' course. You, as a biomedical engineer, have been asked to submit the following to be introduced into their curriculum.

Question 2: Draw a layout diagram of a typical X-ray room with its equipment. (16 marks)', 'The drawing shows a rectangular room (at least about 4 m x 5 m with a ceiling height of about 3 m) with walls of 23 cm brick or equivalent lead shielding (thicker where the primary beam strikes) and a lead-lined door with a red ''X-ray on'' warning light and radiation sign outside. Inside: the patient table with a bucky (grid and cassette tray) along the long wall; the X-ray tube on a ceiling-mounted or floor-to-ceiling column above the table; the chest (wall) bucky stand on a wall that faces away from the control area; the high-tension generator/ transformer in a corner or adjoining equipment room; a mains isolator switch. The control console stands behind a protective lead screen (or in an adjoining control room) with a lead-glass window, so the operator sees the patient but is never in the primary beam. Also shown: a patient changing cubicle, a hook/ rack for lead aprons and gonad shields, the darkroom or CR/ DR reader next to the room with a cassette pass-box, and ventilation. Labels show the controlled area and the direction of the primary beam.', null, '[{"point": "Room size about 4 m x 5 m or more (adequate for table and stand); shielded walls (e.g. 23 cm brick or lead equivalent), lead-lined door with warning light/ sign", "marks": 4}, {"point": "Equipment placed: X-ray tube on ceiling/ floor stand, patient table with bucky, chest (wall) bucky stand, generator/ HT tank; primary beam directed away from the control area and doors", "marks": 5}, {"point": "Control console behind a protective (lead) screen with lead-glass viewing window; changing cubicle; darkroom/ processing or CR reader; storage for aprons", "marks": 4}, {"point": "Clear labelling and radiation protection points (controlled area, ventilation, power supply/ isolator)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biomedical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 16,
    1728, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Printed part a) (block diagram of an X-ray machine) is a repeat of a live 2024 question and is left out; marks of b)-d) set by Claude (none printed) so the case totals 50. Question 2 is a drawing: uploaded as a photo."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biomedical Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Biomedical Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-biomed2010-case1', 2, null, null, (select id from public.specialisations where code = 'biomedical-engineering'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.5, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.5, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE 1
The Royal Institute of Health Sciences is developing the academic curriculum for its radiography technicians'' course. You, as a biomedical engineer, have been asked to submit the following to be introduced into their curriculum.

Question 3: Give a detailed explanation of the following X-ray machines: (i) dental X-ray machine (7 marks); (ii) portable X-ray machine (6 marks); (iii) mammographic X-ray machine (7 marks). (20 marks)', '(i) Dental X-ray machine: an intra-oral unit has a small tube head (about 60-70 kV, 7-8 mA) on a wall-mounted or mobile articulated arm with a long cone/ collimator; exposure times are fractions of a second, set by a timer for the tooth type. It takes periapical, bitewing and occlusal films or digital sensors/ phosphor plates. Extra-oral units include the orthopantomograph (OPG), where the tube and detector rotate around the head to give one panoramic image of both jaws, and the cephalostat for orthodontic skull views. Protection: lead apron and thyroid collar, the operator stands at least 2 m away or behind a barrier.
(ii) Portable (mobile) X-ray machine: a compact unit on wheels, usually with a high-frequency generator (mains or battery powered, some capacitor-discharge types), a tube head on a counter-balanced arm and a collimator; output is lower than fixed units (about 2-30 kW). It is taken to the bedside - ICU, wards, emergency, operating theatre - for chest, abdomen and limb films when the patient cannot be moved. Images on cassettes, CR plates or wireless DR detectors. Staff wear aprons, stand at least 2 m away and warn others nearby.
(iii) Mammographic X-ray machine: designed to image soft breast tissue with high contrast and detail: low tube voltage (about 25-35 kV), a molybdenum or rhodium target and filter (or tungsten with rhodium/ silver filters) for a soft X-ray spectrum, very small focal spots (0.3 and 0.1 mm for magnification), a C-arm that rotates for craniocaudal and mediolateral oblique views, a compression paddle that spreads and holds the breast (less dose, less blur and scatter), automatic exposure control and a high-resolution detector (film-screen, CR or digital flat panel; some do tomosynthesis). Used for screening and diagnosis of breast cancer (micro-calcifications, masses).', null, '[{"point": "(i) Dental: intra-oral (about 60-70 kV, 7-8 mA, short exposures, wall/ mobile arm, long cone) for periapical/ bitewing films or sensors; extra-oral OPG (panoramic, rotating tube and detector) and cephalostat; uses and radiation protection", "marks": 7}, {"point": "(ii) Portable/ mobile: battery or mains-powered, high-frequency generator, compact tube head on a movable arm, used at bedside, ICU, OT, emergency; lower power; radiation safety (2 m distance, apron)", "marks": 6}, {"point": "(iii) Mammography: low kV (about 25-35 kV), molybdenum/ rhodium (or tungsten) target and filter, small focal spot, compression paddle, high-resolution detector (film-screen, CR, DR, tomosynthesis); used for breast cancer screening and diagnosis", "marks": 7}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biomedical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Printed part a) (block diagram of an X-ray machine) is a repeat of a live 2024 question and is left out; marks of b)-d) set by Claude (none printed) so the case totals 50. Question 2 is a drawing: uploaded as a photo."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biomedical Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Biomedical Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-biomed2010-case1', 3, null, null, (select id from public.specialisations where code = 'biomedical-engineering'), null)
  returning id
)
insert into me_q select 'C1Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C1Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 12.0, 1 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.0, 2 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.0, 3 from me_q where key = 'C1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE 2
A training has been organised by the Biomedical Engineering Services under the Department of Medical Services to create awareness on the sustainability and management of healthcare technology and medical equipment in the country. You have been asked to present the following in detail.

Question 1: The medical equipment life cycle runs through planning and needs assessment, procurement, installation and commissioning, user training, operation, maintenance and repair, and decommissioning and disposal. Which of these stages, in your opinion, are being implemented in Bhutan, and which stage(s) need to be strengthened? Give reasons. (10 marks)', 'Stages being implemented: procurement is done through the ministry''s tender and procurement processes; suppliers install and commission equipment, with biomedical engineers checking it; the Biomedical Engineering services (central and regional workshops) carry out corrective maintenance and repair and keep an equipment inventory; some planned preventive maintenance is done for critical equipment.
Stages that need strengthening: (1) planning and needs assessment - equipment is sometimes bought or donated without a proper needs assessment, standard lists or life-cycle costing, which leads to many makes and models and unused equipment; (2) user training - users often get only a short demonstration at installation, which causes misuse and breakdowns; (3) planned preventive maintenance and calibration - limited by too few staff, test equipment and travel to remote facilities; (4) spare parts and maintenance budgets and service contracts; (5) decommissioning and disposal - unclear condemnation and e-waste procedures, so old equipment piles up. Strengthening these would reduce downtime and cost and make care safer and more sustainable.', null, '[{"point": "Stages being implemented: procurement through central/ tender processes, installation and commissioning by suppliers with biomedical staff, corrective maintenance/ repair by the biomedical engineering services, some preventive maintenance and inventory", "marks": 4}, {"point": "Stages to strengthen: needs assessment and planning (health technology assessment, standard lists), user training, planned preventive maintenance and calibration, spare parts/ budget, decommissioning and safe disposal (e-waste)", "marks": 4}, {"point": "Reasons given: downtime, cost, safety, sustainability", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biomedical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Printed part a) (stages of the medical equipment life cycle) is a repeat of a live question and is left out; marks of b)-e) set by Claude (none printed) so the case totals 50. Question 2 asks for a drawing: uploaded as a photo."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biomedical Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Biomedical Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-biomed2010-case2', 1, null, null, (select id from public.specialisations where code = 'biomedical-engineering'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE 2
A training has been organised by the Biomedical Engineering Services under the Department of Medical Services to create awareness on the sustainability and management of healthcare technology and medical equipment in the country. You have been asked to present the following in detail.

Question 2: Draw and describe the medical equipment iceberg syndrome. (12 marks)', 'The drawing shows an iceberg floating in water: only a small tip is above the waterline, while most of its mass is hidden below. The iceberg syndrome (WHO medical equipment management) compares the cost of medical equipment with an iceberg. The tip above the water is the visible cost - the purchase price that decision makers see and budget for. The much larger hidden part below the water is the cost of owning and running the equipment over its life: transport and installation, site preparation (rooms, power, gases, shielding), user and technician training, consumables, reagents and accessories, spare parts, maintenance and service contracts, test equipment, energy, staff time, downtime when it fails, and finally decommissioning and safe disposal. Over the life of the equipment these hidden costs are often several times the purchase price. If they are not planned and budgeted, equipment soon stands idle. The lesson is to use life-cycle (total cost of ownership) costing when planning, buying or accepting donations.', null, '[{"point": "Drawing: iceberg with a small visible tip above the waterline and a large hidden part below", "marks": 3}, {"point": "Tip = visible/ initial cost: purchase price of the equipment", "marks": 3}, {"point": "Hidden part = recurring/ hidden costs over the life of the equipment: installation, site preparation, training, consumables and accessories, spare parts, maintenance and service contracts, energy, staff, downtime, decommissioning and disposal - often several times the purchase price", "marks": 4}, {"point": "Lesson: budget and plan for life-cycle (total cost of ownership) costs, not only the purchase price", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biomedical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 12,
    1296, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Printed part a) (stages of the medical equipment life cycle) is a repeat of a live question and is left out; marks of b)-e) set by Claude (none printed) so the case totals 50. Question 2 asks for a drawing: uploaded as a photo."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biomedical Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Biomedical Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-biomed2010-case2', 2, null, null, (select id from public.specialisations where code = 'biomedical-engineering'), null)
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 7.0, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 3.0, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE 2
A training has been organised by the Biomedical Engineering Services under the Department of Medical Services to create awareness on the sustainability and management of healthcare technology and medical equipment in the country. You have been asked to present the following in detail.

Question 3: Mention the ways and reasons for condemning medical equipment. (12 marks)', 'Reasons for condemning: the equipment is beyond economical repair (repair cost too high compared with replacement); it has reached the end of its useful life; it is obsolete and spare parts or manufacturer support are no longer available; it is unsafe or repeatedly fails safety and performance tests; its technology is outdated and no longer meets clinical needs; it is damaged beyond repair (accident, fire, flood); or its running cost is very high.
Ways (procedure): the user reports the problem; the biomedical engineer inspects it and writes a technical report recommending condemnation; a condemnation (board of survey) committee reviews and approves it according to the government''s financial and property rules; the item is removed from the inventory and asset register. Before disposal useful parts are removed for other units; the item is cleaned and decontaminated; data are erased; hazardous parts (mercury, lead, batteries, radioactive sources, CRTs) are separated; then it is disposed of by auction, return to the supplier or recycling through an authorised agency, and the records are kept.', null, '[{"point": "Reasons: beyond economical repair, end of life, obsolete/ no spare parts or support, unsafe/ fails safety tests, outdated technology, damaged, high running cost", "marks": 5}, {"point": "Ways/ procedure: technical assessment and report by biomedical engineer; condemnation (board of survey) committee approval as per government financial rules; removal from inventory/ asset register", "marks": 4}, {"point": "Disposal: remove reusable parts; decontaminate; disposal by auction, return to supplier, recycling through authorised agencies; hazardous parts handled safely; records kept", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biomedical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 12,
    1296, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Printed part a) (stages of the medical equipment life cycle) is a repeat of a live question and is left out; marks of b)-e) set by Claude (none printed) so the case totals 50. Question 2 asks for a drawing: uploaded as a photo."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biomedical Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Biomedical Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-biomed2010-case2', 3, null, null, (select id from public.specialisations where code = 'biomedical-engineering'), null)
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 7.0, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 3.0, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE 2
A training has been organised by the Biomedical Engineering Services under the Department of Medical Services to create awareness on the sustainability and management of healthcare technology and medical equipment in the country. You have been asked to present the following in detail.

Question 4: In your opinion, what can be done to enhance the effective management of our medical equipment, so that health care services can become affordable and sustainable? (16 marks)', '1. Policy and planning: a national health technology (medical equipment) policy; standard equipment lists for each level of health facility; procurement based on real needs and health technology assessment; guidelines that accept only suitable, supported donations.
2. Procurement: standardise makes and models to reduce spares and training; use life-cycle (total cost of ownership) costing; include installation, user and technician training, warranty, spare parts, manuals and after-sales service in contracts.
3. Maintenance: planned preventive maintenance with calibration and safety testing; a computerised inventory and maintenance management system; regional workshops with test equipment; a fixed yearly budget (often about 5-10% of the equipment value) for spares and service; local repair to cut the cost of sending equipment abroad.
4. People: train, recruit and keep enough biomedical engineers and technicians, with career paths; train users regularly and give them SOPs and quick guides, since many faults are user errors.
5. Monitoring and replacement: track uptime, downtime and repair costs; plan replacement in advance; follow clear condemnation and e-waste disposal rules.
These steps reduce downtime and waste, make equipment last longer and lower costs, so health services remain affordable and sustainable.', null, '[{"point": "Policy and planning: national health technology policy, standard equipment lists per level, needs-based procurement, health technology assessment, donation guidelines", "marks": 4}, {"point": "Procurement: standardisation of makes/ models, life-cycle costing, warranty, training, spare parts and service built into contracts", "marks": 3}, {"point": "Maintenance: planned preventive maintenance, computerised inventory/ maintenance management system, calibration and safety testing, regional workshops, spare-parts stock and budget", "marks": 4}, {"point": "Human resources: train and retain biomedical engineers and technicians, user training and SOPs", "marks": 3}, {"point": "Monitoring: indicators (uptime, downtime, cost), condemnation and e-waste policy, replacement planning", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biomedical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 16,
    1728, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Printed part a) (stages of the medical equipment life cycle) is a repeat of a live question and is left out; marks of b)-e) set by Claude (none printed) so the case totals 50. Question 2 asks for a drawing: uploaded as a photo."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biomedical Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Biomedical Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-biomed2010-case2', 4, null, null, (select id from public.specialisations where code = 'biomedical-engineering'), null)
  returning id
)
insert into me_q select 'C2Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C2Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.5, 1 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.5, 3 from me_q where key = 'C2Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Under UK practice (HTM 02-01), the nominal pressure of the oxygen and medical air pipeline supply at the terminal outlets that feed an anaesthetic machine is about', null, 'Oxygen, nitrous oxide and medical air pipelines run at a nominal 4 bar (400 kPa); 7 bar is surgical air for tools; about 137 bar is a full cylinder.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biomedical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biomedical Engineering): BCSE 2010, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'biomedical-engineering'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '4 bar (400 kPa)', true, 1), ('B', '137 bar (13,700 kPa)', false, 2), ('C', '7 bar (700 kPa)', false, 3), ('D', '1 bar (100 kPa)', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is a third-generation (3G) mobile communication standard?', null, 'UMTS with W-CDMA (and CDMA2000) are IMT-2000 (3G) standards; GSM is 2G and GPRS is 2.5G; Bluetooth is a short-range link.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biomedical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biomedical Engineering): BCSE 2010, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'biomedical-engineering'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Bluetooth', false, 1), ('B', 'GSM', false, 2), ('C', 'GPRS', false, 3), ('D', 'UMTS (W-CDMA)', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The wavelength (λ) of an electromagnetic wave of frequency f travelling at the speed of light c is', null, 'c = f λ, so λ = c / f (e.g. 3 x 10^8 m/s / 100 MHz = 3 m).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biomedical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biomedical Engineering): BCSE 2010, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'biomedical-engineering'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'λ = 1 / (c x f)', false, 1), ('B', 'λ = c / f', true, 2), ('C', 'λ = f / c', false, 3), ('D', 'λ = c x f', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A medical device built only for a 110-120 V, 60 Hz mains supply is to be used on a 230 V, 50 Hz supply. Besides checking that it works on 50 Hz, the device needs', null, 'The supply voltage must be reduced to the rated 110-120 V with a step-down transformer of adequate rating, unless the device is dual-voltage.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biomedical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biomedical Engineering): BCSE 2010, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'biomedical-engineering'), null)
  returning id
)
insert into me_q select 'N4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'a step-up transformer', false, 1), ('B', 'no extra device', false, 2), ('C', 'a step-down transformer (230 V to 115 V)', true, 3), ('D', 'a UPS only', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The Severinghaus electrode of a blood gas analyser, a pH electrode behind a CO2-permeable membrane, measures', null, 'The Severinghaus electrode is a pH electrode behind a CO2-permeable membrane that measures pCO2; the Clark electrode measures pO2.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biomedical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biomedical Engineering): BCSE 2010, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'biomedical-engineering'), null)
  returning id
)
insert into me_q select 'N5', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'pO2', false, 1), ('B', 'pH only', false, 2), ('C', 'pCO2', true, 3), ('D', 'sodium', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Electrosurgical (diathermy) units use currents of several hundred kilohertz or more mainly because at these frequencies', null, 'Above about 100 kHz the current no longer causes nerve and muscle stimulation (faradic effect), so it only heats tissue to cut or coagulate.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biomedical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biomedical Engineering): BCSE 2010, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'biomedical-engineering'), null)
  returning id
)
insert into me_q select 'N6', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'the current does not stimulate nerves and muscles', true, 1), ('B', 'no return electrode is needed', false, 2), ('C', 'the current cannot heat tissue', false, 3), ('D', 'the tissue resistance becomes zero', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In Six Sigma quality management, a process working at the six sigma level produces about', null, 'Six Sigma''s target is 3.4 defects per million opportunities (DPMO), allowing for a 1.5 sigma long-term shift.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'biomedical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Biomedical Engineering): BCSE 2010, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'biomedical-engineering'), null)
  returning id
)
insert into me_q select 'N7', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'zero defects', false, 1), ('B', '6 defects per hundred', false, 2), ('C', '3.4 defects per million opportunities', true, 3), ('D', '34 defects per thousand', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N7';
commit;
