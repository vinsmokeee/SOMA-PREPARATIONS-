-- ME Paper III (Technical, Electronics and Communication Engineering): BCSE 2015, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'electronics-and-communication-engineering', 'Electronics and Communication Engineering' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'electronics-communication-engineering') is null then raise exception 'unknown specialisation electronics-communication-engineering'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A voltage will influence current only if the circuit is', null, 'Current flows only around a closed (complete) circuit.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electronics-and-communication-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electronics and Communication Engineering): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Electronics and Communication Engineering", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electronics-communication-engineering'), null)
  returning id
)
insert into me_q select 'M2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'insulated', false, 1), ('B', 'closed', true, 2), ('C', 'open', false, 3), ('D', 'of very high resistance', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The poles of the impedance Z(s) of the network shown in the figure (R in series with L, the branch in parallel with C) will be real and coincident if', null, 'Z(s) = (R + sL)/(s²LC + sRC + 1); real equal poles when (RC)² = 4LC, i.e. R = 2√(L/C).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electronics-and-communication-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electronics and Communication Engineering): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Electronics and Communication Engineering", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electronics-communication-engineering'), '/papers/me/tech3-ece-2015-network.png')
  returning id
)
insert into me_q select 'M4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'R = (1/2)√(L/C)', false, 1), ('B', 'R = 2√(L/C)', true, 2), ('C', 'R = 2√(C/L)', false, 3), ('D', 'R = 4√(L/C)', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In practical applications, battery voltage', null, 'The internal resistance causes a larger voltage drop as load current rises, so terminal voltage falls.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electronics-and-communication-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electronics and Communication Engineering): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Electronics and Communication Engineering", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electronics-communication-engineering'), null)
  returning id
)
insert into me_q select 'M7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'is lowered as the load increases', true, 1), ('B', 'will be reduced to zero as power is drawn', false, 2), ('C', 'may be stored indefinitely', false, 3), ('D', 'is restored as soon as the load is disconnected', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In a series RLC circuit with the output taken across C, the poles of the transfer function are located at -α ± jβ. The frequency of maximum response is given by', null, 'ωn² = α² + β², ζωn = α; peak at ωr = √(ωn² − 2α²) = √(β² − α²).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electronics-and-communication-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electronics and Communication Engineering): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Electronics and Communication Engineering", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electronics-communication-engineering'), null)
  returning id
)
insert into me_q select 'M8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '√(αβ)', false, 1), ('B', '√(α² − β²)', false, 2), ('C', '√(β² − α²)', true, 3), ('D', '√(β² + α²)', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In a double-tuned circuit consisting of two magnetically coupled, identical high-Q tuned circuits, at the resonance frequency of either circuit the amplitude response has', null, 'Under- or critically coupled: a single peak at resonance; over-coupled: two peaks with a dip at resonance.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electronics-and-communication-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electronics and Communication Engineering): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Electronics and Communication Engineering", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electronics-communication-engineering'), null)
  returning id
)
insert into me_q select 'M9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'a peak, always', false, 1), ('B', 'neither a peak nor a dip', false, 2), ('C', 'either a peak or a dip', true, 3), ('D', 'a dip, always', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'An NPN transistor is not suitable as a good analog switch because', null, 'A BJT switch is not bilateral and leaves an offset (saturation) voltage V_CE when on.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electronics-and-communication-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electronics and Communication Engineering): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Electronics and Communication Engineering", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electronics-communication-engineering'), null)
  returning id
)
insert into me_q select 'M12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M12' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'the device is asymmetrical, with an offset voltage V_CE(off)', true, 1), ('B', 'it has a well-defined transition frequency f_T', false, 2), ('C', 'the device has a very high input impedance', false, 3), ('D', 'its I_C − V_CE characteristic curve passes directly through the origin', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A notch filter is a', null, 'A notch filter rejects a narrow band of frequencies.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electronics-and-communication-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electronics and Communication Engineering): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Electronics and Communication Engineering", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electronics-communication-engineering'), null)
  returning id
)
insert into me_q select 'M14', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M14' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'wide band-pass filter', false, 1), ('B', 'narrow band-reject filter', true, 2), ('C', 'narrow band-pass filter', false, 3), ('D', 'wide band-reject filter', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'For which of the following flip-flops is the output clearly defined for all combinations of its two inputs?', null, 'J-K defines all four input combinations (11 toggles); S = R = 1 is invalid for an R-S flip-flop.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electronics-and-communication-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electronics and Communication Engineering): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Electronics and Communication Engineering", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electronics-communication-engineering'), null)
  returning id
)
insert into me_q select 'M15', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M15' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'R-S flip-flop', false, 1), ('B', 'None of these', false, 2), ('C', 'J-K flip-flop', true, 3), ('D', 'D-type flip-flop', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The circuit shown in the figure represents a', null, 'Vo = Vi[2/(1 + sR2C) − 1] = Vi(1 − sR2C)/(1 + sR2C): an all-pass (phase-shift) circuit, gain 1 at all frequencies.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electronics-and-communication-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electronics and Communication Engineering): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Electronics and Communication Engineering", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electronics-communication-engineering'), '/papers/me/tech3-ece-2015-filter.png')
  returning id
)
insert into me_q select 'M16', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M16' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'none of the above', true, 1), ('B', 'band-pass filter', false, 2), ('C', 'high-pass filter', false, 3), ('D', 'low-pass filter', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The polarisation P of a dielectric material is given by', null, 'P = ε0 χe E = ε0(εr − 1)E.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electronics-and-communication-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electronics and Communication Engineering): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Electronics and Communication Engineering", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electronics-communication-engineering'), null)
  returning id
)
insert into me_q select 'M17', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M17' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'P = (εr − 1) E', false, 1), ('B', 'P = εr E', false, 2), ('C', 'P = ε0 (εr − 1) E', true, 3), ('D', 'P = (εr − 1) ε0', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In a travelling electromagnetic wave, the E and H vector fields are', null, 'In a TEM wave E ⊥ H, both perpendicular to the direction of travel.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electronics-and-communication-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electronics and Communication Engineering): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Electronics and Communication Engineering", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electronics-communication-engineering'), null)
  returning id
)
insert into me_q select 'M18', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M18' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'such that E is in the direction of wave travel', false, 1), ('B', 'such that H is in the direction of wave travel', false, 2), ('C', 'parallel in space', false, 3), ('D', 'perpendicular in space', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A plane electromagnetic wave is incident normally on a good conductor. If the frequency of the wave increases four times, the skin depth will', null, 'δ = 1/√(πfμσ) ∝ 1/√f; 4f halves δ.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electronics-and-communication-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electronics and Communication Engineering): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Electronics and Communication Engineering", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electronics-communication-engineering'), null)
  returning id
)
insert into me_q select 'M19', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M19' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'decrease by a factor of 4', false, 1), ('B', 'increase by a factor of 2', false, 2), ('C', 'remain the same', false, 3), ('D', 'decrease by a factor of 2', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The electric field intensity at a distance R from an infinitely long line charge of density ρL is', null, 'Gauss''s law: E = ρL/(2πεR).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electronics-and-communication-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electronics and Communication Engineering): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Electronics and Communication Engineering", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electronics-communication-engineering'), null)
  returning id
)
insert into me_q select 'M20', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M20' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '2ρL/(4πεR)', false, 1), ('B', 'ρL/(2πεR)', true, 2), ('C', '2ρL/(πεR)', false, 3), ('D', 'ρL/(4πεR)', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M20';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The characteristic impedance Z0 of a transmission line in terms of its open-circuit (Zoc) and short-circuit (Zsc) impedances is', null, 'Z0 = √(Zoc × Zsc).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electronics-and-communication-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electronics and Communication Engineering): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Electronics and Communication Engineering", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electronics-communication-engineering'), null)
  returning id
)
insert into me_q select 'M21', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M21' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '√Zsc/Zoc', false, 1), ('B', '√Zoc/Zsc', false, 2), ('C', '√(Zsc · Zoc)', true, 3), ('D', 'Zsc · Zoc', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'DMSP stands for', null, 'DMSP is the Distributed Mail System Protocol (used by PCMAIL).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electronics-and-communication-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electronics and Communication Engineering): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Electronics and Communication Engineering", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electronics-communication-engineering'), null)
  returning id
)
insert into me_q select 'M22', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M22' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Distributed Mail System Protocol', true, 1), ('B', 'Distributed Mail System Pool', false, 2), ('C', 'Distributed Message System Protocol', false, 3), ('D', 'Distributed Message System Pool', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M22';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which layer is not present in the TCP/IP model?', null, 'TCP/IP has no separate presentation layer (it is part of the application layer).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electronics-and-communication-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electronics and Communication Engineering): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Electronics and Communication Engineering", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electronics-communication-engineering'), null)
  returning id
)
insert into me_q select 'M23', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M23' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Transport layer', false, 1), ('B', 'Presentation layer', true, 2), ('C', 'Internet layer', false, 3), ('D', 'Application layer', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M23';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In the TCP protocol header, the ''checksum'' field is of', null, 'The TCP checksum field is 16 bits.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electronics-and-communication-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electronics and Communication Engineering): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Electronics and Communication Engineering", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electronics-communication-engineering'), null)
  returning id
)
insert into me_q select 'M24', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M24' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '16 bits', true, 1), ('B', '8 bits', false, 2), ('C', '64 bits', false, 3), ('D', '32 bits', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M24';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The main function of a browser is to', null, 'A browser interprets (renders) HTML pages.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electronics-and-communication-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electronics and Communication Engineering): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Electronics and Communication Engineering", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electronics-communication-engineering'), null)
  returning id
)
insert into me_q select 'M25', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M25' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'compile HTML', false, 1), ('B', 'de-compile HTML', false, 2), ('C', 'interpret CGI programs', false, 3), ('D', 'interpret HTML', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M25';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'CMOS logic is probably the best all-round circuitry because of its', null, 'CMOS combines very low power consumption with high noise immunity.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electronics-and-communication-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electronics and Communication Engineering): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Electronics and Communication Engineering", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electronics-communication-engineering'), null)
  returning id
)
insert into me_q select 'M28', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M28' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'low power consumption and very high noise immunity', true, 1), ('B', 'packing density', false, 2), ('C', 'low power consumption', false, 3), ('D', 'very high noise immunity', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M28';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A digital logic device used as a buffer should have what input/output characteristics?', null, 'A buffer should not load its source (high Zin) and should drive loads well (low Zout).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electronics-and-communication-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electronics and Communication Engineering): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Electronics and Communication Engineering", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electronics-communication-engineering'), null)
  returning id
)
insert into me_q select 'M29', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M29' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Low input impedance and low output impedance', false, 1), ('B', 'High input impedance and low output impedance', true, 2), ('C', 'Low input impedance and high output impedance', false, 3), ('D', 'High input impedance and high output impedance', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M29';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer both parts.

a) What are the advantages of a digital system over an electromechanical system? (2.5 marks)', 'a) A digital system has no moving contacts, so there is no mechanical wear, arcing or contact bounce, and it is more reliable and needs less maintenance. It works much faster, is accurate and repeatable, and is immune to small noise because only two levels are used. It is programmable, so functions can be changed in software; it is smaller, lighter and uses less power; data can be stored, processed, displayed and transmitted easily, and the system can diagnose its own faults.', null, '[{"point": "Any five: no moving parts/wear, higher speed, accuracy and repeatability, programmable/flexible, smaller, lower power, easy storage/processing, noise immunity, self-diagnosis", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electronics-and-communication-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electronics and Communication Engineering): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Electronics and Communication Engineering", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ece2015-s1', 1, null, null, (select id from public.specialisations where code = 'electronics-communication-engineering'), null)
  returning id
)
insert into me_q select 'S1a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'S1a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S1a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer both parts.

b) Compare a Local Area Network (LAN) and a Wide Area Network (WAN). (2.5 marks)', 'b) LAN: covers a small area such as a building or campus; high data rates (100 Mbit/s-10 Gbit/s), low delay and error rate; owned and managed by one organisation; cheap equipment (Ethernet switches, Wi-Fi). WAN: covers a large geographic area (between towns or countries); joins many LANs through leased lines, fibre, microwave or satellite links from carriers; lower speed per user, higher delay and error rate, higher cost and more complex management; the Internet is the largest WAN.', null, '[{"point": "LAN: small area (building/campus), high speed, low error, privately owned, cheap (Ethernet/Wi-Fi); WAN: large geographic area (cities/countries), lower speed, higher delay/errors, leased/public links, costlier (e.g. Internet, MPLS)", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electronics-and-communication-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electronics and Communication Engineering): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Electronics and Communication Engineering", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ece2015-s1', 2, null, null, (select id from public.specialisations where code = 'electronics-communication-engineering'), null)
  returning id
)
insert into me_q select 'S1b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'S1b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S1b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'With a neat block diagram, explain the data communication model. (5 marks)', 'Block diagram (described): Source → Transmitter → Transmission system → Receiver → Destination.
1. Source: the device that generates the data to be sent (e.g. a computer or telephone).
2. Transmitter: converts and encodes the data into signals suitable for the medium (e.g. a modem or network interface card does line coding/modulation).
3. Transmission system: the medium or network carrying the signal - twisted pair, coaxial cable, optical fibre or radio - where noise and attenuation act on it.
4. Receiver: accepts the signal from the medium and converts it back into data the destination can use (demodulation, decoding, error checking).
5. Destination: the device that takes the incoming data (e.g. a server).
Example: a user''s PC → modem → telephone/fibre line → modem → remote server. Protocols agreed by both ends govern the exchange (what, how and when data is sent).', null, '[{"point": "Block diagram: source → transmitter → transmission system (medium) → receiver → destination", "marks": 2}, {"point": "Function of each block (source generates data; transmitter converts/encodes to signal; medium carries it; receiver converts back; destination uses it)", "marks": 2}, {"point": "Example (e.g. PC - modem - telephone/fibre line - modem - server) and mention of noise/protocol", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electronics-and-communication-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electronics and Communication Engineering): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Electronics and Communication Engineering", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electronics-communication-engineering'), null)
  returning id
)
insert into me_q select 'S2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'S2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'What is meant by TDMA? How does it work? (5 marks)', 'TDMA (Time Division Multiple Access) is a channel access method in which several users share the same radio carrier frequency by transmitting in different time slots, one after the other.
How it works: time on the carrier is divided into repeating frames, and each frame into a fixed number of time slots. Each user is given one (or more) slots and transmits its data in short bursts only during its slot, buffering data between bursts; it then stays silent while others use the channel. Each burst carries synchronisation/training bits and is separated from the next by guard times so that bursts from users at different distances do not overlap. The base station keeps all users synchronised (timing advance in GSM).
Example: GSM uses TDMA with 8 time slots per 200 kHz carrier (combined with FDMA across carriers). Features: digital transmission only; the mobile transmits only part of the time, saving battery and allowing hand-off measurements between slots; but it needs precise synchronisation and has overhead for guard times and sync bits.', null, '[{"point": "TDMA = Time Division Multiple Access: users share the same carrier frequency by using different time slots", "marks": 1.5}, {"point": "Working: time divided into frames, each frame into slots; each user transmits bursts in its own slot; guard times and synchronisation/preamble bits", "marks": 2.5}, {"point": "Example and features: GSM (8 slots per 200 kHz carrier), digital only, discontinuous transmission saves battery, needs tight synchronisation", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electronics-and-communication-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electronics and Communication Engineering): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Electronics and Communication Engineering", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electronics-communication-engineering'), null)
  returning id
)
insert into me_q select 'S3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'S3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer both parts.

a) What are the advantages and disadvantages of negative feedback in an amplifier? (2.5 marks)', 'a) Negative feedback returns part of the output in opposition to the input. Advantages: the gain becomes stable and almost independent of transistor parameters and temperature; bandwidth increases; non-linear distortion and noise generated inside the loop fall; input and output impedances can be set (e.g. voltage-series feedback raises input and lowers output impedance). Disadvantages: the overall gain falls by the factor (1 + Aβ), so more stages are needed; with too much phase shift the feedback can become positive and cause oscillation.', null, '[{"point": "Advantages: stable gain, wider bandwidth, less distortion and noise, controlled input/output impedance; disadvantage: reduced gain (needs more stages), possible instability/oscillation", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electronics-and-communication-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electronics and Communication Engineering): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Electronics and Communication Engineering", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ece2015-s4', 1, null, null, (select id from public.specialisations where code = 'electronics-communication-engineering'), null)
  returning id
)
insert into me_q select 'S4a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'S4a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S4a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S4a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S4a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer both parts.

b) What do you mean by integrated circuits? What are the advantages of ICs compared with standard printed circuits? (2.5 marks)', 'b) An integrated circuit (IC) is a complete electronic circuit - transistors, diodes, resistors and small capacitors with their interconnections - fabricated together on a single small chip of semiconductor (silicon). Compared with a circuit built from discrete components on a printed circuit board, ICs are far smaller and lighter, cheaper when made in large numbers, more reliable (few soldered joints), use less power, work at higher speed (short interconnections) and have well-matched components; the drawbacks are limited power handling and that large inductors and capacitors cannot be integrated.', null, '[{"point": "IC: complete circuit (transistors, resistors, capacitors) fabricated on one semiconductor chip; advantages over discrete PCB circuits: small size and weight, low cost in volume, higher reliability (fewer joints), lower power, higher speed, better matching", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electronics-and-communication-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electronics and Communication Engineering): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Electronics and Communication Engineering", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ece2015-s4', 2, null, null, (select id from public.specialisations where code = 'electronics-communication-engineering'), null)
  returning id
)
insert into me_q select 'S4b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'S4b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S4b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S4b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S4b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE 1
The Royal Government is planning to introduce a people counting system at the Phuentsholing gate to monitor the number of people leaving and entering Bhutan. Your team has been selected to design this people counting system.

1. What type of system will be deployed for this project? Explain in detail. (15 marks)', 'Proposed system: an automated, bidirectional people counting system using overhead 3D (stereo) or time-of-flight sensors with built-in video analytics, installed above every pedestrian lane of the gate, linked over a network to a central server and integrated with the immigration ID/permit scanners and lane turnstiles.
Components: (1) one overhead counting sensor per lane (stereo/ToF camera pointing down, so people are seen from above and not hidden behind each other; works in poor light); (2) an edge processor in or near each sensor that detects heads/shoulders, tracks each person across the field of view and counts a crossing of a virtual line in the ''into Bhutan'' or ''out of Bhutan'' direction; (3) lane barriers or turnstiles to channel people one at a time, and ID/permit readers at the immigration counters so counts can be matched with records; (4) a local server and database storing counts with time stamps per lane; (5) a dashboard for the gate office and secure link to the department headquarters; (6) UPS and backup power, and weather-proof housings.
Operation: each sensor counts entries and exits separately, ignoring people who turn back and avoiding double counts through tracking; children and groups are separated by height and shape; counts are sent every few seconds to the server, which gives totals per hour/day, peaks and the net number of people in the country through this gate. Accuracy of 95-98% is typical for overhead 3D counters; it is checked against manual counts and immigration records. Faces are not stored (overhead view), which helps privacy; data is protected and kept only as long as needed.', null, '[{"point": "Names a suitable system: e.g. automated bidirectional people counting with overhead stereo/3D (or AI video) sensors at controlled lanes, integrated with gate/ID checking", "marks": 4}, {"point": "Components: sensors/cameras above each lane, edge processors running detection-tracking-line-crossing algorithms, turnstiles/lane barriers, local server/database, dashboard", "marks": 5}, {"point": "How it counts: direction of travel (in/out), tracking to avoid double counts, time stamps, accuracy target, peaks handled; integration with immigration records/ID scanners", "marks": 4}, {"point": "Power backup, environment (rain, crowds, lighting), privacy/data protection", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electronics-and-communication-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electronics and Communication Engineering): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Electronics and Communication Engineering", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ece2015-case1', 1, null, null, (select id from public.specialisations where code = 'electronics-communication-engineering'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE 1
The Royal Government is planning to introduce a people counting system at the Phuentsholing gate to monitor the number of people leaving and entering Bhutan. Your team has been selected to design this people counting system.

2. Explain why you have chosen this system. (10 marks)', 'Reasons: (1) Accuracy - an overhead 3D view separates people walking close together, so it is much more accurate in crowds than infrared beam counters (which miss people walking side by side and cannot tell direction reliably) or manual tally counters. (2) Direction - it counts entries and exits separately, which is the purpose of the project. (3) Real-time, automatic, 24-hour operation with little staff time; the data supports planning of immigration staffing, security monitoring, trade and tourism statistics, and emergency or pandemic control. (4) Integration - outputs can be linked with ID/permit scanners and the national network, and the system can be expanded to other gates. (5) Reliability - no moving parts, works in low light, needs little maintenance. (6) Privacy and cost - it counts without identifying faces, unlike face recognition, and is cheaper than RFID tags or ticketing for every traveller.', null, '[{"point": "Accuracy in crowds: overhead/3D view avoids occlusion, counts direction, better than IR beam/manual counting", "marks": 3}, {"point": "Real time, automatic, 24 h, low staff cost; data for planning, security, pandemic/emergency control", "marks": 3}, {"point": "Scalable and integrable with immigration/ID systems and network; low maintenance, works in poor light/weather", "marks": 2}, {"point": "Privacy and cost-effectiveness compared with alternatives (face recognition, RFID/ticketing, manual tally)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electronics-and-communication-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electronics and Communication Engineering): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Electronics and Communication Engineering", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ece2015-case1', 2, null, null, (select id from public.specialisations where code = 'electronics-communication-engineering'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE 1
The Royal Government is planning to introduce a people counting system at the Phuentsholing gate to monitor the number of people leaving and entering Bhutan. Your team has been selected to design this people counting system.

3. Give the details of the network configuration and explain how it works. (25 marks)', 'Configuration (described diagram):
- Edge layer: one overhead counting sensor per lane (say 6 lanes in, 6 out), each with an IP address, powered and connected by a Cat6 cable to a Power-over-Ethernet (PoE) switch in the gate equipment room (star topology, cable runs under 100 m; fibre if longer). Turnstiles and ID scanners connect to the same switch on a separate VLAN.
- Local layer: the PoE switch connects to a local server (count database and dashboard service), a network video recorder if verification video is kept, a firewall/router and a UPS. Gate staff PCs show a live dashboard over the LAN.
- Wide-area layer: the router links over an optical-fibre leased line (with a 4G/LTE router as backup) through a secure VPN to the department''s data centre in Thimphu, where a central server stores data from all gates and serves reports to authorised users.
How it works: each sensor detects and tracks people and generates a record (lane, direction, time stamp, count) for every crossing. Records are pushed every few seconds to the local server by a light protocol such as MQTT or HTTPS/REST, and time is synchronised by NTP so counts from all lanes line up. The local server totals entries, exits and net flow per lane, hour and day, shows them on the dashboard and raises alerts (e.g. unusual crowding or a sensor offline, monitored by SNMP/heartbeat). The data is replicated to the central server over the VPN; if the WAN link fails, the local server buffers data and sends it when the link returns. Reports are compared with immigration records to check accuracy.
Reliability and security: UPS and generator backup; redundant WAN links; sensors on a separate VLAN with no Internet access; firewall rules, VPN encryption, strong passwords and role-based access; regular backups and firmware updates; personal data minimised (counts only).', null, '[{"point": "Topology/diagram: sensors per lane → PoE switch (star) in gate building → local server/NVR and firewall/router → WAN link (fibre/leased line, 4G backup) to central data centre; dashboard clients", "marks": 8}, {"point": "Addressing/protocols: IP addressing/VLAN for sensors, TCP/IP, HTTPS/MQTT/API to push counts, NTP time sync, SNMP monitoring", "marks": 5}, {"point": "Data flow: edge counting → count records with time stamp/lane/direction → local database → replication to HQ → reports/alerts", "marks": 6}, {"point": "Reliability and security: UPS, redundant links, local buffering when link fails, firewall, VPN, access control, encryption, backups", "marks": 6}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electronics-and-communication-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 25,
    2700, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electronics and Communication Engineering): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Electronics and Communication Engineering", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ece2015-case1', 3, null, null, (select id from public.specialisations where code = 'electronics-communication-engineering'), null)
  returning id
)
insert into me_q select 'C1Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C1Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 15.0, 1 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 6.0, 2 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 4.0, 3 from me_q where key = 'C1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE 2
This case is about transmitting digital data: encoding, digital modulation and multiplexing.

1. What factors should be considered when selecting a digital (line) encoding format? Explain them. (5 marks)', '1. DC component: long runs of the same level create a DC component and baseline wander that cannot pass through transformers or AC-coupled links; formats like Manchester and AMI have no DC.
2. Self-synchronisation: the signal should have enough transitions for the receiver to recover the clock (Manchester has a transition in every bit; NRZ does not for long runs of 0s or 1s).
3. Signal spectrum and bandwidth: a code with a narrow spectrum (e.g. NRZ, AMI) needs less bandwidth; Manchester needs about twice as much.
4. Error detection: some codes (e.g. AMI, where consecutive 1s must alternate) let the receiver detect violations.
5. Noise immunity and cost/complexity: some codes give lower bit error rate for the same signal power, and simpler codes are cheaper to implement; insensitivity to reversed wire polarity (differential codes) is also useful.', null, '[{"point": "Any five explained, 1 mark each: DC component/baseline wander, self-synchronisation (clock recovery), bandwidth/spectrum, error detection, noise immunity, complexity/cost, polarity insensitivity", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electronics-and-communication-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electronics and Communication Engineering): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Electronics and Communication Engineering", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ece2015-case2', 1, null, null, (select id from public.specialisations where code = 'electronics-communication-engineering'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE 2
This case is about transmitting digital data: encoding, digital modulation and multiplexing.

2. For the binary data 1101001, plot the different digital shift-keying modulated waveforms (ASK, FSK and PSK) and explain them. (15 marks)', 'Data: bits 1 1 0 1 0 0 1, each lasting Tb; draw the NRZ data waveform first.
ASK (amplitude shift keying, on-off keying): the carrier is sent with full amplitude for a 1 and switched off (or reduced) for a 0. Waveform: carrier bursts in bits 1, 2, 4 and 7; no signal in bits 3, 5 and 6. Simple, but sensitive to noise and fading.
FSK (frequency shift keying): a 1 is sent as frequency f1 (higher) and a 0 as f2 (lower), with constant amplitude. Waveform: closely spaced cycles in bits 1, 2, 4, 7; widely spaced cycles in bits 3, 5, 6. Better noise immunity than ASK but needs more bandwidth.
PSK (binary phase shift keying): constant amplitude and frequency; a 1 is sent with phase 0° and a 0 with phase 180°. Waveform: the carrier flips phase (a sudden reversal) at each boundary where the bit changes - between bits 2-3, 3-4, 4-5 and 6-7 - and continues unchanged between bits 1-2 and 5-6. BPSK gives the best noise performance of the three for the same power, with bandwidth similar to ASK.
(DPSK, where a phase change marks a 1, may be shown as an extra example.)', null, '[{"point": "Data waveform 1101001 drawn with bit intervals", "marks": 2}, {"point": "ASK: carrier present for 1, absent (or low amplitude) for 0 - correct sketch for 1101001", "marks": 4}, {"point": "FSK: higher frequency for 1, lower frequency for 0 - correct sketch", "marks": 4}, {"point": "PSK (BPSK): carrier phase 0° for 1, 180° for 0, phase reversals at each change - correct sketch", "marks": 4}, {"point": "Brief comparison (noise immunity, bandwidth)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electronics-and-communication-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electronics and Communication Engineering): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Electronics and Communication Engineering", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ece2015-case2', 2, null, null, (select id from public.specialisations where code = 'electronics-communication-engineering'), null)
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE 2
This case is about transmitting digital data: encoding, digital modulation and multiplexing.

3. What is the need for multiplexing? Explain the different types of multiplexing used in computer networks, with diagrams. (30 marks)', 'Need: a high-capacity link (fibre, coaxial cable, satellite or microwave channel) costs a lot and usually has far more capacity than any single user needs. Multiplexing lets many signals share one link at the same time: a multiplexer (MUX) combines n inputs onto one link, and a demultiplexer (DEMUX) at the far end separates them. This uses bandwidth efficiently, reduces the number of cables and the cost per channel, and simplifies management.
1. Frequency-division multiplexing (FDM) - analog: each signal modulates a different carrier frequency; the modulated signals, separated by guard bands, are added and sent together. At the receiver band-pass filters separate them and each is demodulated. Diagram: three inputs → modulators at f1, f2, f3 → summer → link → filters f1, f2, f3 → demodulators → outputs. Uses: radio and TV broadcasting, cable TV, first-generation mobile, ADSL (voice, upstream and downstream bands).
2. Time-division multiplexing (TDM) - digital: the link''s time is divided into frames, each with one slot per input; inputs take turns. Synchronous TDM gives each input a fixed slot in every frame (wasted if the input has nothing to send); frame bits keep sender and receiver synchronised. Example: E1 carries 32 slots × 64 kbit/s = 2.048 Mbit/s; SDH/SONET for higher rates. Statistical (asynchronous) TDM gives slots only to inputs with data, adding an address to each slot, so the link can be slower than the sum of inputs. Diagram: inputs A, B, C → rotating switch → frames | A1 B1 C1 | A2 B2 C2 | → demultiplexer switch → outputs.
3. Wavelength-division multiplexing (WDM) - optical FDM: several signals are carried by different wavelengths (colours) of light on one optical fibre, combined by a multiplexer (prism or diffraction grating) and separated at the far end. Dense WDM carries 40-80+ channels on one fibre and is the backbone of long-distance networks. Diagram: λ1, λ2, λ3 → combiner → fibre → splitter → λ1, λ2, λ3.
4. Code-division multiplexing (CDM/CDMA): all users send at the same time on the same band, each spread by a unique orthogonal code; the receiver recovers a user''s data by correlating with that code (3G mobile, GPS). (Spatial multiplexing - MIMO - in Wi-Fi and 4G/5G sends separate streams from several antennas.)
Comparison: FDM suits analog signals, TDM digital signals, WDM fibre, and CDM gives robustness and security in radio.', null, '[{"point": "Need: share one expensive high-capacity link among many signals/users; efficient use of bandwidth, lower cost, fewer cables", "marks": 5}, {"point": "FDM: diagram (signals modulated onto different carriers, guard bands, MUX/DEMUX); used in radio/TV, cable, ADSL", "marks": 7}, {"point": "TDM: synchronous TDM (fixed slots in frames) and statistical/asynchronous TDM (slots on demand with addresses); diagram; used in T1/E1, SDH", "marks": 8}, {"point": "WDM: different light wavelengths on one fibre, prisms/gratings, DWDM; diagram", "marks": 6}, {"point": "CDM/CDMA (codes) or spatial multiplexing mentioned and explained; comparison", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electronics-and-communication-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 30,
    3240, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electronics and Communication Engineering): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Electronics and Communication Engineering", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ece2015-case2', 3, null, null, (select id from public.specialisations where code = 'electronics-communication-engineering'), null)
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 18.0, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 7.5, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 4.5, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The common-mode rejection ratio (CMRR) of a differential amplifier is the ratio of', null, 'CMRR = Ad/Acm; a good differential amplifier has a very large CMRR.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electronics-and-communication-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electronics and Communication Engineering): BCSE 2015, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electronics-communication-engineering'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'differential gain to common-mode gain', true, 1), ('B', 'input offset voltage to output voltage', false, 2), ('C', 'output voltage to input voltage', false, 3), ('D', 'common-mode gain to differential gain', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A static CMOS logic gate draws almost no current from the supply when its output is steady because', null, 'In either steady output state one network is off, so there is no DC path from VDD to ground.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electronics-and-communication-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electronics and Communication Engineering): BCSE 2015, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electronics-communication-engineering'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'the gate oxide is very thick', false, 1), ('B', 'the transistors have a very low threshold voltage', false, 2), ('C', 'the load resistor has a very high value', false, 3), ('D', 'the p-MOS and n-MOS networks are never both conducting in a steady state', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In HTML, a hyperlink to another web page is created with the', null, 'Hyperlinks use the anchor element, e.g. <a href="page.html">text</a>; <link> in the head links style sheets.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electronics-and-communication-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electronics and Communication Engineering): BCSE 2015, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electronics-communication-engineering'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '<url> tag', false, 1), ('B', '<href> tag', false, 2), ('C', '<link> tag inside the page body', false, 3), ('D', '<a> tag and its href attribute', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'An 8-bit ADC has an input range of 0 to 5.12 V. Its resolution (one LSB) is', null, 'LSB = 5.12/2⁸ = 5.12/256 = 0.02 V = 20 mV.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electronics-and-communication-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electronics and Communication Engineering): BCSE 2015, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electronics-communication-engineering'), null)
  returning id
)
insert into me_q select 'N4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '10 mV', false, 1), ('B', '40 mV', false, 2), ('C', '20 mV', true, 3), ('D', '5 mV', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A temperature sensor gives an analog voltage that must be read by a microcontroller. The device needed between them is', null, 'An analog-to-digital converter turns the sensor voltage into a binary number the microcontroller can read.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electronics-and-communication-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electronics and Communication Engineering): BCSE 2015, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electronics-communication-engineering'), null)
  returning id
)
insert into me_q select 'N5', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'a DAC', false, 1), ('B', 'a multiplexer only', false, 2), ('C', 'a shift register', false, 3), ('D', 'an ADC', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N5';
commit;
