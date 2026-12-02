-- ME Paper III (Technical, Mechanical Engineering): BCSE 2019, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'mechanical-engineering', 'Mechanical Engineering' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'mechanical-engineering') is null then raise exception 'unknown specialisation mechanical-engineering'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The modulus of elasticity for mild steel is approximately', null, 'E of mild steel ≈ 200-210 GPa = 2.0-2.1 x 10⁶ kgf/cm² (1 kgf/cm² ≈ 0.098 MPa).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'M1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '0.8 x 10⁶ kgf/cm².', false, 1), ('B', '2.1 x 10⁶ kgf/cm².', true, 2), ('C', '1.1 x 10⁶ kgf/cm².', false, 3), ('D', '0.1 x 10⁶ kgf/cm².', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Newton’s second law of motion when applied to rotating bodies states that', null, 'For rotation, torque = rate of change of angular momentum (T = Iα).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'M2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'torque is directly proportional to the rate of change of angular momentum.', true, 1), ('B', 'angular momentum is inversely proportional to torque.', false, 2), ('C', 'torque is inversely proportional to the rate of change of angular momentum.', false, 3), ('D', 'angular velocity is inversely proportional to torque.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Parts of circular cross-section which are symmetrical about the axis of rotation are produced by', null, 'Hot spinning forms symmetrical parts of circular cross-section (about the axis of rotation) from a rotating blank.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'M4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Hot extrusion', false, 1), ('B', 'Hot drawing', false, 2), ('C', 'Hot forging', false, 3), ('D', 'Hot spinning', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The torsional shear stress on any cross-section normal to the axis is _______________ to the distance from the centre of the axis.', null, 'Torsion: τ = Tr/J, so the shear stress varies linearly with radius - zero at the centre, maximum at the surface.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'inversely proportional', false, 1), ('B', 'independent of', false, 2), ('C', 'directly proportional', true, 3), ('D', 'equal', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Stress concentration factor is determined as', null, 'Theoretical stress concentration factor Kt = maximum (local) stress / nominal stress.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'M7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'the ratio of nominal stress to the maximum stress.', false, 1), ('B', 'the ratio of maximum stress to the nominal stress.', true, 2), ('C', 'the ratio of nominal stress to the endurance limit.', false, 3), ('D', 'the ratio of maximum stress to the endurance limit.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '________________ is used to join pipes which are buried in the earth.', null, 'Spigot and socket joints are used for (cast iron) pipes laid underground.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'M9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Nipple joint', false, 1), ('B', 'Union joint', false, 2), ('C', 'Spigot and socket joint', true, 3), ('D', 'Coupler joint', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'If the tearing efficiency of a riveted joint is 50%, the ratio of diameter of rivet hole to the pitch of rivets is', null, 'Tearing efficiency = (p - d)/p = 0.5, so d/p = 0.5.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'M10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '0.50', true, 1), ('B', '0.25', false, 2), ('C', '0.75', false, 3), ('D', '1.00', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'When a circular rod welded to a rigid plate by a circular fillet weld is subjected to a twisting moment T, then the maximum shear stress is given by (where D is the diameter of the rod and s is the size of weld)', null, 'Throat area of a circular fillet weld: τ = T/(π t D²/2) with throat t = 0.707 s, giving τ = 2T/(0.707 π s D²) = 2.83 T/(π s D²).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'M11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M11' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '5.66 T/(π s D²)', false, 1), ('B', '2.83 T/(π s D²)', true, 2), ('C', '3.653 T/(π s D²)', false, 3), ('D', '4.242 T/(π s D²)', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The taper on a rectangular sunk key is', null, 'Taper sunk keys have a taper of 1 in 100 on the top face.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'M12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M12' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '1 in 48', false, 1), ('B', '1 in 32', false, 2), ('C', '1 in 16', false, 3), ('D', '1 in 100', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A connecting rod is designed using', null, 'A connecting rod (intermediate column, hinged ends) is designed by Rankine''s formula.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'M14', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M14' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Euler’s formula.', false, 1), ('B', 'Johnson’s straight line formula.', false, 2), ('C', 'Rankine’s formula.', true, 3), ('D', 'Johnson’s parabolic formula.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The rocker arm is used to actuate the inlet and exhaust valves motion as directed by the', null, 'The cam (and follower/ push rod) moves the rocker arm, which opens and closes the valves.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'M17', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M17' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'crankshaft.', false, 1), ('B', 'crank.', false, 2), ('C', 'cam and follower.', true, 3), ('D', 'piston.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In which stage does the measurement system come into contact with the measurand or the quantity to be measured?', null, 'The detector-transducer (sensor) stage senses the measurand and converts it into another form.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'M19', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M19' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Output stage', false, 1), ('B', 'Transducer stage', true, 2), ('C', 'Signal processor stage', false, 3), ('D', 'Signal conditioning stage', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'When the discharge pressure is too high in a refrigeration system, high pressure control is installed to', null, 'A high-pressure cut-out switches off the compressor when discharge (condensing) pressure is too high.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'M20', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M20' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'regulate the flow of cooling water.', false, 1), ('B', 'stop the water circulating pump.', false, 2), ('C', 'stop the cooling fan.', false, 3), ('D', 'stop the compressor.', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M20';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The force of gravitation between two bodies will be inversely proportional to the square of the distance between their centre of masses if the bodies are', null, 'The inverse-square law holds exactly between point masses and between spherically symmetric (spherical) bodies, measured centre to centre.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'M21', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M21' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'spherical.', true, 1), ('B', 'of any arbitrary shape.', false, 2), ('C', 'of constant densities.', false, 3), ('D', 'of same shape, sizes and orientation.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ASHRAE stands for', null, 'ASHRAE = American Society of Heating, Refrigerating and Air-Conditioning Engineers.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'M22', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M22' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Australian Standards for Heating, Refrigerating and Air-conditioning Engineers.', false, 1), ('B', 'American Society of Heating, Refrigerating and Air-conditioning Engineers.', true, 2), ('C', 'Australian Society of Heating, Refrigerating and Air-conditioning Engineers.', false, 3), ('D', 'American Standards for Heating, Refrigerating and Air-conditioning Engineers.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M22';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Boiling point of water at standard atmospheric pressure is', null, 'Water boils at 100 °C = 212 °F at 1 standard atmosphere.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'M23', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M23' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '221 degrees Fahrenheit', false, 1), ('B', '112 degrees Fahrenheit', false, 2), ('C', '211 degrees Fahrenheit', false, 3), ('D', '212 degrees Fahrenheit', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M23';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The reduced ambient air cooling system has', null, 'The reduced ambient air cooling system (aircraft) uses two cooling turbines and one heat exchanger; the second turbine expands ram air to cool it before it is used as the coolant.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'M24', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M24' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'two cooling turbines and one heat exchanger.', true, 1), ('B', 'one cooling turbine and one heat exchanger.', false, 2), ('C', 'two cooling turbines and two heat exchangers.', false, 3), ('D', 'one cooling turbine and two heat exchangers.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M24';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Rocker arm of ____________ should be used in high speed engines.', null, 'I-section rocker arms are used for high-speed engines (stiff and light); rectangular sections for low-speed engines.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'M26', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M26' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'circular', false, 1), ('B', 'I-Section', true, 2), ('C', 'rectangular section', false, 3), ('D', 'T-Section', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M26';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The contact ratio for gears is', null, 'Contact ratio must be greater than one so that a new pair of teeth engages before the previous pair leaves contact (continuous drive).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'M27', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M27' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'less than one.', false, 1), ('B', 'zero.', false, 2), ('C', 'greater than one.', true, 3), ('D', 'one.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M27';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Power transistors are designed to', null, 'Power transistors handle large currents and so must dissipate more heat (large junction area, heat sinks).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'M28', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M28' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'conduct large currents and dissipate more heat.', true, 1), ('B', 'conduct small current and dissipate more heat.', false, 2), ('C', 'conduct large current and dissipate less heat.', false, 3), ('D', 'conduct small current and dissipate less heat.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M28';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A thin rigid beam hinged at one end and roller-supported at its mid-point is said to be', null, 'Supported at one end (hinge) and at mid-span (roller), the other half overhangs: an overhanging simply supported beam.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'M29', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M29' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'a fixed beam.', false, 1), ('B', 'a cantilever beam.', false, 2), ('C', 'a symmetrical simply supported beam.', false, 3), ('D', 'an overhanging simply supported beam.', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M29';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Two spur gears have a velocity ratio of 1/3. The driven gear has 72 teeth of 8 module and rotates at 300 rpm.

a) Calculate the number of teeth and the speed of the driver. (2.5 marks)', 'a) Velocity ratio = speed of driven/ speed of driver = teeth on driver/ teeth on driven = 1/3.
Teeth on the driver T₁ = 72 x 1/3 = 24 teeth.
Speed of the driver N₁ = N₂ x 3 = 300 x 3 = 900 rpm.', null, '[{"point": "Velocity ratio N₂/N₁ = T₁/T₂ = 1/3 → driver teeth T₁ = 72/3 = 24 teeth", "marks": 1.25}, {"point": "Driver speed N₁ = 3 x 300 = 900 rpm", "marks": 1.25}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mech2019-s1', 1, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'S1a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'S1a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S1a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Two spur gears have a velocity ratio of 1/3. The driven gear has 72 teeth of 8 module and rotates at 300 rpm.

b) What will be the pitch line velocities? (2.5 marks)', 'b) Pitch circle diameter = module x number of teeth: driven gear D₂ = 8 x 72 = 576 mm; driver D₁ = 8 x 24 = 192 mm.
Pitch line velocity of the driven gear = πD₂N₂/60 = π x 0.576 x 300/60 = 9.05 m/s.
Pitch line velocity of the driver = πD₁N₁/60 = π x 0.192 x 900/60 = 9.05 m/s.
The pitch line velocities of the two gears are equal (about 9.05 m/s), because the pitch circles roll on each other without slipping.', null, '[{"point": "Pitch circle diameters: driven 8 x 72 = 576 mm, driver 8 x 24 = 192 mm", "marks": 1}, {"point": "v = πDN/60 = π x 0.576 x 300/60 = π x 0.192 x 900/60 = 9.05 m/s - the same for both gears (no slip at the pitch point)", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mech2019-s1', 2, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'S1b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'S1b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S1b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'What are the two general power plant cycles? Give two examples for each cycle. (5 marks)', 'The two general power plant cycles are classified by the working fluid:
1. Gas power cycles - the working fluid (air or combustion gases) remains a gas throughout the cycle. Examples: the Brayton (Joule) cycle used in gas turbine power plants (and jet engines); the Diesel (or dual) cycle used in diesel power plants and diesel generator sets; also the Otto cycle (petrol engines) and the Stirling and Ericsson cycles.
2. Vapour power cycles - the working fluid changes phase, being evaporated in a boiler and condensed in a condenser (usually water/ steam). Examples: the Rankine cycle used in coal- or oil-fired steam thermal power plants; reheat and regenerative Rankine cycles in large plants; nuclear power plants (steam Rankine); geothermal and waste-heat plants using the organic Rankine cycle. (The two are combined in a combined-cycle plant: gas turbine (Brayton) topping cycle with a steam (Rankine) bottoming cycle.)
(Power cycles can also be described as open cycles - fresh working fluid each cycle, e.g. open-cycle gas turbine, IC engines - and closed cycles - the same fluid recirculated, e.g. steam plant, closed-cycle gas turbine.)', null, '[{"point": "Gas power cycles - working fluid stays a gas throughout (air/ combustion gases)", "marks": 1}, {"point": "Examples (any two): Brayton/ Joule cycle - gas turbine plant; Otto cycle - petrol engine; Diesel/ dual cycle - diesel power plant/ diesel generator; Stirling, Ericsson", "marks": 1.5}, {"point": "Vapour power cycles - working fluid changes phase (water-steam): evaporated and condensed", "marks": 1}, {"point": "Examples (any two): Rankine cycle - coal/ steam thermal plant; reheat and regenerative Rankine; nuclear (steam) plant; geothermal/ organic Rankine cycle plant; (Carnot vapour cycle - ideal)", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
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
  values ('ME', 'short_answer', 'Answer the following on internal combustion engine cylinders.

a) What are the two main functions of a cylinder of an internal combustion engine? How are single cylinder engines generally cooled? (2.5 marks)', 'a) The cylinder has two main functions: (1) to retain (contain) the working fluid - it forms, with the piston and head, the combustion chamber and must withstand the high pressure and temperature of combustion; and (2) to guide the piston in its reciprocating motion, providing a smooth, wear-resistant surface with the piston rings. (It also helps to carry away heat.)
Single-cylinder engines (motorcycles, small generators, pumps) are generally air cooled: fins are cast on the outside of the cylinder and cylinder head to increase the surface area, and heat is removed by the air flowing over them - by the vehicle''s motion or by a fan/ blower and cowling (some larger single-cylinder stationary engines are water cooled).', null, '[{"point": "Functions: (1) to contain/ retain the working fluid and withstand the high gas pressure and temperature of combustion; (2) to guide the piston (reciprocating motion) and form a wear surface", "marks": 1.5}, {"point": "Single-cylinder (small) engines are generally air cooled - fins cast on the cylinder and head, with natural air flow or a fan/ blower", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mech2019-s3', 1, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'S3a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'S3a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S3a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S3a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S3a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on internal combustion engine cylinders.

b) What are the two types of cylinder liners? State their differences. (2.5 marks)', 'b) The two types of cylinder liners (sleeves) are dry liners and wet liners.
Dry liner: a thin sleeve pressed or shrunk into the cylinder bore; its outer surface is in full contact with the cylinder block but NOT with the cooling water; the block supports it along its whole length; no water seals are needed; heat passes through two metal walls, so cooling is less effective; replacement needs pressing out.
Wet liner: a thicker sleeve whose outer surface is in direct contact with the cooling water (it forms the inner wall of the water jacket); it is supported only at the top (flange) and bottom, so it must be strong enough to take the gas pressure; sealing rings (rubber O-rings) are needed at the bottom to prevent coolant leaking into the crankcase; it gives better cooling and is easy to replace, and the block casting is simpler.', null, '[{"point": "Two types: dry liner and wet liner", "marks": 0.5}, {"point": "Differences: dry liner - thin, pressed into the block, not in contact with the coolant, block supports it, no seals; wet liner - thicker, coolant in direct contact, needs sealing rings (O-rings) at the bottom and flange at top, better cooling, easy replacement; block casting simpler", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mech2019-s3', 2, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'S3b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'S3b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S3b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S3b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S3b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A cold storage is to be maintained at -5°C while the surroundings are at 35°C. The heat leakage from the surroundings into the cold storage is estimated to be 29 kW. The actual C.O.P. of the refrigeration plant used is one third that of an ideal plant working between the same temperatures. Find the power required to drive the plant. (5 marks)', 'Given: cold storage temperature T₂ = -5 °C = 268 K; surroundings T₁ = 35 °C = 308 K; heat leakage (refrigerating load) Q = 29 kW; actual COP = 1/3 of the ideal COP.
Ideal (Carnot) COP of a refrigerator = T₂/(T₁ - T₂) = 268/(308 - 268) = 268/40 = 6.7.
Actual COP = 6.7/3 = 2.233.
To keep the store at -5 °C the plant must remove heat at the rate it leaks in, 29 kW.
Power required W = Q/COP(actual) = 29/2.233 = 12.99 kW.
The power required to drive the plant is about 13 kW (an ideal plant would need only 29/6.7 = 4.33 kW).', null, '[{"point": "Temperatures in kelvin: T₂ = -5 + 273 = 268 K, T₁ = 35 + 273 = 308 K", "marks": 1}, {"point": "Ideal (Carnot) COP = T₂/(T₁ - T₂) = 268/40 = 6.7", "marks": 1.5}, {"point": "Actual COP = 6.7/3 = 2.233", "marks": 1}, {"point": "Power = refrigerating effect/ COP = 29/2.233 = 12.99 ≈ 13 kW", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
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
For each of the following systems, give two examples of how a mechanical engineer would be involved in their design, analysis, manufacturing and testing.

1. Electric vehicle (10 marks)', 'Design: (1) the chassis, body-in-white and crash structures that protect the occupants and the battery; (2) the battery pack enclosure and its liquid/ air cooling and heating (thermal management) system; also the suspension, steering, brakes with regenerative braking, and the reduction gearbox and motor mounts.
Analysis: (1) finite element analysis of the chassis and battery mounts for strength, stiffness, vibration and crashworthiness; (2) computational fluid dynamics for aerodynamic drag (range) and for cooling of the battery, motor and power electronics; also vehicle dynamics, gradeability and range simulation for steep mountain roads.
Manufacturing: (1) choosing materials and processes - aluminium castings and extrusions, high-strength steel stampings, composites - to keep the vehicle light; (2) planning the production and assembly line (welding robots, battery pack assembly, jigs and fixtures, tolerances, quality control, lean manufacturing).
Testing: (1) crash and safety tests, and durability/ fatigue tests on shaker rigs and test tracks; (2) thermal and environmental tests of the battery pack (cold start, hot climate, water ingress, vibration) and brake, noise-vibration-harshness and real-world range tests.', null, '[{"point": "Design (two examples): chassis/ body structure and crash structures; battery pack enclosure and cooling (thermal management) system; suspension, brakes (with regenerative braking), drivetrain/ gearbox", "marks": 2.5}, {"point": "Analysis (two examples): FEA of chassis and battery mounts (strength, vibration, crash); CFD for aerodynamics and battery/ motor cooling; vehicle dynamics and range/ energy simulations", "marks": 2.5}, {"point": "Manufacturing (two examples): selecting materials (aluminium, high-strength steel, composites); planning stamping, welding, casting and assembly lines with robots; tooling and fixtures; quality control", "marks": 2.5}, {"point": "Testing (two examples): crash tests; durability/ fatigue and vibration tests on rigs; thermal tests of batteries (hot/ cold, mountain gradients); brake, noise and range road tests", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mech2019-case1', 1, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I
For each of the following systems, give two examples of how a mechanical engineer would be involved in their design, analysis, manufacturing and testing.

2. Automatic teller banking machine (ATM) (10 marks)', 'Design: (1) the cash-handling mechanism - note pick-up, separation and transport using rollers, belts, gears, sensors and actuators, and the card reader and receipt printer mechanisms; (2) the secure safe and cabinet (thick steel, locks) and the user interface ergonomics (keypad height, screen angle, accessibility), with ventilation for the electronics.
Analysis: (1) kinematic and tolerance analysis of the note path to avoid jams and double dispensing, and wear and fatigue life of rollers, belts and gears; (2) strength/ impact analysis of the safe against forced entry, and thermal analysis of heat from the PC and power supply.
Manufacturing: (1) sheet-metal cutting, bending and welding of the cabinet and safe, with painting/ coating; (2) precision injection moulding and machining of rollers, gears and guides, and the assembly and adjustment of the dispenser modules under quality control.
Testing: (1) life (endurance) tests running the dispenser through millions of cycles with different note conditions to measure jam and error rates; (2) security tests (drilling, cutting, burglary resistance to standards) and environmental tests - vibration and drop during transport, temperature, humidity and dust.', null, '[{"point": "Design (two examples): cash dispensing/ note-feeding mechanism (rollers, belts, gears, pick-up); secure safe/ enclosure and vault, ergonomics of the fascia, cooling/ ventilation", "marks": 2.5}, {"point": "Analysis (two examples): kinematic and tolerance analysis of note transport (jams, double pick), wear/ life of rollers; strength analysis of the safe against attack; thermal analysis of electronics", "marks": 2.5}, {"point": "Manufacturing (two examples): sheet-metal fabrication and welding of the cabinet and safe; precision moulding/ machining of rollers and gears; assembly and alignment", "marks": 2.5}, {"point": "Testing (two examples): endurance tests of millions of dispense cycles, jam rate; security/ attack tests (drilling, cutting, explosion); vibration in transport, temperature/ humidity and dust tests", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mech2019-case1', 2, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I
For each of the following systems, give two examples of how a mechanical engineer would be involved in their design, analysis, manufacturing and testing.

3. Smart phone (10 marks)', 'Design: (1) the enclosure - frame, back and screen supports - and the internal mechanical layout that packs the battery, circuit boards, camera, speakers and antennas into a thin body; (2) thermal management (heat pipes/ vapour chambers, graphite sheets) and mechanical parts such as buttons, SIM tray, hinges for foldable phones and seals against water and dust.
Analysis: (1) finite element simulation of drops, bending and twisting to protect the glass and boards; (2) thermal simulation of heat from the processor and battery during charging and gaming; also tolerance stack-up and vibration analysis of camera stabilisers and vibration motors.
Manufacturing: (1) CNC machining or die casting of aluminium/ steel frames, injection moulding of plastic parts, glass cutting and strengthening; (2) high-speed automated assembly lines with robots, adhesives and screws, and inspection systems for quality.
Testing: (1) drop and tumble tests, bend tests, and life-cycle tests of buttons, connectors and hinges; (2) water and dust ingress tests (IP rating), thermal tests and temperature-humidity cycling, and vibration tests.', null, '[{"point": "Design (two examples): housing/ frame and mechanical layout (packaging of battery, boards, camera); heat spreading (vapour chamber, graphite sheets); buttons, hinges (foldables), water sealing", "marks": 2.5}, {"point": "Analysis (two examples): FEA drop and bend analysis; thermal simulation of processor/ battery heating; tolerance stack-up; modal/ vibration of camera modules", "marks": 2.5}, {"point": "Manufacturing (two examples): CNC machining/ die casting of aluminium frames, injection moulding of plastic parts, glass forming; automated assembly and adhesives; quality inspection", "marks": 2.5}, {"point": "Testing (two examples): drop, tumble, bend and twist tests; button/ hinge life cycle tests; water and dust ingress (IP67/ 68) tests; thermal and temperature cycling tests", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mech2019-case1', 3, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'C1Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C1Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I
For each of the following systems, give two examples of how a mechanical engineer would be involved in their design, analysis, manufacturing and testing.

4. Refrigerator (10 marks)', 'Design: (1) the vapour-compression refrigeration circuit - selecting the compressor, sizing the evaporator and condenser, choosing the capillary tube or expansion valve and an environment-friendly refrigerant (e.g. R600a isobutane); (2) the insulated cabinet, door gaskets, shelves and the airflow system for frost-free models.
Analysis: (1) heat-load and thermodynamic cycle calculations to achieve the required temperatures, a high COP and a good energy-efficiency rating; (2) CFD of the air distribution inside the compartments, and analysis of insulation thickness and the structural strength of the cabinet, door and shelves.
Manufacturing: (1) sheet-metal forming and painting of the outer cabinet, vacuum-forming of the plastic inner liner and injection of polyurethane foam insulation; (2) tube bending and brazing of the refrigerant circuit, evacuation, refrigerant charging and leak checking on the assembly line.
Testing: (1) pull-down time and energy consumption tests to national/ international standards at different room temperatures; (2) leak tests, compressor reliability/ life tests, door-opening endurance, noise and vibration tests, and transport (vibration/ drop) tests.', null, '[{"point": "Design (two examples): refrigeration (vapour compression) circuit - compressor selection, evaporator, condenser, capillary/ expansion device, refrigerant choice (low-GWP, R600a); insulated cabinet, door seals, airflow (frost-free)", "marks": 2.5}, {"point": "Analysis (two examples): cooling load and cycle calculations (COP, energy rating); heat-exchanger sizing; CFD of air distribution; insulation thickness and structural analysis of cabinet/ shelves", "marks": 2.5}, {"point": "Manufacturing (two examples): sheet-metal forming of cabinet, plastic liner thermoforming, polyurethane foam injection; tube bending, brazing of the refrigerant circuit, evacuation and charging", "marks": 2.5}, {"point": "Testing (two examples): pull-down and energy consumption tests to standard; leak tests (helium/ pressure); temperature performance at different ambient conditions; door-opening life and noise/ vibration tests", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mech2019-case1', 4, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'C1Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C1Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I
For each of the following systems, give two examples of how a mechanical engineer would be involved in their design, analysis, manufacturing and testing.

5. Motorised wheel chair (10 marks)', 'Design: (1) a light, strong and often foldable frame with ergonomic seating, footrests and controls suited to the user (posture, pressure relief, ease of transfer); (2) the drive system - selecting motors, reduction gearbox, wheels and castors, electromagnetic brakes and the battery and its mounting, with anti-tip devices for safe use on slopes.
Analysis: (1) finite element analysis of the frame for static strength and fatigue under the user''s weight and road shocks; (2) stability (tipping) analysis on ramps, kerbs and side slopes, and calculations of motor torque, power, speed and battery range - important on Bhutan''s steep terrain.
Manufacturing: (1) cutting, bending and welding/ brazing of aluminium or steel tubes (or composite frames), surface finishing; (2) machining of axles, hubs and brackets, assembly, and setting up local fabrication, spare parts and repair services.
Testing: (1) static, impact and fatigue tests (double-drum and kerb-drop tests) to wheelchair standards such as ISO 7176; (2) stability, braking and slope-climbing tests, battery range tests, water/ weather resistance tests, and trials with real users for comfort and safety.', null, '[{"point": "Design (two examples): frame (light, foldable), seating and ergonomics for the user; drive system - motor, gearbox, wheels, brakes, battery mounting; stability on slopes/ kerbs", "marks": 2.5}, {"point": "Analysis (two examples): strength and fatigue FEA of the frame; stability (tipping) analysis on ramps and kerbs; motor torque/ power and battery range calculations", "marks": 2.5}, {"point": "Manufacturing (two examples): tube bending and welding/ brazing of steel or aluminium frame (or composites); machining of axles and hubs; assembly; local fabrication and repair", "marks": 2.5}, {"point": "Testing (two examples): static and fatigue (drum/ drop) tests to ISO 7176; stability, braking and climbing tests on slopes; battery range and environmental tests; user trials", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mech2019-case1', 5, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'C1Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C1Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II
Design and installation of an efficient Heating, Ventilation and Air Conditioning (HVAC) system is one of the important tasks assigned to mechanical engineers in construction projects. Considering that you are appointed as mechanical engineer for a company awarded a contract to design and build a 500-bedded multi-disciplinary super specialty hospital, describe the type of HVAC system that you will propose for the project. You are expected to clearly cover the following aspects, amongst others.

1. Types of HVAC system, their advantages and disadvantages including the costs. (15 marks)', 'Main types of HVAC system:
1. Central all-air systems (air handling units with ducts) - constant air volume (CAV) or variable air volume (VAV), served by a central chilled-water plant (chillers, cooling towers or air-cooled) and a heating source (boilers or heat pumps). Advantages: full control of fresh air, filtration (HEPA), humidity and room pressure - essential for operating theatres, ICUs and isolation rooms; central maintenance away from patients; long life (20-25 years); efficient at large scale. Disadvantages: highest capital cost; large plant rooms, shafts and ceiling space for ducts; needs skilled operators.
2. All-water systems - fan coil units in rooms supplied with chilled/ hot water. Advantages: small pipes instead of large ducts, individual room control, moderate cost. Disadvantages: little fresh air or filtration by themselves (need a separate fresh-air system), condensate drains and fan noise in rooms, filters to maintain in patient areas.
3. Air-water systems - fan coils or chilled beams with a dedicated outdoor air system (DOAS). Advantages: good energy efficiency and comfort; fresh air treated centrally. Disadvantages: more complex control; chilled beams unsuitable where humidity is high.
4. Direct-expansion (refrigerant) systems - split units, packaged/ rooftop units and variable refrigerant flow (VRF/ VRV) heat-pump systems. Advantages: lower first cost, quick installation, good zoning and part-load efficiency (VRF), heating and cooling from one system. Disadvantages: limited fresh air, filtration and pressure control; refrigerant pipework in occupied rooms (leak risk); shorter life (10-15 years); many outdoor units.
Costs: compare on life-cycle cost - capital cost (equipment, ducts, pipes, plant rooms, controls), operating cost (energy is the largest over 20-30 years - a hospital runs 24 hours a day), maintenance and replacement costs. Central chilled-water/ AHU systems cost the most to install but are cheapest to run and maintain at hospital scale; split/ VRF systems are cheaper to install but costlier per kW to run and replace. In Bhutan, low-cost hydropower favours electric heat pumps, and heating in winter is as important as cooling.', null, '[{"point": "Types named: all-air (constant volume, VAV, AHU-based central), all-water (fan coil units), air-water (FCU/ chilled beams + DOAS), refrigerant-based (split, VRF/ VRV, packaged/ rooftop units), central chilled-water plant with chillers and boilers/ heat pumps", "marks": 4}, {"point": "Advantages/ disadvantages of central chilled-water + AHU: good control of filtration, pressure and humidity, long life, efficient at large scale; but high capital cost, plant room and ducts space, skilled O&M", "marks": 4}, {"point": "Advantages/ disadvantages of VRF/ split and FCU systems: lower first cost, zoning, easy installation; but limited fresh air/ filtration and pressure control, refrigerant in rooms, shorter life", "marks": 3.5}, {"point": "Costs: capital (equipment, ducts, plant), operating (energy - biggest), maintenance and life-cycle cost comparison; Bhutan context - cheap hydropower, heat pumps, cold climate heating", "marks": 3.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mech2019-case2', 1, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II
Design and installation of an efficient Heating, Ventilation and Air Conditioning (HVAC) system is one of the important tasks assigned to mechanical engineers in construction projects. Considering that you are appointed as mechanical engineer for a company awarded a contract to design and build a 500-bedded multi-disciplinary super specialty hospital, describe the type of HVAC system that you will propose for the project. You are expected to clearly cover the following aspects, amongst others.

2. Components of HVAC system and their functions. (10 marks)', '1. Chillers - produce chilled water (about 6-7 °C) for cooling coils (vapour-compression or absorption).
2. Boilers or heat pumps - produce hot water or steam for space heating, reheat and humidification.
3. Cooling towers or air-cooled condensers - reject the heat removed from the building to the atmosphere.
4. Pumps and piping - circulate chilled and hot water; expansion tanks, valves and water treatment.
5. Air handling units (AHUs) containing: supply and return/ exhaust fans (move air); filters - pre-filters, bag filters and HEPA filters for theatres and isolation rooms (remove dust and microbes); cooling and heating coils (control temperature and dehumidify); humidifiers (steam) for humidity control; heat-recovery devices (run-around coils, plate exchangers) that recover energy from exhaust air without cross-contamination; dampers and sound attenuators.
6. Ductwork, diffusers, grilles and laminar-flow ceilings - distribute and return air; VAV/ CAV terminal boxes regulate airflow to each zone; fan coil units provide local control.
7. Exhaust systems - toilets, isolation rooms, laboratories, kitchens; keep negative pressure where needed.
8. Controls - thermostats, humidity, pressure and CO₂ sensors, control valves and actuators, and a building management system (BMS) for monitoring, scheduling and alarms; fire and smoke dampers linked to fire alarms.', null, '[{"point": "Plant: chillers (produce chilled water), boilers/ heat pumps (heating), cooling towers/ condensers (reject heat), pumps (circulate water), expansion tanks", "marks": 3}, {"point": "Air side: AHUs - fans (move air), filters (pre, bag, HEPA), cooling/ heating coils, humidifiers/ dehumidification, heat recovery wheels/ plates, dampers, silencers", "marks": 3}, {"point": "Distribution: ducts, diffusers/ grilles, VAV/ CAV boxes, terminal reheat, fan coil units, exhaust fans", "marks": 2}, {"point": "Controls: thermostats, humidity and pressure sensors, BMS/ BAS, valves and actuators, fire/ smoke dampers", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mech2019-case2', 2, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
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
Design and installation of an efficient Heating, Ventilation and Air Conditioning (HVAC) system is one of the important tasks assigned to mechanical engineers in construction projects. Considering that you are appointed as mechanical engineer for a company awarded a contract to design and build a 500-bedded multi-disciplinary super specialty hospital, describe the type of HVAC system that you will propose for the project. You are expected to clearly cover the following aspects, amongst others.

3. Criteria for selection of HVAC system and justification for selecting the one you propose. (10 marks)', 'Selection criteria for a hospital HVAC system:
1. Clinical and infection-control needs - required air changes per hour, fresh-air quantity, filtration level (HEPA for operating theatres, ICUs, transplant and isolation rooms), positive pressure in theatres and protective isolation, negative pressure in airborne infection isolation rooms and TB wards, and directional airflow from clean to less clean areas (as in ASHRAE 170 and other health-care standards).
2. Thermal comfort and humidity control for different spaces (e.g. theatres 20-24 °C and 30-60% RH).
3. Reliability and redundancy - 24-hour operation, standby chillers/ pumps/ fans (N+1), emergency power.
4. Heating and cooling loads, zoning and diversity of use (wards, OPD, labs, kitchens, offices).
5. Energy efficiency and running cost; life-cycle cost, not only capital cost.
6. Space for plant rooms, shafts and ducts; noise and vibration limits.
7. Maintainability - local skills, availability of spares and service in Bhutan.
8. Climate and energy source - cold winters and warm summers; cheap, clean electricity from hydropower.
9. Environmental impact - low-GWP refrigerants, heat recovery; compliance with codes and fire safety.
Proposed system and justification: a central chilled-water plant (high-efficiency chillers, with air-source heat pumps or boilers for heating) serving zoned air handling units: (a) dedicated 100% fresh-air AHUs with HEPA filters, humidity control and pressure control for operating theatres, ICUs, isolation rooms, labs and CSSD; (b) AHUs with VAV or fan coil units plus a dedicated outdoor-air system for wards and OPD; (c) small split/ VRF units for isolated offices or server rooms. With N+1 redundancy, heat recovery, variable-speed drives and a BMS. Justification: only a central, ducted system can give the filtration, air changes and pressure relationships that a 500-bed super-specialty hospital needs for infection control; it is reliable, efficient and cheapest over the building''s life at this scale, uses Bhutan''s clean hydropower efficiently through heat pumps, and zoning lets areas not in use run at reduced airflow.', null, '[{"point": "Criteria: hospital requirements - infection control (air changes, filtration, pressure regimes for OT/ ICU/ isolation), temperature and humidity ranges, 24 h reliability/ redundancy; codes (ASHRAE 170, local)", "marks": 3}, {"point": "Also: loads and zoning, energy efficiency/ running cost, capital and life-cycle cost, space, noise, maintainability/ local skills and spares, climate (heating and cooling), fuel/ electricity availability, environment (refrigerants)", "marks": 3}, {"point": "Proposal: central chilled-water and heat-pump/ boiler plant with AHUs - 100% fresh air HEPA AHUs for OTs, ICUs, isolation (pressure control); VAV/ fan coils + DOAS for wards/ OPD; split/ VRF for small offices; N+1 redundancy, BMS, heat recovery", "marks": 2}, {"point": "Justification: meets infection-control and pressure needs, reliable, efficient at 500 beds, lowest life-cycle cost, uses clean hydropower; zoned to save energy", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mech2019-case2', 3, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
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
Design and installation of an efficient Heating, Ventilation and Air Conditioning (HVAC) system is one of the important tasks assigned to mechanical engineers in construction projects. Considering that you are appointed as mechanical engineer for a company awarded a contract to design and build a 500-bedded multi-disciplinary super specialty hospital, describe the type of HVAC system that you will propose for the project. You are expected to clearly cover the following aspects, amongst others.

4. Determination of HVAC load for the proposed project. (15 marks)', 'Steps to determine the HVAC (cooling and heating) load:
1. Collect data: the site''s outdoor design conditions (summer dry-bulb and wet-bulb, winter design temperature, altitude), indoor design conditions for each space (temperature, humidity, air changes, pressure), architectural drawings (areas, heights, orientation, wall/ roof construction and U-values, glazing type and shading), and occupancy, lighting and equipment schedules for each room.
2. Divide the hospital into zones (theatres, ICUs, wards, OPD, labs, imaging, kitchen, offices) and calculate the load room by room.
3. Cooling load:
- External loads: heat conduction through walls and roof (Q = U x A x CLTD), conduction through glass (U x A x ΔT), solar radiation through glass (area x solar heat gain factor x shading coefficient x cooling load factor), and partitions next to unconditioned spaces.
- Internal loads: people (sensible and latent heat per person according to activity), lighting (W/m² x factor), and equipment - very important in hospitals (imaging machines, theatre lights, lab and kitchen equipment, computers).
- Ventilation and infiltration loads: outdoor air for ventilation, often 100% fresh air with high air changes in theatres and isolation rooms - sensible Qs = 1.2 x V x ΔT (kW, V in m³/s) and latent QL = 3000 x V x Δw (kW, Δw in kg/kg).
- Add duct heat gain, fan heat and a safety factor; total sensible + latent = room/ zone load; the block (peak simultaneous) load with diversity gives the plant capacity.
4. Heating load (winter): transmission losses through the envelope (U x A x ΔT), infiltration and ventilation air heating, humidification load; internal gains are usually not credited.
5. Airflow: the supply air quantity for each space is the larger of that needed to remove the sensible heat (V = Qs/(1.2 x ΔT)) and that needed for the required air changes per hour.
6. Use recognised methods (ASHRAE CLTD/ CLF, radiant time series or heat balance) and software (e.g. HAP, TRACE, EnergyPlus) to compute hourly loads and size chillers, boilers/ heat pumps, AHUs, ducts and pipes, then select equipment with standby (N+1) capacity.', null, '[{"point": "Design conditions: outdoor (site climate data - summer/ winter design temperatures, humidity) and indoor conditions per space; building data (areas, orientation, U-values, glazing)", "marks": 3}, {"point": "Cooling load components - external: conduction through walls, roof, glass (CLTD/ CLF or RTS), solar gain through glass; internal: people (sensible + latent), lighting, medical equipment/ appliances; ventilation/ infiltration air (sensible + latent) - large in hospitals (100% fresh air, high ACH)", "marks": 5}, {"point": "Heating load: transmission losses (U A ΔT), infiltration and ventilation air heating, humidification; no credit for internal gains at night", "marks": 3}, {"point": "Method: zone-by-zone calculation (software such as HAP/ TRACE/ EnergyPlus, ASHRAE methods), air quantity from ACH and load, diversity and safety factors, block load for plant sizing; equations Q = U A ΔT, Qs = 1.2 x V x ΔT (kW, V in m³/s), QL = 3000 x V x Δw", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mech2019-case2', 4, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'C2Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C2Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C2Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In a thin cylindrical shell of diameter d and wall thickness t under internal pressure p, the circumferential (hoop) stress is', null, 'Hoop stress = pd/(2t), twice the longitudinal stress pd/(4t); so the wall thickness of a pressure vessel is decided by the hoop stress.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2019, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '2pd/t', false, 1), ('B', 'pd/(2t)', true, 2), ('C', 'pd/t', false, 3), ('D', 'pd/(4t)', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The thread profile used where a large axial force acts in one direction only, as in a carpenter''s vice or a screw jack with one-way load, is the', null, 'The buttress thread combines the low friction of the square thread on the load flank with the strength of a V thread at the root, so it suits power transmission in one direction only.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2019, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'buttress thread', true, 1), ('B', 'BSW (V) thread', false, 2), ('C', 'square thread', false, 3), ('D', 'Acme thread', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In a flat belt drive, if T₁ and T₂ are the tensions on the tight and slack sides, μ the coefficient of friction and θ the angle of lap in radians, the ratio T₁/T₂ is', null, 'Euler''s (capstan) equation: T₁/T₂ = e^(μθ), or 2.3 log(T₁/T₂) = μθ.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2019, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '1 + μθ', false, 1), ('B', 'e^(θ/μ)', false, 2), ('C', 'μθ', false, 3), ('D', 'e^(μθ)', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'For steady flow of water through a horizontal pipe whose cross-section gradually decreases (losses neglected), as the area decreases', null, 'Continuity (Q = AV) makes the velocity rise as the area falls; Bernoulli''s equation (constant total head) then requires the pressure head to fall - the principle of the venturimeter.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2019, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'N4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'the velocity increases and the pressure decreases', true, 1), ('B', 'both velocity and pressure increase', false, 2), ('C', 'the velocity and pressure stay the same', false, 3), ('D', 'the velocity decreases and the pressure increases', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Air refrigeration systems are used for aircraft cabin cooling mainly because', null, 'Air-cycle systems have a low COP, but they are light and compact, use non-toxic air bled from the engine compressor, and leaking refrigerant is harmless - so they suit aircraft.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2019, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'N5', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'their COP is higher than that of vapour compression systems', false, 1), ('B', 'they need no compressor or turbine', false, 2), ('C', 'they are light per tonne of refrigeration and the refrigerant (air) is free, safe and available from the engine compressor', true, 3), ('D', 'air has a high latent heat', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N5';
commit;
