-- ME Paper III (Technical, Electronics and Communication Engineering): BCSE 2020, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'electronics-and-communication-engineering', 'Electronics and Communication Engineering' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'electronics-communication-engineering') is null then raise exception 'unknown specialisation electronics-communication-engineering'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'To prevent a DC return between source and load, it is necessary to use', null, 'A series capacitor blocks DC while passing the AC signal.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electronics-and-communication-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electronics and Communication Engineering): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Electronics and Communication Engineering", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electronics-communication-engineering'), null)
  returning id
)
insert into me_q select 'M1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'inductor between source and load.', false, 1), ('B', 'both (a) or (b).', false, 2), ('C', 'resistor between source and load.', false, 3), ('D', 'capacitor between source and load.', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'If the input to the ideal comparator shown in the figure is a sinusoidal signal of 8 V (peak to peak) without any DC component, then the output of the comparator has a duty cycle of', null, 'Input 4 sin ωt exceeds 2 V when sin ωt > 0.5, i.e. from 30° to 150°: 120°/360° = 1/3.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electronics-and-communication-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electronics and Communication Engineering): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Electronics and Communication Engineering", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electronics-communication-engineering'), '/papers/me/tech3-ece-2020-comparator.png')
  returning id
)
insert into me_q select 'M2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '1/3', true, 1), ('B', '1/6', false, 2), ('C', '1/2', false, 3), ('D', '1/12', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A half wave diode circuit using ideal diode has an input voltage 20 sin ωt volts. Then average and rms values of output voltage are:', null, 'Half-wave: Vavg = Vm/π = 20/π V; Vrms = Vm/2 = 10 V.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electronics-and-communication-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electronics and Communication Engineering): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Electronics and Communication Engineering", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electronics-communication-engineering'), null)
  returning id
)
insert into me_q select 'M3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '10/π V and 10 V', false, 1), ('B', '20/π V and 10 V', true, 2), ('C', '10/π V and 5 V', false, 3), ('D', '20/π V and 5 V', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In the figure, v1 = 8 V and v2 = 4 V. Which diode will conduct?', null, 'If D1 conducts, the output = 8 × 10/11 ≈ 7.3 V, which is above v2 = 4 V, so D2 is reverse-biased: D1 only.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electronics-and-communication-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electronics and Communication Engineering): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Electronics and Communication Engineering", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electronics-communication-engineering'), '/papers/me/tech3-ece-2020-diodes.png')
  returning id
)
insert into me_q select 'M4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Both D1 and D2', false, 1), ('B', 'Neither D1 nor D2', false, 2), ('C', 'D2 only', false, 3), ('D', 'D1 only', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In a BJT circuit, a pnp transistor is replaced by an npn transistor. To analyse the new circuit,', null, 'The npn circuit is the complement of the pnp one (supplies reversed): all voltages and currents reverse.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electronics-and-communication-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electronics and Communication Engineering): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Electronics and Communication Engineering", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electronics-communication-engineering'), null)
  returning id
)
insert into me_q select 'M5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'replace all calculated voltages by reverse values.', false, 1), ('B', 'replace all calculated currents by reverse values.', false, 2), ('C', 'replace all calculated voltages and currents by reverse values.', true, 3), ('D', 'all calculations done earlier have to be repeated.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A transponder is a satellite equipment which', null, 'A transponder receives, amplifies, changes the frequency of and retransmits the uplink signal.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electronics-and-communication-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electronics and Communication Engineering): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Electronics and Communication Engineering", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electronics-communication-engineering'), null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'receives a signal from Earth station and amplifies.', false, 1), ('B', 'retransmits the received signal.', false, 2), ('C', 'does all of the above-mentioned functions.', true, 3), ('D', 'changes the frequency of the received signal.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'For the sharing of a communication satellite by many geographically dispersed Earth stations, the term DAMA means', null, 'DAMA = Demand-Assigned Multiple Access.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electronics-and-communication-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electronics and Communication Engineering): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Electronics and Communication Engineering", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electronics-communication-engineering'), null)
  returning id
)
insert into me_q select 'M7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Dynamically-Assigned Multiple Access.', false, 1), ('B', 'Demand-Assigned Multiple Access.', true, 2), ('C', 'Digital Analog Master Antenna.', false, 3), ('D', 'Decibel Attenuated Microwave Access.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'To make antenna more directional, either its size must be increased or', null, 'Beamwidth ≈ 70λ/D: a larger dish or a higher frequency (shorter wavelength) gives a narrower beam.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electronics-and-communication-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electronics and Communication Engineering): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Electronics and Communication Engineering", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electronics-communication-engineering'), null)
  returning id
)
insert into me_q select 'M8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'its footprint must be increased.', false, 1), ('B', 'the number of its feed horns must be increased.', false, 2), ('C', 'its effective isotropic radiated power (EIRP) must be increased.', false, 3), ('D', 'the frequency of its transmission must be increased.', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Radio broadcasting is an example of', null, 'Broadcast stations share the spectrum on different carrier frequencies: frequency-division multiplexing.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electronics-and-communication-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electronics and Communication Engineering): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Electronics and Communication Engineering", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electronics-communication-engineering'), null)
  returning id
)
insert into me_q select 'M9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Space multiplexing', false, 1), ('B', 'Frequency multiplexing', true, 2), ('C', 'None of the above', false, 3), ('D', 'Time multiplexing', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The quality of a space-link is measured in terms of the __________ ratio.', null, 'Space-link quality is measured by the carrier-to-noise ratio C/N.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electronics-and-communication-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electronics and Communication Engineering): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Electronics and Communication Engineering", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electronics-communication-engineering'), null)
  returning id
)
insert into me_q select 'M10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'C/N', true, 1), ('B', 'S/N', false, 2), ('C', 'G/T', false, 3), ('D', 'EIRP', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'For global communication, the number of satellites needed is', null, 'Three geostationary satellites 120° apart cover the whole Earth except the polar regions.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electronics-and-communication-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electronics and Communication Engineering): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Electronics and Communication Engineering", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electronics-communication-engineering'), null)
  returning id
)
insert into me_q select 'M12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M12' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '10', false, 1), ('B', '5', false, 2), ('C', '1', false, 3), ('D', '3', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The different access methods which permit many satellite users to operate in parallel through a single transponder without interfering with each other are known as', null, 'FDMA, TDMA and CDMA all let many users share one transponder.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electronics-and-communication-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electronics and Communication Engineering): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Electronics and Communication Engineering", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electronics-communication-engineering'), null)
  returning id
)
insert into me_q select 'M13', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M13' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Time Division Multiple Access (TDMA).', false, 1), ('B', 'Code Division Multiple Access (CDMA).', false, 2), ('C', 'Frequency Division Multiple Access (FDMA).', false, 3), ('D', 'All of the above.', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Shannon''s Law relates', null, 'Shannon: C = B log₂(1 + S/N) - capacity versus signal-to-noise ratio.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electronics-and-communication-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electronics and Communication Engineering): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Electronics and Communication Engineering", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electronics-communication-engineering'), null)
  returning id
)
insert into me_q select 'M14', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M14' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Antenna gain to frequency', false, 1), ('B', 'Noise power to bandwidth', false, 2), ('C', 'Information-carrying capacity to s/n ratio', true, 3), ('D', 'Transmission losses to noise', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A modem is', null, 'A modem (modulator-demodulator) modulates and demodulates a carrier.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electronics-and-communication-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electronics and Communication Engineering): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Electronics and Communication Engineering", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electronics-communication-engineering'), null)
  returning id
)
insert into me_q select 'M15', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M15' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'a device for digitizing speech.', false, 1), ('B', 'an electronic circuit which carries out modulation and demodulation of a carrier frequency.', true, 2), ('C', 'a circuit used for suppressing microwave interference.', false, 3), ('D', 'a form of commutator.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The echo heard by a telephone user on a satellite channel can be removed by using', null, 'Echo suppressors (or cancellers) remove the echo on long-delay satellite circuits.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electronics-and-communication-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electronics and Communication Engineering): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Electronics and Communication Engineering", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electronics-communication-engineering'), null)
  returning id
)
insert into me_q select 'M18', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M18' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Echo suppressor', true, 1), ('B', 'A multiplexer', false, 2), ('C', 'Digital techniques', false, 3), ('D', 'A vocoder', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A duplexer is a device used to', null, 'A duplexer lets a transmitter and a receiver share one antenna.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electronics-and-communication-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electronics and Communication Engineering): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Electronics and Communication Engineering", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electronics-communication-engineering'), null)
  returning id
)
insert into me_q select 'M19', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M19' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'connect a receiver and a transmitter to the same antenna.', true, 1), ('B', 'connect two transmitters to the same antenna.', false, 2), ('C', 'feed more than one receiver from a single antenna.', false, 3), ('D', 'None of these.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The RF amplifiers are used in radio receivers for', null, 'An RF amplifier improves image rejection, adjacent-signal rejection and stops local-oscillator re-radiation.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electronics-and-communication-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electronics and Communication Engineering): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Electronics and Communication Engineering", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electronics-communication-engineering'), null)
  returning id
)
insert into me_q select 'M20', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M20' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'prevention of re-radiation of the local oscillator through the antenna of the receiver.', false, 1), ('B', 'improved rejection of adjacent unwanted signals.', false, 2), ('C', 'All of the above.', true, 3), ('D', 'improved image frequency rejection.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M20';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A notch filter is sometimes used in communication receivers to', null, 'A notch filter sharply reduces gain at one specific (interfering) frequency.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electronics-and-communication-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electronics and Communication Engineering): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Electronics and Communication Engineering", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electronics-communication-engineering'), null)
  returning id
)
insert into me_q select 'M24', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M24' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'reduce receiver gain at some specific frequency.', true, 1), ('B', 'increase receiver gain at some specific frequency.', false, 2), ('C', 'spread the bandwidth.', false, 3), ('D', 'made selectivity more precise.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M24';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of these are universal gates?', null, 'NAND and NOR are both universal gates.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electronics-and-communication-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electronics and Communication Engineering): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Electronics and Communication Engineering", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electronics-communication-engineering'), null)
  returning id
)
insert into me_q select 'M26', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M26' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Only NOR', false, 1), ('B', 'Both NOR and NAND', true, 2), ('C', 'Only NAND', false, 3), ('D', 'NOR, NAND, OR', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M26';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A mod 4 counter will count', null, 'A mod-4 counter has four states, 0 to 3.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electronics-and-communication-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electronics and Communication Engineering): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Electronics and Communication Engineering", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electronics-communication-engineering'), null)
  returning id
)
insert into me_q select 'M27', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M27' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'From any number n to n + 4', false, 1), ('B', 'None of the above', false, 2), ('C', 'From 0 to 3', true, 3), ('D', 'From 0 to 4', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M27';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In radar systems, PRF stands for', null, 'PRF = pulse repetition frequency.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electronics-and-communication-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electronics and Communication Engineering): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Electronics and Communication Engineering", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electronics-communication-engineering'), null)
  returning id
)
insert into me_q select 'M28', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M28' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Pulse Repetition Frequency', true, 1), ('B', 'Power Return Factor', false, 2), ('C', 'Pulse Return Factor', false, 3), ('D', 'Pulse Response Factor', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M28';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'When the antenna diameter of a radar system is doubled, the maximum range will', null, 'Rmax ∝ (G Ae)^¼ with G and Ae ∝ D², so Rmax ∝ D: doubling D doubles the range.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electronics-and-communication-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electronics and Communication Engineering): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Electronics and Communication Engineering", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electronics-communication-engineering'), null)
  returning id
)
insert into me_q select 'M29', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M29' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'decrease to one fourth.', false, 1), ('B', 'be halved.', false, 2), ('C', 'be doubled.', true, 3), ('D', 'become four times.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M29';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'What is the "Internet of Things (IoT)"? Give four applications of IoT. (5 marks)', 'The Internet of Things (IoT) is a network of physical objects (''things'') - devices, vehicles, machines, appliances - fitted with sensors, actuators, processors and communication modules (Wi-Fi, cellular/NB-IoT, LoRa, Zigbee, Bluetooth) so that they collect data, exchange it over the internet, and can be monitored and controlled remotely or automatically with little human involvement; data are often processed in the cloud.
Applications:
1. Smart homes and buildings - remotely controlled lighting, heating, security cameras and energy meters.
2. Smart agriculture - soil-moisture and weather sensors that control irrigation, livestock tracking, greenhouse monitoring.
3. Healthcare - wearable devices that monitor heart rate, blood glucose or elderly patients and alert doctors.
4. Smart cities - smart parking, traffic lights, street lighting, waste-bin level monitoring, air-quality sensing.
(Also accepted: industrial IoT for predictive maintenance, environmental and disaster monitoring such as flood/GLOF early warning, vehicle fleet tracking, smart grids.)', null, '[{"point": "Definition: network of physical objects with sensors, processors and connectivity that collect and exchange data over the internet and can be monitored/controlled with little human input", "marks": 1}, {"point": "Four applications, each briefly explained (e.g. smart home, smart agriculture, health monitoring, smart city/traffic/parking, industrial monitoring, environmental/disaster monitoring)", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electronics-and-communication-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electronics and Communication Engineering): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Electronics and Communication Engineering", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electronics-communication-engineering'), null)
  returning id
)
insert into me_q select 'S1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'S1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'What is modulation, and where is it applied? (5 marks)', 'Modulation is the process of varying one characteristic - amplitude, frequency or phase - of a high-frequency carrier wave in accordance with the instantaneous value of the low-frequency message (baseband) signal, so that the message can be transmitted over a channel. It is needed because: antennas must be about a quarter-wavelength long, which is practical only at high frequencies; high-frequency signals propagate further; different signals can share the medium on different carriers (multiplexing); and some types reduce noise and interference.
Applications: amplitude modulation (AM) in medium/short-wave broadcasting and aircraft VHF voice; frequency modulation (FM) in FM radio, TV sound and two-way radios; phase and digital modulation (ASK, FSK, PSK, QPSK, QAM, OFDM) in mobile networks (GSM, 4G/5G), Wi-Fi, satellite links, microwave links, cable/DSL modems and digital TV; pulse modulation (PAM, PWM, PCM) in telephony and digital systems.', null, '[{"point": "Definition: varying amplitude, frequency or phase of a high-frequency carrier according to the message signal", "marks": 1.5}, {"point": "Why: practical antenna size, long-distance propagation, multiplexing/channel allocation, noise reduction, matching the channel", "marks": 1.5}, {"point": "Types/applications: AM (MW broadcasting, aviation VHF), FM (FM radio, two-way radio), PM/digital (ASK, FSK, PSK, QAM in mobile, Wi-Fi, satellite, modems, TV)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electronics-and-communication-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electronics and Communication Engineering): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Electronics and Communication Engineering", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electronics-communication-engineering'), null)
  returning id
)
insert into me_q select 'S2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'S2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Define feedback. Explain the different types of feedback used in communication systems. (5 marks)', 'Feedback is the process of taking a part of the output of a system (amplifier, receiver, control loop) and returning it to the input, where it is combined with the input signal to control the system''s behaviour.
Types:
1. Negative (degenerative) feedback: the returned signal is out of phase with the input and subtracts from it. Gain falls to A/(1 + Aβ) but becomes stable and independent of device changes; bandwidth increases; distortion and noise fall; input and output impedances can be set. Used in RF/IF and audio amplifiers and in automatic gain control (AGC) of receivers, automatic frequency control (AFC) and phase-locked loops (PLL).
2. Positive (regenerative) feedback: the returned signal is in phase and adds to the input, raising the gain; when Aβ = 1 (Barkhausen criterion) the circuit oscillates. Used in oscillators that generate carriers and local-oscillator signals, and in regenerative receivers.
By the way the output is sampled and mixed, negative-feedback amplifiers are voltage-series, voltage-shunt, current-series and current-shunt. In data communication, feedback from the receiver (acknowledgements, ARQ) is also used to request retransmission of corrupted data.', null, '[{"point": "Definition: returning part of the output signal to the input (combined with it) to control the system", "marks": 1}, {"point": "Negative feedback: fed back out of phase, reduces gain but stabilises it, increases bandwidth, reduces distortion and noise - used in amplifiers, AGC", "marks": 1.5}, {"point": "Positive feedback: in phase, increases gain, causes oscillation - used in oscillators (local oscillator, carrier generation)", "marks": 1.5}, {"point": "Topologies: voltage-series, voltage-shunt, current-series, current-shunt (or other examples: AGC, AFC, PLL, ARQ)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electronics-and-communication-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electronics and Communication Engineering): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Electronics and Communication Engineering", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electronics-communication-engineering'), null)
  returning id
)
insert into me_q select 'S3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'S3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'What do you understand by the terms AM and FM? Where do we use them? (5 marks)', 'AM (amplitude modulation): the amplitude of the high-frequency carrier is varied in proportion to the instantaneous amplitude of the message signal, while its frequency and phase stay constant: s(t) = Ac[1 + μ cos ωmt] cos ωct. Its bandwidth is twice the highest message frequency (about 10 kHz for broadcast); it is simple and cheap but sensitive to noise and power-inefficient.
FM (frequency modulation): the frequency of the carrier is varied in proportion to the instantaneous amplitude of the message, while its amplitude stays constant; the rate of variation follows the message frequency. It needs more bandwidth (Carson''s rule B ≈ 2(Δf + fm), about 200 kHz for broadcast FM) but rejects amplitude noise, gives better fidelity and has the capture effect.
Uses: AM - medium-wave and short-wave broadcasting (long range via ground and sky waves), aircraft VHF air-traffic communication, citizens'' band radio. FM - FM radio broadcasting (88-108 MHz), TV sound, two-way radios for police, ambulances and taxis, walkie-talkies, and some telemetry and microwave links.', null, '[{"point": "AM: carrier amplitude varies with the message, frequency constant; bandwidth 2fm", "marks": 1.5}, {"point": "FM: carrier frequency varies with the message amplitude, amplitude constant; wider bandwidth (Carson 2(Δf + fm)), better noise immunity", "marks": 1.5}, {"point": "Uses: AM - MW/SW broadcasting, aircraft VHF voice; FM - FM radio (88-108 MHz), TV sound, two-way/mobile radio, walkie-talkies", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electronics-and-communication-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electronics and Communication Engineering): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Electronics and Communication Engineering", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electronics-communication-engineering'), null)
  returning id
)
insert into me_q select 'S4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'S4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
Due to high altitude and rugged terrain, the people of Lunana gewog have been suffering from poor quality of mobile communication service. Besides the poor quality, some residents of Lunana gewog cannot access mobile service at all; they need to go to a mountain top to receive a mobile signal. The telecom operator has used a terrestrial wireless communication network to provide mobile service to Lunana gewog. Despite repeated requests to the telecom operator, the mobile quality of service has not improved. Therefore, the Gasa Dzongkhag Administration decided to conduct an internal study to find an alternative way to enhance the quality as well as the coverage of the mobile service for Lunana gewog. You are hired as the consultant to carry out this study.

1. Explain the drawbacks of the terrestrial wireless communication network. (10 marks)', 'Drawbacks of a terrestrial wireless (microwave relay plus base station) network in a place like Lunana:
1. Line-of-sight limitation: microwave links and cellular signals need a clear path; high ridges and deep valleys block signals, so many villages lie in radio shadow and people must climb to a mountain top for a signal.
2. Long repeater chains: reaching a remote high-altitude area needs several hop repeaters on mountain tops; each hop adds fading, delay and a point of failure, so quality is poor and outages frequent.
3. Power and access problems: repeater and base-station sites have no grid power and depend on solar/batteries that fail in long cloudy or snowy periods; heavy snow, avalanches and lack of roads make maintenance slow and expensive.
4. Propagation impairments: rain and snow attenuation, multipath fading, ducting and ice on antennas degrade the links.
5. Limited capacity and coverage: a single base station covers a small area in rugged terrain; the backhaul capacity is limited, so data services are poor.
6. Cost: high capital and operating cost per subscriber for a small, scattered population, so the operator has little incentive to improve service; vulnerable to landslides and disasters.', null, '[{"point": "Needs line of sight / chain of microwave repeaters: mountains and deep valleys block signals, causing shadow areas", "marks": 3}, {"point": "Repeater sites on high, remote terrain: hard to build, power (no grid, snow, solar/battery) and maintain; long outages", "marks": 3}, {"point": "Weather/fading (rain, snow, multipath), limited capacity of long relay chains, poor reliability and quality", "marks": 2}, {"point": "High cost per user for a small, scattered population; long repair times; vulnerability to landslides/disasters", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electronics-and-communication-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electronics and Communication Engineering): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Electronics and Communication Engineering", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ece2020-case1', 1, null, null, (select id from public.specialisations where code = 'electronics-communication-engineering'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
Due to high altitude and rugged terrain, the people of Lunana gewog have been suffering from poor quality of mobile communication service. Besides the poor quality, some residents of Lunana gewog cannot access mobile service at all; they need to go to a mountain top to receive a mobile signal. The telecom operator has used a terrestrial wireless communication network to provide mobile service to Lunana gewog. Despite repeated requests to the telecom operator, the mobile quality of service has not improved. Therefore, the Gasa Dzongkhag Administration decided to conduct an internal study to find an alternative way to enhance the quality as well as the coverage of the mobile service for Lunana gewog. You are hired as the consultant to carry out this study.

2. What would be the best alternative technology choice? Give reasons for the choice of this technology. (10 marks)', 'Best alternative: satellite communication used as backhaul for small mobile base stations (small cells) placed in each village or cluster of Lunana - using a VSAT link through a geostationary satellite or, where available, a low-Earth-orbit (LEO) satellite service. (Other well-justified choices, such as an optical-fibre backhaul to new local base stations, are accepted.)
Reasons:
1. A satellite link only needs a clear view of the sky from each village, not a line-of-sight path through mountains, so no chain of mountain-top repeaters is needed.
2. Coverage is independent of terrain and distance; every settlement can be served by its own small cell, so people no longer have to climb for a signal.
3. It is quick to install with small dishes, small cells and solar power systems, and is easy to scale.
4. It carries both voice and data (internet), and remains working when roads and terrestrial links are cut - useful for disaster and GLOF emergency communication.
5. Running cost is predictable, and LEO services now give much lower latency and higher speeds than older GEO VSAT.', null, '[{"point": "Choice: satellite-based backhaul (VSAT/LEO) for small cells/base stations in each village cluster (accept other justified choices, e.g. optical fibre where a route exists)", "marks": 4}, {"point": "Reasons: does not need line of sight across mountains or repeater chains; coverage anywhere with a sky view; quick to deploy; independent of terrain", "marks": 4}, {"point": "Also: scalable, supports voice and data, can use solar power, good for disaster communication", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electronics-and-communication-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electronics and Communication Engineering): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Electronics and Communication Engineering", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ece2020-case1', 2, null, null, (select id from public.specialisations where code = 'electronics-communication-engineering'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
Due to high altitude and rugged terrain, the people of Lunana gewog have been suffering from poor quality of mobile communication service. Besides the poor quality, some residents of Lunana gewog cannot access mobile service at all; they need to go to a mountain top to receive a mobile signal. The telecom operator has used a terrestrial wireless communication network to provide mobile service to Lunana gewog. Despite repeated requests to the telecom operator, the mobile quality of service has not improved. Therefore, the Gasa Dzongkhag Administration decided to conduct an internal study to find an alternative way to enhance the quality as well as the coverage of the mobile service for Lunana gewog. You are hired as the consultant to carry out this study.

3. Explain, with a clear network diagram, how this alternative technology will work. (15 marks)', 'Network diagram (described): mobile phones in the village ↔ small cell/base station (BTS or eNodeB) with antenna on a mast ↔ cell-site router ↔ VSAT terminal (satellite modem, block up-converter, low-noise block down-converter and dish, about 1.2-2.4 m for GEO Ku-band) ↔ satellite (GEO transponder or LEO constellation) ↔ hub/gateway earth station (teleport) of the operator ↔ operator''s core network (MSC/EPC) ↔ PSTN and internet.
How it works:
1. A user''s phone connects over the air to the local small cell, which handles radio access within the village (a few km).
2. The small cell''s voice and data traffic is packed into IP packets and passed to the VSAT modem, which modulates it onto a carrier; the BUC converts it to the uplink frequency (e.g. 14 GHz Ku-band) and the dish transmits it to the satellite.
3. The satellite transponder receives the uplink, changes its frequency to the downlink band (e.g. 11-12 GHz), amplifies it and retransmits it to the gateway earth station.
4. The gateway passes the traffic to the operator''s core network, which routes calls and data to other mobile users, the PSTN or the internet. The return path works the same way in reverse; the hub allocates satellite capacity to each site as needed (TDMA/DAMA), and a network-management system monitors all sites remotely.
5. Each site is powered by solar panels with batteries (and a backup), sized for winter.', null, '[{"point": "Diagram: mobile phones → small cell/BTS (eNodeB) in village → VSAT terminal (modem, BUC, LNB, dish) → satellite → teleport/gateway earth station → operator core network → internet/PSTN", "marks": 6}, {"point": "Uplink/downlink operation: frequency bands (C/Ku/Ka), transponder receives, translates frequency, amplifies and retransmits", "marks": 4}, {"point": "Supporting parts: power (solar + battery), network management, bandwidth allocation (TDMA/DAMA), local coverage planning", "marks": 3}, {"point": "Clear explanation of call/data flow both ways", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electronics-and-communication-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electronics and Communication Engineering): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Electronics and Communication Engineering", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ece2020-case1', 3, null, null, (select id from public.specialisations where code = 'electronics-communication-engineering'), null)
  returning id
)
insert into me_q select 'C1Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C1Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
Due to high altitude and rugged terrain, the people of Lunana gewog have been suffering from poor quality of mobile communication service. Besides the poor quality, some residents of Lunana gewog cannot access mobile service at all; they need to go to a mountain top to receive a mobile signal. The telecom operator has used a terrestrial wireless communication network to provide mobile service to Lunana gewog. Despite repeated requests to the telecom operator, the mobile quality of service has not improved. Therefore, the Gasa Dzongkhag Administration decided to conduct an internal study to find an alternative way to enhance the quality as well as the coverage of the mobile service for Lunana gewog. You are hired as the consultant to carry out this study.

4. Explain the advantages and disadvantages of your choice of technology. (15 marks)', 'Advantages:
1. Coverage anywhere with a view of the sky - not limited by mountains, valleys or distance; every village can have its own cell.
2. Fast deployment with small equipment that can be carried in; no long repeater chains or mountain-top sites to maintain.
3. Supports voice, SMS and broadband data; capacity can be increased by leasing more bandwidth.
4. Reliable in emergencies (floods, GLOFs, landslides) because it does not depend on terrestrial links.
5. Remote monitoring and management of all sites; fewer field visits.
Disadvantages:
1. Latency: a geostationary hop adds about 250 ms one way (about 0.5 s round trip), causing echo and delay in voice calls (LEO services reduce this to tens of ms).
2. Rain and snow fade at Ku/Ka-band frequencies, and snow on dishes, can interrupt the link.
3. Recurring cost of satellite capacity (per Mbit/s) is high; the capacity shared by many users is limited.
4. Sites still need reliable power (solar and batteries) in a harsh climate.
5. Dish alignment and equipment need trained staff; dependence on foreign satellite operators and their licensing.', null, '[{"point": "Advantages: coverage regardless of terrain, quick deployment, scalable, voice + data, reliable in disasters, few sites to maintain", "marks": 7}, {"point": "Disadvantages: propagation delay (GEO ≈ 250 ms one way, echo), rain/snow fade at Ku/Ka band, recurring satellite bandwidth cost, limited capacity, power needs, dish alignment/snow, dependence on foreign satellite operators", "marks": 8}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electronics-and-communication-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electronics and Communication Engineering): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Electronics and Communication Engineering", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ece2020-case1', 4, null, null, (select id from public.specialisations where code = 'electronics-communication-engineering'), null)
  returning id
)
insert into me_q select 'C1Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C1Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C1Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
For your final examination, you are required to make a presentation on communication systems. Explain in detail the following communication systems, with clear network diagrams.

1. Radar communication system. (10 marks)', 'Radar (radio detection and ranging) transmits short pulses of microwave energy and detects the echoes reflected from targets. Range R = c t/2, where t is the echo''s round-trip time; bearing comes from the antenna direction; velocity from the Doppler shift.
Block diagram: timer/synchroniser → pulse modulator → high-power transmitter (magnetron, klystron or solid-state) → duplexer (switches the single antenna between transmit and receive) → directional antenna (rotating dish or phased array). Echo → antenna → duplexer → receiver (low-noise amplifier, mixer with local oscillator, IF amplifier, detector) → signal processor (filtering, moving-target indication, Doppler processing) → display (PPI screen) or computer.
Key parameters: pulse repetition frequency (sets the maximum unambiguous range c/2PRF), pulse width (range resolution), peak power and antenna gain; radar range equation Rmax = [Pt G Ae σ/((4π)² Smin)]^¼.
Applications: air traffic control at airports, weather radar, ship navigation, speed guns, defence and surveillance, and automotive collision-avoidance radar.', null, '[{"point": "Principle: transmit RF pulses, receive echoes; range R = c t/2; Doppler for velocity", "marks": 3}, {"point": "Block diagram: pulse modulator, transmitter (magnetron/klystron), duplexer, antenna, receiver (LNA, mixer, IF), signal processor, display", "marks": 4}, {"point": "Parameters/applications: PRF, radar range equation (R ∝ (Pt G Ae σ)^¼), air traffic control, weather, speed guns, defence", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electronics-and-communication-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electronics and Communication Engineering): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Electronics and Communication Engineering", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ece2020-case2', 1, null, null, (select id from public.specialisations where code = 'electronics-communication-engineering'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
For your final examination, you are required to make a presentation on communication systems. Explain in detail the following communication systems, with clear network diagrams.

2. Optical communication system. (10 marks)', 'An optical communication system carries information as light, usually through glass optical fibre. Light stays in the fibre core by total internal reflection because the core has a slightly higher refractive index than the cladding.
Block diagram: information source → electrical-to-optical transmitter (driver/modulator and a light source - LED or laser diode) → optical fibre link (connectors, splices, optical amplifiers such as EDFAs or regenerators for long distances, WDM multiplexers to carry many wavelengths) → optical receiver (PIN or avalanche photodiode converts light to current) → amplifier, filter and decision circuit → destination.
Fibre types: single-mode (long distance, laser, 1310/1550 nm low-loss windows, about 0.2 dB/km at 1550 nm) and multimode (short links, LED/VCSEL).
Advantages: very large bandwidth, low attenuation and long repeater spacing, immunity to electromagnetic interference and lightning, security, small size and weight, no crosstalk. Disadvantages: fragile, needs special splicing tools and skills, cost of termination. Applications: national and international backbones, OPGW on power lines, FTTH broadband, mobile backhaul, data centres.', null, '[{"point": "Principle: information carried by light in optical fibre by total internal reflection", "marks": 2}, {"point": "Block diagram: electrical input → modulator/driver → light source (LED/laser) → fibre (splices, connectors, amplifiers/repeaters) → photodetector (PIN/APD) → amplifier/decision → output", "marks": 4}, {"point": "Fibre types (single-mode/multimode), windows 1310/1550 nm, advantages (huge bandwidth, low loss, EMI immunity, security, light) and disadvantages/applications (backbone, FTTH, OPGW)", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electronics-and-communication-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electronics and Communication Engineering): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Electronics and Communication Engineering", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ece2020-case2', 2, null, null, (select id from public.specialisations where code = 'electronics-communication-engineering'), null)
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
For your final examination, you are required to make a presentation on communication systems. Explain in detail the following communication systems, with clear network diagrams.

3. Radio communication system. (10 marks)', 'A radio communication system sends information through free space using modulated electromagnetic waves (radio frequencies, roughly 3 kHz-300 GHz).
Transmitter: microphone/information source → audio amplifier → modulator (AM, FM or digital) acting on a carrier from a crystal oscillator → RF power amplifier → transmitting antenna.
Channel: the wave travels as a ground wave (LF/MF), sky wave reflected by the ionosphere (HF, long distance), or space/line-of-sight wave (VHF and above), subject to attenuation, fading and noise.
Receiver (superheterodyne): receiving antenna → RF amplifier (tuned, improves sensitivity and image rejection) → mixer with local oscillator → intermediate frequency (e.g. 455 kHz AM, 10.7 MHz FM) → IF amplifiers (most of the gain and selectivity) → detector/demodulator → audio amplifier → loudspeaker; AGC keeps the output level steady.
Applications: AM/FM broadcasting, two-way radios (police, emergency services), aviation and marine radio, amateur radio, mobile and satellite systems.', null, '[{"point": "Principle: information sent by modulated electromagnetic waves through free space", "marks": 2}, {"point": "Block diagram: transmitter (source, modulator, oscillator, RF amplifier, antenna) and superheterodyne receiver (RF amp, mixer, LO, IF amp, detector, audio amp)", "marks": 5}, {"point": "Propagation (ground, sky, space/LOS waves), frequency bands, applications", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electronics-and-communication-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electronics and Communication Engineering): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Electronics and Communication Engineering", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ece2020-case2', 3, null, null, (select id from public.specialisations where code = 'electronics-communication-engineering'), null)
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
For your final examination, you are required to make a presentation on communication systems. Explain in detail the following communication systems, with clear network diagrams.

4. Duplex communication system. (10 marks)', 'A duplex communication system allows both parties to send and receive information, unlike a simplex system (one direction only, e.g. broadcast radio or TV).
1. Half duplex: communication in both directions, but only one direction at a time; users take turns, e.g. walkie-talkies and push-to-talk radios. Diagram: station A ⇄ station B over one channel, with a press-to-talk switch at each end.
2. Full duplex: both parties transmit and receive at the same time, e.g. telephone, mobile phones, Ethernet. Diagram: station A → channel 1 → station B, and station B → channel 2 → station A.
Ways to achieve full duplex: frequency-division duplex (FDD - separate uplink and downlink frequencies, with a duplexer filter so one antenna is shared, as in GSM and many 4G networks); time-division duplex (TDD - the same frequency in rapidly alternating time slots, as in many 5G and Wi-Fi systems); separate wire pairs or fibres for each direction; or echo cancellation on a single pair (DSL, 1000BASE-T).
Full duplex gives faster, natural conversation and higher throughput but needs more bandwidth or more complex equipment.', null, '[{"point": "Definition: both ends can transmit and receive; contrast with simplex", "marks": 2}, {"point": "Half duplex: both directions but one at a time (walkie-talkie, push-to-talk); full duplex: both directions simultaneously (telephone)", "marks": 4}, {"point": "How full duplex is achieved: FDD (separate frequencies + duplexer), TDD (time slots), separate pairs/fibres, echo cancellation; diagram", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electronics-and-communication-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electronics and Communication Engineering): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Electronics and Communication Engineering", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ece2020-case2', 4, null, null, (select id from public.specialisations where code = 'electronics-communication-engineering'), null)
  returning id
)
insert into me_q select 'C2Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C2Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
For your final examination, you are required to make a presentation on communication systems. Explain in detail the following communication systems, with clear network diagrams.

5. Digital communication system. (10 marks)', 'A digital communication system sends information as a sequence of discrete symbols (bits).
Block diagram: information source → formatter (for analogue signals: sampling at least at the Nyquist rate 2fm, quantising and encoding - PCM) → source encoder (compression, removes redundancy) → channel encoder (adds error-control bits, e.g. Hamming, convolutional or LDPC codes) → (encryption, multiplexing) → digital modulator (ASK, FSK, PSK, QAM, OFDM) → channel (cable, fibre or radio, adding noise and interference) → demodulator (with synchronisation and decision) → channel decoder (detects and corrects errors) → source decoder (decompression) → D/A conversion → destination.
Advantages: greater immunity to noise; signals can be regenerated without accumulating noise at repeaters; error detection and correction; easy encryption for security; easy multiplexing (TDM) of voice, data and video; uses cheap, reliable digital ICs; can be processed and stored by computers.
Disadvantages: needs more bandwidth than the analogue signal (unless compressed), needs accurate synchronisation, and has quantisation noise.
Applications: mobile networks, Wi-Fi, digital TV, satellite, optical-fibre networks, the internet.', null, '[{"point": "Block diagram: source → formatting/sampling and quantising (A/D) → source encoder → channel encoder → digital modulator → channel → demodulator → channel decoder → source decoder → D/A → destination", "marks": 5}, {"point": "Function of each block (sampling at ≥ 2fm, PCM, compression, error-control coding, ASK/FSK/PSK/QAM)", "marks": 3}, {"point": "Advantages (noise immunity, regeneration, error correction, encryption, multiplexing) and disadvantages (bandwidth, synchronisation)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electronics-and-communication-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electronics and Communication Engineering): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Electronics and Communication Engineering", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ece2020-case2', 5, null, null, (select id from public.specialisations where code = 'electronics-communication-engineering'), null)
  returning id
)
insert into me_q select 'C2Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C2Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which multiple-access technique lets all users transmit at the same time over the whole bandwidth, each with its own spreading code?', null, 'CDMA separates users by unique spreading codes, not by frequency or time slot.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electronics-and-communication-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electronics and Communication Engineering): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electronics-communication-engineering'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'SDMA', false, 1), ('B', 'TDMA', false, 2), ('C', 'FDMA', false, 3), ('D', 'CDMA', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The one-way propagation delay of a signal from an Earth station via a geostationary satellite to another Earth station is about', null, 'Up and down ≈ 2 × 36,000 km at 3 × 10⁸ m/s ≈ 0.24-0.28 s, i.e. about 250 ms.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electronics-and-communication-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electronics and Communication Engineering): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electronics-communication-engineering'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '250 ms', true, 1), ('B', '2.5 s', false, 2), ('C', '25 ms', false, 3), ('D', '1 s', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In binary phase shift keying (BPSK), the bits 1 and 0 are represented by', null, 'BPSK sends the carrier with phase 0° or 180°.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electronics-and-communication-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electronics and Communication Engineering): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electronics-communication-engineering'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'two carrier phases 90° apart', false, 1), ('B', 'two carrier phases 180° apart', true, 2), ('C', 'two carrier frequencies', false, 3), ('D', 'two carrier amplitudes', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The sensitivity of a radio receiver is its ability to', null, 'Sensitivity = ability to receive weak signals (selectivity, fidelity and image rejection are other properties).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electronics-and-communication-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electronics and Communication Engineering): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electronics-communication-engineering'), null)
  returning id
)
insert into me_q select 'N4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'reproduce the modulating signal faithfully', false, 1), ('B', 'reject the image frequency', false, 2), ('C', 'amplify and receive weak signals', true, 3), ('D', 'reject signals on adjacent channels', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In FM broadcasting, pre-emphasis at the transmitter', null, 'FM output noise rises with frequency, so high audio frequencies are boosted before modulation (de-emphasis restores them at the receiver).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electronics-and-communication-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electronics and Communication Engineering): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electronics-communication-engineering'), null)
  returning id
)
insert into me_q select 'N5', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'boosts the lower modulating frequencies before modulation', false, 1), ('B', 'removes the carrier', false, 2), ('C', 'reduces the channel bandwidth', false, 3), ('D', 'boosts the higher modulating frequencies before modulation', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Using the 4/3-Earth radio horizon d ≈ 4.12√h km (h in metres), the radio horizon of an antenna mounted 100 m high is about', null, 'd ≈ 4.12 × √100 = 41.2 km.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electronics-and-communication-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electronics and Communication Engineering): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electronics-communication-engineering'), null)
  returning id
)
insert into me_q select 'N6', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '130 km', false, 1), ('B', '41 km', true, 2), ('C', '13 km', false, 3), ('D', '412 km', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N6';
commit;
