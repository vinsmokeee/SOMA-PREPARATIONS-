-- ME Paper III (Technical, Civil Engineering): BCSE 2015, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'civil-engineering', 'Civil Engineering' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'civil-engineering') is null then raise exception 'unknown specialisation civil-engineering'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The atmospheric pressure head in terms of water column is:', null, 'One atmosphere ≈ 10.33 m of water ≈ 33.9 ft; 33.80 ft is the closest.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Civil Engineering", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'M1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '11.81 ft', false, 1), ('B', '22.80 ft', false, 2), ('C', '33.80 ft', true, 3), ('D', '9.81 ft', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A tie is a member which', null, 'A tie is a member primarily in axial tension (a strut is in compression).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Civil Engineering", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'M3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'is primarily subject to axial tension', true, 1), ('B', 'does not suffer any stress irrespective of loading conditions', false, 2), ('C', 'connects to joints', false, 3), ('D', 'suffers two equal and opposite forces at the two ends', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'If the strains in the principal directions are εx, εy and εz, the volumetric strain will be:', null, 'Volumetric strain = εx + εy + εz (for small strains).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Civil Engineering", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'M4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '3 (εx + εy + εz)', false, 1), ('B', '(εx + εy + εz)³', false, 2), ('C', '1/3 (εx + εy + εz)', false, 3), ('D', '(εx + εy + εz)', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A cantilever is subjected to a concentrated load W at the mid-point of the span. The slope at the free end will be', null, 'Slope at the load point = W(L/2)²/2EI = WL²/8EI; beyond the load the beam is straight, so the free-end slope is the same.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Civil Engineering", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'M5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'WL²/3EI', false, 1), ('B', 'WL²/EI', false, 2), ('C', 'WL²/8EI', true, 3), ('D', 'WL²/6EI', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A simply support beam is subjected to pure moment. This will be resisted through', null, 'A pure moment on a simply supported beam is balanced by equal and opposite support reactions forming a couple.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Civil Engineering", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'a moment reaction at hinged end', false, 1), ('B', 'a moment reaction at hinge on rollers end', false, 2), ('C', 'a moment reaction at the mid span', false, 3), ('D', 'a couple formed by reactions from the two supports', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The difference between B.M values at any two sections will be equal to:', null, 'dM/dx = V, so the change in bending moment between two sections equals the area of the SF diagram between them.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Civil Engineering", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'M7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'the moment of area of loading diagram between the two sections taken about mid- point between the two sections', false, 1), ('B', 'the area of loading diagram between the two sections', false, 2), ('C', 'the area of S.F diagram between those two sections', true, 3), ('D', 'the difference in slope of S.F diagram at the same sections', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The Euler Crippling load for a column with one end fixed and other hinged is', null, 'One end fixed, other hinged: le = L/√2, so P = π²EI/(L²/2) = 2π²EI/L².', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Civil Engineering", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'M8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '4π²EI/l²', false, 1), ('B', '2π²EI/l²', true, 2), ('C', 'π²EI/l²', false, 3), ('D', 'π²EI/4l²', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The effective length of a column with one fixed end and other free is', null, 'Fixed-free column: effective length = 2L.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Civil Engineering", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'M9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'L/2', false, 1), ('B', '2L', true, 2), ('C', 'L√2', false, 3), ('D', 'L', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'If Pn is the normal stress at the toe, and Ø is the angle made by the downstream face with the vertical. The maximum principal stress at the toe of the gravity dam for no tail water condition is given by:', null, 'With no tail water the major principal stress at the toe = Pn sec² Ø.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Civil Engineering", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'M11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M11' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Pn tan² Ø', false, 1), ('B', 'Pn cosec² Ø', false, 2), ('C', 'Pn cot² Ø', false, 3), ('D', 'Pn sec² Ø', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'For no tension to develop in the gravity dam, the eccentricity of the resultant force should be:', null, 'No tension if the resultant lies in the middle third: e ≤ b/6.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Civil Engineering", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'M12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M12' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '< b/4', false, 1), ('B', '< b/6', true, 2), ('C', '< b/9', false, 3), ('D', '< b/12', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The most economical central angle of an arch dam is', null, 'The most economical central angle of an arch dam is about 133° 34''.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Civil Engineering", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'M13', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M13' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '95°', false, 1), ('B', '175°', false, 2), ('C', '33°', false, 3), ('D', '133°', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In case of permeable foundations the d/s pile is provided', null, 'The downstream pile cuts the exit gradient and protects the floor against scour and piping (undermining).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Civil Engineering", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'M14', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M14' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'to prevent undermining', true, 1), ('B', 'to modify the uplift pressure on the floor', false, 2), ('C', 'to increase the vertical creep', false, 3), ('D', 'to reduce the uplift pressure on the floor', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Dry stone pitching on a sloping face of an earth dam or river embankment is known as', null, 'Stone pitching protecting a slope is a revetment.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Civil Engineering", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'M15', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M15' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'cushion', false, 1), ('B', 'revetment', true, 2), ('C', 'skin reinforcement', false, 3), ('D', 'lining', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The enlarged body of water above the intake of a hydroelectric plant is called', null, 'The forebay is the enlarged pool above the intake/penstocks.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Civil Engineering", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'M16', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M16' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Forebay', true, 1), ('B', 'Boom', false, 2), ('C', 'Pond', false, 3), ('D', 'Reservoir', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The ratio of inertial forces to gravity force is called', null, 'Froude number relates inertia to gravity forces (Fr = V/√(gL)).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Civil Engineering", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'M17', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M17' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Froude number', true, 1), ('B', 'Weber number', false, 2), ('C', 'Gravity number', false, 3), ('D', 'Reynold number', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'BOD represents', null, 'BOD measures the oxygen demand of biodegradable organic matter.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Civil Engineering", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'M18', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M18' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'pollutional strength of an organic fraction of wastes', false, 1), ('B', 'pollutional strength of an inorganic fraction of wastes', false, 2), ('C', 'pollutional strength of bio-degradable organic wastes', true, 3), ('D', 'pollutional strength of waste', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Velocity of flow in sewer should be between', null, 'Self-cleansing velocity about 0.6 m/s; maximum about 2.5-3 m/s to avoid scour.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Civil Engineering", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'M19', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M19' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '10m/s – 20m/s', false, 1), ('B', '0.6m/s – 3 m/s', true, 2), ('C', '30m/s – 60m/s', false, 3), ('D', '5m/s – 10m/s', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The basic relationship between water content w, bulk density γ, and dry density γd is given by:', null, 'γd = γ/(1 + w).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Civil Engineering", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'M20', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M20' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'γd = γ / ( 1+ w )', true, 1), ('B', 'γd = (γ - w ) / γ', false, 2), ('C', 'γd = (γ + w) / γ', false, 3), ('D', 'γd = γ / ( 1- w )', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M20';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'At liquid limit a soil has', null, 'At the liquid limit the soil has a small shear strength (about 2-3 kN/m²), not zero.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Civil Engineering", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'M21', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M21' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'zero shear strength', false, 1), ('B', 'high shear strength', false, 2), ('C', 'nothing to do with the shear strength', false, 3), ('D', 'negligible or very low shear strength', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In Terzaghi’s theory of one-dimensional consolidation', null, 'Terzaghi''s theory considers only hydrodynamic lag (pore-water expulsion); plastic lag (secondary compression) is ignored.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Civil Engineering", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'M22', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M22' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'both hydrodynamic and plastic lag are ignored', false, 1), ('B', 'hydrodynamic lag alone is considered and plastic lag is ignored', true, 2), ('C', 'plastic lag alone is considered and hydrodynamic lag is ignored', false, 3), ('D', 'both hydrodynamic and plastic lag are considered', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M22';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Select the correct statement', null, 'Flexible footing: uniform contact pressure; rigid footing: uniform settlement; the distribution differs for clays and sands.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Civil Engineering", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'M23', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M23' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'contact pressure distribution will be different for clays and sands', false, 1), ('B', 'when footing is rigid, the settlement of the footing uniform', false, 2), ('C', 'All the above', true, 3), ('D', 'when footing is flexible, contact pressure distribution is uniform', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M23';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The angle made by failure envelope with horizontal in the Mohr’s circle is', null, 'The slope of the Mohr-Coulomb failure envelope is the angle of internal friction φ.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Civil Engineering", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'M24', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M24' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'angle of wall friction', false, 1), ('B', 'angle of internal friction', true, 2), ('C', 'cohesion angle', false, 3), ('D', 'surcharge angle', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M24';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In low heat cement, the proportion of the following compound is kept at low value', null, 'Low heat cement has low C3S and C3A (the compounds that give most heat) and more C2S.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Civil Engineering", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'M26', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M26' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'tri-calcium silicate', false, 1), ('B', 'tri-calcium aluminate', false, 2), ('C', 'none of the above', false, 3), ('D', 'both (a) and (b)', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M26';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The approximate allowable stress in axial compression in reinforced concrete is', null, 'Working stress method: permissible direct compression ≈ 0.25 fck (e.g. 5 N/mm² for M20).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Civil Engineering", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'M27', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M27' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '0.25fck', true, 1), ('B', '0.33fck', false, 2), ('C', '0.30fck', false, 3), ('D', '0.44fck', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M27';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The number of rivets required in a joint is equal to', null, 'Number of rivets = load / rivet value (the lesser of shearing and bearing strength of one rivet).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Civil Engineering", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'M29', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M29' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'load / rivet value', true, 1), ('B', 'load / shear strength of a rivet', false, 2), ('C', 'load / bearing strength of a rivet', false, 3), ('D', 'load / tearing strength of plate', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M29';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The following readings correspond to the check at the end of a page of level field book but they are not given in order. They represent a continuously rising ground 100.000, 6.000, 0.000, 106.000, 13.000, 7.000 Therefore, in the above ∑BS =', null, 'Rising ground: ΣBS − ΣFS = Σrise − Σfall = last RL − first RL = 106 − 100 = 6; ΣBS = 13, ΣFS = 7, Σrise = 6, Σfall = 0.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Civil Engineering", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'M30', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M30' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '6.000', false, 1), ('B', '7.000', false, 2), ('C', '13.000', true, 3), ('D', '0.000', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M30';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'For a uniformly distributed load of W per metre acting on the beam shown in the figure (both ends fixed, span l):

a) Draw the shear force diagram. (2.5 marks)', 'a) By symmetry each support reaction is Wl/2. The shear force at distance x from the left end is V = Wl/2 − Wx: a straight line from +Wl/2 at the left support to −Wl/2 at the right support, passing through zero at mid-span.', null, '[{"point": "Reactions Wl/2 at each end; SFD straight line from +Wl/2 to −Wl/2, zero at mid-span", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Civil Engineering", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-civil2015-s1', 1, null, null, (select id from public.specialisations where code = 'civil-engineering'), '/papers/me/tech3-civil-2015-fixed-beam.png')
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
  values ('ME', 'short_answer', 'For a uniformly distributed load of W per metre acting on the beam shown in the figure (both ends fixed, span l):

b) Draw the bending moment diagram. (2.5 marks)', 'b) Fixed-end moments are −Wl²/12 at each end (hogging). The free bending moment at mid-span is Wl²/8, so the net mid-span moment = Wl²/8 − Wl²/12 = +Wl²/24 (sagging). The BMD is a parabola from −Wl²/12 at each support to +Wl²/24 at mid-span. M = 0 where Wx(l − x)/2 = Wl²/12, i.e. at x = 0.211l from each end (points of contraflexure).', null, '[{"point": "Fixed-end moments −Wl²/12 (hogging) at both ends, +Wl²/24 (sagging) at mid-span; parabolic BMD; contraflexure at 0.211l from each end", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Civil Engineering", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-civil2015-s1', 2, null, null, (select id from public.specialisations where code = 'civil-engineering'), '/papers/me/tech3-civil-2015-fixed-beam.png')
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
  values ('ME', 'short_answer', 'The cross-section of a singly reinforced concrete beam is 300 mm wide and 400 mm deep to the centre of the reinforcement, which consists of four bars of 16 mm diameter. If the stresses in concrete and steel are not to exceed 7 N/mm² and 140 N/mm² respectively, determine the moment of resistance of the section. (5 marks)', 'Modular ratio m = 280/(3σcbc) = 280/21 = 13.33. Ast = 4 × π/4 × 16² = 804 mm².
Actual neutral axis: b x²/2 = m Ast (d − x) → 150x² = 10,720 (400 − x) → 150x² + 10,720x − 4,288,000 = 0 → x = 137.1 mm.
Critical neutral axis: xc = m σcbc d/(m σcbc + σst) = 93.3 × 400/233.3 = 160 mm. Since x < xc the section is under-reinforced: steel reaches its permissible stress first.
MR = σst Ast (d − x/3) = 140 × 804 × (400 − 45.7) = 39.9 × 10⁶ Nmm ≈ 39.9 kNm.
Check: concrete stress = σst x/[m(d − x)] = 140 × 137.1/(13.33 × 262.9) = 5.5 N/mm² < 7 N/mm² - OK.', null, '[{"point": "m = 280/(3 × 7) = 13.33; Ast = 4 × 201 = 804 mm²", "marks": 1}, {"point": "Actual neutral axis: 150x² = 13.33 × 804 (400 − x) → x ≈ 137 mm", "marks": 1.5}, {"point": "Critical neutral axis xc = 13.33 × 7 × 400/(13.33 × 7 + 140) = 160 mm > x: under-reinforced, steel reaches 140 N/mm²", "marks": 1}, {"point": "MR = 140 × 804 × (400 − 137/3) ≈ 39.9 kNm (concrete stress ≈ 5.5 N/mm² < 7)", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Civil Engineering", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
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
  values ('ME', 'short_answer', 'Rainfall of 3.8 cm and 2.8 cm occurred in two consecutive 4-hour periods on a catchment of 27 km² and produced the following flows at the outlet of the catchment. Estimate the rainfall excess and the φ-index. (5 marks)
Time from start of rainfall (h): −6, 0, 6, 12, 18, 24, 30, 36, 42, 48, 54, 60, 66
Observed flow (m³/s): 6, 5, 13, 26, 21, 16, 12, 9, 7, 5, 5, 4.5, 4.5', 'Base flow: take a constant 5 m³/s (the flow at the start of the rain, reached again at 48 h).
Direct runoff ordinates (0 to 48 h at 6-h intervals): 0, 8, 21, 16, 11, 7, 4, 2, 0; sum = 69 m³/s.
Volume of direct runoff = 69 × 6 × 3600 = 1,490,400 m³. Rainfall excess = 1,490,400/(27 × 10⁶) = 0.0552 m = 5.52 cm.
Total rainfall = 3.8 + 2.8 = 6.6 cm; total loss = 6.6 − 5.52 = 1.08 cm over 8 h of rain, so φ-index = 1.08/8 = 0.135 cm/h.
Check: loss in each 4-h block = 0.54 cm, less than both 3.8 and 2.8 cm, so both blocks contribute and φ = 0.135 cm/h is valid.', null, '[{"point": "Base flow separated (taken as 5 m³/s from 0 to 48 h); DRH ordinates 0, 8, 21, 16, 11, 7, 4, 2, 0", "marks": 1.5}, {"point": "Direct runoff volume = 69 × 6 × 3600 = 1.49 × 10⁶ m³", "marks": 1}, {"point": "Rainfall excess = 1.49 × 10⁶/27 × 10⁶ = 0.0552 m = 5.52 cm", "marks": 1}, {"point": "Losses = 6.6 − 5.52 = 1.08 cm over 8 h: φ = 0.135 cm/h (both periods exceed φ, so valid)", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Civil Engineering", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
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
  values ('ME', 'short_answer', 'Answer the following on soil consistency.

a) What does the term consistency mean in soil mechanics? (1 mark)', 'a) Consistency is the degree of firmness of a fine-grained soil - the relative ease with which it can be deformed or remoulded. It depends mainly on the water content (soft, firm, stiff, hard).', null, '[{"point": "Consistency: the relative ease with which a (fine-grained) soil can be deformed; its firmness, which depends on water content", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Civil Engineering", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-civil2015-s4', 1, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'S4a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'S4a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S4a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on soil consistency.

b) Describe the Atterberg limits and illustrate the different states of soil with a diagram. (3 marks)', 'b) Atterberg limits are the water contents at which a fine-grained soil passes from one state to another. Liquid limit (LL): boundary between liquid and plastic states (Casagrande cup: 25 blows closes the groove). Plastic limit (PL): boundary between plastic and semi-solid states (soil just crumbles when rolled into a 3 mm thread). Shrinkage limit (SL): boundary between semi-solid and solid states. Diagram: a water-content line increasing to the right: solid | SL | semi-solid | PL | plastic | LL | liquid; plasticity index PI = LL − PL. (A sketch of volume against water content shows volume falling with water content down to SL and then staying constant.)', null, '[{"point": "Liquid limit, plastic limit, shrinkage limit as boundary water contents; diagram: solid - semi-solid - plastic - liquid states with SL, PL, LL on a water-content scale (and volume against water content)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Civil Engineering", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-civil2015-s4', 2, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'S4b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'S4b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S4b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S4b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S4b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on soil consistency.

c) What is the shrinkage limit? (1 mark)', 'c) The shrinkage limit is the maximum water content at which a reduction in water content no longer causes a decrease in the volume of the soil mass (the soil is just saturated at minimum volume).', null, '[{"point": "Shrinkage limit: the water content below which a further loss of water causes no further reduction in volume", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Civil Engineering", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-civil2015-s4', 3, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'S4c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'S4c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S4c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1
You are recruited as an Engineer for a construction firm. As a new engineer in the firm, you are asked to look after a small building construction project. During your engagement as the site engineer of that construction project, the situation demands that you answer the following questions.

Question 1: Answer the following on foundations.
(i) What is a shallow foundation? (2 marks)
(ii) What are a combined footing, a continuous footing and a strap footing? (5 marks)
(iii) The depth of a footing is determined on the basis of which two considerations? (3 marks) (10 marks)', '(i) A shallow foundation is one placed close to the ground surface, whose depth is equal to or less than its width (D/B ≤ 1, Terzaghi). It transfers load mainly by bearing on the soil at its base: isolated, combined, strip footings and rafts.
(ii) Combined footing: a single footing that supports two or more columns, used when columns are close together so their footings would overlap, or when an exterior column is at the property line. Continuous (strip) footing: a long footing running continuously under a load-bearing wall or a line of closely spaced columns. Strap (cantilever) footing: two separate footings connected by a stiff strap beam; the beam carries the moment from the eccentrically loaded boundary footing to the interior footing so that soil pressure stays nearly uniform; the strap does not bear on the soil.
(iii) The structural depth (thickness) of an RCC footing is fixed by (1) the bending moment at the face of the column (depth for the limiting moment of resistance) and (2) shear - one-way shear at distance d from the column face and two-way punching shear at d/2 from the face; the larger depth governs (deflection is not critical). The depth of the foundation below ground is fixed by reaching soil of adequate bearing capacity (Rankine''s minimum depth) and going below frost, scour and seasonal moisture/shrinkage zones.', null, '[{"point": "(i) Foundation placed near the surface whose depth is less than or equal to its width (D ≤ B), transferring load mainly by bearing at the base", "marks": 2}, {"point": "(ii) Combined footing: one footing for two or more columns (close columns or a column near the property line); continuous (strip) footing: a long footing under a wall or a row of columns; strap footing: two isolated footings joined by a rigid strap beam that transfers the moment of an eccentric (boundary) footing", "marks": 5}, {"point": "(iii) Depth (thickness) fixed by bending moment and by shear - one-way shear and punching (two-way) shear; (accept also: depth of foundation by bearing stratum/Rankine minimum depth and frost, scour, seasonal moisture zone)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Civil Engineering", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-civil2015-case1', 1, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1
You are recruited as an Engineer for a construction firm. As a new engineer in the firm, you are asked to look after a small building construction project. During your engagement as the site engineer of that construction project, the situation demands that you answer the following questions.

Question 2: Answer the following on site materials and concrete.
(i) Your sand stock has been exposed to a humid atmosphere. Briefly describe how you can find the percentage of bulking at the site, and why you need to know it. (4 marks)
(ii) If the in-situ slump test fails, what would you do as the site engineer? Answer considering workability, strength, durability and the standard contractual clauses of construction projects. (4 marks) (8 marks)', '(i) Bulking test at site: fill a container (or a 250 ml measuring cylinder) loosely with the moist sand up to a mark and measure its height h1 (e.g. 200 mm). Empty it, fill partly with water, put the same sand back and stir/rod it so it is fully inundated (or empty out half the sand and flood), then measure the height of the saturated sand h2. Bulking (%) = (h1 − h2)/h2 × 100. Need: moisture films around sand grains push them apart, so damp sand can occupy 20-40% more volume (maximum at about 4-6% moisture). In volume batching this gives too little sand, a harsh, honeycombed mix and lower yield; the measured sand volume must be increased by the bulking factor (and the free water in the sand allowed for in the water content).
(ii) Take a second sample from the same batch and repeat the slump test correctly (IS 1199). If it still fails: do not allow water to be added to make it workable (raises w/c, lowers strength and durability); if the slump is too high (excess water) reject the batch; if too low, the concrete cannot be compacted properly (honeycombs, poor bond, low durability) - reject it or, only if the specification permits, restore workability with an approved plasticiser within the allowed time. Find and correct the cause: aggregate moisture/bulking, batching, w/c ratio, mixing time, delay in transport. Contractually, the specification sets slump limits (e.g. design slump ± 25 mm); concrete not meeting them is non-conforming and is rejected and replaced at the contractor''s cost; record the test, instruct the contractor in writing (site order book / non-conformance report), take cubes, and if non-conforming concrete was already placed, order core or non-destructive tests and remove it if it fails.', null, '[{"point": "(i) Field test: fill a container/measuring cylinder with moist sand to height h1; flood or empty and refill with water and rod the sand; measured height h2; bulking % = (h1 − h2)/h2 × 100", "marks": 2.5}, {"point": "(i) Why: in volume batching moist sand occupies more volume (up to 20-40%), so the mix is under-sanded; sand volume must be increased by the bulking factor", "marks": 1.5}, {"point": "(ii) Re-test a fresh sample; if it still fails reject the batch - no water added at site; find the cause (w/c, aggregate moisture, mix, time); low slump harms compaction, high slump means extra water - lower strength and durability", "marks": 2.5}, {"point": "(ii) Contract: specification limits on slump; non-conforming concrete rejected and replaced at the contractor''s cost; record, instruct in writing/ non-conformance report; cube or core tests if already placed", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 8,
    864, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Civil Engineering", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-civil2015-case1', 2, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.0, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1
You are recruited as an Engineer for a construction firm. As a new engineer in the firm, you are asked to look after a small building construction project. During your engagement as the site engineer of that construction project, the situation demands that you answer the following questions.

Question 3: You are given the CPM diagram shown in the figure by your Project Manager (activity durations in days in the boxes: A 10, B 11, C 13, D 5, E 4, F 6; B follows A and D). Find the earliest start date and the earliest possible finish date for activity B. (5 marks)', 'Forward pass from Start (time 0): A: ES 0, EF 10. D: ES 0, EF 5.
B has two predecessors, A and D, so it can start only when both are finished: ES(B) = max(10, 5) = 10, i.e. B can start at the end of day 10 (beginning of day 11).
EF(B) = ES + duration = 10 + 11 = 21: B can finish at the earliest by the end of day 21. (Further: C 21-34, E 5-9, F 9-15; project duration 34 days along A-B-C.)', null, '[{"point": "Forward pass: A 0-10, D 0-5", "marks": 2}, {"point": "B can start only after both A and D: ES(B) = max(10, 5) = 10 (day 10)", "marks": 2}, {"point": "EF(B) = 10 + 11 = 21 (end of day 21)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Civil Engineering", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-civil2015-case1', 3, null, null, (select id from public.specialisations where code = 'civil-engineering'), '/papers/me/tech3-civil-2015-cpm.png')
  returning id
)
insert into me_q select 'C1Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C1Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1
You are recruited as an Engineer for a construction firm. As a new engineer in the firm, you are asked to look after a small building construction project. During your engagement as the site engineer of that construction project, the situation demands that you answer the following questions.

Question 4: A column 300 mm × 300 mm and 6 m long has to support a load of 640 kN. Design the column with M20 concrete and Fe 415 steel. (10 marks)', 'End conditions are not given; assume both ends effectively held in position but not restrained in rotation, so le = L = 6.0 m. le/b = 6000/300 = 20 > 12: a long (slender) column.
Working stress method (IS 456 Annex B): permissible σcc = 5.0 N/mm² (M20), σsc = 190 N/mm² (Fe 415). Reduction coefficient for a long column Cr = 1.25 − le/(48 b) = 1.25 − 6000/(48 × 300) = 0.833.
Required safe load as a short column = 640/0.833 = 768 kN.
768 × 10³ = σcc (Ag − Asc) + σsc Asc = 5 (90,000 − Asc) + 190 Asc → 185 Asc = 318,000 → Asc = 1,719 mm² (1.9%, within 0.8-4%).
Provide 4 bars of 25 mm (1,963 mm²), one at each corner. Lateral ties: diameter ≥ 25/4 = 6.25 mm → 8 mm; pitch ≤ least of 300 mm (least dimension), 16 × 25 = 400 mm and 48 × 8 = 384 mm → 8 mm ties at 300 mm c/c (closer at laps). Clear cover 40 mm.
(Limit state check: Pu = 960 kN with additional moment for slenderness Ma = Pu D/2000 × (le/D)² = 57.6 kNm - 2% steel is adequate on the interaction charts of SP 16.)', null, '[{"point": "End conditions assumed (both ends held in position, pinned): le = 6 m; le/b = 20 > 12, long column", "marks": 2}, {"point": "Working stress: σcc = 5 N/mm², σsc = 190 N/mm²; reduction coefficient Cr = 1.25 − le/48b = 0.833", "marks": 2}, {"point": "640 × 10³/0.833 = 5(90,000 − Asc) + 190 Asc → Asc ≈ 1,720 mm² (> 0.8%)", "marks": 3}, {"point": "Provide 4 bars 25 mm (1,963 mm²); ties 8 mm at 300 mm c/c; cover 40 mm; sketch", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Civil Engineering", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-civil2015-case1', 4, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'C1Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C1Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1
You are recruited as an Engineer for a construction firm. As a new engineer in the firm, you are asked to look after a small building construction project. During your engagement as the site engineer of that construction project, the situation demands that you answer the following questions.

Question 5: In your construction project the structural designer has forgotten to design the staircase, while the architect has given the drawings of the staircase as shown in the figure. Design the staircase. The risers are 150 mm and the treads 250 mm. The walls are 400 mm thick and the stair slab has full bearing on the masonry walls. The supporting beam is 400 mm wide. Use M20 concrete and TOR steel reinforcement (Fe 415). (17 marks)', 'Scheme (from the plan): an open-well stair 4.5 m × 3.5 m inside 400 mm walls. The middle flight (6 treads over 1.5 m) and the two corner landings (1.5 m each) form one slab spanning longitudinally between walls A and B, slab width 1.5 m. Effective span = 1.5 + 1.5 + 1.5 + 0.4 (two half-bearings of 200 mm) = 4.9 m. The side flights (8 treads over 2.0 m) span from the 400 mm supporting beam to the corner landings; for the common landing areas IS 456 cl. 33.2 allows half the load in each direction (here the landings are loaded fully in the main slab, which is conservative).
Middle flight: waist D = 200 mm (≈ 40 mm per metre of span), d = 200 − 20 − 6 = 174 ≈ 175 mm.
Loads on the going (per m² plan): waist 25 × 0.20 × √(150² + 250²)/250 = 5.83; steps 25 × 0.15/2 = 1.88; finishes 1.0; live load 3.0 → 11.7 kN/m², factored 17.6 kN/m². Landings: 25 × 0.2 + 1.0 + 3.0 = 9.0 kN/m², factored 13.5 kN/m².
Per metre width: total load = 17.6 × 1.5 + 2 × 13.5 × 1.7 = 72.3 kN; reaction R = 36.1 kN. Mid-span Mu = 36.1 × 2.45 − 13.5 × 1.7 × 1.6 − 17.6 × 0.75²/2 = 88.5 − 36.7 − 4.9 ≈ 46.8 kNm.
Depth: d = √(46.8 × 10⁶/(0.138 × 20 × 1000)) = 130 mm < 175 mm - OK.
Steel: 46.8 × 10⁶ = 0.87 × 415 × Ast × 175 (1 − 415 Ast/(1000 × 175 × 20)) → Ast ≈ 820 mm². Provide 12 mm bars at 120 mm c/c (942 mm²) - the extra steel also satisfies deflection (L/d = 28 ≤ 20 × MF ≈ 29). Distribution steel 0.12% × 1000 × 200 = 240 mm²: 8 mm at 200 mm c/c. Shear Vu = 36.1 kN: τv = 36.1 × 10³/(1000 × 175) = 0.21 N/mm² < τc (≈ 0.5 N/mm² for pt 0.54%) - safe.
Side flights: waist 150 mm (d = 125 mm); load 25 × 0.15 × 1.166 + 1.88 + 1.0 + 3.0 = 10.25 kN/m² → 15.4 kN/m² factored; effective span ≈ 0.2 + 2.0 + 0.75 ≈ 3.0 m; Mu ≈ 15.4 × 3²/8 ≈ 17.3 kNm (≈ 20 kNm with landing load) → Ast ≈ 410-480 mm²: 10 mm at 150 mm c/c (524 mm²) with 8 mm at 250 mm c/c distribution.
Detailing sketch: main bars along the span at the bottom of the waist, cranked at the junctions with the landings (bars at the inside corner continued past each other, not bent round the re-entrant corner), top bars (about 50% of main steel, 0.3 × span long) over the wall bearings and the supporting beam, distribution bars under each step, 20 mm cover, side flight bars anchored into the supporting beam.', null, '[{"point": "Scheme: open-well stair - middle flight with its two corner landings spans between walls A and B, effective span 1.5 × 3 + 0.4 = 4.9 m; side flights (2.0 m going) span from the supporting beam to the landing; IS 456 cl. 33.2 (half load on common areas)", "marks": 3}, {"point": "Waist 200 mm (d ≈ 175 mm); loads on going: waist 25 × 0.2 × √(150² + 250²)/250 = 5.83, steps 1.88, finishes 1.0, LL 3.0 = 11.7 kN/m² → 17.6 kN/m² factored; landing 9.0 → 13.5 kN/m²", "marks": 4}, {"point": "Mu ≈ 46.8 kNm per m (reaction 36.1 kN); d required ≈ 130 mm < 175 OK", "marks": 3}, {"point": "Ast ≈ 820 mm²: 12 mm at 120 mm c/c (942 mm², satisfies deflection); distribution 8 mm at 200 mm c/c; shear τv ≈ 0.21 N/mm² < τc OK", "marks": 4}, {"point": "Side flights: 150 mm waist, span ≈ 3.0 m, Mu ≈ 17-20 kNm → 10 mm at 150 mm c/c; reinforcement sketch (bars, cranks at landings, top bars at supports)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 17,
    1836, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Civil Engineering", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-civil2015-case1', 5, null, null, (select id from public.specialisations where code = 'civil-engineering'), '/papers/me/tech3-civil-2015-staircase.png')
  returning id
)
insert into me_q select 'C1Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C1Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 10.5, 1 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.5, 3 from me_q where key = 'C1Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2
You are working for a Government Department and are required to multi-task, from design works to site supervision works. As part of your work, answer the following questions.

Question 1: Answer the following on site supervision.
(i) On a construction site, what volume of container would you recommend for measuring coarse and fine aggregate when preparing a concrete mix? If you want to increase the strength of the concrete for a given proportion of ingredients (e.g. 1:1.5:3), what would you recommend? (3 marks)
(ii) Because of low bearing capacity and the scour depth, the foundation of a bridge has to be taken deeper than 5 m. Why is open excavation not recommended, and what kind of foundation would you recommend? (4 marks)
(iii) Structures that retain liquid must be impervious. What are the most important conditions for a reinforced concrete structure to be impervious? (3 marks) (10 marks)', '(i) Use measuring (gauge) boxes whose volume equals that of one 50 kg bag of cement, about 0.035 m³ (35 litres, e.g. 300 × 300 × 390 mm), so that for 1:1.5:3 the sand is 1.5 boxes and the coarse aggregate 3 boxes per bag; cement is always taken by whole bags (weight). To raise strength for the same proportions: reduce the water-cement ratio (keep workability with a plasticiser), allow for bulking and surface moisture, mix thoroughly, compact with a vibrator, and cure properly for at least 7-14 days; clean, well-graded aggregates also help.
(ii) Beyond about 5 m in a river bed, open excavation needs heavy dewatering against strong inflow, the sides cave in and need extensive shoring, the excavation volume and cost become very large, it is unsafe for workers and can be flooded or scoured during construction. Recommend a well (caisson) foundation sunk to below the maximum scour depth (with grip length), or a pile foundation, both of which reach depth without open excavation.
(iii) Conditions for impervious RCC (IS 3370): use dense, high-quality concrete - minimum M30 for reinforced liquid-retaining structures (IS 3370 Part 2:2009; older practice M20), low water-cement ratio (about 0.45 or less) with adequate cement content; well-graded sound aggregates; thorough compaction (no honeycombing) and continuous moist curing; limit cracking - design for crack widths of about 0.2 mm or less (closely spaced small bars, adequate minimum steel for shrinkage and temperature); adequate cover; minimum section thickness; construction and movement joints made watertight with water stops; test for leakage before use.', null, '[{"point": "(i) Gauge box of the volume of one 50 kg bag of cement, about 35 litres (e.g. 300 × 300 × 390 mm); raise strength by lowering the water-cement ratio (with a plasticiser for workability), good compaction (vibration), proper curing", "marks": 3}, {"point": "(ii) Open excavation below 5 m in a river bed: heavy dewatering, unstable sides/caving, large volumes, scour and floods, unsafe and costly; recommend a well (caisson) foundation (or pile foundation) taken below maximum scour depth", "marks": 4}, {"point": "(iii) Dense concrete: low w/c (≤ 0.45), adequate cement content and grade (M30 min in IS 3370 (Part 2):2009), well-graded aggregate, thorough compaction and curing, crack width limited (≤ 0.2 mm), adequate cover, watertight construction joints with water stops", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Civil Engineering", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-civil2015-case2', 1, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2
You are working for a Government Department and are required to multi-task, from design works to site supervision works. As part of your work, answer the following questions.

Design a cantilever shed for a bus stop at the Lungtenzampa area, as shown in the figure. The shed is 3 m high above the ground. It is 3.50 m wide and consists of a 120 mm thick slab supported on frames at 3 m centres; the supporting beam tapers from 0.3 m deep at the free end to 0.7 m at the column; the column is 0.7 m deep in the plane of the frame; the foundation is 0.6 m below ground and up to 0.6 m thick, 3.0 m wide. Use M15 concrete and Fe 415 steel bars; live load 150 kg/m² (1,500 N/m²). Working stress values: c = 50 kg/cm², t = 1,400 kg/cm², lever arm a = 0.87d, Q = 8.7 kg/cm².
Follow the steps below.
(i) Design the top slab. (9 marks)', 'The slab spans 3.0 m between the tapering frame beams (it is continuous over many frames; the end span is taken as simply supported to be safe).
Load per m²: self-weight 0.12 × 2,500 = 300 kg/m²; live load 150 kg/m²; total w = 450 kg/m² (add a nominal 50 kg/m² if a waterproofing screed is laid).
M = wL²/8 = 450 × 3²/8 = 506 kg·m = 50,600 kg·cm per metre width (interior spans wL²/10 = 405 kg·m).
Depth: d = √(M/(Q b)) = √(50,600/(8.7 × 100)) = 7.6 cm. With D = 12 cm, 15 mm cover and 10 mm bars, d = 12 − 1.5 − 0.5 = 10 cm > 7.6 cm - OK.
Steel: Ast = M/(t × 0.87d) = 50,600/(1,400 × 0.87 × 10) = 4.15 cm²/m. Provide 10 mm bars at 180 mm c/c (4.36 cm²/m) across the frames (bottom at mid-span; half bent up or extra 10 mm top bars over each beam for the negative moment).
Distribution: 0.12% × 100 × 12 = 1.44 cm²/m → 8 mm at 300 mm c/c (1.68 cm²/m) parallel to the beams.
Shear: V = wL/2 = 675 kg; τv = 675/(100 × 10) = 0.68 kg/cm², well below the permissible (about 2 kg/cm² for M15) - safe.', null, '[{"point": "Load: self 0.12 × 2,500 = 300 + LL 150 = 450 kg/m²; slab spans 3 m between frames", "marks": 2}, {"point": "M = wL²/8 = 450 × 3²/8 = 506 kg·m (continuous: wL²/10); d required = √(M/Qb) = 7.6 cm < 10 cm provided", "marks": 3}, {"point": "Ast = M/(t a) = 50,600/(1,400 × 0.87 × 10) = 4.15 cm²/m → 10 mm at 180 mm c/c; distribution 0.12% → 8 mm at 300 mm c/c", "marks": 3}, {"point": "Shear 675 kg: τv ≈ 0.7 kg/cm² - safe; top bars over the beams", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 9,
    972, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Civil Engineering", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-civil2015-case2', 2, null, null, (select id from public.specialisations where code = 'civil-engineering'), '/papers/me/tech3-civil-2015-bus-shed.png')
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.5, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2
You are working for a Government Department and are required to multi-task, from design works to site supervision works. As part of your work, answer the following questions.

Design a cantilever shed for a bus stop at the Lungtenzampa area, as shown in the figure. The shed is 3 m high above the ground. It is 3.50 m wide and consists of a 120 mm thick slab supported on frames at 3 m centres; the supporting beam tapers from 0.3 m deep at the free end to 0.7 m at the column; the column is 0.7 m deep in the plane of the frame; the foundation is 0.6 m below ground and up to 0.6 m thick, 3.0 m wide. Use M15 concrete and Fe 415 steel bars; live load 150 kg/m² (1,500 N/m²). Working stress values: c = 50 kg/cm², t = 1,400 kg/cm², lever arm a = 0.87d, Q = 8.7 kg/cm².
(ii) Design the beam supporting the slab (note: it is a tapering beam). (9 marks)', 'The frame beam is a cantilever of 3.5 m from the face of the column, 300 mm wide (assumed), 0.3 m deep at the tip and 0.7 m at the root (including the slab).
Loads: from the slab 450 × 3.0 = 1,350 kg/m. Rib self-weight below the slab: 0.3 × 2,500 × (0.18 + 0.40x/3.5) = 135 + 85.7x kg/m (x from the tip).
Root moment: slab 1,350 × 3.5²/2 = 8,269 kg·m; rib 135 × 3.5²/2 + 85.7 × 3.5³/6 = 827 + 612 = 1,439 kg·m; total M ≈ 9,710 kg·m = 971,000 kg·cm (tension at the top).
Root shear: V = 1,350 × 3.5 + 135 × 3.5 + 85.7 × 3.5²/2 ≈ 4,725 + 473 + 525 = 5,720 kg.
Depth: required d = √(M/(Q b)) = √(971,000/(8.7 × 30)) = 61 cm; available d = 70 − 4 = 66 cm - OK (compression in the rib at the bottom, rectangular section).
Steel: Ast = 971,000/(1,400 × 0.87 × 66) = 12.1 cm². Provide 4 bars of 20 mm (12.57 cm²) at the top, anchored well into the column (full development length, bent down the outer face). At mid-length (M ≈ 2,300 kg·m, d ≈ 46 cm) only about 4.1 cm² is needed, so 2 bars may be curtailed after their development length and 2 bars run to the tip; 2 bars of 12 mm at the bottom as hanger/compression bars.
Shear: for a beam whose depth increases in the direction in which the moment increases, the design shear is V − (M/d) tanβ, tanβ = 0.4/3.5 = 0.114: 5,720 − 971,000 × 0.114/66 = 4,040 kg. τv = 4,040/(30 × 66) = 2.0 kg/cm²; permissible τc for pt = 0.63% (M15) ≈ 0.27 N/mm² ≈ 2.7 kg/cm² → only nominal stirrups: 8 mm two-legged stirrups at 200 mm c/c (≤ 0.75d at the shallow end).', null, '[{"point": "Beam 300 mm wide, cantilever 3.5 m, depth 0.3 m to 0.7 m; slab load 450 × 3 = 1,350 kg/m + rib self-weight 135 kg/m at the tip to 435 kg/m at the root", "marks": 2}, {"point": "Root moment ≈ 8,270 + 1,440 = 9,710 kg·m; shear ≈ 5,720 kg", "marks": 2}, {"point": "d = 66 cm > √(M/Qb) = 61 cm; Ast = 971,000/(1,400 × 0.87 × 66) ≈ 12.1 cm² → 4 bars 20 mm at the TOP; 2 bars run to the tip", "marks": 3}, {"point": "Shear in a tapering beam: V − M tanβ/d ≈ 4,050 kg, τv ≈ 2.0 kg/cm² < τc ≈ 2.7 kg/cm² → nominal 8 mm two-legged stirrups at 200 mm c/c", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 9,
    972, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Civil Engineering", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-civil2015-case2', 3, null, null, (select id from public.specialisations where code = 'civil-engineering'), '/papers/me/tech3-civil-2015-bus-shed.png')
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.5, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2
You are working for a Government Department and are required to multi-task, from design works to site supervision works. As part of your work, answer the following questions.

Design a cantilever shed for a bus stop at the Lungtenzampa area, as shown in the figure. The shed is 3 m high above the ground. It is 3.50 m wide and consists of a 120 mm thick slab supported on frames at 3 m centres; the supporting beam tapers from 0.3 m deep at the free end to 0.7 m at the column; the column is 0.7 m deep in the plane of the frame; the foundation is 0.6 m below ground and up to 0.6 m thick, 3.0 m wide. Use M15 concrete and Fe 415 steel bars; live load 150 kg/m² (1,500 N/m²). Working stress values: c = 50 kg/cm², t = 1,400 kg/cm², lever arm a = 0.87d, Q = 8.7 kg/cm².
(iii) Design the column (assume a column section of 300 mm × 700 mm). (9 marks)', 'Loads at the base of the column: from the beam 5,720 kg; slab directly over the column 0.7 × 3.0 × 450 = 945 kg; column self-weight 0.3 × 0.7 × 3.6 × 2,500 = 1,890 kg (3.0 m above ground + 0.6 m below); P ≈ 8,560 kg.
Moment about the column centre line (the column is a vertical cantilever fixed in the footing): M = 9,710 + 5,720 × 0.35 = 11,710 kg·m = 1,171,000 kg·cm, tension on the back (outer) face. e = M/P = 1.37 m, far outside the core, so design as a member in bending with a small axial compression. (Wind is not considered.)
Section b = 30 cm, D = 70 cm, d = 65 cm, d'' = 5 cm; m = 280/(3 × 5) = 18.67, balanced neutral axis 0.4d = 26 cm.
Moment about the tension steel: Ms = M + P(d − D/2) = 1,171,000 + 8,560 × 30 = 1,427,800 kg·cm. Balanced capacity Q b d² = 8.7 × 30 × 65² = 1,102,700 kg·cm → excess 325,100 kg·cm needs compression steel: stress in compression steel = 1.5m × 50 × (26 − 5)/26 ≈ 1,130 kg/cm² → Asc = 325,100/(1,130 × 60) = 4.8 cm².
Tension steel: Ast = 1,102,700/(1,400 × 0.87 × 65) + 325,100/(1,400 × 60) − P/t = 13.9 + 3.9 − 6.1 = 11.7 cm².
Provide 4 bars of 20 mm (12.57 cm²) on the back face and 2 bars of 20 mm (6.28 cm²) on the front face; total 18.85 cm² = 0.9% of 2,100 cm² (≥ 0.8% minimum); 2 bars of 12 mm on each side face at mid-depth. Ties 8 mm at 300 mm c/c (≤ 300 mm least dimension, ≤ 16 × 20 = 320 mm), with a cross-tie for the middle bars. Column bars lap with the beam top bars and are taken down with L-bends onto the footing mat.', null, '[{"point": "Axial load: beam 5,720 + slab over column 945 + self-weight 1,890 ≈ 8,560 kg at the base", "marks": 2}, {"point": "Moment about the column axis = 9,710 + 5,720 × 0.35 ≈ 11,710 kg·m (eccentricity ≈ 1.37 m: design for bending with axial load)", "marks": 2}, {"point": "Moment about tension steel = 11,710 + 8,560 × 0.30 ≈ 14,280 kg·m > Qbd² = 11,030 kg·m → compression steel ≈ 4.8 cm²; Ast ≈ 13.9 + 3.9 − 6.1 ≈ 11.7 cm²", "marks": 3}, {"point": "Provide 4 bars 20 mm on the back (tension) face, 2 bars 20 mm on the front face (0.9% > 0.8%), side bars, ties 8 mm at 300 mm c/c", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 9,
    972, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Civil Engineering", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-civil2015-case2', 4, null, null, (select id from public.specialisations where code = 'civil-engineering'), '/papers/me/tech3-civil-2015-bus-shed.png')
  returning id
)
insert into me_q select 'C2Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C2Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.5, 1 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2
You are working for a Government Department and are required to multi-task, from design works to site supervision works. As part of your work, answer the following questions.

Design a cantilever shed for a bus stop at the Lungtenzampa area, as shown in the figure. The shed is 3 m high above the ground. It is 3.50 m wide and consists of a 120 mm thick slab supported on frames at 3 m centres; the supporting beam tapers from 0.3 m deep at the free end to 0.7 m at the column; the column is 0.7 m deep in the plane of the frame; the foundation is 0.6 m below ground and up to 0.6 m thick, 3.0 m wide. Use M15 concrete and Fe 415 steel bars; live load 150 kg/m² (1,500 N/m²). Working stress values: c = 50 kg/cm², t = 1,400 kg/cm², lever arm a = 0.87d, Q = 8.7 kg/cm².
(iv) Design the foundation (assume a base width of 3 m; depth of foundation 600 mm maximum and 300 mm minimum). (9 marks)', 'The footing is 3.0 m wide in the plane of the frame, with the column at its back edge and the toe projecting 2.3 m under the cantilever side (so the overturning moment of the shed is balanced). Length along the shed assumed 1.5 m; safe bearing capacity assumed 10 t/m² (100 kN/m²) since it is not given.
Loads: column load P = 8.56 t with M = 11.71 t·m; footing (0.7 m × 0.6 m under the column + 2.3 m tapering 0.6 → 0.3 m) × 1.5 m × 2.5 t/m³ ≈ 5.5 t; soil over the toe ≈ 0.75 m average × 2.3 × 1.5 × 1.8 ≈ 4.7 t; total W ≈ 18.7 t.
Position of the resultant (moments about the back edge): the column load acts at 0.35 + 11.71/8.56 = 1.72 m; footing and soil centroids ≈ 1.4 m and 1.9 m → x̄ ≈ 1.66 m, e ≈ 0.16 m from the centre (towards the toe) < B/6 = 0.5 m: no tension, overturning safe.
Soil pressures: (18.7/4.5)(1 ± 6 × 0.16/3) ≈ 5.4 t/m² (toe) and 2.9 t/m² (back) < 10 t/m² - safe.
Structural design (net pressure from the superstructure only, as the footing and soil weights are carried directly): e = 0.22 m, q = (8.56/4.5)(1 ± 0.44) = 2.73 t/m² at the toe and 1.07 t/m² at the back; at the column face 1.46 t/m². Toe moment at the column face per metre = (1.46 + 2.73)/2 × 2.3 × 1.27 ≈ 6.1 t·m = 610,000 kg·cm.
Depth: required d = √(610,000/(8.7 × 100)) = 26.5 cm; provided D = 60 cm at the column face, d = 54 cm - OK (tapering to 30 cm at the toe edge).
Steel: Ast = 610,000/(1,400 × 0.87 × 54) = 9.3 cm²/m (> 0.12% × 100 × 60 = 7.2): 12 mm at 120 mm c/c (9.4 cm²/m) at the bottom along the 3.0 m direction; across, 0.12% of the average depth: 10 mm at 140 mm c/c.
Shear at d from the column face: V ≈ 3.95 t/m, d ≈ 47 cm → τv ≈ 0.84 kg/cm² < permissible ≈ 2 kg/cm² - safe. Cover 50 mm; 75 mm PCC levelling course below.', null, '[{"point": "Assumptions: footing 3.0 m × 1.5 m per frame, safe bearing capacity 10 t/m² (not given); footing 5.5 t and soil 4.7 t + column load 8.56 t ≈ 18.7 t", "marks": 2}, {"point": "Resultant at 1.66 m from the back edge: e ≈ 0.16 m < B/6 = 0.5 m; pressures ≈ 5.4 and 2.9 t/m² < 10 - safe, no tension, stable", "marks": 2}, {"point": "Net upward pressure from the superstructure 2.73 to 1.07 t/m²; toe (2.3 m) moment at the column face ≈ 6.1 t·m per m width", "marks": 2}, {"point": "d = 54 cm > 26.5 cm; Ast = 610,000/(1,400 × 0.87 × 54) ≈ 9.3 cm²/m → 12 mm at 120 mm c/c at the bottom; 10 mm at 140 mm c/c across; shear ≈ 0.8 kg/cm² - safe", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 9,
    972, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Civil Engineering", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-civil2015-case2', 5, null, null, (select id from public.specialisations where code = 'civil-engineering'), '/papers/me/tech3-civil-2015-bus-shed.png')
  returning id
)
insert into me_q select 'C2Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C2Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.5, 1 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2
You are working for a Government Department and are required to multi-task, from design works to site supervision works. As part of your work, answer the following questions.

Design a cantilever shed for a bus stop at the Lungtenzampa area, as shown in the figure. The shed is 3 m high above the ground. It is 3.50 m wide and consists of a 120 mm thick slab supported on frames at 3 m centres; the supporting beam tapers from 0.3 m deep at the free end to 0.7 m at the column; the column is 0.7 m deep in the plane of the frame; the foundation is 0.6 m below ground and up to 0.6 m thick, 3.0 m wide. Use M15 concrete and Fe 415 steel bars; live load 150 kg/m² (1,500 N/m²). Working stress values: c = 50 kg/cm², t = 1,400 kg/cm², lever arm a = 0.87d, Q = 8.7 kg/cm².
(v) Sketch a figure showing the reinforcement details. (4 marks)', 'The sketch is an elevation of one frame with sections: (1) Slab - 120 mm thick, 10 mm bars at 180 mm c/c spanning between frames (bottom at mid-span, top over the beams), 8 mm distribution bars at 300 mm c/c, 15 mm cover. (2) Tapering beam - 4 bars of 20 mm at the top over the full root zone (2 curtailed at about mid-length, 2 continued to the tip and hooked), 2 bars of 12 mm at the bottom, 8 mm two-legged stirrups at 200 mm c/c perpendicular to the axis; the top bars continue round the corner and down the back face of the column for the full development length. (3) Column 300 × 700 - 4 bars of 20 mm on the back face, 2 bars of 20 mm on the front face, 2 bars of 12 mm on each side face, 8 mm ties at 300 mm c/c (closer at the joint), 40 mm cover; bars bent 90° (L-bends) and resting on the footing mesh. (4) Footing 3.0 m long, 600 mm at the column tapering to 300 mm at the toe - 12 mm bars at 120 mm c/c along the 3.0 m length at the bottom and 10 mm at 140 mm c/c across, 50 mm cover, 75 mm PCC bed. Mark ground level, 3.0 m clear height, 0.6 m to footing top and all bar marks.', null, '[{"point": "Slab: 10 mm main bars at 180 c/c across the frames, top bars over beams, 8 mm distribution at 300 c/c", "marks": 1}, {"point": "Beam: 4-20 mm top bars (2 curtailed, 2 to the tip), 2-12 mm bottom, 8 mm stirrups at 200 c/c, top bars anchored down the back face of the column", "marks": 1}, {"point": "Column: 4-20 mm back face, 2-20 mm front face, side bars, 8 mm ties at 300 c/c, bars lapped into the beam and bent onto the footing mat", "marks": 1}, {"point": "Footing: 12 mm at 120 c/c bottom along 3 m, 10 mm at 140 c/c across, 50 mm cover, PCC bed; levels and dimensions shown", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Civil Engineering", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-civil2015-case2', 6, null, null, (select id from public.specialisations where code = 'civil-engineering'), '/papers/me/tech3-civil-2015-bus-shed.png')
  returning id
)
insert into me_q select 'C2Q6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C2Q6' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 2.5, 1 from me_q where key = 'C2Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C2Q6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A Cipolletti weir is a trapezoidal weir whose sides are sloped at', null, 'Side slopes of 1H:4V compensate for the end contractions, so the discharge is as for a rectangular weir without contraction.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2015, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '4 horizontal : 1 vertical', false, 1), ('B', '1 horizontal : 2 vertical', false, 2), ('C', '1 horizontal : 4 vertical', true, 3), ('D', '1 horizontal : 1 vertical', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Efflorescence on brick masonry is mainly caused by', null, 'Soluble salts (sulphates of sodium, magnesium, calcium) carried to the surface by moisture crystallise as a white deposit.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2015, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'too little lime in the clay', false, 1), ('B', 'over-burning of the bricks', false, 2), ('C', 'a high iron oxide content', false, 3), ('D', 'soluble salts in the clay or in the water used', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'For a horizontal road curve with design speed V (km/h), superelevation e and coefficient of lateral friction f, the minimum radius R (m) is', null, 'From equilibrium on a banked curve, e + f = V²/(127R), so R = V²/[127(e + f)].', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2015, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '127V²/(e + f)', false, 1), ('B', 'V²/[127(e + f)]', true, 2), ('C', 'V/[127(e + f)]', false, 3), ('D', 'V²/[127(e − f)]', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'High-tensile steel is used for prestressing tendons mainly because', null, 'Total losses are of the order of 150-250 N/mm²; only a high initial stress leaves a useful effective prestress.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2015, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'N4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'losses from shrinkage, creep and relaxation would remove most of a low prestress in mild steel', true, 1), ('B', 'it bonds better with concrete', false, 2), ('C', 'it never corrodes', false, 3), ('D', 'it is cheaper than mild steel', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N4';
commit;
