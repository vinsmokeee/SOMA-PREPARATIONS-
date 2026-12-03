-- ME Paper III (Technical, Civil Engineering): BCSE 2012, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'civil-engineering', 'Civil Engineering' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'civil-engineering') is null then raise exception 'unknown specialisation civil-engineering'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A brick masonry could fail due to', null, 'Masonry can fail by rupture along vertical joints where the bond is poor, by shear (sliding) along a bed joint, or by crushing under overload.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Civil Engineering", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'M2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'shearing along a horizontal plane', false, 1), ('B', 'rupture along a vertical joint in poorly bonded walls', false, 2), ('C', 'crushing due to overloading', false, 3), ('D', 'any of the above', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The characteristic strength of a material is defined as the strength below which', null, 'IS 456: characteristic strength is the value below which not more than 5% of test results are expected to fall.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Civil Engineering", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'M3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'not more than 5% of the test results fall', true, 1), ('B', 'not less than 5% of the test results fall', false, 2), ('C', 'not more than 50% of the test results fall', false, 3), ('D', 'not more than 15% of the test results fall', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Likelihood of general shear failure of an isolated footing decreases with', null, 'General shear failure occurs in dense, incompressible soils with shallow footings; looser packing (lower relative density) leads to local or punching shear instead.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Civil Engineering", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'M4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'increasing footing width', false, 1), ('B', 'decreasing inter-granular packing of sand', true, 2), ('C', 'decreasing soil grain compressibility', false, 3), ('D', 'decreasing footing depth', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'If "p" is the precipitation, "a" is the area represented by a raingauge, and "n" is the number of raingauges in the catchment, then the weighted mean rainfall is given by', null, 'Weighted (Thiessen) mean rainfall = Σ(a·p)/Σa, each gauge''s rainfall weighted by the area it represents.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Civil Engineering", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'M5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Σap/Σn', false, 1), ('B', 'Σap⁵/Σa³', false, 2), ('C', 'Σap³/Σa²', false, 3), ('D', 'Σap/Σa', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The value of specific weight for water in S.I units is equal to', null, 'γw = ρg = 1000 kg/m³ × 9.81 m/s² = 9810 N/m³.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Civil Engineering", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '9810 N/m³', true, 1), ('B', '981 N/m³', false, 2), ('C', '98.1 N/m³', false, 3), ('D', '1000 N/m³', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The number of members (n) and number of joints (j) in a perfect frame is given by', null, 'A perfect (just rigid, statically determinate) plane truss has n = 2j − 3 members.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Civil Engineering", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'M7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'j = (3n - 2)', false, 1), ('B', 'j = (2n - 3)', false, 2), ('C', 'n = (2j - 3)', true, 3), ('D', 'n = (4j - 2)', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The angle of banking provided on the curve roads depend upon', null, 'Equilibrium banking: tan θ = v²/(gR), so it depends on the square of the speed and the radius of the curve.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Civil Engineering", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'M8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'the square of vehicle velocity only', false, 1), ('B', 'the velocity of vehicle only', false, 2), ('C', 'the square of velocity of vehicle and radius of circular path', true, 3), ('D', 'co-efficient of friction between vehicle and road contact point', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The centre of gravity of a quadrant of a circle is at a distance of', null, 'The centroid of a quarter circle lies 4r/3π from each of the two straight edges.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Civil Engineering", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'M9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '3r/4π from the axis', false, 1), ('B', '4r/3π from the axis', true, 2), ('C', '6r/4 from the axis', false, 3), ('D', '3r/8 from the axis', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The percentage elongation of a material from a direct tensile test indicates', null, 'Percentage elongation at fracture measures ductility (ability to deform plastically before breaking).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Civil Engineering", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'M10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'strength', false, 1), ('B', 'ultimate strength', false, 2), ('C', 'Ductility', true, 3), ('D', 'yield stress', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A beam is supported over three rollers lying in the same plane. The beam is stable for', null, 'Rollers give only reactions perpendicular to the beam, so it is stable only if loads have no component along the beam.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Civil Engineering", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'M11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M11' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'any general loading', false, 1), ('B', 'only when no load except self-weight acts', false, 2), ('C', 'loading with no component perpendicular to the direction of beam', false, 3), ('D', 'loading with no component in the direction of the beam', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The tensile, shearing and crushing stresses in a riveted joints are computed based on', null, 'Rivets fill the drilled hole when driven, so the gross (hole) diameter is used to compute the stresses (IS 800 working-stress practice).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Civil Engineering", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'M12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M12' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'none of above', false, 1), ('B', 'average of (a) and (b)', false, 2), ('C', 'diameter of the drilled hole', true, 3), ('D', 'diameter of the rivet', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The peak ordinate of a 4 h unit hydrograph of a basin is 270 m³/s. Then the peak ordinate of a 8 h unit hydrograph of the same basin will be', null, 'An 8 h unit hydrograph spreads the same 1 cm of runoff over a longer time, so its peak is lower than that of the 4 h unit hydrograph.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Civil Engineering", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'M13', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M13' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'less than 270 m³/s', true, 1), ('B', 'more than 270 m³/s', false, 2), ('C', 'difficult to tell', false, 3), ('D', 'equal to 270 m³/s', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In the two point method of finding the average velocity using current meter across a vertical in a open channel, the velocity is measured below the free surface at', null, 'Two-point method: mean velocity = average of the velocities at 0.2 and 0.8 of the depth below the surface.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Civil Engineering", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'M14', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M14' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '0.25 and 0.75 depth', false, 1), ('B', '0.20 and 0.80 depth', true, 2), ('C', '0.40 and 0.65 depth', false, 3), ('D', '0.15 and 0.85 depth', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A canal carries a discharge of 5 m³/s with the slope of 1/100. For the same depth of flow its discharge carrying capacity will be doubled by increasing its slope to', null, 'Q ∝ √S for the same section (Manning/Chezy); doubling Q needs 4 × the slope: 4/100 = 1/25.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Civil Engineering", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'M15', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M15' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '1/10', false, 1), ('B', '1/25', true, 2), ('C', '1/75', false, 3), ('D', '1/50', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Two bitumen samples "X" and "Y" have softening points 45°C and 60°C respectively. Consider the following statements.
I. Viscosity of "X" will be higher than "Y" at same temperature
II. Penetration of "X" will be lesser than that of "Y" under standard condition
The CORRECT option evaluating above statement is', null, 'X (lower softening point) is the softer bitumen: lower viscosity and higher penetration than Y, so both statements are false.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Civil Engineering", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'M17', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M17' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'I is FALSE and II is TRUE', false, 1), ('B', 'both I and II are TRUE', false, 2), ('C', 'both I and II are FALSE', true, 3), ('D', 'I is TRUE and II is FALSE', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which one of the following is considered as long-term loss of a prestress in a prestressed concrete member?', null, 'Relaxation of the steel (with creep and shrinkage of concrete) is time-dependent; elastic shortening, friction and anchorage slip are immediate losses.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Civil Engineering", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'M18', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M18' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'loss due to relaxation of strands', true, 1), ('B', 'loss due to friction', false, 2), ('C', 'loss due to anchorage slip', false, 3), ('D', 'loss due to elastic shortening', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A waste water sample of 2 ml is made up to 300 ml in a BOD bottle with distilled water. Initial D.O of the sample is 8.0 and after 5 days it is 2.0. Therefore its BOD is', null, 'BOD = (DO₁ − DO₅) × dilution = (8.0 − 2.0) × 300/2 = 900 mg/l.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Civil Engineering", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'M19', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M19' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '1800 mg/l', false, 1), ('B', '600 mg/l', false, 2), ('C', '2400 mg/l', false, 3), ('D', '900 mg/l', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In the passive state of earth pressure', null, 'In the passive state the wall pushes into the soil: the vertical (overburden) stress stays the same while the horizontal stress increases to Kp·σv.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Civil Engineering", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'M20', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M20' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'vertical stress and horizontal stress increases', false, 1), ('B', 'vertical stress is constant and horizontal stress increases', true, 2), ('C', 'vertical stress and horizontal stress decreases', false, 3), ('D', 'vertical stress is constant and horizontal stress decreases', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M20';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'When a bitumen is graded 75/15, the figure 75 represents', null, 'Industrial (blown) bitumen grades such as 75/15 or 85/25 give the softening point (°C) followed by the penetration.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Civil Engineering", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'M22', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M22' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'softening point in °C', true, 1), ('B', 'flash point in °C', false, 2), ('C', 'viscosity in centipoises', false, 3), ('D', 'fire point in °C', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M22';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The type of cement preferred in the construction of massive concrete dam is', null, 'Low heat cement limits the heat of hydration and so reduces thermal cracking in mass concrete such as dams.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Civil Engineering", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'M23', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M23' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'white cement', false, 1), ('B', 'rapid hardening cement', false, 2), ('C', 'ordinary portland cement', false, 3), ('D', 'low heat cement', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M23';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Workability of concrete mix having very low water-cement ratio has to be ascertained by', null, 'Very dry mixes give almost zero slump; the compaction factor test (or Vee-Bee test) is used for low-workability concrete.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Civil Engineering", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'M24', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M24' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'compaction factor test', true, 1), ('B', 'slump test', false, 2), ('C', 'compression test', false, 3), ('D', 'bending test', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M24';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following statements is true?', null, 'PERT is event-oriented and probabilistic (three time estimates); CPM is activity-oriented and deterministic.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Civil Engineering", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'M27', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M27' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'CPM is event oriented and adopts probabilistic approach', false, 1), ('B', 'PERT is event oriented and adopts probabilistic approach', true, 2), ('C', 'CPM is activity oriented and adopts probabilistic approach', false, 3), ('D', 'PERT is activity oriented and adopts deterministic approach', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M27';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The plan of building is in form of rectangle with centre line dimensions of outer walls as 9.7 m x 14.7 m. The thickness of the wall in super structure is 30 cm. The plinth area is', null, 'Outer dimensions = (9.7 + 0.3) × (14.7 + 0.3) = 10.0 × 15.0 = 150 m².', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Civil Engineering", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'M28', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M28' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '147 sqm', false, 1), ('B', '145.5 sqm', false, 2), ('C', '150 sqm', true, 3), ('D', '135.36 sqm', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M28';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Hydraulic jump occurs when the flow changes from', null, 'A hydraulic jump forms where supercritical flow (Fr > 1) changes abruptly to subcritical flow (Fr < 1).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Civil Engineering", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'M29', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M29' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'supercritical to subcritical', true, 1), ('B', 'laminar to turbulent', false, 2), ('C', 'critical to turbulent', false, 3), ('D', 'subcritical to supercritical', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M29';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The distribution system in water supplies is designed on the basis of', null, 'Distribution mains are designed for the greater of the peak hourly demand and the coincident draft (maximum daily demand plus fire demand).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Civil Engineering", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'M30', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M30' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'peak hourly demand', false, 1), ('B', 'coincident draft', false, 2), ('C', 'average daily demand', false, 3), ('D', 'greater of (b) and (c)', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M30';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A cantilever of length 3 m carries two point loads of 2 kN at the free end and 4 kN at a distance of 1 m from the free end. Find the deflection at the free end. Take E = 2 × 10⁵ N/mm² and I = 10⁸ mm⁴. (5 marks)', 'EI = 2 × 10⁵ N/mm² × 10⁸ mm⁴ = 2 × 10¹³ N mm² = 2 × 10⁴ kN m².
Load 1 (2 kN at the free end, L = 3 m): δ1 = PL³/(3EI) = 2 × 3³/(3EI) = 18/EI.
Load 2 (4 kN at a = 3 − 1 = 2 m from the fixed end): deflection under the load = Pa³/(3EI) = 4 × 8/(3EI) = 10.67/EI; slope there = Pa²/(2EI) = 4 × 4/(2EI) = 8/EI; deflection at the free end = 10.67/EI + 8/EI × 1 = 18.67/EI. (Same as Pa²(3L − a)/(6EI) = 4 × 4 × 7/6EI.)
Total deflection = (18 + 18.67)/EI = 36.67/(2 × 10⁴) = 1.83 × 10⁻³ m ≈ 1.83 mm downwards.', null, '[{"point": "EI = 2 × 10⁵ × 10⁸ N mm² = 2 × 10⁴ kN m²", "marks": 1}, {"point": "Deflection from 2 kN at the free end = PL³/3EI = 2 × 27/(3EI) = 18/EI", "marks": 1.5}, {"point": "Deflection at the free end from 4 kN at a = 2 m from the support = Pa²(3L − a)/(6EI) = 4 × 4 × 7/(6EI) = 18.67/EI (or deflection under load + slope × 1 m)", "marks": 1.5}, {"point": "Total = 36.67/EI = 1.83 × 10⁻³ m ≈ 1.83 mm (downwards)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Civil Engineering", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'S1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'S1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A trapezoidal channel with side slope of 1 to 1 (bed width b, flow depth d) has to be designed to convey 10 m³/s at a velocity of 2 m/s so that the amount of concrete lining for the bed and sides is the minimum (i.e. most economical trapezoidal section). Calculate the area of lining required for one metre length of canal. (5 marks)', 'Required flow area A = Q/V = 10/2 = 5 m².
For the most economical trapezoidal section with side slope n = 1 (1 H : 1 V): half the top width equals the length of a sloping side, (b + 2nd)/2 = d√(1 + n²) → b + 2d = 2√2 d → b = 2d(√2 − 1) = 0.828 d (and R = d/2).
A = (b + nd)d = (0.828d + d)d = 1.828 d² = 5 → d² = 2.735 → d = 1.654 m; b = 0.828 × 1.654 = 1.370 m.
Wetted perimeter P = b + 2d√(1 + n²) = 1.370 + 2 × 1.654 × 1.414 = 1.370 + 4.677 = 6.05 m (check R = A/P = 5/6.05 = 0.83 m ≈ d/2).
Area of lining (bed and sides) for 1 m length = P × 1 = 6.05 m² per metre (freeboard lining not included).', null, '[{"point": "Area A = Q/V = 10/2 = 5 m²", "marks": 1}, {"point": "Most economical section (n = 1): half top width = sloping side, b + 2d = 2d√2, so b = 0.828 d (R = d/2)", "marks": 1.5}, {"point": "A = (b + d)d = 1.828 d² = 5 → d = 1.654 m, b = 1.370 m", "marks": 1.5}, {"point": "Wetted perimeter P = b + 2d√2 = 6.05 m → lining ≈ 6.05 m² per metre length", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Civil Engineering", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'S2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'S2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A rectangular settling tank is to treat 1.8 million litres per day of raw water. Using a sedimentation period of 4 hours, velocity of flow as 8 cm/minute, depth of water and sediment as 4.0 m and depth of sediment as 1.0 m, find the length and width of the sedimentation tank. (5 marks)', 'Flow = 1.8 × 10⁶ L/day = 1,800 m³/day. Capacity for a detention period of 4 h = 1,800 × 4/24 = 300 m³.
Length = velocity of flow × detention time = 8 cm/min × 240 min = 1,920 cm = 19.2 m.
Cross-sectional area of flow = 300/19.2 = 15.63 m².
Effective (water) depth = 4.0 − 1.0 (sediment zone) = 3.0 m, so width = 15.63/3.0 = 5.21 m ≈ 5.2 m.
Tank: about 19.2 m long × 5.2 m wide × 4.0 m deep overall (3.0 m water + 1.0 m sludge zone); a little free board is added in practice.', null, '[{"point": "Quantity in 4 h = 1.8 × 10⁶ L/day × 4/24 = 300 m³ (tank capacity)", "marks": 1.5}, {"point": "Length = velocity × detention time = 0.08 m/min × 240 min = 19.2 m", "marks": 1.5}, {"point": "Effective depth = 4.0 − 1.0 = 3.0 m; cross-section = 300/19.2 = 15.63 m²", "marks": 1}, {"point": "Width = 15.63/3.0 = 5.2 m (tank about 19.2 m × 5.2 m × 4.0 m)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Civil Engineering", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'S3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'S3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Explain the following terms.

a) Ruling and limiting road gradients (2.5 marks)', 'a) Ruling gradient is the maximum gradient within which the designer tries to keep the road profile in a given terrain - vehicles can climb it at reasonable speed; for hill roads IRC gives 5% for mountainous terrain and 6% for steep terrain. Limiting gradient is a steeper gradient permitted only over short lengths where keeping to the ruling gradient would greatly increase cost or length (IRC: 6% mountainous, 7% steep), with limits on the length of such stretches; exceptional gradients (7% and 8%) are used only in very difficult places.', null, '[{"point": "Ruling gradient: the maximum gradient to which the road is normally designed in a terrain (e.g. IRC hills: 5% in mountainous, 6% in steep terrain)", "marks": 1.25}, {"point": "Limiting gradient: a steeper gradient allowed for short lengths where the ruling gradient would add much cost or length (e.g. 6% mountainous, 7% steep), with exceptional gradients beyond it", "marks": 1.25}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Civil Engineering", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-civil2012-s4', 1, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'S4a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'S4a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S4a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S4a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S4a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Explain the following terms.

b) B.O.D and C.O.D (2.5 marks)', 'b) BOD (biochemical oxygen demand) is the amount of dissolved oxygen used by microorganisms to decompose the biodegradable organic matter in water under aerobic conditions, normally measured over 5 days at 20 °C (BOD₅, mg/L). COD (chemical oxygen demand) is the amount of oxygen needed to oxidise chemically all the organic matter (biodegradable and non-biodegradable) using a strong oxidant such as potassium dichromate in acid; it takes about 2-3 hours and COD is always higher than BOD. Both measure the strength of organic pollution of wastewater.', null, '[{"point": "BOD: oxygen used by microorganisms to decompose the biodegradable organic matter (5 days at 20 °C), mg/L", "marks": 1.25}, {"point": "COD: oxygen equivalent of all organic matter oxidised chemically by a strong oxidant (potassium dichromate in acid); COD ≥ BOD, quick test (about 2-3 h)", "marks": 1.25}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Civil Engineering", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-civil2012-s4', 2, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'S4b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'S4b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S4b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S4b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S4b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
As a municipal civil engineer, you have been entrusted with the task of designing the signpost at the periphery of the municipal area. To avoid obstruction and to reduce the material, you came up with the signpost configuration shown in Figure 1. The signpost consists of a 4 m by 2 m steel plate 10 mm thick, welded to a steel tube with an outside diameter of 200 mm and a wall thickness of 4 mm. The steel tube is rigidly fixed into a concrete footing (square, 1.5 m x 1.5 m, depth D). The top of the plate is 8 m above the ground. The unit weight of steel is 77 kN/m³ and the unit weight of concrete is 25 kN/m³. Take the elastic modulus of steel as 2 × 10⁵ MPa and the shear modulus of steel as 76,920 MPa. Note I = π(Do⁴ − Di⁴)/64 for a circular hollow section.
Answer the following as part of your design calculations.

Question 1: Determine the axial load and bending moment at the base of the signpost due to its self-weight. (5 marks)', 'Plate: volume = 4 × 2 × 0.010 = 0.08 m³; weight = 0.08 × 77 = 6.16 kN.
Tube: Di = 200 − 2 × 4 = 192 mm; A = π(200² − 192²)/4 = 2,463 mm² = 0.002463 m²; weight = 0.002463 × 8 × 77 = 1.52 kN.
Axial load at the base P = 6.16 + 1.52 = 7.68 kN (compression).
The tube is concentric, but the plate''s centre of gravity is 2 m from the tube axis (half the 4 m width, tube radius neglected), so the bending moment at the base = 6.16 × 2.0 = 12.32 kNm (in the plane of the plate; about 12.9 kNm if the 0.1 m tube radius is added).', null, '[{"point": "Plate weight = 4 × 2 × 0.01 × 77 = 6.16 kN", "marks": 1}, {"point": "Tube area = π(200² − 192²)/4 = 2,463 mm²; tube weight = 0.002463 × 8 × 77 = 1.52 kN", "marks": 1.5}, {"point": "Axial load = 6.16 + 1.52 ≈ 7.68 kN", "marks": 1}, {"point": "Moment from the plate''s eccentric weight = 6.16 × 2.0 = 12.3 kNm (in the plane of the plate)", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Civil Engineering", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-civil2012-case1', 1, null, null, (select id from public.specialisations where code = 'civil-engineering'), '/papers/me/tech3-civil-2012-signpost.png')
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
As a municipal civil engineer, you have been entrusted with the task of designing the signpost at the periphery of the municipal area. To avoid obstruction and to reduce the material, you came up with the signpost configuration shown in Figure 1. The signpost consists of a 4 m by 2 m steel plate 10 mm thick, welded to a steel tube with an outside diameter of 200 mm and a wall thickness of 4 mm. The steel tube is rigidly fixed into a concrete footing (square, 1.5 m x 1.5 m, depth D). The top of the plate is 8 m above the ground. The unit weight of steel is 77 kN/m³ and the unit weight of concrete is 25 kN/m³. Take the elastic modulus of steel as 2 × 10⁵ MPa and the shear modulus of steel as 76,920 MPa. Note I = π(Do⁴ − Di⁴)/64 for a circular hollow section.
Answer the following as part of your design calculations.

Question 2: If a uniform wind pressure of 1.25 kPa (kN/m²) acts over the surface of the steel plate, what is the moment and torsion generated at the base of the signpost? (5 marks)', 'Wind force on the plate F = p × A = 1.25 × (4 × 2) = 10 kN, acting at the centroid of the plate.
Height of the plate centre above the base = 8 − 2/2 = 7 m, so the bending moment at the base M = 10 × 7 = 70 kNm (about the axis in the plane of the plate).
The force acts 2 m from the tube axis, so the torque at the base T = 10 × 2 = 20 kNm.', null, '[{"point": "Wind force F = 1.25 × 4 × 2 = 10 kN acting at the plate centre", "marks": 1.5}, {"point": "Lever arm to the base = 8 − 1 = 7 m; bending moment = 10 × 7 = 70 kNm", "marks": 2}, {"point": "Eccentricity from the tube axis = 2 m; torsion T = 10 × 2 = 20 kNm", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Civil Engineering", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-civil2012-case1', 2, null, null, (select id from public.specialisations where code = 'civil-engineering'), '/papers/me/tech3-civil-2012-signpost.png')
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
As a municipal civil engineer, you have been entrusted with the task of designing the signpost at the periphery of the municipal area. To avoid obstruction and to reduce the material, you came up with the signpost configuration shown in Figure 1. The signpost consists of a 4 m by 2 m steel plate 10 mm thick, welded to a steel tube with an outside diameter of 200 mm and a wall thickness of 4 mm. The steel tube is rigidly fixed into a concrete footing (square, 1.5 m x 1.5 m, depth D). The top of the plate is 8 m above the ground. The unit weight of steel is 77 kN/m³ and the unit weight of concrete is 25 kN/m³. Take the elastic modulus of steel as 2 × 10⁵ MPa and the shear modulus of steel as 76,920 MPa. Note I = π(Do⁴ − Di⁴)/64 for a circular hollow section.
Answer the following as part of your design calculations.

Question 3: By how much would the signpost twist as a result of the wind pressure acting over the plate surface? What is the deflection at the centre of the plate due to the twist if the plate is assumed to be rigid? Hint: T = JGθ/L and J = π(Ro⁴ − Ri⁴)/2 for hollow circular sections. (Since torsion is comparatively small, it can be neglected in the subsequent calculations.) (5 marks)', 'Ro = 100 mm, Ri = 96 mm: J = π(100⁴ − 96⁴)/2 = π × 15.07 × 10⁶/2 = 2.366 × 10⁷ mm⁴.
GJ = 76,920 × 2.366 × 10⁷ = 1.820 × 10¹² N mm².
The torque of 20 kNm is carried by the tube between the base and the plate. Taking the rigid plate as fixed to the tube over its 2 m height, the twisting length is the 6 m below the plate:
θ = TL/(GJ) = 20 × 10⁶ × 6,000/(1.820 × 10¹²) = 0.066 rad ≈ 3.8°.
(If the length is taken to the plate centre, L = 7 m: θ = 0.077 rad ≈ 4.4°.)
Deflection (horizontal movement) of the plate centre, 2 m from the axis: Δ = θ × r = 0.066 × 2,000 ≈ 132 mm (about 154 mm with L = 7 m).', null, '[{"point": "J = π(100⁴ − 96⁴)/2 = 2.366 × 10⁷ mm⁴", "marks": 1.5}, {"point": "GJ = 76,920 × 2.366 × 10⁷ = 1.82 × 10¹² N mm²", "marks": 0.5}, {"point": "θ = TL/GJ with L = 6 m to the bottom of the rigid plate: 20 × 10⁶ × 6,000/1.82 × 10¹² = 0.066 rad ≈ 3.8° (7 m: 0.077 rad, 4.4°; accepted)", "marks": 2}, {"point": "Deflection at the plate centre = θ × 2 m ≈ 0.132 m (132 mm; about 154 mm with L = 7 m)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Civil Engineering", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-civil2012-case1', 3, null, null, (select id from public.specialisations where code = 'civil-engineering'), '/papers/me/tech3-civil-2012-signpost.png')
  returning id
)
insert into me_q select 'C1Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C1Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
As a municipal civil engineer, you have been entrusted with the task of designing the signpost at the periphery of the municipal area. To avoid obstruction and to reduce the material, you came up with the signpost configuration shown in Figure 1. The signpost consists of a 4 m by 2 m steel plate 10 mm thick, welded to a steel tube with an outside diameter of 200 mm and a wall thickness of 4 mm. The steel tube is rigidly fixed into a concrete footing (square, 1.5 m x 1.5 m, depth D). The top of the plate is 8 m above the ground. The unit weight of steel is 77 kN/m³ and the unit weight of concrete is 25 kN/m³. Take the elastic modulus of steel as 2 × 10⁵ MPa and the shear modulus of steel as 76,920 MPa. Note I = π(Do⁴ − Di⁴)/64 for a circular hollow section.
Answer the following as part of your design calculations.

Question 4: Determine the minimum depth D of the concrete footing to just prevent overturning due to wind pressure. Ignore the self-weight contribution from the signpost. (5 marks)', 'Weight of the footing W = 25 × 1.5 × 1.5 × D = 56.25 D kN, acting at the centre, 0.75 m from the edge (toe) about which it would tip.
Overturning moment of the wind about the toe at the base of the footing = 10 × (7 + D) kNm.
Just preventing overturning: 56.25 D × 0.75 = 10 (7 + D) → 42.19 D − 10 D = 70 → D = 70/32.19 = 2.17 m.
Adopt D = 2.2 m. (If the wind moment is taken only at the top of the footing, 70 kNm, D = 70/42.19 = 1.66 m; passive soil resistance, which helps, is ignored.)', null, '[{"point": "Weight of footing W = 25 × 1.5 × 1.5 × D = 56.25 D kN, acting 0.75 m from the toe", "marks": 1.5}, {"point": "Overturning moment about the toe at the footing base = 10 × (7 + D)", "marks": 1.5}, {"point": "56.25D × 0.75 = 10(7 + D) → 42.19D − 10D = 70 → D = 2.17 m; adopt D ≈ 2.2 m (1.66 m if the moment is taken at the top of the footing)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Civil Engineering", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-civil2012-case1', 4, null, null, (select id from public.specialisations where code = 'civil-engineering'), '/papers/me/tech3-civil-2012-signpost.png')
  returning id
)
insert into me_q select 'C1Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C1Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
As a municipal civil engineer, you have been entrusted with the task of designing the signpost at the periphery of the municipal area. To avoid obstruction and to reduce the material, you came up with the signpost configuration shown in Figure 1. The signpost consists of a 4 m by 2 m steel plate 10 mm thick, welded to a steel tube with an outside diameter of 200 mm and a wall thickness of 4 mm. The steel tube is rigidly fixed into a concrete footing (square, 1.5 m x 1.5 m, depth D). The top of the plate is 8 m above the ground. The unit weight of steel is 77 kN/m³ and the unit weight of concrete is 25 kN/m³. Take the elastic modulus of steel as 2 × 10⁵ MPa and the shear modulus of steel as 76,920 MPa. Note I = π(Do⁴ − Di⁴)/64 for a circular hollow section.
Answer the following as part of your design calculations.

Question 5: If the coefficient of friction between soil and concrete footing is 0.35, will the footing dimension be safe against sliding force due to wind pressure? (5 marks)', 'Weight of the footing (D = 2.2 m) = 25 × 1.5 × 1.5 × 2.2 = 123.75 kN; with the signpost 123.75 + 7.68 = 131.4 kN.
Frictional resistance = μW = 0.35 × 123.75 = 43.3 kN (46.0 kN including the signpost).
Sliding force = wind force = 10 kN.
Factor of safety against sliding = 43.3/10 ≈ 4.3 > 1.5, so the footing is safe against sliding (passive pressure on the footing gives extra margin).', null, '[{"point": "Vertical load: footing 25 × 1.5 × 1.5 × 2.2 = 123.75 kN (+ 7.68 kN signpost = 131.4 kN)", "marks": 2}, {"point": "Friction resistance = 0.35 × 123.75 = 43.3 kN (46.0 kN with the signpost)", "marks": 1.5}, {"point": "Sliding force 10 kN; FOS = 43.3/10 ≈ 4.3 > 1.5: safe", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Civil Engineering", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-civil2012-case1', 5, null, null, (select id from public.specialisations where code = 'civil-engineering'), '/papers/me/tech3-civil-2012-signpost.png')
  returning id
)
insert into me_q select 'C1Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C1Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
As a municipal civil engineer, you have been entrusted with the task of designing the signpost at the periphery of the municipal area. To avoid obstruction and to reduce the material, you came up with the signpost configuration shown in Figure 1. The signpost consists of a 4 m by 2 m steel plate 10 mm thick, welded to a steel tube with an outside diameter of 200 mm and a wall thickness of 4 mm. The steel tube is rigidly fixed into a concrete footing (square, 1.5 m x 1.5 m, depth D). The top of the plate is 8 m above the ground. The unit weight of steel is 77 kN/m³ and the unit weight of concrete is 25 kN/m³. Take the elastic modulus of steel as 2 × 10⁵ MPa and the shear modulus of steel as 76,920 MPa. Note I = π(Do⁴ − Di⁴)/64 for a circular hollow section.
Answer the following as part of your design calculations.

Question 6: Calculate the maximum and minimum stresses at the base of the signpost generated by the combined action of wind pressure and self-weight of the signpost. Is the given steel tube section adequate if the yield stress of steel is 600 MPa? (6 marks)', 'Section: I = π(200⁴ − 192⁴)/64 = 1.183 × 10⁷ mm⁴; Z = I/(D/2) = 1.183 × 10⁷/100 = 1.183 × 10⁵ mm³; A = 2,463 mm².
Axial stress = P/A = 7,680/2,463 = 3.1 MPa (compression).
Bending: the wind moment (70 kNm) acts normal to the plate and the self-weight moment (12.32 kNm) in the plane of the plate, i.e. about perpendicular axes. For a circular tube the resultant is M = √(70² + 12.32²) = 71.1 kNm. Bending stress = 71.1 × 10⁶/1.183 × 10⁵ = 601 MPa.
σmax = 3.1 + 601 ≈ 604 MPa (compression); σmin = 3.1 − 601 ≈ −598 MPa (tension).
(Wind moment alone: 592 MPa, σ = 595 / −589 MPa; adding the moments directly gives 696 MPa.)
The maximum stress reaches the yield stress of 600 MPa with no factor of safety, and the torsional shear (about 85 MPa) increases the combined stress further, so the tube is NOT adequate. A larger or thicker tube (e.g. 250-300 mm diameter, 6-8 mm wall) should be used.', null, '[{"point": "I = π(200⁴ − 192⁴)/64 = 1.183 × 10⁷ mm⁴; Z = I/100 = 1.183 × 10⁵ mm³", "marks": 1.5}, {"point": "Axial stress = 7,680/2,463 = 3.1 MPa", "marks": 1}, {"point": "Moments act about perpendicular axes: resultant √(70² + 12.32²) = 71.1 kNm; bending stress = 71.1 × 10⁶/1.183 × 10⁵ ≈ 601 MPa", "marks": 1.5}, {"point": "σmax ≈ 604 MPa (compression), σmin ≈ −598 MPa (tension)", "marks": 1}, {"point": "Not adequate: stress reaches/exceeds 600 MPa with no factor of safety (and torsion adds shear); use a larger diameter or thicker tube", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 6,
    648, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Civil Engineering", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-civil2012-case1', 6, null, null, (select id from public.specialisations where code = 'civil-engineering'), '/papers/me/tech3-civil-2012-signpost.png')
  returning id
)
insert into me_q select 'C1Q6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C1Q6' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.5, 1 from me_q where key = 'C1Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.5, 2 from me_q where key = 'C1Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
As a municipal civil engineer, you have been entrusted with the task of designing the signpost at the periphery of the municipal area. To avoid obstruction and to reduce the material, you came up with the signpost configuration shown in Figure 1. The signpost consists of a 4 m by 2 m steel plate 10 mm thick, welded to a steel tube with an outside diameter of 200 mm and a wall thickness of 4 mm. The steel tube is rigidly fixed into a concrete footing (square, 1.5 m x 1.5 m, depth D). The top of the plate is 8 m above the ground. The unit weight of steel is 77 kN/m³ and the unit weight of concrete is 25 kN/m³. Take the elastic modulus of steel as 2 × 10⁵ MPa and the shear modulus of steel as 76,920 MPa. Note I = π(Do⁴ − Di⁴)/64 for a circular hollow section.
Answer the following as part of your design calculations.

Question 7: Calculate the maximum and minimum stresses exerted on the footing by the combined action of bending due to wind pressure and self-weight of the signpost. (5 marks)', 'Vertical load P = signpost 7.68 + footing 123.75 = 131.4 kN; base area A = 1.5 × 1.5 = 2.25 m²; P/A = 58.4 kN/m².
Wind moment at the base of the footing M = 10 × (7 + 2.2) = 92 kNm; Z = b d²/6 = 1.5 × 1.5²/6 = 0.5625 m³; M/Z = 163.6 kN/m².
Self-weight moment of the plate 12.32 kNm about the other axis: 12.32/0.5625 = 21.9 kN/m².
σmax (corner) = 58.4 + 163.6 + 21.9 ≈ 244 kN/m²; σmin = 58.4 − 163.6 − 21.9 ≈ −127 kN/m².
(Considering the wind only: 222 and −105 kN/m².) The negative value means tension, which soil cannot take: the eccentricity e = 92/131.4 = 0.70 m is far beyond B/6 = 0.25 m, so part of the base lifts off and the true edge pressure is even higher.', null, '[{"point": "P = 7.68 + 123.75 = 131.4 kN; P/A = 131.4/2.25 = 58.4 kN/m²", "marks": 1.5}, {"point": "M about the footing base = 10 × (7 + 2.2) = 92 kNm; Z = 1.5³/6 = 0.5625 m³; M/Z = 163.6 kN/m² (self-weight moment 12.32/0.5625 = 21.9 kN/m² about the other axis)", "marks": 2}, {"point": "σmax = 58.4 + 163.6 + 21.9 ≈ 244 kN/m²; σmin ≈ −127 kN/m² (tension - the base would lift; e = 0.70 m > B/6)", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Civil Engineering", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-civil2012-case1', 7, null, null, (select id from public.specialisations where code = 'civil-engineering'), '/papers/me/tech3-civil-2012-signpost.png')
  returning id
)
insert into me_q select 'C1Q7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C1Q7' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C1Q7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
As a municipal civil engineer, you have been entrusted with the task of designing the signpost at the periphery of the municipal area. To avoid obstruction and to reduce the material, you came up with the signpost configuration shown in Figure 1. The signpost consists of a 4 m by 2 m steel plate 10 mm thick, welded to a steel tube with an outside diameter of 200 mm and a wall thickness of 4 mm. The steel tube is rigidly fixed into a concrete footing (square, 1.5 m x 1.5 m, depth D). The top of the plate is 8 m above the ground. The unit weight of steel is 77 kN/m³ and the unit weight of concrete is 25 kN/m³. Take the elastic modulus of steel as 2 × 10⁵ MPa and the shear modulus of steel as 76,920 MPa. Note I = π(Do⁴ − Di⁴)/64 for a circular hollow section.
Answer the following as part of your design calculations.

Question 8: If the allowable bearing capacity of the soil is 150 kN/m², would the foundation size of 1.5 m x 1.5 m x D (which you have calculated in Question 4 above) be adequate? What solution would you suggest to improve the foundation? (5 marks)', 'No. The maximum pressure (about 244 kN/m²) exceeds the allowable 150 kN/m², and the minimum is tensile, i.e. the footing would lift on one side; a footing designed to ''just'' prevent overturning has no factor of safety.
Improvement: increase the plan size rather than the depth, which spreads the load and increases the lever arm of the weight. For example 3.0 m × 3.0 m × 1.5 m: W = 25 × 9 × 1.5 = 337.5 kN, P = 345.2 kN, P/A = 38.4 kN/m²; M = 10 × 8.5 = 85 kNm, Z = 3³/6 = 4.5 m³, M/Z = 18.9 kN/m² (+ 2.7 for the self-weight moment) → σmax ≈ 60 kN/m² < 150, σmin ≈ 17 kN/m² (no tension); FOS against overturning ≈ 345 × 1.5/85 ≈ 6. Other options: count the passive resistance of well-compacted backfill, use a pedestal with a wider base slab, reduce the plate area or its height, or support the plate on two posts.', null, '[{"point": "Not adequate: σmax ≈ 244 kN/m² > 150 kN/m², and tension (lift-off) at the other edge", "marks": 2}, {"point": "Solution: widen the footing (e.g. 3.0 m x 3.0 m x 1.5 m: σ ≈ 60 / 17 kN/m², FOS overturning ≈ 6), and/or use passive resistance, a pedestal, a smaller or lower plate", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Civil Engineering", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-civil2012-case1', 8, null, null, (select id from public.specialisations where code = 'civil-engineering'), '/papers/me/tech3-civil-2012-signpost.png')
  returning id
)
insert into me_q select 'C1Q8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C1Q8' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C1Q8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
As a municipal civil engineer, you have been entrusted with the task of designing the signpost at the periphery of the municipal area. To avoid obstruction and to reduce the material, you came up with the signpost configuration shown in Figure 1. The signpost consists of a 4 m by 2 m steel plate 10 mm thick, welded to a steel tube with an outside diameter of 200 mm and a wall thickness of 4 mm. The steel tube is rigidly fixed into a concrete footing (square, 1.5 m x 1.5 m, depth D). The top of the plate is 8 m above the ground. The unit weight of steel is 77 kN/m³ and the unit weight of concrete is 25 kN/m³. Take the elastic modulus of steel as 2 × 10⁵ MPa and the shear modulus of steel as 76,920 MPa. Note I = π(Do⁴ − Di⁴)/64 for a circular hollow section.
Answer the following as part of your design calculations.

Question 9: What would be the passive force (due to passive pressure) per metre length generated in the soil due to wind pressure on the steel plate? The soil is sandy with a unit weight of 16 kN/m³ and an internal friction angle of 30°. (6 marks)', 'Rankine passive coefficient: Kp = (1 + sin φ)/(1 − sin φ) = (1 + 0.5)/(1 − 0.5) = 3.
When the wind pushes the footing sideways, the soil in front of it is compressed and develops passive pressure, increasing linearly from zero at ground level to Kp γ D at the base.
Passive force per metre length: Pp = ½ Kp γ D² = 0.5 × 3 × 16 × 2.2² = 116.2 kN/m (113.5 kN/m with D = 2.17 m), acting at D/3 = 0.73 m above the base of the footing.
Over the 1.5 m width of the footing this is about 174 kN - much larger than the 10 kN wind force, so passive resistance gives a large reserve against sliding (it needs some movement to develop, so it is usually ignored or reduced in design).', null, '[{"point": "Kp = (1 + sin 30°)/(1 − sin 30°) = 3", "marks": 2}, {"point": "Pp = ½ Kp γ D² per metre run", "marks": 2}, {"point": "With D = 2.2 m: Pp = 0.5 × 3 × 16 × 2.2² ≈ 116 kN/m, acting at D/3 (0.73 m) above the base (113.5 kN/m with D = 2.17 m)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 6,
    648, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Civil Engineering", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-civil2012-case1', 9, null, null, (select id from public.specialisations where code = 'civil-engineering'), '/papers/me/tech3-civil-2012-signpost.png')
  returning id
)
insert into me_q select 'C1Q9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C1Q9' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.5, 1 from me_q where key = 'C1Q9';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.5, 2 from me_q where key = 'C1Q9';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
As a municipal civil engineer, you have been entrusted with the task of designing the signpost at the periphery of the municipal area. To avoid obstruction and to reduce the material, you came up with the signpost configuration shown in Figure 1. The signpost consists of a 4 m by 2 m steel plate 10 mm thick, welded to a steel tube with an outside diameter of 200 mm and a wall thickness of 4 mm. The steel tube is rigidly fixed into a concrete footing (square, 1.5 m x 1.5 m, depth D). The top of the plate is 8 m above the ground. The unit weight of steel is 77 kN/m³ and the unit weight of concrete is 25 kN/m³. Take the elastic modulus of steel as 2 × 10⁵ MPa and the shear modulus of steel as 76,920 MPa. Note I = π(Do⁴ − Di⁴)/64 for a circular hollow section.
Answer the following as part of your design calculations.

Question 10: List 3 possible modes of failure of the steel tube section. (3 marks)', '1. Flexural yielding at the base: the bending stress reaches yield and a plastic hinge forms, so the post bends over.
2. Local buckling of the thin tube wall (D/t = 200/4 = 50) on the compression side near the base, followed by collapse.
3. Torsional (shear) failure or excessive twisting under the eccentric wind load.
(Also accepted: fatigue cracking at the welds from repeated wind gusts and vibration; failure of the base connection or anchorage in the footing; loss of section by corrosion.)', null, '[{"point": "Any three: yielding/ plastic hinge in bending at the base; local buckling (crippling) of the thin wall on the compression side; torsional shear yielding or twisting; fatigue cracking at the base weld or plate weld from wind vibration; failure of the base connection/ anchorage; corrosion loss of section", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Civil Engineering", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-civil2012-case1', 10, null, null, (select id from public.specialisations where code = 'civil-engineering'), '/papers/me/tech3-civil-2012-signpost.png')
  returning id
)
insert into me_q select 'C1Q10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C1Q10' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'C1Q10';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q10';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C1Q10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
Part A. A culvert in the form of a circular concrete pipe is to be constructed under a main access road leading to a large residential housing colony. The culvert is to drain the storm water from the 28 acres housing area. The culvert is to be designed for the average recurrence interval (return period) of the storm of 100 years. Under flood conditions the culvert can operate under a maximum head (difference in water levels) of 4.1 m. The cross-section of the road embankment is shown in Figure 2 (road 12 m wide at the top, side slopes 2 horizontal : 1 vertical; 4 m from the road surface down to the culvert inlet and 5.4 m down to the outlet). The head loss in the culvert is related to the flow rate Q by:
H = K_ent V²/2g + f L V²/(2gD) + K_exit V²/2g
where H = hydraulic head (difference in water level) (m); K_ent = entrance loss coefficient (= 0.5 in this case); K_exit = exit loss coefficient (= 1.0 in this case); V = flow velocity in culvert (m/s); D = culvert diameter (m); f = friction factor (= 0.02 for concrete); L = length of culvert (m); g = acceleration due to gravity (9.81 m/s²); Q = VA (product of flow velocity and cross-sectional area of culvert).
The Intensity-Duration-Frequency (IDF) curves for this area, showing the relationship of intensity, duration and return period of the storm event, are given in Figure 3. The peak flow rate (m³/s) of the runoff after the storm event is given by Qp = 0.00278 C i Ad, where C = weighted rational coefficient for the drainage area (= 0.4 in this case), i = rainfall intensity (mm/hr) and Ad = drainage area (acres).
As a design engineer, you are to determine the size of concrete culvert required to drain the storm water from the housing area.

Question 1 (Part A): Identify the different head losses that are possible for the culvert in general. (2 marks)', '1. Entrance loss at the inlet (K_ent V²/2g) - from contraction of flow entering the pipe; it depends on the inlet shape (headwall, bevelled, projecting).
2. Friction loss along the barrel (f L V²/2gD) - from the roughness of the pipe over its length.
3. Exit loss at the outlet (K_exit V²/2g) - the velocity head lost when the jet enters the downstream pool.
Other possible losses: bends or changes of direction, junctions, changes of cross-section, gratings or trash racks, and blockage by debris or sediment.', null, '[{"point": "Entrance (inlet) loss, friction loss along the barrel, exit (outlet) loss", "marks": 1.5}, {"point": "Others: losses at bends, junctions, changes of section, trash racks/ debris; velocity head", "marks": 0.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Civil Engineering", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-civil2012-case2', 1, null, null, (select id from public.specialisations where code = 'civil-engineering'), '/papers/me/tech3-civil-2012-culvert-embankment-idf.png')
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
Part A. A culvert in the form of a circular concrete pipe is to be constructed under a main access road leading to a large residential housing colony. The culvert is to drain the storm water from the 28 acres housing area. The culvert is to be designed for the average recurrence interval (return period) of the storm of 100 years. Under flood conditions the culvert can operate under a maximum head (difference in water levels) of 4.1 m. The cross-section of the road embankment is shown in Figure 2 (road 12 m wide at the top, side slopes 2 horizontal : 1 vertical; 4 m from the road surface down to the culvert inlet and 5.4 m down to the outlet). The head loss in the culvert is related to the flow rate Q by:
H = K_ent V²/2g + f L V²/(2gD) + K_exit V²/2g
where H = hydraulic head (difference in water level) (m); K_ent = entrance loss coefficient (= 0.5 in this case); K_exit = exit loss coefficient (= 1.0 in this case); V = flow velocity in culvert (m/s); D = culvert diameter (m); f = friction factor (= 0.02 for concrete); L = length of culvert (m); g = acceleration due to gravity (9.81 m/s²); Q = VA (product of flow velocity and cross-sectional area of culvert).
The Intensity-Duration-Frequency (IDF) curves for this area, showing the relationship of intensity, duration and return period of the storm event, are given in Figure 3. The peak flow rate (m³/s) of the runoff after the storm event is given by Qp = 0.00278 C i Ad, where C = weighted rational coefficient for the drainage area (= 0.4 in this case), i = rainfall intensity (mm/hr) and Ad = drainage area (acres).
As a design engineer, you are to determine the size of concrete culvert required to drain the storm water from the housing area.

Question 2 (Part A): Determine the rainfall intensity from the IDF curve of Figure 3 considering a rainfall duration of 30 minutes, and compute the peak flow rate for the housing area. (3 marks)', 'The culvert is designed for a 100-year storm, so read the 100-year curve at 30 minutes: i ≈ 98 mm/h (just under 100 mm/h).
Qp = 0.00278 C i Ad = 0.00278 × 0.4 × 98 × 28 = 3.05 m³/s (about 3.0-3.1 m³/s for readings of 95-100 mm/h).', null, '[{"point": "From the 100-year curve at 30 min: i ≈ 98 mm/h (95-100 accepted)", "marks": 1.5}, {"point": "Qp = 0.00278 × 0.4 × 98 × 28 ≈ 3.05 m³/s", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Civil Engineering", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-civil2012-case2', 2, null, null, (select id from public.specialisations where code = 'civil-engineering'), '/papers/me/tech3-civil-2012-culvert-embankment-idf.png')
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
Part A. A culvert in the form of a circular concrete pipe is to be constructed under a main access road leading to a large residential housing colony. The culvert is to drain the storm water from the 28 acres housing area. The culvert is to be designed for the average recurrence interval (return period) of the storm of 100 years. Under flood conditions the culvert can operate under a maximum head (difference in water levels) of 4.1 m. The cross-section of the road embankment is shown in Figure 2 (road 12 m wide at the top, side slopes 2 horizontal : 1 vertical; 4 m from the road surface down to the culvert inlet and 5.4 m down to the outlet). The head loss in the culvert is related to the flow rate Q by:
H = K_ent V²/2g + f L V²/(2gD) + K_exit V²/2g
where H = hydraulic head (difference in water level) (m); K_ent = entrance loss coefficient (= 0.5 in this case); K_exit = exit loss coefficient (= 1.0 in this case); V = flow velocity in culvert (m/s); D = culvert diameter (m); f = friction factor (= 0.02 for concrete); L = length of culvert (m); g = acceleration due to gravity (9.81 m/s²); Q = VA (product of flow velocity and cross-sectional area of culvert).
The Intensity-Duration-Frequency (IDF) curves for this area, showing the relationship of intensity, duration and return period of the storm event, are given in Figure 3. The peak flow rate (m³/s) of the runoff after the storm event is given by Qp = 0.00278 C i Ad, where C = weighted rational coefficient for the drainage area (= 0.4 in this case), i = rainfall intensity (mm/hr) and Ad = drainage area (acres).
As a design engineer, you are to determine the size of concrete culvert required to drain the storm water from the housing area.

Question 3 (Part A): Determine the length of the concrete pipe from the given geometry of the embankment cross-section of Figure 2. (5 marks)', 'The side slopes are 2 horizontal : 1 vertical.
Upstream: the culvert inlet is 4 m below the road, so the slope extends 2 × 4 = 8 m horizontally.
Downstream: the outlet is 5.4 m below the road, so the slope extends 2 × 5.4 = 10.8 m.
Horizontal length = 8 + 12 + 10.8 = 30.8 m. The pipe falls 5.4 − 4.0 = 1.4 m, so its true length L = √(30.8² + 1.4²) = 30.83 m ≈ 30.8 m.', null, '[{"point": "Horizontal length of each slope = 2 × height: upstream 2 × 4 = 8 m, downstream 2 × 5.4 = 10.8 m", "marks": 2}, {"point": "Horizontal length = 8 + 12 + 10.8 = 30.8 m", "marks": 1.5}, {"point": "Fall = 5.4 − 4 = 1.4 m; length along the pipe = √(30.8² + 1.4²) ≈ 30.83 m ≈ 30.8 m", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Civil Engineering", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-civil2012-case2', 3, null, null, (select id from public.specialisations where code = 'civil-engineering'), '/papers/me/tech3-civil-2012-culvert-embankment-idf.png')
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
Part A. A culvert in the form of a circular concrete pipe is to be constructed under a main access road leading to a large residential housing colony. The culvert is to drain the storm water from the 28 acres housing area. The culvert is to be designed for the average recurrence interval (return period) of the storm of 100 years. Under flood conditions the culvert can operate under a maximum head (difference in water levels) of 4.1 m. The cross-section of the road embankment is shown in Figure 2 (road 12 m wide at the top, side slopes 2 horizontal : 1 vertical; 4 m from the road surface down to the culvert inlet and 5.4 m down to the outlet). The head loss in the culvert is related to the flow rate Q by:
H = K_ent V²/2g + f L V²/(2gD) + K_exit V²/2g
where H = hydraulic head (difference in water level) (m); K_ent = entrance loss coefficient (= 0.5 in this case); K_exit = exit loss coefficient (= 1.0 in this case); V = flow velocity in culvert (m/s); D = culvert diameter (m); f = friction factor (= 0.02 for concrete); L = length of culvert (m); g = acceleration due to gravity (9.81 m/s²); Q = VA (product of flow velocity and cross-sectional area of culvert).
The Intensity-Duration-Frequency (IDF) curves for this area, showing the relationship of intensity, duration and return period of the storm event, are given in Figure 3. The peak flow rate (m³/s) of the runoff after the storm event is given by Qp = 0.00278 C i Ad, where C = weighted rational coefficient for the drainage area (= 0.4 in this case), i = rainfall intensity (mm/hr) and Ad = drainage area (acres).
As a design engineer, you are to determine the size of concrete culvert required to drain the storm water from the housing area.

Question 4 (Part A): Using the peak flow rate from Question 2, solve the head loss equation for D, the culvert diameter, using the trial and check method. Obtain a value of D to the nearest 0.01 m. (15 marks)', 'H = K_ent V²/2g + f L V²/(2gD) + K_exit V²/2g = (V²/2g)(1.5 + 0.02 × 30.83/D) = 4.1 m, with V = Q/(πD²/4) and Q = 3.05 m³/s.
Trials:
D = 1.00 m: A = 0.785 m², V = 3.89 m/s, V²/2g = 0.769, factor = 1.5 + 0.617 = 2.117, H = 1.63 m < 4.1 (pipe larger than needed).
D = 0.90 m: V = 4.80 m/s, V²/2g = 1.173, factor = 2.185, H = 2.56 m < 4.1.
D = 0.80 m: V = 6.07 m/s, V²/2g = 1.878, factor = 2.271, H = 4.27 m > 4.1 (too small).
D = 0.81 m: V = 5.92 m/s, V²/2g = 1.787, factor = 2.261, H = 4.04 m ≈ 4.1 (just within the head available).
So D = 0.81 m (the exact solution is about 0.807 m; with i = 95-100 mm/h, D = 0.80-0.82 m). In practice the next standard size, e.g. a 900 mm pipe, would be used.', null, '[{"point": "Equation set up: H = (V²/2g)(0.5 + 1.0 + 0.02 L/D) = 4.1 m with V = 4Q/(πD²), Q ≈ 3.05 m³/s, L ≈ 30.8 m", "marks": 4}, {"point": "Trials shown, e.g. D = 1.0 m: V = 3.89 m/s, H = 1.63 m (too small); D = 0.80 m: V = 6.07 m/s, H = 4.27 m > 4.1", "marks": 5}, {"point": "D = 0.81 m: V = 5.92 m/s, V²/2g = 1.787, factor 2.261, H = 4.04 m ≤ 4.1 m", "marks": 4}, {"point": "Answer: D = 0.81 m (adopt the next standard pipe size, e.g. 900 mm)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Civil Engineering", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-civil2012-case2', 4, null, null, (select id from public.specialisations where code = 'civil-engineering'), '/papers/me/tech3-civil-2012-culvert-embankment-idf.png')
  returning id
)
insert into me_q select 'C2Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C2Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C2Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
Part A. A culvert in the form of a circular concrete pipe is to be constructed under a main access road leading to a large residential housing colony. The culvert is to drain the storm water from the 28 acres housing area. The culvert is to be designed for the average recurrence interval (return period) of the storm of 100 years. Under flood conditions the culvert can operate under a maximum head (difference in water levels) of 4.1 m. The cross-section of the road embankment is shown in Figure 2 (road 12 m wide at the top, side slopes 2 horizontal : 1 vertical; 4 m from the road surface down to the culvert inlet and 5.4 m down to the outlet). The head loss in the culvert is related to the flow rate Q by:
H = K_ent V²/2g + f L V²/(2gD) + K_exit V²/2g
where H = hydraulic head (difference in water level) (m); K_ent = entrance loss coefficient (= 0.5 in this case); K_exit = exit loss coefficient (= 1.0 in this case); V = flow velocity in culvert (m/s); D = culvert diameter (m); f = friction factor (= 0.02 for concrete); L = length of culvert (m); g = acceleration due to gravity (9.81 m/s²); Q = VA (product of flow velocity and cross-sectional area of culvert).
The Intensity-Duration-Frequency (IDF) curves for this area, showing the relationship of intensity, duration and return period of the storm event, are given in Figure 3. The peak flow rate (m³/s) of the runoff after the storm event is given by Qp = 0.00278 C i Ad, where C = weighted rational coefficient for the drainage area (= 0.4 in this case), i = rainfall intensity (mm/hr) and Ad = drainage area (acres).
As a design engineer, you are to determine the size of concrete culvert required to drain the storm water from the housing area.

Part B. A pipe culvert is to be laid under a roadway as shown in Figure 4 to allow water to pass under the road. The roadway is 10 m wide between two embankments that have vertical faces formed by concrete retaining walls; the origin of the X, Y, Z axes is at the centre of the road surface (X across the road, Y along it, Z up). The centreline of the pipe culvert is 3 m below the centre of the roadway and is laid at a skew of 20° (to the X axis in plan). The pipe culvert has a fall of 10% (1 in 10); in the elevation end B is higher than end A.
Question 5 (Part B): Find the intersections (x, y, z coordinates of A and B) of the pipe culvert centreline with the two roadway embankments. (15 marks)', 'Take the origin at the centre of the road surface; the retaining-wall faces are at x = −5 m and x = +5 m; the pipe centreline passes through (0, 0, −3).
Plan: the pipe is skewed at 20° to the X axis, so y = x tan 20° = 0.364x. At x = ±5: y = ±1.82 m.
Horizontal distance along the pipe from the centre to each wall = 5/cos 20° = 5.321 m. With a gradient of 1 in 10 the level changes by 5.321/10 = 0.532 m; B (right) is higher and A (left) lower, as drawn.
A = (−5.00, −1.82, −3.53) m; B = (+5.00, +1.82, −2.47) m.', null, '[{"point": "Embankment faces at x = −5 m and x = +5 m; centre of the pipe at (0, 0, −3)", "marks": 3}, {"point": "Plan: y = x tan 20° → y = ±5 × 0.364 = ±1.82 m", "marks": 4}, {"point": "Horizontal distance from the centre to each wall along the pipe = 5/cos 20° = 5.32 m; rise/fall = 5.32/10 = 0.53 m", "marks": 4}, {"point": "A = (−5.00, −1.82, −3.53); B = (5.00, 1.82, −2.47)", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Civil Engineering", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-civil2012-case2', 5, null, null, (select id from public.specialisations where code = 'civil-engineering'), '/papers/me/tech3-civil-2012-culvert-plan.png')
  returning id
)
insert into me_q select 'C2Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C2Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C2Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
Part A. A culvert in the form of a circular concrete pipe is to be constructed under a main access road leading to a large residential housing colony. The culvert is to drain the storm water from the 28 acres housing area. The culvert is to be designed for the average recurrence interval (return period) of the storm of 100 years. Under flood conditions the culvert can operate under a maximum head (difference in water levels) of 4.1 m. The cross-section of the road embankment is shown in Figure 2 (road 12 m wide at the top, side slopes 2 horizontal : 1 vertical; 4 m from the road surface down to the culvert inlet and 5.4 m down to the outlet). The head loss in the culvert is related to the flow rate Q by:
H = K_ent V²/2g + f L V²/(2gD) + K_exit V²/2g
where H = hydraulic head (difference in water level) (m); K_ent = entrance loss coefficient (= 0.5 in this case); K_exit = exit loss coefficient (= 1.0 in this case); V = flow velocity in culvert (m/s); D = culvert diameter (m); f = friction factor (= 0.02 for concrete); L = length of culvert (m); g = acceleration due to gravity (9.81 m/s²); Q = VA (product of flow velocity and cross-sectional area of culvert).
The Intensity-Duration-Frequency (IDF) curves for this area, showing the relationship of intensity, duration and return period of the storm event, are given in Figure 3. The peak flow rate (m³/s) of the runoff after the storm event is given by Qp = 0.00278 C i Ad, where C = weighted rational coefficient for the drainage area (= 0.4 in this case), i = rainfall intensity (mm/hr) and Ad = drainage area (acres).
As a design engineer, you are to determine the size of concrete culvert required to drain the storm water from the housing area.

Part B. A pipe culvert is to be laid under a roadway as shown in Figure 4 to allow water to pass under the road. The roadway is 10 m wide between two embankments that have vertical faces formed by concrete retaining walls; the origin of the X, Y, Z axes is at the centre of the road surface (X across the road, Y along it, Z up). The centreline of the pipe culvert is 3 m below the centre of the roadway and is laid at a skew of 20° (to the X axis in plan). The pipe culvert has a fall of 10% (1 in 10); in the elevation end B is higher than end A.
Question 6 (Part B): Find the length of the pipe culvert needed. (10 marks)', 'Using the coordinates: Δx = 10.00 m, Δy = 3.64 m, Δz = 1.064 m.
Plan length = √(10² + 3.64²) = 10.64 m (= 10/cos 20°).
True length = √(10.64² + 1.064²) = √(113.2 + 1.13) = 10.69 m ≈ 10.7 m.
(If the 10% fall is taken along the pipe, the length is 10.64/√(1 − 0.01) ≈ 10.70 m - practically the same.) A little extra is added for the pipe ends cut to the skew at the walls.', null, '[{"point": "Horizontal (plan) length = 10/cos 20° = 10.64 m", "marks": 4}, {"point": "Vertical difference between A and B = 1.064 m", "marks": 2}, {"point": "True length = √(10² + 3.64² + 1.064²) = √(10.64² + 1.064²) ≈ 10.70 m", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Civil Engineering", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-civil2012-case2', 6, null, null, (select id from public.specialisations where code = 'civil-engineering'), '/papers/me/tech3-civil-2012-culvert-plan.png')
  returning id
)
insert into me_q select 'C2Q6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C2Q6' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The safe bearing capacity of a soil under a shallow foundation is obtained by', null, 'q_safe = q_nu/FOS + γDf: the net ultimate capacity is divided by a factor of safety (usually 2.5-3) and the overburden pressure is added back.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2012, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'measuring the depth of the water table', false, 1), ('B', 'taking the load at which the first crack appears in the footing', false, 2), ('C', 'multiplying the ultimate bearing capacity by the factor of safety', false, 3), ('D', 'dividing the net ultimate bearing capacity by a factor of safety and adding the overburden pressure at foundation level', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Blistering of paint on a wall or woodwork is mainly caused by', null, 'Water or vapour trapped under the film expands (e.g. in sunshine) and lifts the paint into blisters; surfaces must be dry before painting.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2012, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'applying a primer coat', false, 1), ('B', 'moisture or vapour trapped behind the paint film', true, 2), ('C', 'using too little drier', false, 3), ('D', 'painting in dry, cool weather', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The elastic section modulus Z of a beam cross-section is', null, 'Z = I/y_max, so the bending stress at the extreme fibre is σ = M/Z; a section with large Z for its area (such as an I-section) is efficient in bending.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2012, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'the radius of gyration squared', false, 1), ('B', 'the area divided by the depth', false, 2), ('C', 'the moment of inertia divided by the distance of the extreme fibre from the neutral axis', true, 3), ('D', 'the moment of inertia multiplied by the extreme fibre distance', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
commit;
