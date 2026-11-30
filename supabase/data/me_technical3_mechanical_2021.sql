-- ME Paper III (Technical, Mechanical Engineering): BCSE 2021, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'mechanical-engineering', 'Mechanical Engineering' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'mechanical-engineering') is null then raise exception 'unknown specialisation mechanical-engineering'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In aqua-ammonia and Lithium-bromide water absorption refrigeration systems, the refrigerants used respectively are', null, 'Aqua-ammonia: ammonia is the refrigerant (water the absorbent); LiBr-water: water is the refrigerant (LiBr the absorbent).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'M3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'water and lithium bromide.', false, 1), ('B', 'ammonia and water.', true, 2), ('C', 'lithium bromide and water.', false, 3), ('D', 'ammonia and lithium bromide.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In a coupling rod of a locomotive, each of the four pairs is a', null, 'Each of the four pairs in a locomotive coupling rod (four-bar chain) is a turning pair.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'M5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Rolling pair', false, 1), ('B', 'Screw pair', false, 2), ('C', 'Turning pair', true, 3), ('D', 'Sliding pair', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A Hartnell governor is a', null, 'The Hartnell governor is a spring-loaded centrifugal governor.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Dead weight governor', false, 1), ('B', 'Inertia governor', false, 2), ('C', 'Spring loaded governor', true, 3), ('D', 'Pendulum type governor', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The natural frequency of a semi-definite system (two masses m₁ and m₂ joined by a spring of stiffness k, free to move) is given by', null, 'Semi-definite (free-free) two-mass system: one zero frequency and ω = √[k(m₁ + m₂)/(m₁m₂)].', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'M7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ω = √(m/k)', false, 1), ('B', 'ω = √[(m₁ + m₂)k / (m₁m₂)]', true, 2), ('C', 'ω = √(k/m)', false, 3), ('D', 'ω = √[m₁m₂k / (m₁ + m₂)]', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'When the mass moves perpendicular to the axis of the shaft, it is said to be undergoing', null, 'Particles moving perpendicular to the shaft axis: transverse vibration.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'M8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Transverse vibration', true, 1), ('B', 'Transient vibration', false, 2), ('C', 'Longitudinal vibration', false, 3), ('D', 'Torsional vibration', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The dry bulb temperature lines on the psychrometric chart are', null, 'Dry bulb temperature lines are vertical and (nearly) uniformly spaced on the psychrometric chart.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'M11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M11' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Horizontal and uniformly spaced', false, 1), ('B', 'Curved lines', false, 2), ('C', 'Horizontal and non-uniformly spaced', false, 3), ('D', 'Vertical and uniformly spaced', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Square butt weld is represented by which one of the following symbols? (See the figure.)', null, 'The square butt weld symbol is two parallel lines (here with a convex contour mark above); a triangle is a fillet, a V a single-V butt.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), '/papers/me/tech3-mech-2021-weld-symbols.png')
  returning id
)
insert into me_q select 'M12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M12' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Symbol d (triangle)', false, 1), ('B', 'Symbol b (two parallel vertical lines under a curved line)', true, 2), ('C', 'Symbol c (V under a curved line)', false, 3), ('D', 'Symbol a (right-angled triangle)', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'When a variation in hardness on the surface of a hardened steel is obtained, the defect is called', null, 'Uneven hardness on a hardened surface (areas that did not harden) is the soft spot defect.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'M13', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M13' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Decarburization', false, 1), ('B', 'Soft spot', true, 2), ('C', 'Hard spot', false, 3), ('D', 'Warping', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'When the cutting edge of the tool is dull, then during machining', null, 'A dull cutting edge promotes a built-up edge, giving continuous chips with built-up edge.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'M14', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M14' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'continuous chips are formed.', false, 1), ('B', 'discontinuous chips are formed.', false, 2), ('C', 'no chips are formed.', false, 3), ('D', 'continuous chips with built-up edge are formed.', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The difference between the time available to do the job and the time required to do the job is known as', null, 'Float (slack) = time available - time required for an activity.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'M15', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M15' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Float', true, 1), ('B', 'Duration', false, 2), ('C', 'Constraint', false, 3), ('D', 'Event', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Damper is also known as', null, 'A damper in a vehicle suspension is the shock absorber.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'M16', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M16' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Radius rod', false, 1), ('B', 'Spring', false, 2), ('C', 'Shock absorber', true, 3), ('D', 'Torsion bar', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The operation of removing air trapped from the hydraulic braking system is known as', null, 'Removing trapped air from hydraulic brakes is called bleeding.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'M17', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M17' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Tapping', false, 1), ('B', 'Bleeding', true, 2), ('C', 'Trapping', false, 3), ('D', 'Cleaning', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Absorptivity of a body will be equal to its emissivity', null, 'Kirchhoff''s law: absorptivity = emissivity when the body is in thermal equilibrium with its surroundings.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'M18', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M18' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'at one particular temperature.', false, 1), ('B', 'at critical temperature.', false, 2), ('C', 'at all temperatures.', false, 3), ('D', 'when system is under thermal equilibrium.', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The rate of energy emission from unit surface area through unit solid angle, along normal to the surface is known as', null, 'Energy emitted per unit area per unit solid angle (normal to the surface) is the intensity of radiation.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'M19', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M19' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Transmissivity', false, 1), ('B', 'Emissivity', false, 2), ('C', 'Reflectivity', false, 3), ('D', 'Intensity of radiation', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Change in enthalpy of a system is the heat supplied at', null, 'At constant pressure, heat supplied = change in enthalpy (Q = ΔH).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'M20', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M20' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'constant entropy.', false, 1), ('B', 'constant volume.', false, 2), ('C', 'constant pressure.', true, 3), ('D', 'constant temperature.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M20';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'SCARA is an acronym for', null, 'SCARA = Selective Compliance Assembly (Articulated) Robot Arm.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'M21', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M21' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Sensor Compliance Accuracy Robotic Arm', false, 1), ('B', 'Switch Compliance Assembly Robot Arm', false, 2), ('C', 'Selective Compliance Assembly Robot Arm', true, 3), ('D', 'Switch Compliance Accuracy Robotic Arm', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Fe 360 indicates', null, 'Fe 360 (IS designation) = steel with minimum tensile strength 360 N/mm².', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'M22', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M22' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'steel with minimum tensile strength of 360 N/mm².', true, 1), ('B', 'steel with maximum yield strength of 360 N/mm².', false, 2), ('C', 'steel with minimum yield strength of 360 N/mm².', false, 3), ('D', 'steel with 3.6% Iron.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M22';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The maximum normal stress theory is used for', null, 'Maximum normal (principal) stress theory (Rankine) suits brittle materials.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'M24', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M24' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'plastic materials.', false, 1), ('B', 'non-ferrous materials.', false, 2), ('C', 'brittle materials.', true, 3), ('D', 'ductile materials.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M24';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In levers, the leverage is the ratio of', null, 'Leverage (mechanical advantage of a lever) = effort arm / load arm.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'M25', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M25' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'load arm to effort arm.', false, 1), ('B', 'mechanical advantage to the velocity ratio.', false, 2), ('C', 'load lifted to the effort applied.', false, 3), ('D', 'effort arm to load arm.', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M25';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In a turning moment diagram, the variations of energy above and below the mean resisting torque line is called', null, 'The variations of energy above and below the mean resisting torque line are called fluctuations of energy.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'M26', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M26' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Maximum fluctuation of energy', false, 1), ('B', 'Coefficient of fluctuation of energy', false, 2), ('C', 'None of the above', false, 3), ('D', 'Fluctuation of energy', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M26';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'When a nut is tightened by placing a washer below it, the bolt will be subjected to', null, 'Tightening the nut stretches the bolt shank: tensile stress.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'M27', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M27' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'tensile stress.', true, 1), ('B', 'compressive stress.', false, 2), ('C', 'None of the above', false, 3), ('D', 'shear stress.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M27';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A boot-strap air cooling system has', null, 'The boot-strap air cycle uses two heat exchangers (primary and secondary) with a compressor and turbine on one shaft.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'M29', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M29' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'two heat exchangers.', true, 1), ('B', 'four heat exchangers.', false, 2), ('C', 'three heat exchangers.', false, 3), ('D', 'one heat exchanger.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M29';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A machine working on a Carnot cycle operates between 305K and 260K. The COP when it is operated as a refrigerating machine is', null, 'COP = T₂/(T₁ - T₂) = 260/(305 - 260) = 260/45 = 5.78.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'M30', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M30' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '0.147', false, 1), ('B', '0.247', false, 2), ('C', '6.78', false, 3), ('D', '5.78', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M30';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A Kaplan turbine runner is to be designed to develop 7350 kW. The net available head is 5.5 m. The other relevant data are: speed ratio = 2.08, flow ratio = 0.68, overall efficiency = 60% and diameter of boss = 1/3 of the runner diameter. Make calculations for the runner diameter, its speed and specific speed. (5 marks)', 'Given: P = 7350 kW, H = 5.5 m, Ku = 2.08, Kf = 0.68, ηo = 0.60, Db = D/3; ρ = 1000 kg/m³, g = 9.81 m/s².
Discharge: P = ηo ρ g Q H → Q = 7350 x 10³ / (0.60 x 1000 x 9.81 x 5.5) = 7 350 000 / 32 373 = 227.0 m³/s.
√(2gH) = √(2 x 9.81 x 5.5) = √107.91 = 10.39 m/s.
Flow velocity Vf = Kf √(2gH) = 0.68 x 10.39 = 7.06 m/s.
Flow area: Q = (π/4)(D² - Db²) Vf = (π/4) D² (1 - 1/9) Vf → 227.0 = 0.6981 D² x 7.06 = 4.931 D² → D² = 46.04 → runner diameter D ≈ 6.79 m (boss diameter Db = D/3 ≈ 2.26 m).
Peripheral velocity u = Ku √(2gH) = 2.08 x 10.39 = 21.61 m/s.
Speed: u = πDN/60 → N = 60 x 21.61 / (π x 6.79) = 1296.4 / 21.32 ≈ 60.8 rpm.
Specific speed Ns = N√P / H^(5/4) = 60.8 x √7350 / 5.5^1.25 = 60.8 x 85.73 / 8.42 ≈ 619 (metric, P in kW) - within the usual Kaplan range (about 300-1000).', null, '[{"point": "Discharge: P = ηo ρgQH → Q = 7350 x 10³/(0.6 x 1000 x 9.81 x 5.5) = 227.0 m³/s", "marks": 1}, {"point": "√(2gH) = 10.39 m/s; Vf = 0.68 x 10.39 = 7.06 m/s; Q = (π/4)(D² - Db²)Vf with Db = D/3 → D ≈ 6.79 m (boss ≈ 2.26 m)", "marks": 1.5}, {"point": "u = 2.08 x 10.39 = 21.61 m/s; N = 60u/(πD) ≈ 60.8 rpm", "marks": 1.5}, {"point": "Ns = N√P/H^(5/4) = 60.8 x √7350 / 5.5^1.25 ≈ 619 (P in kW) - in the Kaplan range", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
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
  values ('ME', 'short_answer', 'Write short notes on the following:

a) Compare open cycle and closed cycle refrigeration systems. (2.5 marks)', 'a) Open cycle versus closed cycle refrigeration (air refrigeration):
- Open cycle: the working fluid (air) is itself the refrigerant and is passed directly through the space to be cooled and then exhausted (or recirculated through the space); it works between atmospheric pressure and a higher pressure, so the machine is bulky for a given capacity; moisture in the air can freeze and choke valves and passages; drying equipment is needed. Example: aircraft cabin cooling.
- Closed cycle (dense-air) system: the refrigerant is confined in closed piping and coils and never mixes with the cooled space; it gives up heat to the space through a heat exchanger (evaporator/ refrigerator coil) and is recirculated. Pressures can be above atmospheric throughout, so the machine is smaller with a higher COP, and there is no moisture or freezing problem. Most refrigerators, cold stores and air conditioners use closed (vapour compression) cycles.', null, '[{"point": "Open cycle: working fluid (air) itself is discharged into/ taken from the space being cooled, works near atmospheric pressure, bulky, moisture/ icing problems, used in aircraft cabins; closed cycle: refrigerant confined and recirculated in closed piping, never mixes with the space, can work at higher pressures, smaller and free of moisture, used in most refrigerators/ plants", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mech2021-s2', 1, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'S2a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'S2a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S2a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S2a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S2a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Write short notes on the following:

b) Explain black body and gray body. (2.5 marks)', 'b) Black body: an ideal body that absorbs all radiation falling on it, at every wavelength and from every direction (absorptivity α = 1, reflectivity and transmissivity zero). It is also the best possible emitter at any temperature: emissive power Eb = σT⁴ (Stefan-Boltzmann), ε = 1. A small hole in a large cavity behaves almost as a black body.
Gray body: a body whose emissivity is less than one but is the same at all wavelengths (and is taken as constant with temperature), so its spectral emission is a constant fraction of the black-body curve: E = εσT⁴, with α = ε. Many real engineering surfaces are approximated as gray bodies in radiation calculations.', null, '[{"point": "Black body: absorbs all incident radiation of every wavelength and direction (α = 1), ideal emitter (ε = 1, E = σT⁴), perfect absorber and emitter, a cavity with a small hole approximates it; gray body: emissivity less than 1 but the same at all wavelengths and temperatures (ε constant), E = εσT⁴, α = ε; real surfaces often treated as gray", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mech2021-s2', 2, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'S2b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'S2b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S2b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S2b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S2b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Find the natural frequency of the system shown in the figure: two masses m₁ = 15 kg and m₂ = 10 kg, connected by a spring of stiffness k = 320 N/m, free to move on a smooth horizontal surface. (5 marks)', 'Equations of motion (x₁, x₂ measured from the unstretched position):
m₁ẍ₁ + k(x₁ - x₂) = 0 and m₂ẍ₂ + k(x₂ - x₁) = 0.
Assuming harmonic motion x = X sin ωt: (k - m₁ω²)X₁ - kX₂ = 0 and -kX₁ + (k - m₂ω²)X₂ = 0.
Frequency equation: (k - m₁ω²)(k - m₂ω²) - k² = 0 → ω²[m₁m₂ω² - k(m₁ + m₂)] = 0.
So ω₁ = 0 (the whole system moves as a rigid body - a semi-definite system) and
ω₂ = √[k(m₁ + m₂)/(m₁m₂)] = √[320 x (15 + 10)/(15 x 10)] = √(8000/150) = √53.33 = 7.30 rad/s.
Natural frequency f = ω₂/2π = 7.30/6.283 ≈ 1.16 Hz.
(Equivalently, the node divides the spring; each mass vibrates on its own part of the spring with the same frequency. Amplitude ratio X₁/X₂ = -m₂/m₁ = -2/3: the masses move in opposite directions.)', null, '[{"point": "Semi-definite system: equations m₁ẍ₁ + k(x₁ - x₂) = 0, m₂ẍ₂ + k(x₂ - x₁) = 0; frequency equation ω²[m₁m₂ω² - k(m₁ + m₂)] = 0", "marks": 2}, {"point": "ω₁ = 0 (rigid-body motion); ω₂ = √[k(m₁ + m₂)/(m₁m₂)]", "marks": 1.5}, {"point": "ω₂ = √(320 x 25/150) = √53.33 = 7.30 rad/s; f = 7.30/2π ≈ 1.16 Hz", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), '/papers/me/tech3-mech-2021-two-mass.png')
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
  values ('ME', 'short_answer', 'Define the following (1 mark each):

a) Specific humidity (1 mark)', 'a) Specific humidity (humidity ratio): the mass of water vapour present per kilogram of dry air in a mixture, ω = mv/ma = 0.622 pv/(p - pv) kg/kg of dry air.', null, '[{"point": "Specific humidity (humidity ratio): mass of water vapour per kg of dry air, ω = 0.622 pv/(p - pv)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mech2021-s4', 1, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'S4a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'S4a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S4a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Define the following (1 mark each):

b) Wet bulb temperature (WBT) (1 mark)', 'b) Wet bulb temperature: the temperature recorded by a thermometer whose bulb is covered with a wet wick and exposed to a current of moving air; evaporation cools the bulb, so it reads lower than the DBT unless the air is saturated (close to the adiabatic saturation temperature).', null, '[{"point": "WBT: temperature shown by a thermometer whose bulb is covered by a wet wick in moving air (adiabatic saturation temperature)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mech2021-s4', 2, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'S4b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'S4b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S4b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Define the following (1 mark each):

c) Dry bulb temperature (DBT) (1 mark)', 'c) Dry bulb temperature: the temperature of the air as measured by an ordinary thermometer with a dry bulb, unaffected by the moisture in the air (and shielded from radiation).', null, '[{"point": "DBT: temperature of the air measured by an ordinary thermometer, unaffected by moisture or radiation", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mech2021-s4', 3, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'S4c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'S4c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S4c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Define the following (1 mark each):

d) Dew point temperature (1 mark)', 'd) Dew point temperature: the temperature to which moist air must be cooled at constant pressure (constant moisture content) for the water vapour to begin to condense - the saturation temperature at the vapour''s partial pressure.', null, '[{"point": "Dew point: temperature to which moist air must be cooled at constant pressure for its vapour to start condensing (saturation)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mech2021-s4', 4, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'S4d', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'S4d' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S4d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Define the following (1 mark each):

e) Wet bulb depression (1 mark)', 'e) Wet bulb depression: the difference between the dry bulb and wet bulb temperatures (DBT - WBT); it is zero for saturated air and larger for drier air.', null, '[{"point": "Wet bulb depression: DBT - WBT (zero for saturated air)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mech2021-s4', 5, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'S4e', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'S4e' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S4e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I
Design of machines and machine elements is one of the core responsibilities of mechanical engineers. Answer the following in relation to mechanical engineering design.

1. Describe the general considerations that are required to be taken into account in designing a machine component in detail. (15 marks)', 'When designing a machine component the designer must consider:
1. Type of load and stresses caused by it: static or dynamic, steady or variable, shock or impact loads; tension, compression, shear, bending, torsion and their combinations; fatigue under fluctuating loads and stress concentration at notches and holes.
2. Motion of the parts (kinematics): rectilinear, rotary, oscillating, constant or variable velocity and acceleration - this decides mechanisms, inertia forces and vibration.
3. Selection of materials: strength, stiffness, ductility, toughness, hardness, wear and corrosion resistance, machinability, weldability, weight, cost and availability.
4. Form and size of the parts: shape that carries the load efficiently and can be made easily; size from strength and rigidity calculations with a suitable factor of safety; avoid sharp corners.
5. Frictional resistance and lubrication: losses, wear and heating in bearings, gears, slides; choice of lubricant and lubrication method.
6. Convenient and economical features: easy operation, adjustment and controls placed for the operator; minimum number of parts.
7. Use of standard parts (bolts, bearings, keys, gears, motors): cheaper, interchangeable and readily available spares.
8. Safety of operation: guards, interlocks, fail-safe features, avoidance of sharp edges and pinch points; ergonomics and comfort of the operator.
9. Workshop facilities and manufacturing processes: design to suit the machines and skills available (casting, forging, machining, welding), tolerances and surface finish that can be achieved.
10. Number of components to be manufactured: batch size decides the process (casting/ die-casting for mass production, fabrication for one-off).
11. Cost of construction: material, manufacturing, assembly and operating costs balanced against performance and life.
12. Assembly, maintenance and servicing: easy assembly and dismantling, access for inspection, replacement of wearing parts.
13. Operating environment and reliability: temperature, humidity, dust, corrosion, vibration, noise; expected life and reliability; aesthetics, environmental impact and recyclability.', null, '[{"point": "Type of load and stresses (static, dynamic, impact, fatigue); motion/ kinematics of parts", "marks": 2.5}, {"point": "Selection of materials (strength, stiffness, wear, cost, availability) and form/ size of parts, factor of safety", "marks": 3}, {"point": "Frictional resistance and lubrication; convenient and economical features; use of standard parts", "marks": 2.5}, {"point": "Safety of operation and ergonomics; workshop facilities and manufacturing method; number required (batch size); cost of construction", "marks": 3}, {"point": "Assembling, maintenance, servicing; environmental/ operating conditions (temperature, corrosion), reliability, aesthetics, sustainability", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mech2021-case1', 1, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I
Design of machines and machine elements is one of the core responsibilities of mechanical engineers. Answer the following in relation to mechanical engineering design.

2. Answer the following on ergonomics in machine design.
(i) In relation to mechanical design, explain what you understand by the term ergonomics, with an example. (5 marks)
(ii) Discuss the scope of ergonomics in machine design. (5 marks)
(iii) Explain the man-machine closed loop system in relation to ergonomics with a suitable block diagram. (10 marks) (20 marks)', '(i) Ergonomics (human factors engineering) is the study of the relationship between people, the machines they use and their working environment, and the application of anatomy, physiology and psychology to design machines and workplaces that fit human capabilities and limitations. Its aims are comfort, safety, less fatigue, fewer errors and higher efficiency. Example: the controls of a lathe (hand wheels, levers and switches) are placed within easy reach of a standing operator at elbow height, with hand-wheel diameters and forces suited to the hand, and an emergency stop that is large, red and easy to hit; a car seat, steering wheel and pedals adjustable for different drivers.
(ii) Scope of ergonomics in machine design: (1) design of displays - dials, scales, indicators and warning lights that are easy to read without error; (2) design of controls - shape, size, force needed, location, direction of movement (compatible with the display), coding by colour/ shape; (3) anthropometry - workplace layout, heights of benches and machines, seat dimensions, reach and clearance using body measurements of the users; (4) working environment - lighting, noise, vibration, temperature, ventilation and dust; (5) reducing physical and mental fatigue, repetitive strain and errors; (6) safety - guards, emergency stops, safe access; (7) appearance, colour and finish that make the machine pleasant to use.
(iii) Man-machine closed loop system: the operator and the machine form a closed loop. The machine presents information on its displays (speed, temperature, position). The operator senses it (eyes, ears, touch), the brain interprets it and decides what to do, and the operator acts on the controls (hands, feet). The machine responds through its mechanism to give an output, which changes the display again - this is feedback, closing the loop. The environment (light, noise, heat, vibration) acts on both man and machine.
Block diagram (drawn): [Machine: displays] → (information) → [Human: sensing organs → brain (processing, decision) → motor organs (hands/feet)] → (action) → [Machine: controls → mechanism → output] → back to displays; with an outer box for the environment.
Ergonomic design makes each link in this loop work well: displays easy to read, controls easy and natural to operate, and loads on the operator within human limits, so that the system''s overall performance and safety are high.', null, '[{"point": "(i) Ergonomics (human factors engineering): study of the person-machine-environment relationship, fitting the machine and workplace to human capabilities for comfort, safety, efficiency; example - height and position of controls, steering wheel, handle size, seat design, display layout", "marks": 5}, {"point": "(ii) Scope: design of displays (dials, indicators) and controls (shape, size, force, location, direction of motion); anthropometry - workplace and seat dimensions, reach; working environment (lighting, noise, vibration, temperature, ventilation); reducing fatigue and errors; safety; aesthetics and colour", "marks": 5}, {"point": "(iii) Closed loop: machine displays → human senses (eyes, ears) → brain processes/ decides → hands/ feet operate controls → machine responds → output again displayed (feedback); environment acts on both; block diagram drawn with arrows and feedback loop; designer must match displays/ controls to human ability", "marks": 10}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mech2021-case1', 2, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 12.0, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.0, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.0, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I
Design of machines and machine elements is one of the core responsibilities of mechanical engineers. Answer the following in relation to mechanical engineering design.

3. Answer the following on standardization in machine design.
(i) Define standardization and discuss its advantages and disadvantages in machine design. (10 marks)
(ii) Describe international, national and company standards with examples. (5 marks) (15 marks)', '(i) Standardization is the process of defining and applying obligatory norms (standards) to which the characteristics of a product must conform - its dimensions, shape, materials, tolerances, testing methods, designations and quality. In machine design it means using standard sizes and specifications for components such as bolts and nuts, keys, bearings, gears (modules), shafts, pipes, wire gauges and materials, often based on preferred numbers.
Advantages: (1) interchangeability of parts and easy replacement; (2) mass production of standard parts at lower cost; (3) fewer varieties, so smaller inventories and simpler spare-part management; (4) the designer uses ready data, catalogues and tested parts, saving design time; (5) consistent quality and reliability because standard parts are proven; (6) easier maintenance and servicing; (7) better communication between designer, manufacturer and buyer through common terms and drawings; (8) supports trade and export.
Disadvantages: (1) restricts the designer''s freedom and may discourage innovation; (2) a standard part may not be the best (lightest or cheapest) for a particular application; (3) changing to a new standard is costly and can make existing products and tooling obsolete; (4) standards may lag behind new technology.
(ii) International standards are prepared by international bodies and accepted by many countries - e.g. ISO (International Organization for Standardization: ISO metric screw threads, ISO system of limits and fits, ISO 9001 quality management) and IEC (electrical). National standards are prepared by a country''s standards body - e.g. Bureau of Indian Standards (IS 1367 fasteners), British Standards (BS), German DIN, American ANSI/ ASTM/ ASME, Japanese JIS; Bhutan has the Bhutan Standards Bureau. Company standards are prepared by a firm for its own use, usually a selection from national standards suited to its products - e.g. a company''s list of preferred fastener sizes, materials, drawing practice and design procedures.', null, '[{"point": "(i) Definition: obligatory norms for sizes, materials, shapes, tolerances, tests, designations of products (e.g. preferred numbers, standard bolts, bearings)", "marks": 2}, {"point": "(i) Advantages: interchangeability, lower cost by mass production, reduced inventory/ spares, easier design (data, catalogues), quality and reliability, easy replacement and maintenance, less variety, better communication; disadvantages: limits innovation/ freedom of design, may not be optimum for a particular application, cost of changeover, can make products obsolete", "marks": 8}, {"point": "(ii) International: ISO, IEC (e.g. ISO metric threads, ISO 9001); national: BIS/ IS (India), BS, DIN, ASTM/ ANSI, JIS, Bhutan Standards Bureau; company: in-house standards for a firm''s parts, drawing practices, materials (e.g. a company''s standard fasteners list)", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mech2021-case1', 3, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'C1Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C1Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II
Describe what you understand by Industry 4.0 with sufficient details and suitable block diagrams.

Describe Industry 4.0 with sufficient details and suitable block diagrams, covering:
(i) Characteristic features and major building blocks of Industry 4.0 technologies.
(ii) Relevance and roles of mechanical engineers for Industry 4.0 technologies.
(iii) Key infrastructure required for the adoption of Industry 4.0 technologies.
(iv) Likely impact on socio-economic development and feasibility in the country.
(v) Issues, challenges and possible interventions.
(vi) Policy and regulatory changes likely to be needed for successful introduction of the technology. (50 marks)', '(i) Industry 4.0 (the fourth industrial revolution) is the digital transformation of manufacturing and related industries by linking physical machines and processes with digital systems - cyber-physical systems that sense, communicate, analyse data and act with little human intervention. (Industry 1.0: steam and mechanisation; 2.0: electricity and mass production; 3.0: electronics, computers and PLC automation; 4.0: connectivity, data and intelligence.)
Characteristic features: interconnection of machines, devices, sensors and people (Internet of Things); information transparency through a virtual copy of the physical world; decentralised, autonomous decisions by cyber-physical systems; technical assistance to humans (visualisation, robots for unsafe tasks); real-time capability; flexibility, modularity and mass customisation; horizontal (supply chain) and vertical (shop floor to enterprise) integration.
Major building blocks: (1) Industrial Internet of Things (sensors, actuators, connectivity); (2) big data and analytics; (3) cloud and edge computing; (4) artificial intelligence and machine learning; (5) autonomous and collaborative robots; (6) simulation and digital twins; (7) additive manufacturing (3D printing); (8) augmented and virtual reality; (9) cybersecurity; (10) system integration.
Block diagram (drawn): Physical layer (machines, sensors, actuators, robots) → connectivity layer (IIoT gateways, networks) → data layer (cloud/ edge storage, big data) → analytics and AI layer (digital twin, predictive models) → application layer (smart production, predictive maintenance, supply chain, dashboards) → feedback to the machines; cybersecurity spans all layers.
(ii) Relevance and roles of mechanical engineers: they design the machines and mechanical systems that Industry 4.0 connects, so they must design "smart" machines with built-in sensors and actuators (mechatronics); build and use simulation and digital twins (CAD/ CAE/ FEA/ CFD) to optimise designs and processes; apply additive manufacturing for prototypes and spare parts; plan automation and robotic cells; use condition monitoring data (vibration, temperature, oil analysis) for predictive maintenance; optimise energy use and process efficiency; and work in multidisciplinary teams with electrical, electronics and IT engineers. They need new skills in programming, data analytics and control.
(iii) Key infrastructure: reliable, quality electricity; high-speed broadband, fibre and mobile (4G/5G) networks and industrial networks; data centres and cloud services; sensors, PLCs, CNC machines and robots that can be connected; cybersecurity systems; standards for interoperability; trained workforce and training institutes (colleges, TVET); research and testing facilities; financing for technology upgrades; support services and vendors.
(iv) Likely impact on socio-economic development and feasibility in the country (Bhutan): higher productivity and quality, so Bhutanese products can compete in export markets; less waste and energy use; predictive maintenance and remote monitoring for hydropower plants and transmission (large economic value); smart agriculture and food processing; new skilled jobs in automation, data and maintenance, which can attract young graduates; development of start-ups and digital services. Feasibility: Bhutan has clean, reliable hydropower, good mobile coverage and a national push for digital transformation, but a small manufacturing base, small firms with limited capital, few specialised skills and dependence on imported equipment. Adoption is feasible in stages - pilots in hydropower plants, large industries (ferro-alloys, cement, food processing), industrial parks and training institutes - rather than full-scale transformation at once.
(v) Issues and challenges: high initial investment and uncertain return for small firms; shortage of skilled people; risk of job losses for low-skilled workers; cybersecurity and data privacy risks; connectivity gaps in rural areas; old machines that cannot be connected; lack of standards and interoperability; dependence on foreign vendors and maintenance support; resistance to change. Possible interventions: start with small pilot projects with clear benefits; reskilling and upskilling programmes and updated engineering/ TVET curricula; government incentives, grants and low-interest loans; partnerships with technology providers, universities and development partners; retrofitting sensors to existing machines; shared facilities (e.g. a common digital/ fabrication centre); awareness for industry leaders.
(vi) Policy and regulatory changes: a national Industry 4.0/ digital manufacturing strategy linked to economic plans; data protection, privacy and cybersecurity laws and a national CERT; standards for interoperability, safety of robots and machines; fiscal incentives (tax holidays, duty exemptions on equipment); support for financing and venture capital; education and labour policies for reskilling and social protection of displaced workers; telecom regulation for affordable broadband and spectrum; intellectual property protection; and regulation of e-commerce and cross-border data flows. Policies should be reviewed regularly as the technology changes.', null, '[{"point": "(i) Definition (fourth industrial revolution: cyber-physical systems, connectivity, real-time data); features - interconnection, information transparency, decentralised decisions, technical assistance, real-time, modularity; building blocks - IIoT, big data/ analytics, cloud/ edge computing, AI/ ML, autonomous robots, simulation/ digital twin, additive manufacturing, AR/ VR, cybersecurity, horizontal/ vertical integration; block diagram", "marks": 12}, {"point": "(ii) Mechanical engineers: design smart machines and mechatronic systems, sensors/ actuators integration, digital twins and simulation, additive manufacturing, predictive maintenance, automation/ robotics, process optimisation, energy efficiency, data-driven decisions, multidisciplinary teamwork", "marks": 8}, {"point": "(iii) Infrastructure: reliable power, high-speed broadband/ 5G, data centres/ cloud, sensors and automated machines, cybersecurity systems, skilled workforce/ training institutes, standards, R&D, financing", "marks": 8}, {"point": "(iv) Impact and feasibility in Bhutan: productivity, quality, new jobs/ skills, export competitiveness, hydropower and industry monitoring, agriculture/ food processing; feasibility limited by small industrial base, cost, skills - start with pilots (hydropower plants, manufacturing units, SEZs/ industrial parks)", "marks": 8}, {"point": "(v) Issues: high cost, skill gap, job displacement, cybersecurity, connectivity, legacy machines, data management; interventions: phased pilots, training/ reskilling, incentives, partnerships", "marks": 7}, {"point": "(vi) Policy/ regulation: national digital/ Industry 4.0 strategy, data protection and cybersecurity law, standards and interoperability, incentives/ financing, education curriculum, labour policies for reskilling, telecom/ spectrum, IP protection", "marks": 7}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 50,
    5400, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mech2021-case2', 1, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 30.0, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 12.5, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 7.5, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The modulus of rigidity (shear modulus) of mild steel is approximately', null, 'G = E/[2(1 + ν)] = 200-210/(2 x 1.3) ≈ 77-81 GPa, so about 80 GPa.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2021, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '210 GPa', false, 1), ('B', '120 GPa', false, 2), ('C', '80 GPa', true, 3), ('D', '40 GPa', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In forced convection over a flat plate, the transition from laminar to turbulent flow is governed by the critical value of', null, 'Forced convection: transition at a critical Reynolds number (about 5 x 10⁵ for a flat plate); the Grashof (Rayleigh) number governs free convection.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2021, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Reynolds number', true, 1), ('B', 'Nusselt number', false, 2), ('C', 'Grashof number', false, 3), ('D', 'Prandtl number', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The natural frequency of transverse vibration of a cantilever of length l carrying a mass m at its free end (mass of the beam neglected) is', null, 'Tip deflection δ = Wl³/3EI, so stiffness k = 3EI/l³ and ω = √(k/m) = √(3EI/ml³). (48 is for a simply supported beam with central load, 192 for a fixed-fixed beam.)', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2021, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ω = √(3EI/ml³)', true, 1), ('B', 'ω = √(EI/3ml³)', false, 2), ('C', 'ω = √(192EI/ml³)', false, 3), ('D', 'ω = √(48EI/ml³)', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In submerged arc welding, the arc', null, 'In SAW a bare consumable wire arcs to the work under a layer of granular flux, so the arc is not visible.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2021, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'N4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'is shielded by argon gas only', false, 1), ('B', 'is hidden under a blanket of granular flux', true, 2), ('C', 'is formed between two tungsten electrodes', false, 3), ('D', 'is visible and open to the air', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A spring made of a number of flat plates of different lengths held together by clamps and a centre bolt is called a', null, 'Flat plates (leaves) of graded lengths clamped together form a laminated or leaf spring, used in vehicle suspensions.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2021, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'N5', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'helical spring', false, 1), ('B', 'laminated (leaf) spring', true, 2), ('C', 'torsion spring', false, 3), ('D', 'conical spring', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N5';
commit;
