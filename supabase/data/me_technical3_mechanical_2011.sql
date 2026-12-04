-- ME Paper III (Technical, Mechanical Engineering): BCSE 2011, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'mechanical-engineering', 'Mechanical Engineering' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'mechanical-engineering') is null then raise exception 'unknown specialisation mechanical-engineering'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Atmospheric pressure expressed in terms of water column is', null, 'h = p/(ρg) = 101 325/(1000 x 9.81) ≈ 10.3 m of water.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'M2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '10.30 metres', true, 1), ('B', '8.5 metres', false, 2), ('C', '7.5 metres', false, 3), ('D', '9.81 metres', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'For laminar flow through a circular pipe', null, 'Laminar (Hagen-Poiseuille) flow has a parabolic profile; the centre-line velocity is twice the mean velocity.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'M3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'the maximum velocity = 1.5 times the average velocity', false, 1), ('B', 'the maximum velocity = 2.0 times the average velocity', true, 2), ('C', 'the maximum velocity = 2.5 times the average velocity', false, 3), ('D', 'none of the above', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Figure 1 shows a curve with velocity gradient (du/dy) along the x-axis and viscous shear stress τ along the y-axis. The curve A in Figure 1 corresponds to', null, 'Curve A passes through the origin but is not a straight line (shear stress rises less than in proportion - shear thinning), so the fluid is non-Newtonian; a Newtonian fluid gives a straight line through the origin, an ideal fluid lies on the x-axis.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), '/papers/me/tech3-mechanical-2011-fluid-curve.png')
  returning id
)
insert into me_q select 'M4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Non-Newtonian fluid', true, 1), ('B', 'Newtonian fluid', false, 2), ('C', 'Ideal solid', false, 3), ('D', 'Ideal fluid', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'If the velocity, pressure, density etc. change at a point with respect to time, the flow is called', null, 'Flow in which velocity, pressure or density at a point change with time is unsteady; uniform/ non-uniform refers to change with position.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'M5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Compressible', false, 1), ('B', 'Incompressible', false, 2), ('C', 'Unsteady', true, 3), ('D', 'Uniform', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Supercharging is the process of', null, 'A supercharger (or turbocharger) compresses the intake air so that the charge density is above atmospheric, letting more fuel burn and raising power.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Providing forced cooling air', false, 1), ('B', 'Raising the exhaust pressure', false, 2), ('C', 'Injecting compressed air to remove the combustion products fully', false, 3), ('D', 'Supplying the engine with air at a density greater than the density of the surrounding atmosphere', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Hydrostatic stress results in the following', null, 'A hydrostatic (equal all-round) stress produces only equal normal (linear) strains and a change of volume; there is no shear stress, hence no shear strain.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'M7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'None', false, 1), ('B', 'Both linear and shear strains', false, 2), ('C', 'Linear strain', true, 3), ('D', 'Shear strain', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Pistons of diesel engines are usually cooled by', null, 'Pistons of medium and large diesel engines are cooled by lubricating oil sprayed or circulated under the crown; the cylinder jackets are water-cooled.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'M8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Lubricating oil', true, 1), ('B', 'Fuel oil', false, 2), ('C', 'Air', false, 3), ('D', 'Water', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'For minimum work input in a two-stage compression process, the intermediate pressure is the', null, 'Work is minimum when the pressure ratio is equal in both stages: p2 = √(p1 p3), the geometric mean.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'M9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Arithmetic mean of suction and discharge pressures', false, 1), ('B', 'Hyperbolic mean of suction and discharge pressures', false, 2), ('C', 'Geometric mean of suction and discharge pressures', true, 3), ('D', 'Logarithmic mean of suction and discharge pressures', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which one of the following represents an open thermodynamic system?', null, 'In a centrifugal pump both mass (water) and energy cross the boundary - an open system (control volume); a pressure cooker and bomb calorimeter are closed.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'M10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Manual ice cream freezer', false, 1), ('B', 'Pressure cooker', false, 2), ('C', 'Bomb calorimeter', false, 3), ('D', 'Centrifugal pump', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Isentropic flow is', null, 'Isentropic means constant entropy, which for a process is reversible and adiabatic.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'M11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M11' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Irreversible adiabatic flow', false, 1), ('B', 'Frictionless reversible flow', false, 2), ('C', 'Ideal fluid flow', false, 3), ('D', 'Reversible adiabatic flow', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The centre of buoyancy is the', null, 'The buoyant force acts through the centroid of the volume of fluid displaced - the centre of buoyancy.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'M12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M12' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Point of intersection of the buoyant force and the centre line of the body', false, 1), ('B', 'Centre of the volume of the displaced fluid', true, 2), ('C', 'Point of intersection of the buoyant force and the gravitational force', false, 3), ('D', 'Centre of gravity of the body', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In an air-water vapour mixture, the saturation temperature corresponding to the partial pressure of the water vapour is called the', null, 'The dew point is the saturation temperature at the partial pressure of the water vapour; cooling the air below it causes condensation.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'M13', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M13' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Dew point temperature', true, 1), ('B', 'Dry bulb temperature', false, 2), ('C', 'Adiabatic saturation temperature', false, 3), ('D', 'Wet bulb temperature', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'An organization''s process strategy', null, 'Process strategy (Heizer and Render) is the approach to transforming resources into goods and services; it must meet constraints such as cost and has a long-run effect on efficiency and flexibility.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'M14', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M14' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'will have a long-run impact on efficiency and production', false, 1), ('B', 'must meet various constraints, including cost', false, 2), ('C', 'all the above', true, 3), ('D', 'is concerned with how resources are transformed into goods and services', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A product-focused process is commonly used to produce', null, 'Product-focused (continuous/ repetitive) processes suit high volume and low variety; process-focused (job shop) processes suit low volume and high variety.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'M15', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M15' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'low-volume, high-variety products', false, 1), ('B', 'low-variety products at either high or low volume', false, 2), ('C', 'high-volume, high-variety products', false, 3), ('D', 'high-volume, low-variety products', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Computer-integrated manufacturing (CIM) includes manufacturing systems that have', null, 'CIM is a manufacturing system in which CAD, flexible manufacturing systems, inventory control, warehousing and shipping are integrated by computer.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'M16', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M16' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Robots, automated guided vehicles and transfer equipment', false, 1), ('B', 'Computer-aided design, a flexible manufacturing system, inventory control, warehousing and shipping integrated', true, 2), ('C', 'Automated guided vehicles, robots and process control', false, 3), ('D', 'Transaction processing, management information systems and decision support systems integrated', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following statements is valid for the linkage shown in Figure 2?', null, 'The link is pivoted at its middle, so the input and output arms are equal: forces are equal (mechanical advantage 1) and the output moves opposite to the input - a reverse-motion linkage.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), '/papers/me/tech3-mechanical-2011-linkage.png')
  returning id
)
insert into me_q select 'M17', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M17' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Output force greater than input force; direction of motion reversed', false, 1), ('B', 'Input and output forces are equal; direction of motion the same', false, 2), ('C', 'Input and output forces are equal; direction of motion reversed', true, 3), ('D', 'Output force smaller than input force; direction of motion the same', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The air compressor shown in Figure 3 is driven via a pulley system from a motor running at 300 r/min. What is the rotation frequency of the compressor shaft?', null, 'N1 d1 = N2 d2: N2 = 300 x 80/200 = 120 r/min (the larger driven pulley turns more slowly).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), '/papers/me/tech3-mechanical-2011-pulley.png')
  returning id
)
insert into me_q select 'M18', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M18' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '102 r/min', false, 1), ('B', '120 r/min', true, 2), ('C', '750 r/min', false, 3), ('D', '201 r/min', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A turboprop engine has the following additional feature over the turbojet:', null, 'A turboprop is a gas turbine whose turbine drives a propeller through a reduction gearbox; most thrust comes from the propeller.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'M19', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M19' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Starting engine', false, 1), ('B', 'Propeller', true, 2), ('C', 'Diffuser', false, 3), ('D', 'Turbine and combustion chamber', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The welding process in which a bare wire is used as the electrode, granular flux is used, and which is characterised by high-speed welding, is known as', null, 'Submerged arc welding uses a continuously fed bare wire under a blanket of granular flux; it gives high deposition and high welding speed.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'M22', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M22' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Gas metal arc welding', false, 1), ('B', 'Shielded arc welding', false, 2), ('C', 'Plasma arc welding', false, 3), ('D', 'Submerged arc welding', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M22';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The break-even point can be lowered by', null, 'BEP = fixed cost/(price - variable cost per unit); reducing the variable cost increases the contribution per unit and lowers the BEP.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'M23', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M23' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Reducing the variable cost', true, 1), ('B', 'Decreasing the slope of the income line', false, 2), ('C', 'Increasing the variable costs', false, 3), ('D', 'Increasing the fixed costs', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M23';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'An axle is a machine part that is subjected to', null, 'An axle supports rotating parts and carries transverse loads, so it is under bending; unlike a shaft it transmits no (or negligible) torque.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'M26', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M26' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Twisting moment only', false, 1), ('B', 'Twisting moment and axial load', false, 2), ('C', 'Bending moment and axial load', false, 3), ('D', 'Transverse loads and bending moment', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M26';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A wire rope is designated as 6 x 9. The numbers 6 and 9 respectively stand for', null, 'Wire ropes are designated by number of strands x number of wires per strand: 6 x 9 = six strands of nine wires each (others: 6 x 19, 6 x 37).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'M28', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M28' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Rope diameter and the number of wires', false, 1), ('B', 'Number of strands and the number of wires in each strand', true, 2), ('C', 'Rope diameter and the number of strands', false, 3), ('D', 'Number of wires and the number of strands', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M28';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'If a rod expands freely due to heating, it will develop', null, 'Thermal stress arises only if expansion is restrained; a rod free to expand develops no stress.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'M29', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M29' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'No stress', true, 1), ('B', 'Compressive stress', false, 2), ('C', 'Thermal stress', false, 3), ('D', 'Bending stress', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M29';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following materials is used to make the crankshaft of an automobile engine?', null, 'Crankshafts are made of iron-based materials - forged carbon or alloy steel (e.g. nickel-chrome) or nodular cast iron; aluminium and copper are not used, and chromium is only an alloying element.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'M30', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M30' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Cr', false, 1), ('B', 'Cu', false, 2), ('C', 'Al', false, 3), ('D', 'Fe', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M30';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A hydraulic press has a ram of 15 cm diameter and a plunger of 2 cm diameter. The stroke of the plunger is 20 cm and the weight lifted is 800 kgf. If the distance moved by the weight is 1 metre in 20 minutes, what is the force applied on the plunger? (W = F/a x A, where W = weight lifted, F = force applied on the plunger, a = area of plunger, A = area of ram)', 'By Pascal''s law the pressure is the same under the plunger and under the ram: F/a = W/A, so F = W x a/A.
Area of plunger a = π/4 x (2)² = 3.142 cm². Area of ram A = π/4 x (15)² = 176.71 cm². A/a = (15/2)² = 56.25.
F = 800 x 3.142/176.71 = 800/56.25 = 14.22 kgf (about 14.22 x 9.81 = 139.5 N).
The other data do not change this force; they give the number of strokes: each 20 cm plunger stroke displaces 20 x 3.142 = 62.8 cm³, which raises the ram by 62.8/176.71 = 0.356 cm. To raise the weight 1 m (100 cm) needs 100/0.356 = about 281 strokes, i.e. about 14 strokes per minute over 20 minutes. Work done = 800 kgf x 1 m = 800 kgf·m, the same as F x total plunger travel = 14.22 x (281 x 0.2 m) ≈ 800 kgf·m (friction neglected).', null, '[{"point": "Areas: a = π/4 x 2² = 3.142 cm²; A = π/4 x 15² = 176.7 cm² (ratio A/a = 225/4 = 56.25)", "marks": 1.5}, {"point": "Pascal''s law: F/a = W/A, so F = W x a/A = 800 x 4/225", "marks": 1}, {"point": "F = 14.2 kgf (about 139.5 N)", "marks": 1.5}, {"point": "Check with the other data: ram rises 20 x 4/225 = 0.356 cm per stroke, so 1 m needs about 281 strokes (about 14 strokes per minute); work 800 kgf·m in 20 min - the force answer does not depend on these (friction neglected)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'S1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'S1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'What are the different classifications of fluids? Briefly define each classification.', 'Fluids are classified by their viscous behaviour (the relation between shear stress τ and velocity gradient du/dy):
1. Ideal fluid: a fluid that is incompressible and has no viscosity, so it offers no resistance to shear. It does not exist in reality but simplifies analysis.
2. Real fluid: any actual fluid, which has viscosity and offers resistance to flow; all fluids in practice are real fluids.
3. Newtonian fluid: a real fluid in which shear stress is directly proportional to the rate of shear strain, τ = μ du/dy, with a constant viscosity at a given temperature - for example water, air, petrol and thin oils. Its τ-du/dy graph is a straight line through the origin.
4. Non-Newtonian fluid: a real fluid in which shear stress is not proportional to the rate of shear strain, so its apparent viscosity changes with the rate of shear - shear-thinning (pseudoplastic) fluids such as blood, paint and polymer solutions, and shear-thickening (dilatant) fluids such as a corn-starch and water mixture.
5. Ideal plastic (Bingham) fluid: a substance that does not flow until the shear stress exceeds a yield value, after which shear stress is proportional to the rate of shear strain - for example toothpaste, sewage sludge and drilling mud.
Fluids may also be classed as compressible (gases, density varies with pressure) or incompressible (liquids, density nearly constant).', null, '[{"point": "Ideal fluid: incompressible and inviscid (zero viscosity, no shear stress) - imaginary", "marks": 1}, {"point": "Real fluid: has viscosity, offers resistance to shear - all actual fluids", "marks": 1}, {"point": "Newtonian fluid: shear stress directly proportional to rate of shear strain (τ = μ du/dy), constant viscosity - water, air, oils", "marks": 1}, {"point": "Non-Newtonian fluid: shear stress not proportional to rate of shear strain - shear thinning (pseudoplastic, e.g. blood, paint), shear thickening (dilatant, e.g. corn starch suspension)", "marks": 1}, {"point": "Ideal plastic (Bingham) fluid: needs a yield stress before it flows, then stress proportional to rate of strain - e.g. toothpaste, sewage sludge; (also compressible vs incompressible)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'S2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'S2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'What is meant by the term fuel? What are its constituents? Write two advantages of gaseous fuel.', 'A fuel is a combustible substance which, when burnt in air or oxygen, releases heat energy that can be used economically for domestic and industrial purposes (heating, power generation, transport). Fuels are solid (coal, wood), liquid (petrol, diesel) or gaseous (natural gas, LPG, producer gas), and natural or manufactured.
Constituents: the combustible elements are carbon and hydrogen (and some sulphur), which release heat when oxidised; a fuel also contains oxygen, nitrogen, moisture and ash (incombustible mineral matter). In proximate analysis a solid fuel is described by moisture, volatile matter, fixed carbon and ash; in ultimate analysis by C, H, O, N, S and ash.
Advantages of gaseous fuels (any two): (1) they mix intimately with air, so combustion is complete with little excess air, giving high efficiency and no smoke, soot or ash; (2) the flame is easily lit, controlled and regulated; (3) they can be conveyed by pipelines without handling; (4) they give high flame temperatures and can be preheated; (5) they are clean and need no ash disposal.', null, '[{"point": "Fuel: a combustible substance which, when burnt in air (oxygen), releases heat energy that can be used economically; solid, liquid or gaseous", "marks": 1.5}, {"point": "Constituents: combustible - carbon, hydrogen, (sulphur); others - oxygen, nitrogen, moisture, ash/ mineral matter (proximate: moisture, volatile matter, fixed carbon, ash)", "marks": 1.5}, {"point": "Two advantages of gaseous fuel (any two): mixes easily with air - complete combustion with little excess air, no smoke or ash; easily controlled and lit, flexible; carried by pipelines; high flame temperature/ efficiency; clean, no storage space for ash", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'S3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'S3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Describe the properties of tungsten carbide as a cutting tool material and its applications.', 'Tungsten carbide (cemented carbide) is made by powder metallurgy: fine grains of tungsten carbide (WC) are mixed with a cobalt binder (about 6-12%), pressed and sintered. Titanium and tantalum carbides are added for steel-cutting grades, and many inserts are coated with TiN, TiC or Al2O3.
Properties: (1) very high hardness (about 88-93 HRA) and red/ hot hardness - it keeps its hardness up to about 900-1000 °C; (2) high wear resistance, so the tool life is long; (3) cutting speeds about 3-5 times those of high-speed steel; (4) high compressive strength and high modulus (rigid tool, good finish and accuracy); (5) but it is brittle, with low toughness and transverse rupture strength, so it chips under shock, vibration or interrupted cuts unless the machine is rigid; (6) it cannot be forged or easily ground to shape, so it is used as brazed tips or clamped indexable inserts on steel shanks; (7) it is costlier than HSS. Grades are chosen by ISO classes P (steels), M (stainless) and K (cast iron, non-ferrous).
Applications: high-speed turning, facing, boring, milling and drilling of cast iron, steels, non-ferrous metals and abrasive materials such as plastics and wood composites; throw-away inserts on CNC machines and mass production; also wire-drawing and press dies, rock-drill and mining bits, and wear-resistant parts.', null, '[{"point": "Nature: cemented carbide - fine tungsten carbide grains bonded with cobalt (6-12%) by powder metallurgy (sintering); often with TiC/ TaC, coated grades (TiN, TiC, Al2O3)", "marks": 1}, {"point": "Properties: very high hardness (about 88-93 HRA) and hot hardness up to about 1000 °C; high wear resistance; high compressive strength and stiffness; cutting speeds 3-5 times HSS; but brittle, low toughness, sensitive to shock/ vibration, costly; cannot be forged - used as brazed or clamped (indexable) tips", "marks": 2.5}, {"point": "Applications: turning, milling, boring and drilling of cast iron, steels, non-ferrous metals and abrasive materials at high speed; mass production/ CNC inserts; dies, wire-drawing dies, rock drill bits, wear parts", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'S4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'S4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1
Bhutan is an agrarian society depending mostly on agricultural produce. Moreover, due to the geographical location, most of the villages are situated in the most difficult terrain. Although there are ample opportunities for the economic development of the remote villages through agricultural activities, it is constrained by their inaccessibility to the markets where they could sell their agricultural produce. The Royal Government has prioritised the construction of farm roads to provide access and boost the economic development of the villages. Construction machinery plays an important role in the construction of farm roads. Effective management of the fleet of construction machinery is crucial for the construction of farm roads.
You are the Manager and Mechanical Engineer for the construction of farm roads.

1. How would you manage the fleet of construction machinery for the farm-road works? (25 marks)', 'Managing the fleet means having the right machines, in good condition, with trained people and good records, at the right site at the right time, at the least cost.
1. Planning and selection: survey each farm road (length, terrain, rock or soil, gradients, water crossings, access) and estimate the quantities of excavation, rock cutting, filling and compaction. Select the right type, size and number of machines for narrow mountain roads - excavators/ backhoe loaders, small dozers, rock breakers and compressors, rollers, tippers, water tankers. Decide what to own and what to hire (from the Government''s equipment hiring units or private owners) based on utilisation and cost. Standardise makes and models so that spare parts, tools and operator skills are common.
2. Organisation and people: set up a fleet management cell with a fleet manager, supervisors, mechanics, electricians, store keepers and operators, each with clear duties. Keep a central workshop for major repairs and overhauls, and mobile service vans or site workshops for routine servicing and breakdowns in remote places. Recruit and train certified operators and mechanics, train them in daily checks, correct operation on slopes and safety, and motivate them with incentives linked to machine availability and output.
3. Records and control: give every machine a register and history card recording hour-meter readings, fuel and oil used, servicing, breakdowns, repairs and costs. Operators fill daily log books. Monthly reports show availability, utilisation, fuel consumption and cost per hour or per cubic metre, so that poor machines and operators are identified. Use GPS/ telematics where possible to track location, working hours and idling. Prepare an annual budget for fuel, parts, repairs and replacement.
4. Maintenance and stores: run a planned preventive maintenance programme based on hour-meter readings and the manufacturers'' schedules (daily, 250, 500, 1000-hour services), lubrication charts and regular inspections, with condition monitoring (oil analysis, wear checks). Keep a spare parts store controlled by ABC analysis with minimum and reorder levels; stock fast-moving parts (filters, belts, hoses, teeth, cutting edges, tyres) near the sites. Control the issue of fuel and lubricants. Replace machines that have reached their economic life.
5. Safety and environment: safe working on slopes, protection of workers, proper disposal of spoil, and slope protection to avoid landslides that damage both the road and the machines.', null, '[{"point": "Planning and selection: survey of terrain and work quantities; right type, size and number of machines (excavators/ backhoes, dozers, rollers, tippers, rock breakers, compressors) matched to narrow hilly roads; own vs hire decision; standardise makes/ models for parts and skills", "marks": 6}, {"point": "Organisation: fleet/ equipment cell - fleet manager, mechanics, operators, store keeper; clear roles; central workshop plus mobile/ field service units near sites; trained and certified operators, incentives, safety training", "marks": 6}, {"point": "Records and information: register and history card for every machine (hours, fuel, repairs, cost), daily log books, utilisation and availability reports, GPS/ telematics where possible; cost control - owning and operating cost per hour, budget", "marks": 6}, {"point": "Maintenance system and stores: planned preventive maintenance by hour meter (manufacturer schedules), lubrication charts, inspections; spare parts inventory (ABC analysis, minimum stock, fast-moving parts at site), fuel and lubricant control; replacement policy for old machines; safety and environment (spoil disposal, slope protection)", "marks": 7}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 25,
    2700, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mech2011-case1', 1, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 15.0, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 6.0, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 4.0, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1
Bhutan is an agrarian society depending mostly on agricultural produce. Moreover, due to the geographical location, most of the villages are situated in the most difficult terrain. Although there are ample opportunities for the economic development of the remote villages through agricultural activities, it is constrained by their inaccessibility to the markets where they could sell their agricultural produce. The Royal Government has prioritised the construction of farm roads to provide access and boost the economic development of the villages. Construction machinery plays an important role in the construction of farm roads. Effective management of the fleet of construction machinery is crucial for the construction of farm roads.
You are the Manager and Mechanical Engineer for the construction of farm roads.

2. What would be your strategy to deploy the construction machinery efficiently, especially to reduce the downtime of the machines? (25 marks)', 'Downtime comes from breakdowns, waiting for parts or mechanics, poor scheduling, bad weather and shifting between sites. My strategy would be:
1. Plan the deployment: prepare a work programme for all farm roads, grouping nearby sites so machines move less and a service team can cover them. Schedule heavy earthwork in the dry season and use the monsoon for maintenance and overhauls. Sequence the work so that machines are balanced - for example enough tippers for each excavator so that neither waits - and avoid sending machines to sites that are not ready (approvals, land, survey). Move machines on low-bed trailers to avoid wear on long drives. Set utilisation targets and reassign idle machines quickly.
2. Prevent breakdowns: make operators do daily checks (oil, coolant, tyres/ tracks, greasing, leaks) recorded in log books; carry out scheduled servicing at the site by hour meter; use condition monitoring - oil analysis, temperature and vibration checks, wear measurement of undercarriage and teeth - to repair before failure; carry out major overhauls in the off season.
3. Repair quickly when a breakdown happens: keep mobile workshop vans with skilled mechanics in each cluster, hold critical and fast-moving spares at site stores, keep exchange units (pumps, starters, hydraulic cylinders) for quick replacement, arrange service agreements with dealers for major repairs, and keep a standby machine or hire arrangement so work does not stop. Good communication (mobile phone/ radio) lets the site report faults immediately.
4. Use the machines correctly: trained, certified operators who do not overload machines or misuse them on steep slopes; avoid unnecessary idling; fix responsibility for each machine with an operator.
5. Measure and improve: record availability, utilisation, mean time between failures (MTBF) and mean time to repair (MTTR), and analyse the causes of downtime (Pareto analysis) each month; act on the main causes - for example a particular part, operator or machine model. Reward crews with high availability. Replace machines whose repair costs and downtime exceed their economic life, and standardise the fleet.
With these measures the fleet''s availability can be kept high (for example above 85%), farm roads are completed on time and at lower cost, and villages get access to markets sooner.', null, '[{"point": "Deployment planning: schedule by season (dry season cutting, avoid monsoon), cluster sites to reduce shifting, sequence works and balance machines (excavator-tipper matching, avoid idle waiting), plan transport on low-beds; utilisation targets", "marks": 7}, {"point": "Preventive and predictive maintenance: daily operator checks, scheduled servicing at site, condition monitoring (oil analysis, vibration, wear), seasonal overhauls in the off season; reliability-centred approach for critical machines", "marks": 6}, {"point": "Fast breakdown response: mobile repair units, critical spares at site, standby/ hired backup machines, agreements with dealers, trained multi-skilled mechanics, communication (phone/ radio), modular component exchange", "marks": 6}, {"point": "Monitoring and continuous improvement: track availability, MTBF, MTTR, downtime causes (Pareto), operator training on correct use, accountability, incentives; review and replace old/ unreliable machines; KPIs reported monthly", "marks": 6}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 25,
    2700, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mech2011-case1', 2, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 15.0, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 6.0, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 4.0, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2
The Government of Bhutan is developing the Thimphu TechPark (TTP) on 18 acres of land at Wangchutaba. The TTP will promote IT/ ITeS services in the country, including the establishment of a Business Technology Centre and an incubation centre to promote entrepreneurial activity.
You are an enterprising entrepreneur. Decide what type of IT-based industry you would like to set up so that it will not only provide employment opportunities to Bhutanese youth but also contribute towards the economic development of Bhutan.

1. What type of IT-based industry would you set up in the TechPark? Describe it and how you would establish it. (20 marks)', 'I would set up an IT-enabled services and software development company in the Thimphu TechPark, offering business process outsourcing (back-office work, data entry and digitisation of records, customer support), web and mobile application development, and digital media (graphics and animation).
Why this industry: it suits Bhutan''s conditions - it needs educated, English-speaking young people rather than land, raw materials or heavy transport; it is clean and fits the environmental policy; and the TechPark provides what it needs - reliable power, high-speed internet, ready office space, the Business Technology Centre and an incubation centre.
Markets and services: domestic clients (government agencies digitising records and services, banks, insurance, telecoms, hotels) and export clients in India and further away for back-office and software work; also local niche work such as Dzongkha-language software and digital content.
How I would establish it: (1) prepare a business plan with market study, costs and cash flow; (2) register the company and obtain licences (and partner with an established foreign company if useful for clients and know-how); (3) arrange finance - own capital, bank loans and investors; (4) lease space in the TTP and set up computers, servers, software and secure network with a backup link; (5) recruit graduates and train them in the required skills; (6) adopt quality and data-security standards (for example ISO 9001 and ISO 27001) so clients trust us; (7) start with a few clients and grow.
Risks and how to handle them: skills gaps (in-house training and links with colleges), the small domestic market (export and partnerships), connectivity cost and outages (redundant links), and competition from bigger countries (specialise and offer good quality and reliability).', null, '[{"point": "Clear choice with justification: e.g. software development and IT-enabled services (BPO/ back-office, data entry and digitisation, call centre, animation/ media, app and web development, e-government services) - suits English-speaking educated youth, clean, no heavy transport", "marks": 6}, {"point": "Description: services/ products, target markets (domestic agencies, banks, export to India and others), use of TTP facilities (reliable power, high-speed internet, incubation centre, Business Technology Centre)", "marks": 5}, {"point": "Establishment: business plan, licences (registration, FDI/ partnership if needed), finance (bank loan, own funds, investors), space lease in TTP, hardware/ software, recruitment and training, quality standards (ISO, data security)", "marks": 5}, {"point": "Risks and solutions: skills gap - training; small domestic market - export, partners; connectivity cost/ redundancy; competition - niche (Dzongkha computing, digitisation of records)", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Bhutan''s IT sector, TechPark facilities and policies given in general terms (the case is the 2011 plan; TTP opened in 2012): expert to confirm."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mech2011-case2', 1, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 12.0, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.0, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.0, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2
The Government of Bhutan is developing the Thimphu TechPark (TTP) on 18 acres of land at Wangchutaba. The TTP will promote IT/ ITeS services in the country, including the establishment of a Business Technology Centre and an incubation centre to promote entrepreneurial activity.
You are an enterprising entrepreneur. Decide what type of IT-based industry you would like to set up so that it will not only provide employment opportunities to Bhutanese youth but also contribute towards the economic development of Bhutan.

2. How would your industry provide employment opportunities to Bhutanese youth? (15 marks)', '1. Direct employment: an IT/ ITeS company is labour-intensive. It would employ software developers, web and graphic designers, data-entry and digitisation operators, customer-service agents, network and IT support staff, quality controllers, accountants and managers. Graduates and also class XII leavers (for data entry and support work) can be employed, and the number grows as contracts increase - from tens of staff to a few hundred.
2. Skills development: every recruit gets induction and on-the-job training, and promising staff are sponsored for certification courses. I would offer internships to students of the colleges of the Royal University of Bhutan and other institutes and work with them on courses that match industry needs. This raises the employability of young people even if they later move elsewhere.
3. Quality jobs: the work is clean, safe office work with clear career paths, suitable for both young men and women, and it keeps educated youth in Bhutan instead of seeking jobs abroad.
4. Indirect jobs and entrepreneurship: the company creates work for suppliers, transport, catering, security and maintenance services; and with the TTP incubation centre, experienced staff can start their own IT firms, creating more jobs.', null, '[{"point": "Direct jobs: programmers, designers, data-entry and customer-service staff, IT support, managers - for graduates and class XII leavers; numbers growing with contracts", "marks": 5}, {"point": "Skills and training: induction and on-the-job training, internships for college students, certification, career paths; partnership with colleges/ training institutes", "marks": 5}, {"point": "Indirect jobs and entrepreneurship: suppliers, transport, catering, maintenance; incubation - staff start their own firms; women and youth friendly, clean office work, reduces urban unemployment and brain drain", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Bhutan''s IT sector, TechPark facilities and policies given in general terms (the case is the 2011 plan; TTP opened in 2012): expert to confirm."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mech2011-case2', 2, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2
The Government of Bhutan is developing the Thimphu TechPark (TTP) on 18 acres of land at Wangchutaba. The TTP will promote IT/ ITeS services in the country, including the establishment of a Business Technology Centre and an incubation centre to promote entrepreneurial activity.
You are an enterprising entrepreneur. Decide what type of IT-based industry you would like to set up so that it will not only provide employment opportunities to Bhutanese youth but also contribute towards the economic development of Bhutan.

3. How would your industry contribute towards the economic development of Bhutan? (15 marks)', '1. Diversifying the economy: Bhutan''s economy depends heavily on hydropower, construction and imports. A knowledge-based IT industry adds a new, clean service sector that does not harm the environment, in line with Gross National Happiness and the country''s environmental commitments.
2. Earnings and revenue: exporting IT and back-office services brings in foreign exchange (including rupees, which Bhutan needs for imports) and earns taxes and rent for the Government; local IT services also replace services that would otherwise be bought from abroad.
3. Productivity of other sectors: the company helps digitise government records and services (e-government), banks, hospitals, schools and businesses, which improves efficiency and service delivery. Applications for agricultural marketing, tourism booking and market information can link remote farmers to markets - supporting the same aim as the farm roads.
4. Human capital and investment: training builds a skilled workforce, foreign partners bring technology and management know-how, successful firms attract foreign direct investment to the TechPark, and staff who start their own firms multiply the effect.
5. Incomes: salaries are spent locally, raising demand for housing, food, transport and other services, which spreads the benefits through the economy.', null, '[{"point": "Diversification: reduces dependence on hydropower and imports; a knowledge-based, green service sector consistent with GNH and environmental policy", "marks": 4}, {"point": "Export earnings and revenue: foreign exchange from IT exports, taxes, rent to TTP; reduces outflow of money for IT services bought abroad", "marks": 4}, {"point": "Productivity and digital economy: e-government, digitised records, better services for banks, businesses, tourism; supports other sectors (agriculture marketing apps, farm-road/ market information)", "marks": 4}, {"point": "Human capital and spill-over: skills, technology transfer, start-ups, attracts investment (FDI), balanced growth, higher incomes and consumption", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Bhutan''s IT sector, TechPark facilities and policies given in general terms (the case is the 2011 plan; TTP opened in 2012): expert to confirm."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mech2011-case2', 3, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Kinematic viscosity of a fluid is defined as', null, 'ν = μ/ρ; SI unit m²/s (1 stokes = 10^-4 m²/s). Dynamic viscosity μ has unit Pa·s (N·s/m²).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2011, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Dynamic viscosity divided by mass density, with SI unit m²/s', true, 1), ('B', 'Mass density divided by dynamic viscosity, with SI unit s/m²', false, 2), ('C', 'Shear stress divided by velocity, with SI unit N/m', false, 3), ('D', 'Dynamic viscosity multiplied by mass density, with SI unit Pa·s', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In forging, the operation of increasing the cross-section of a bar by reducing its length (e.g. to form a bolt head) is called', null, 'Upsetting (heading) shortens and thickens the stock; drawing down (fullering) does the opposite - it lengthens and reduces the cross-section.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2011, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Bending', false, 1), ('B', 'Drawing down', false, 2), ('C', 'Upsetting', true, 3), ('D', 'Piercing', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In gas tungsten arc (TIG) welding of aluminium, alternating current (AC) is generally preferred because it', null, 'In the electrode-positive half cycle the arc breaks up the tough aluminium oxide (cathodic cleaning); in the electrode-negative half cycle the electrode cools and penetration improves - AC balances both.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2011, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Gives oxide-cleaning action in the electrode-positive half cycle while keeping the tungsten electrode cooler than DC electrode-positive', true, 1), ('B', 'Avoids the need for a high-frequency arc start', false, 2), ('C', 'Needs no shielding gas', false, 3), ('D', 'Gives the deepest penetration of all current types', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The Sommerfeld number is a dimensionless number used in the design of', null, 'S = (r/c)² μN/P combines bearing dimensions, viscosity, speed and unit load; charts of S against eccentricity and friction are used to design hydrodynamic journal bearings.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2011, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'N4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Spur gears', false, 1), ('B', 'Riveted joints', false, 2), ('C', 'Hydrodynamic journal bearings', true, 3), ('D', 'Helical springs', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In a bolt of uniform strength, the shank is turned down to about the core diameter of the thread (or drilled axially) in order to', null, 'Reducing the shank area to that at the thread root makes stress uniform along the length, so more of the bolt stretches elastically and it absorbs greater shock (impact) energy without failure at the thread.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2011, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'N5', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Increase the static tensile strength of the bolt', false, 1), ('B', 'Make the shank and threaded part equally stressed so the bolt can absorb more shock energy', true, 2), ('C', 'Make the threads easier to cut', false, 3), ('D', 'Reduce the cost of the nut', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N5';
commit;
