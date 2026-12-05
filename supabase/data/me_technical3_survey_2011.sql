-- ME Paper III (Technical, Survey Engineering): BCSE 2011, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'survey-engineering', 'Survey Engineering' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'survey-engineering') is null then raise exception 'unknown specialisation survey-engineering'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The positioning surveying principle used by GNSS surveying is', null, 'The receiver''s unknown position is fixed from measured ranges to satellites whose positions are known - a distance resection (trilateration).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'survey-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Survey Engineering): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Survey Engineering", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'survey-engineering'), null)
  returning id
)
insert into me_q select 'M3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Triangulation', false, 1), ('B', 'Traversing', false, 2), ('C', 'Resection', true, 3), ('D', 'Intersection', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'If a map has a scale of 1:50,000, what is the scale error of such a map?', null, 'Scale (plottable) error = 0.25 mm x scale denominator = 0.25 mm x 50,000 = 12.5 m.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'survey-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Survey Engineering): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Survey Engineering", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'survey-engineering'), null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '25 m', false, 1), ('B', '12.5 m', true, 2), ('C', '3.13 m', false, 3), ('D', '6.25 m', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The spatial resolution of GeoEye satellite imagery available to the general public is', null, 'GeoEye-1 collects about 0.41 m panchromatic imagery, but it is sold to the general public resampled to 0.5 m.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'survey-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Survey Engineering): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Survey Engineering", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'survey-engineering'), null)
  returning id
)
insert into me_q select 'M7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '50 cm', true, 1), ('B', '5 m', false, 2), ('C', '2.5 m', false, 3), ('D', '1 m', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In order to determine the 2D coordinates of a point in an adjustment program, the minimum number of measurements required is', null, 'A 2D point has two unknowns (E, N), so at least two independent measurements are needed; extra ones give redundancy for adjustment.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'survey-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Survey Engineering): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Survey Engineering", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'survey-engineering'), null)
  returning id
)
insert into me_q select 'M10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '2', true, 1), ('B', '1', false, 2), ('C', '3', false, 3), ('D', '4', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Least squares adjustment works on the principle of', null, 'Least squares finds the values that minimise the sum of the squares of the (weighted) residuals.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'survey-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Survey Engineering): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Survey Engineering", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'survey-engineering'), null)
  returning id
)
insert into me_q select 'M11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M11' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Minimizing squares of errors', false, 1), ('B', 'Minimizing errors', false, 2), ('C', 'Minimizing sum of errors', false, 3), ('D', 'Minimizing sum of squares of errors', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Ground control points are used in photogrammetric processing for', null, 'Ground control points fix the position and attitude of the photos in the ground system (exterior orientation); interior orientation uses fiducial marks and camera calibration.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'survey-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Survey Engineering): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Survey Engineering", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'survey-engineering'), null)
  returning id
)
insert into me_q select 'M12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M12' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Edge enhancement', false, 1), ('B', 'Removal of edge effects', false, 2), ('C', 'Interior orientation', false, 3), ('D', 'Exterior orientation', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The two key components of GIS consist of', null, 'A GIS links spatial (location/ geometry) data with attribute (descriptive) data.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'survey-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Survey Engineering): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Survey Engineering", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'survey-engineering'), null)
  returning id
)
insert into me_q select 'M15', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M15' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Theory and practical knowledge of mapping science', false, 1), ('B', 'Operator and GIS hardware and software', false, 2), ('C', 'Spatial and attribute datasets', true, 3), ('D', 'Generalization and symbolization', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The error in levelling is', null, 'Random errors build up with the number of set-ups, so the standard error of levelling is proportional to the square root of the distance (e.g. 12 mm √K).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'survey-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Survey Engineering): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Survey Engineering", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'survey-engineering'), null)
  returning id
)
insert into me_q select 'M19', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M19' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Proportional to the square root of the distance', true, 1), ('B', 'Proportional to the square of the distance', false, 2), ('C', 'Proportional to the distance', false, 3), ('D', 'Proportional to the cube root of the distance', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The observables in adjustment of Total Station data for computation of easting and northing of a station are', null, 'Easting and northing are computed from horizontal distances and horizontal angles (directions); vertical angles are used only to reduce slope distances.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'survey-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Survey Engineering): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Survey Engineering", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'survey-engineering'), null)
  returning id
)
insert into me_q select 'M20', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M20' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Horizontal distance and zenith angle', false, 1), ('B', 'Horizontal distance and horizontal angle', true, 2), ('C', 'Vertical angle and slope distance', false, 3), ('D', 'Vertical and horizontal angles', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M20';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The National Cadastral Resurveying Program is based on', null, 'The National Cadastral Resurvey was carried out on the national geodetic datum, DRUKREF 03.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'survey-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Survey Engineering): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Survey Engineering", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'survey-engineering'), null)
  returning id
)
insert into me_q select 'M24', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M24' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Everest coordinate system', false, 1), ('B', 'Drukref 03 coordinate system', true, 2), ('C', 'Arbitrary coordinate system based on different dzongkhags'' longitude', false, 3), ('D', 'WGS84 coordinate system', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M24';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In a Coordinated Cadastre system, the boundary positions are defined by', null, 'In a coordinated cadastre the boundary corners are defined by coordinates on the national geodetic datum, so they can be re-established.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'survey-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Survey Engineering): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Survey Engineering", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'survey-engineering'), null)
  returning id
)
insert into me_q select 'M26', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M26' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Boundary lines with distance and bearing dimensions', false, 1), ('B', 'Boundary lines with distance and internal angle dimensions', false, 2), ('C', 'Boundary monuments captured using high resolution satellite imagery', false, 3), ('D', 'Coordinates based on national geodetic datum', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M26';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Demonstrate the mathematical relationship between the ellipsoidal height, the orthometric height and the geoid-ellipsoid separation with the aid of a diagram. Express the relationship as a mathematical equation for the ideal situation where there are no errors associated with any quantity. (4 marks)', 'Diagram: draw three surfaces - the earth''s topographic surface with a point P on it, the geoid (approximately mean sea level) and the reference ellipsoid (e.g. GRS80). From P, mark the ellipsoidal height h measured along the ellipsoid normal down to the ellipsoid, the orthometric height H measured along the plumb line down to the geoid, and the geoid undulation (geoid-ellipsoid separation) N between the ellipsoid and the geoid.
Relationship: h = H + N, so H = h - N and N = h - H. GNSS gives h; a geoid model gives N; levelling gives H.
Ideal situation: this holds exactly when there are no errors and the small angle between the plumb line and the ellipsoid normal (deflection of the vertical) is ignored. N is positive where the geoid lies above the ellipsoid and negative where it lies below; e.g. h = 2,250.00 m and N = -30.00 m give H = 2,250.00 - (-30.00) = 2,280.00 m.', null, '[{"point": "Diagram: topographic surface, geoid and ellipsoid with point P; h from ellipsoid, H from geoid, N between ellipsoid and geoid, all labelled", "marks": 2}, {"point": "Equation: h = H + N (so H = h - N), ignoring deflection of the vertical; sign of N (negative where the geoid is below the ellipsoid)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'survey-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Survey Engineering): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Survey Engineering", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'survey-engineering'), null)
  returning id
)
insert into me_q select 'S1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'S1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 2.5, 1 from me_q where key = 'S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'State five different error sources that affect GNSS observations and suggest a technique to minimise each error source. (4 marks)', '1. Ionospheric delay (signal slowed by charged particles): use dual-frequency receivers (the ionosphere-free combination) or differential/ relative positioning over short baselines.
2. Tropospheric delay (water vapour and dry air): apply standard troposphere models (e.g. Saastamoinen), use an elevation mask of 10-15°, and difference between nearby stations.
3. Satellite orbit and clock errors: use precise ephemerides and clocks (IGS products) in post-processing, or differential GNSS/ RTK, which cancels most of them.
4. Receiver clock error: solve it as an extra unknown (a fourth satellite) or remove it by double differencing.
5. Multipath (signals reflected from buildings, water, rock faces): choose open sites away from reflectors, use choke-ring or ground-plane antennas and longer observation sessions.
Other acceptable answers: poor satellite geometry (plan sessions with low PDOP), antenna set-up errors (careful centring, levelling and height measurement), cycle slips (detect and repair in processing).', null, '[{"point": "Five sources named: e.g. ionospheric delay, tropospheric delay, satellite orbit (ephemeris) and clock errors, receiver clock error, multipath, poor satellite geometry (DOP), antenna phase centre/ set-up errors, cycle slips", "marks": 2}, {"point": "A suitable technique for each: dual-frequency/ differencing; troposphere models and elevation mask; precise ephemeris/ differential (DGNSS, RTK); differencing/ solve as unknown; site selection, choke-ring antenna; observation planning for low DOP; careful centring and height measurement", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'survey-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Survey Engineering): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Survey Engineering", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'survey-engineering'), null)
  returning id
)
insert into me_q select 'S2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'S2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 2.5, 1 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'What are the different basic resources that you would need if you were to start up a GIS consultancy firm? (4 marks)', '1. Human resources: qualified GIS analysts and technicians, a surveyor, remote sensing and database/ programming staff, a project manager and office support, with plans for continuing training.
2. Hardware and equipment: computer workstations, a server with storage and backup, a large-format plotter and printer, a scanner, survey-grade GNSS receivers and a total station for field data, possibly a drone, and reliable internet and power backup.
3. Software and data: GIS and remote sensing software (e.g. ArcGIS or open-source QGIS), a spatial database (PostgreSQL/PostGIS), CAD and image processing tools; base data such as topographic maps, satellite imagery and the national geodetic control, obtained through licences or data-sharing agreements with NLC and other agencies.
4. Business resources: start-up capital and working finance, office space, legal registration and trade licence, a business plan, quality and data standards, and marketing to build a client base (government agencies, thromdes, hydropower and private developers).', null, '[{"point": "Human resources: GIS analysts, surveyors, remote sensing/ database/ programming staff, manager and support staff with training", "marks": 1}, {"point": "Hardware and equipment: workstations, server/ storage and backup, plotter/ printer, scanner, GNSS receivers, total station, drone, internet", "marks": 1}, {"point": "Software and data: GIS/ remote sensing/ CAD and database software (commercial or open source such as QGIS, PostGIS), base maps, imagery, licences and data-sharing agreements", "marks": 1}, {"point": "Business resources: capital/ finance, office space, legal registration and licences, business plan, quality standards, marketing and client network", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'survey-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Survey Engineering): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Survey Engineering", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'survey-engineering'), null)
  returning id
)
insert into me_q select 'S3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'S3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 2.5, 1 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'The Land Act 2007 empowers the NLCS to make changes in the cadastral or the Thram data. Suppose there is a discrepancy between the cadastral map and the Thram record for a particular plot. How would you approach trying to correct either the Thram or the map? (4 marks)', '1. Identify the discrepancy: compare the cadastral map and the Thram for the plot (plot number, owner, land category, area and boundaries) and record exactly what differs.
2. Check the history: study the Thram history and past transactions (sale, inheritance, gift, sub-division, acquisition), the original and later survey records and field books, and any court or allotment orders, to find where the difference came from (survey error, data entry error or an unregistered change).
3. Verify in the field: resurvey the plot with modern equipment on the national datum, with the owner, neighbouring owners and local leaders present, check the boundary marks and record agreement or disputes.
4. Correct and update: decide which record is wrong; if the map is wrong (survey or digitising error), correct the cadastral data; if the Thram is wrong (entry error), correct the Thram; where the real area differs (excess or shortfall), follow the legal procedure for adjustment. Give notice to the owner and neighbours, obtain the required approvals, update both the cadastral and Thram databases together through the common plot number, issue an updated Thram to the owner and keep a full audit trail of the change.', null, '[{"point": "Identify and document the discrepancy (area, boundary, owner, plot number, land category) by comparing map and Thram", "marks": 1}, {"point": "Research the records: Thram history, past transactions/ mutations, original survey data and field books, court or allotment orders", "marks": 1}, {"point": "Field verification: resurvey the plot on the national datum with the owner, neighbours and local leaders present; check boundary marks and agreement", "marks": 1}, {"point": "Decide which record is wrong and correct it under the legal procedure (notice to owner/ neighbours, approval, fees/ excess land rules), update both databases, give the owner an updated Thram, keep an audit trail", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'survey-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Survey Engineering): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Survey Engineering", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'survey-engineering'), null)
  returning id
)
insert into me_q select 'S4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'S4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 2.5, 1 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
Imagine that you are managing a surveying and mapping consultancy firm. An agency has approached you to carry out a detailed topographical base mapping of an urban environment like Thimphu City. Their specific requirements are as follows:
- The finished product must be based on the national coordinate system, both in the horizontal and the vertical dimensions.
- One of the products is a contour map with a contour interval of 1 metre.
- Contours must be based on mean sea level.
- The features must have a horizontal precision of around 1 m.
- All the natural and the man-made features must be properly coded, captured and mapped.
- The finished product must be in digital format.
- The agency also has some existing data in their own coordinate system, which needs to be integrated with the data that you have captured.
- The final map must have all the map elements.
- The final map must be delivered in both hard and soft copies.
- The area to be captured is large, beyond the scope of conventional ground surveying, but the project is time bound and you are expected to complete it in 6 months in all aspects.

With these specifications, prepare a project proposal to execute the project so that all the products are generated as desired by the client within the stipulated deadline. Concisely list the resources that you need and elaborate on the methodology you would adopt to fulfil the requirements of the client. (25 marks)', 'Objective: produce a digital topographic base map of the urban area on the national coordinate system with features to about ±1 m horizontally, 1 m contours referred to mean sea level, integrated with the client''s existing data, delivered in digital and printed form within 6 months.
Resources: a project manager; survey team(s) with dual-frequency GNSS receivers, total stations and digital levels; an aerial survey contractor or our own UAV fleet with a metric camera (or airborne LiDAR) and pilots; photogrammetry and GIS operators and cartographers on workstations with photogrammetric, GIS and CAD software; a large-format plotter; a quality-control officer; vehicles, field allowances and an approved budget.
Methodology:
1. Planning and reconnaissance: define the area, map scale (about 1:2,500 so that 0.25 mm on the map ≈ 0.6 m), feature catalogue and coding, flight plan (ground sample distance about 5-10 cm, 60-80% forward overlap) and permits.
2. Control: establish premarked ground control points and independent check points across the area by static or RTK GNSS tied to the national geodetic network (DRUKREF 03, Bhutan National Grid). For heights, connect to national benchmarks (mean sea level) by levelling, or use GNSS ellipsoidal heights reduced with the national geoid model (H = h - N), so that heights refer to MSL as the client requires.
3. Data acquisition: fly the area with UAV/ aerial camera (and LiDAR where vegetation is dense) - far faster than ground survey for a large urban area.
4. Processing: aerial triangulation with the control; produce a DSM/DTM (filtering buildings and trees for the bare-earth DTM) and an orthophoto; capture all natural and man-made features in stereo with the agreed codes (buildings, roads, drains, rivers, footpaths, power lines, vegetation, etc.); generate 1 m contours from the DTM and edit them for breaklines.
5. Field completion: verify features, add names and hidden features, and fill gaps with total station/ GNSS.
6. Quality control: compare map coordinates with independent check points (RMSE about 1 m or better horizontally and about 0.3 m vertically for 1 m contours), check coding, topology and completeness.
7. Integration of the client''s data: identify common points in both systems, compute a transformation (e.g. 2D Helmert or affine) by least squares, check residuals, and transform their data into the national system.
8. Cartography and delivery: finish the map with all elements - title, scale bar and ratio, north arrow, grid and coordinates, legend, datum and projection details, sources and date, credits - and deliver GIS/ CAD files with metadata (soft copy) and plotted sheets (hard copy).
Schedule (6 months): month 1 planning, control and premarking; month 2 flying; months 2-4 triangulation, DTM, feature capture; month 5 field completion, contours, integration, QC; month 6 cartography, client review and delivery. Risks such as weather and flight permission are managed by flying early in the dry season and keeping a reserve period.', null, '[{"point": "Resources: team (project manager, surveyors, photogrammetry/ LiDAR and GIS operators, cartographers, QC), GNSS receivers, total stations, digital levels, aircraft/ UAV with camera or LiDAR, workstations, photogrammetry/ GIS software, plotter, budget", "marks": 5}, {"point": "Control and datum: ground control and check points by GNSS tied to the national geodetic network (DRUKREF 03) for horizontal; heights tied to national benchmarks/ MSL by levelling or GNSS with geoid model; vertical accuracy good enough for 1 m contours (about ±0.3 m)", "marks": 5}, {"point": "Data capture: aerial photography/ UAV or airborne LiDAR over the large area; aerial triangulation; stereo feature capture with a coded feature catalogue; DTM/ DEM and 1 m contours from LiDAR/ stereo; orthophoto; field completion and checks", "marks": 6}, {"point": "Quality control: accuracy check against independent check points (horizontal about 1 m, vertical for 1 m contours), topology and coding checks", "marks": 3}, {"point": "Integration: transform the client''s data into the national system using common points and a fitted transformation (e.g. Helmert/ affine), check residuals", "marks": 3}, {"point": "Products and schedule: cartographic map with all elements (title, scale, north arrow, grid, legend, datum/ projection, source, date), digital data (GIS/ CAD formats) and hard copies; 6-month work plan/ Gantt chart with milestones and risks (weather, flight permits)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'survey-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 25,
    2700, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Survey Engineering): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Survey Engineering", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-survey2011-case1', 1, null, null, (select id from public.specialisations where code = 'survey-engineering'), null)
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
  values ('ME', 'mcq', 'The GPS L1 carrier signal is broadcast at a frequency of about', null, 'L1 = 154 x 10.23 MHz = 1575.42 MHz; L2 = 1227.60 MHz; 10.23 MHz is the fundamental clock frequency.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'survey-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Survey Engineering): BCSE 2011, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'survey-engineering'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '10.23 MHz', false, 1), ('B', '2400.00 MHz', false, 2), ('C', '1227.60 MHz', false, 3), ('D', '1575.42 MHz', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Geoid undulation (geoid height, N) is the separation between the', null, 'N is measured along the ellipsoid normal from the reference ellipsoid to the geoid.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'survey-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Survey Engineering): BCSE 2011, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'survey-engineering'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Mean sea level and the topographic surface', false, 1), ('B', 'Geoid and the reference ellipsoid', true, 2), ('C', 'Geoid and the topographic surface', false, 3), ('D', 'Reference ellipsoid and the topographic surface', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The height of a point above the geoid, measured along the plumb line, is called the', null, 'Orthometric height is measured from the geoid along the curved plumb line; ellipsoidal height is measured from the ellipsoid.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'survey-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Survey Engineering): BCSE 2011, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'survey-engineering'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Dynamic height', false, 1), ('B', 'Geoid undulation', false, 2), ('C', 'Orthometric height', true, 3), ('D', 'Ellipsoidal height', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'On an aerial photograph, the point vertically beneath the perspective centre of the camera lens is the', null, 'The nadir point is where the plumb line through the perspective centre meets the photo; the principal point is where the optical axis meets it (they coincide only on a truly vertical photo).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'survey-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Survey Engineering): BCSE 2011, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'survey-engineering'), null)
  returning id
)
insert into me_q select 'N4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Isocentre', false, 1), ('B', 'Fiducial mark', false, 2), ('C', 'Nadir point', true, 3), ('D', 'Principal point', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Before GIS datasets from two agencies can be overlaid correctly, they must first be in the same', null, 'Layers on different datums or projections do not line up; they must be transformed to a common coordinate reference system.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'survey-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Survey Engineering): BCSE 2011, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'survey-engineering'), null)
  returning id
)
insert into me_q select 'N5', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Coordinate reference system (datum and projection)', true, 1), ('B', 'Colour scheme', false, 2), ('C', 'File naming convention', false, 3), ('D', 'Symbol library', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In a GIS, data stored as a grid of cells, each cell holding a value, is called', null, 'Raster data are regular grids of cells (e.g. imagery, DEMs); vector data use points, lines and polygons.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'survey-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Survey Engineering): BCSE 2011, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'survey-engineering'), null)
  returning id
)
insert into me_q select 'N6', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Raster data', true, 1), ('B', 'A TIN', false, 2), ('C', 'Vector data', false, 3), ('D', 'Topology', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Georeferencing a scanned map with a first-order (affine) transformation needs at least how many well-distributed control points?', null, 'The affine transformation has 6 parameters and each control point gives 2 equations (E and N), so at least 3 points are needed; more give a check (RMS error).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'survey-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Survey Engineering): BCSE 2011, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'survey-engineering'), null)
  returning id
)
insert into me_q select 'N7', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '6', false, 1), ('B', '2', false, 2), ('C', '3', true, 3), ('D', '1', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A cadastral map mainly shows', null, 'A cadastral map records land parcels (plots), their boundaries and identifiers, linked to ownership records.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'survey-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Survey Engineering): BCSE 2011, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'survey-engineering'), null)
  returning id
)
insert into me_q select 'N8', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Rock types and faults', false, 1), ('B', 'Land parcel boundaries with their plot numbers', true, 2), ('C', 'Contours and spot heights', false, 3), ('D', 'Climate zones', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'On a map, 1 cm represents 50 m on the ground. The scale of the map is', null, '50 m = 5,000 cm, so 1 cm : 5,000 cm = 1:5,000.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'survey-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Survey Engineering): BCSE 2011, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'survey-engineering'), null)
  returning id
)
insert into me_q select 'N9', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '1:50,000', false, 1), ('B', '1:5,000', true, 2), ('C', '1:500,000', false, 3), ('D', '1:500', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In a ''registration of title'' land system, the land register', null, 'Under title registration the register (title) is conclusive evidence of ownership backed by the state; a deeds system only records the transaction documents.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'survey-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Survey Engineering): BCSE 2011, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'survey-engineering'), null)
  returning id
)
insert into me_q select 'N10', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Only keeps copies of private deeds with no state guarantee', false, 1), ('B', 'Records only boundary disputes', false, 2), ('C', 'Records only land tax payments', false, 3), ('D', 'Is itself the evidence of ownership and is guaranteed by the state', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'When the corner coordinates of a land parcel are known, its area is usually computed by the', null, 'Area = ½ |Σ (Ei Ni+1 - Ei+1 Ni)|, the coordinate (shoelace) method, gives the exact area of the polygon.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'survey-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Survey Engineering): BCSE 2011, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'survey-engineering'), null)
  returning id
)
insert into me_q select 'N11', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Coordinate (cross-multiplication) method', true, 1), ('B', 'Planimeter tracing', false, 2), ('C', 'Counting squares on a grid', false, 3), ('D', 'Mid-ordinate rule', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A rectangular plot has corners at (0, 0), (40, 0), (40, 30) and (0, 30), in metres. Its area is', null, 'Area = 40 x 30 = 1,200 m² = 0.12 ha (1 ha = 10,000 m²).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'survey-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Survey Engineering): BCSE 2011, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'survey-engineering'), null)
  returning id
)
insert into me_q select 'N12', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '0.012 ha', false, 1), ('B', '12 ha', false, 2), ('C', '1.2 ha', false, 3), ('D', '0.12 ha', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In the Bowditch (compass) rule, the closing error of a traverse is distributed to each leg in proportion to its', null, 'The Bowditch rule corrects each latitude and departure by (total misclosure) x (leg length / perimeter); the transit rule uses the sizes of the latitudes and departures instead.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'survey-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Survey Engineering): BCSE 2011, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'survey-engineering'), null)
  returning id
)
insert into me_q select 'N13', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Number of instrument set-ups', false, 1), ('B', 'Bearing', false, 2), ('C', 'Length', true, 3), ('D', 'Latitude only', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Reciprocal levelling across a wide river is used mainly to eliminate', null, 'Readings from both banks are averaged, cancelling collimation error and the combined curvature and (mean) refraction correction.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'survey-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Survey Engineering): BCSE 2011, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'survey-engineering'), null)
  returning id
)
insert into me_q select 'N14', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Collimation error and the effects of curvature and refraction', true, 1), ('B', 'Errors from a staff that is not vertical', false, 2), ('C', 'Parallax in the telescope', false, 3), ('D', 'Booking errors', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Digital elevation data are basic inputs for engineering design and mapping.

a) Distinguish between a Digital Surface Model (DSM) and a Digital Terrain Model (DTM). (2 marks)', 'a) A Digital Surface Model (DSM) gives the height of the first surface seen from above - the tops of buildings, trees and other objects as well as open ground. A Digital Terrain Model (DTM) gives the bare-earth ground surface, with buildings and vegetation removed (filtered). A DSM is used for line-of-sight, urban and forest canopy studies; a DTM for contours, drainage and engineering design.', null, '[{"point": "DSM: heights of the top surface including buildings and trees; DTM: bare-earth ground surface with these removed", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'survey-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Survey Engineering): BCSE 2011, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-survey2011-s5', 1, null, null, (select id from public.specialisations where code = 'survey-engineering'), null)
  returning id
)
insert into me_q select 'S5a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S5a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S5a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S5a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Digital elevation data are basic inputs for engineering design and mapping.

b) Name two methods of producing a DEM and one use of a DEM in Bhutan. (2 marks)', 'b) Methods: airborne or UAV LiDAR; stereo photogrammetry from aerial, drone or satellite images; radar interferometry (InSAR, e.g. SRTM); or interpolation of ground survey points and digitised contours. Uses in Bhutan: planning and design of hydropower projects and roads (alignment, cut and fill volumes), flood and landslide hazard mapping, watershed and drainage analysis, and producing contour maps.', null, '[{"point": "Methods: LiDAR, stereo photogrammetry (aerial/ UAV/ satellite), radar interferometry (InSAR, e.g. SRTM), interpolation of contours or ground survey points; use: hydropower and road design, flood/ landslide hazard mapping, watershed analysis, contours", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'survey-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Survey Engineering): BCSE 2011, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-survey2011-s5', 2, null, null, (select id from public.specialisations where code = 'survey-engineering'), null)
  returning id
)
insert into me_q select 'S5b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S5b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S5b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S5b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE III
A dzongkhag engineering office is realigning a stretch of road near a town and needs a control traverse around the work site before detailed survey and setting out. You are the survey engineer. The traverse is a closed loop A-B-C-D-A. Station A is a control point with known coordinates E 1000.000 m, N 2000.000 m on the project grid (tied to DRUKREF 03). After the angular misclosure was distributed, the following lengths, latitudes (ΔN) and departures (ΔE) were computed:
AB: length 250.11 m, ΔN +200.10 m, ΔE +150.05 m
BC: length 200.16 m, ΔN -120.00 m, ΔE +160.20 m
CD: length 228.18 m, ΔN -180.18 m, ΔE -140.00 m
DA: length 197.39 m, ΔN +100.00 m, ΔE -170.19 m
The project specification requires a relative precision of at least 1:5,000 for the control traverse.

Describe how you would plan and observe this control traverse and tie it to the national datum, including the instruments and the field checks you would use. (7 marks)', 'Reconnaissance: choose stations A-D on stable ground, intervisible, clear of traffic, with legs of similar length and good geometry, and mark them permanently (concrete pillars or pegs with references). Datum tie: fix A (and a reference object for the starting azimuth) by static GNSS connected to the national network (DRUKREF 03), so the traverse is on the national grid. Observations: use a total station with tripods and forced centring; observe horizontal angles on both faces in several rounds; measure distances in both directions; apply the prism constant and atmospheric correction, reduce slope distances to horizontal and apply height and grid scale factors. Field checks: the sum of interior angles must equal (n - 2) x 180° = 360° within tolerance (e.g. ±10"√n); check bookings and re-observe any leg that does not agree.', null, '[{"point": "Reconnaissance: intervisible stations, stable ground, avoid traffic, well-conditioned legs of similar length; permanent marks", "marks": 2}, {"point": "Control tie: start/ close on known control (GNSS on A and a reference azimuth point, tied to DRUKREF 03)", "marks": 2}, {"point": "Observations: total station - both faces, several rounds of angles, distances measured both ways, prism constant and atmospheric (temperature/ pressure) corrections, slope to horizontal, scale factor", "marks": 2}, {"point": "Checks: angular misclosure ((n - 2) x 180° for interior angles), booking checks, re-observe if outside tolerance", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'survey-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 7,
    756, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Survey Engineering): BCSE 2011, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-survey2011-case3', 1, null, null, (select id from public.specialisations where code = 'survey-engineering'), null)
  returning id
)
insert into me_q select 'C3Q1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 4.0, 1 from me_q where key = 'C3Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C3Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C3Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE III
A dzongkhag engineering office is realigning a stretch of road near a town and needs a control traverse around the work site before detailed survey and setting out. You are the survey engineer. The traverse is a closed loop A-B-C-D-A. Station A is a control point with known coordinates E 1000.000 m, N 2000.000 m on the project grid (tied to DRUKREF 03). After the angular misclosure was distributed, the following lengths, latitudes (ΔN) and departures (ΔE) were computed:
AB: length 250.11 m, ΔN +200.10 m, ΔE +150.05 m
BC: length 200.16 m, ΔN -120.00 m, ΔE +160.20 m
CD: length 228.18 m, ΔN -180.18 m, ΔE -140.00 m
DA: length 197.39 m, ΔN +100.00 m, ΔE -170.19 m
The project specification requires a relative precision of at least 1:5,000 for the control traverse.

Compute the linear misclosure and the relative precision of the traverse. Is it acceptable for the specification? (6 marks)', 'ΣΔN = 200.10 - 120.00 - 180.18 + 100.00 = -0.08 m; ΣΔE = 150.05 + 160.20 - 140.00 - 170.19 = +0.06 m. Linear misclosure = √(0.08² + 0.06²) = √0.0100 = 0.10 m. Perimeter = 250.11 + 200.16 + 228.18 + 197.39 = 875.84 m. Relative precision = 0.10/875.84 ≈ 1:8,758 (about 1:8,700), which is better than the required 1:5,000, so the traverse is acceptable and can be adjusted.', null, '[{"point": "ΣΔN = -0.08 m; ΣΔE = +0.06 m", "marks": 2}, {"point": "Linear misclosure = √(0.08² + 0.06²) = 0.10 m", "marks": 2}, {"point": "Perimeter 875.84 m; precision = 0.10/875.84 ≈ 1:8,758, better than 1:5,000 - acceptable", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'survey-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 6,
    648, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Survey Engineering): BCSE 2011, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-survey2011-case3', 2, null, null, (select id from public.specialisations where code = 'survey-engineering'), null)
  returning id
)
insert into me_q select 'C3Q2', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.5, 1 from me_q where key = 'C3Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.5, 2 from me_q where key = 'C3Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C3Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE III
A dzongkhag engineering office is realigning a stretch of road near a town and needs a control traverse around the work site before detailed survey and setting out. You are the survey engineer. The traverse is a closed loop A-B-C-D-A. Station A is a control point with known coordinates E 1000.000 m, N 2000.000 m on the project grid (tied to DRUKREF 03). After the angular misclosure was distributed, the following lengths, latitudes (ΔN) and departures (ΔE) were computed:
AB: length 250.11 m, ΔN +200.10 m, ΔE +150.05 m
BC: length 200.16 m, ΔN -120.00 m, ΔE +160.20 m
CD: length 228.18 m, ΔN -180.18 m, ΔE -140.00 m
DA: length 197.39 m, ΔN +100.00 m, ΔE -170.19 m
The project specification requires a relative precision of at least 1:5,000 for the control traverse.

Adjust the traverse by the Bowditch (compass) rule and compute the adjusted coordinates of B, C and D. (9 marks)', 'Bowditch rule: correction to ΔN = -ΣΔN x (leg length / perimeter) = +0.08 x L/875.84; correction to ΔE = -ΣΔE x L/P = -0.06 x L/875.84.
AB (250.11): cN = +0.023, cE = -0.017 -> ΔN 200.123, ΔE 150.033
BC (200.16): cN = +0.018, cE = -0.014 -> ΔN -119.982, ΔE 160.186
CD (228.18): cN = +0.021, cE = -0.016 -> ΔN -180.159, ΔE -140.016
DA (197.39): cN = +0.018, cE = -0.014 -> ΔN 100.018, ΔE -170.204
(Sum of corrections: ΔN +0.080, ΔE -0.061 ≈ -0.06 after rounding.)
Coordinates from A (E 1000.000, N 2000.000):
B: E 1000.000 + 150.033 = 1150.033; N 2000.000 + 200.123 = 2200.123
C: E 1150.033 + 160.186 = 1310.219; N 2200.123 - 119.982 = 2080.141
D: E 1310.219 - 140.016 = 1170.204 (1170.203 before rounding); N 2080.141 - 180.159 = 1899.982
Check: D + DA = E 1170.204 - 170.204 = 1000.000, N 1899.982 + 100.018 = 2000.000 = A.', null, '[{"point": "Rule: correction to each ΔN or ΔE = -(misclosure) x leg length / perimeter (ΔN corrections positive, ΔE corrections negative)", "marks": 2}, {"point": "Corrections: AB +0.023/ -0.017; BC +0.018/ -0.014; CD +0.021/ -0.016; DA +0.018/ -0.014 (ΔN/ ΔE)", "marks": 3}, {"point": "Coordinates: B E 1150.033, N 2200.123; C E 1310.219, N 2080.141; D E 1170.204, N 1899.982", "marks": 3}, {"point": "Check: closing back on A (1000.000, 2000.000)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'survey-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 9,
    972, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Survey Engineering): BCSE 2011, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-survey2011-case3', 3, null, null, (select id from public.specialisations where code = 'survey-engineering'), null)
  returning id
)
insert into me_q select 'C3Q3', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.5, 1 from me_q where key = 'C3Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C3Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C3Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE III
A dzongkhag engineering office is realigning a stretch of road near a town and needs a control traverse around the work site before detailed survey and setting out. You are the survey engineer. The traverse is a closed loop A-B-C-D-A. Station A is a control point with known coordinates E 1000.000 m, N 2000.000 m on the project grid (tied to DRUKREF 03). After the angular misclosure was distributed, the following lengths, latitudes (ΔN) and departures (ΔE) were computed:
AB: length 250.11 m, ΔN +200.10 m, ΔE +150.05 m
BC: length 200.16 m, ΔN -120.00 m, ΔE +160.20 m
CD: length 228.18 m, ΔN -180.18 m, ΔE -140.00 m
DA: length 197.39 m, ΔN +100.00 m, ΔE -170.19 m
The project specification requires a relative precision of at least 1:5,000 for the control traverse.

If the relative precision had been worse than the specification, what would you do? Mention one more rigorous adjustment method. (3 marks)', 'A misclosure worse than the specification points to a blunder or poor observations, so the traverse must not simply be adjusted. Check the field book and computations; compare the bearing of the closing error with the leg bearings (a leg parallel to it often holds a distance error; an angle error can be traced by computing from both ends); then re-observe the suspect angles or distances and recompute. For rigorous control, adjust the traverse by least squares, which weights observations by their precision and gives the precision (error ellipses) of the coordinates; the transit rule is another approximate method.', null, '[{"point": "Do not adjust; look for blunders (check bookings, compute leg bearing of the misclosure to find the faulty leg), re-observe suspect angles/ distances", "marks": 2}, {"point": "Rigorous method: least squares adjustment (gives precisions/ error ellipses); transit rule as an alternative", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'survey-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Survey Engineering): BCSE 2011, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-survey2011-case3', 4, null, null, (select id from public.specialisations where code = 'survey-engineering'), null)
  returning id
)
insert into me_q select 'C3Q4', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'C3Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C3Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C3Q4';
commit;
