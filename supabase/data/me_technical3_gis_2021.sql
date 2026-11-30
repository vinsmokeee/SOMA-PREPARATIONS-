-- ME Paper III (Technical, Geographic Information System (GIS)): BCSE 2021, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'geographic-information-system-gis', 'Geographic Information System (GIS)' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'gis') is null then raise exception 'unknown specialisation gis'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is not an example of spatial data?', null, 'Times of events are temporal (non-spatial) data; points, lines and polygons are spatial.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geographic-information-system-gis'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geographic Information System (GIS)): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Geographic Information System (GIS)", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'gis'), null)
  returning id
)
insert into me_q select 'M1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Times of events.', true, 1), ('B', 'Lines showing routes.', false, 2), ('C', 'Polygon showing area covered by a particular variable.', false, 3), ('D', 'Points showing location of discrete objects.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is the correct definition of Scale?', null, 'Scale is the ratio of a distance on the map to the corresponding distance on the ground.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geographic-information-system-gis'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geographic Information System (GIS)): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Geographic Information System (GIS)", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'gis'), null)
  returning id
)
insert into me_q select 'M3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'An indication of how big an object represented on the map is on the ground.', false, 1), ('B', 'The conversion factor used to transform map projection.', false, 2), ('C', 'The ratio of a distance on a map to the corresponding distance on the ground.', true, 3), ('D', 'The order of level of generalization at which phenomenon exists or are observed.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What does 1mm on a map drawn at a scale of 1:50,000 represent on the ground?', null, '1 mm x 50,000 = 50,000 mm = 50 m.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geographic-information-system-gis'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geographic Information System (GIS)): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Geographic Information System (GIS)", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'gis'), null)
  returning id
)
insert into me_q select 'M4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '500 centimeters', false, 1), ('B', '5 meters', false, 2), ('C', '50 centimeters', false, 3), ('D', '50 meters', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A small-scale map would show (choose the best response)', null, 'A small-scale map (e.g. 1:1,000,000) covers a larger area with less detail than a large-scale map.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geographic-information-system-gis'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geographic Information System (GIS)): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Geographic Information System (GIS)", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'gis'), null)
  returning id
)
insert into me_q select 'M5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'a larger geographic area than a large-scale map.', true, 1), ('B', 'the same geographic area as a large-scale map, just at a smaller resolution.', false, 2), ('C', 'the same geographic area as a large-scale map, just at a larger resolution.', false, 3), ('D', 'a smaller geographic area than a large-scale map.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is not a type of map projection?', null, 'Conic, cylindrical and azimuthal (planar) are projection families; ''geographic'' is an unprojected coordinate system.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geographic-information-system-gis'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geographic Information System (GIS)): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Geographic Information System (GIS)", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'gis'), null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Conic', false, 1), ('B', 'Azimuthal', false, 2), ('C', 'Cylindrical', false, 3), ('D', 'Geographic', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is not a property of coordinates in GIS?', null, 'A coordinate system has an origin, axes and units; line of sight is not a coordinate property.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geographic-information-system-gis'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geographic Information System (GIS)): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Geographic Information System (GIS)", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'gis'), null)
  returning id
)
insert into me_q select 'M10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Origin', false, 1), ('B', 'Line of sight', true, 2), ('C', 'Axis', false, 3), ('D', 'Units of measurement', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The line of latitudes and longitudes are very important because they are', null, 'Latitude and longitude together fix the exact location of any place on the Earth.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geographic-information-system-gis'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geographic Information System (GIS)): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Geographic Information System (GIS)", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'gis'), null)
  returning id
)
insert into me_q select 'M13', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M13' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'used to divide the earth into heat zones.', false, 1), ('B', 'used to find the exact location of a place.', true, 2), ('C', 'semi-circles and circles.', false, 3), ('D', 'imaginary lines.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The fundamental principle which refers to the fact that locations that are closer together are more likely to have similar values than locations that are far apart is commonly referred to as', null, 'Tobler''s first law: everything is related to everything else, but near things are more related than distant things.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geographic-information-system-gis'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geographic Information System (GIS)): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Geographic Information System (GIS)", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'gis'), null)
  returning id
)
insert into me_q select 'M15', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M15' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Anthony’s first law of Geography', false, 1), ('B', 'Thompson’s first law of Geography', false, 2), ('C', 'Kepler’s first law of Geography', false, 3), ('D', 'Tobler’s first law of Geography', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The figure represents which type of error in GIS?', null, 'Overlapping polygon boundaries (double digitising of a shared edge) create sliver polygons - small spurious polygons.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geographic-information-system-gis'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geographic Information System (GIS)): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Geographic Information System (GIS)", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'gis'), '/papers/me/tech3-gis-2021-overlap.png')
  returning id
)
insert into me_q select 'M16', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M16' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Poly line feature', false, 1), ('B', 'Sliver polygon', true, 2), ('C', 'Dangle node', false, 3), ('D', 'Pseudo node', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The point data feature can be used to represent', null, 'A point has no length or area; it represents a location.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geographic-information-system-gis'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geographic Information System (GIS)): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Geographic Information System (GIS)", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'gis'), null)
  returning id
)
insert into me_q select 'M17', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M17' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '3D area', false, 1), ('B', 'Area', false, 2), ('C', 'Volume', false, 3), ('D', 'Location', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'GIS deals with which kind of data?', null, 'GIS handles spatial (georeferenced) data together with attributes.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geographic-information-system-gis'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geographic Information System (GIS)): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Geographic Information System (GIS)", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'gis'), null)
  returning id
)
insert into me_q select 'M18', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M18' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Binary data', false, 1), ('B', 'Complex data', false, 2), ('C', 'Spatial data', true, 3), ('D', 'Numeric data', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is an example of map generalization?', null, 'Thinning (weeding) the coordinates of lines and polygons is a generalisation (simplification) operation.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geographic-information-system-gis'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geographic Information System (GIS)): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Geographic Information System (GIS)", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'gis'), null)
  returning id
)
insert into me_q select 'M19', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M19' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Coordinate transformation', false, 1), ('B', 'Polygon Coordinate thinning', true, 2), ('C', 'Buffering', false, 3), ('D', 'Polygon Overlay', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Uniform cell size is a description of a (choose the best response)', null, 'A raster is a grid of cells of uniform size.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geographic-information-system-gis'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geographic Information System (GIS)): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Geographic Information System (GIS)", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'gis'), null)
  returning id
)
insert into me_q select 'M20', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M20' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Polygon data structure', false, 1), ('B', 'Point data structure', false, 2), ('C', 'Raster data structure', true, 3), ('D', 'Vector data structure', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M20';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'TIN stands for', null, 'TIN = Triangulated Irregular Network, a vector surface model of triangles.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geographic-information-system-gis'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geographic Information System (GIS)): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Geographic Information System (GIS)", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'gis'), null)
  returning id
)
insert into me_q select 'M23', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M23' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Triangulated Irregular Network', true, 1), ('B', 'Temperature Interface Node', false, 2), ('C', 'Temporal Interest Network', false, 3), ('D', 'Traffic Internet Network', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M23';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Fields can be', null, 'Fields can be discrete (e.g. land cover classes) or continuous (e.g. elevation, temperature).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geographic-information-system-gis'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geographic Information System (GIS)): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Geographic Information System (GIS)", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'gis'), null)
  returning id
)
insert into me_q select 'M24', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M24' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Discrete or continuous', true, 1), ('B', 'Discrete only', false, 2), ('C', 'None of the above', false, 3), ('D', 'Continuous only', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M24';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following statements are true?', null, 'Natural phenomena are usually modelled as fields and man-made ones as objects, so both statements are true.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geographic-information-system-gis'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geographic Information System (GIS)): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Geographic Information System (GIS)", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'gis'), null)
  returning id
)
insert into me_q select 'M25', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M25' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Natural phenomena are usually fields.', false, 1), ('B', 'Man-made phenomena are usually objects.', false, 2), ('C', 'None of the above.', false, 3), ('D', 'Both a) and b) are true.', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M25';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which one of the following is not a type of image resolution?', null, 'Image resolution types are spatial, spectral, radiometric and temporal; reflectance is not one.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geographic-information-system-gis'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geographic Information System (GIS)): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Geographic Information System (GIS)", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'gis'), null)
  returning id
)
insert into me_q select 'M27', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M27' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Spatial', false, 1), ('B', 'Spectral', false, 2), ('C', 'Temporal', false, 3), ('D', 'Reflectance', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M27';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What does SDI stands for?', null, 'SDI = Spatial Data Infrastructure.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geographic-information-system-gis'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geographic Information System (GIS)): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Geographic Information System (GIS)", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'gis'), null)
  returning id
)
insert into me_q select 'M29', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M29' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Spatial Data Infrastructure', true, 1), ('B', 'Spatial Data International', false, 2), ('C', 'Spatial Data Intention', false, 3), ('D', 'Spatial Data Interface', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M29';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is the name of the Open GIS Consortium''s XML-based universal data standard?', null, 'GML (Geography Markup Language) is the OGC''s XML-based standard for geographic data.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geographic-information-system-gis'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geographic Information System (GIS)): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Geographic Information System (GIS)", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'gis'), null)
  returning id
)
insert into me_q select 'M30', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M30' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'KML', false, 1), ('B', 'SDTS', false, 2), ('C', 'GML', true, 3), ('D', 'Html', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M30';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'What is the difference between raster and vector data structures? Explain how data is collected and stored in the different structures. Give an example of each. (5 marks)', 'Raster and vector are the two ways a GIS represents the world. A raster divides space into a regular grid of equal-sized cells (pixels); each cell holds one value, and location is implied by its row and column. A vector stores discrete features as points, lines and polygons defined by x,y coordinate pairs, with exact boundaries.
Raster data are collected by remote sensing (satellite images, aerial photographs, drone imagery), by scanning paper maps, and by interpolating point data into surfaces (e.g. a DEM from survey points). They are stored as a matrix of rows and columns with a header giving the cell size, extent and coordinate system; large files are reduced by compression (run-length encoding, quadtrees) and pyramids.
Vector data are collected by GPS and field or total-station survey, by digitising features from maps or images (on screen or with a digitiser), from coordinate geometry and by converting CAD drawings. They are stored as lists of coordinates for each feature (points as single pairs, lines as ordered pairs, polygons as closed rings), often with topology (connectivity, adjacency), and an attribute table linked to each feature by an ID.
Examples: raster - a Sentinel-2 satellite image, a 30 m DEM or a land-cover map; vector - schools as points, roads and rivers as lines, and gewog or land-parcel boundaries as polygons.', null, '[{"point": "Difference: raster = grid of equal cells, each with a value; vector = points, lines and polygons defined by x,y coordinates", "marks": 1.5}, {"point": "Raster collection and storage: remote sensing images, scanning, aerial photos, interpolation/ DEM; stored as rows and columns of cell values (cell size, extent, compression such as run-length)", "marks": 1.5}, {"point": "Vector collection and storage: GPS/ field survey, digitising, total station, COGO, conversion of CAD; stored as coordinate pairs with topology and an attribute table linked by ID", "marks": 1.5}, {"point": "Examples: raster - satellite image, DEM, land cover; vector - roads (lines), schools (points), gewog boundaries (polygons)", "marks": 0.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geographic-information-system-gis'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geographic Information System (GIS)): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Geographic Information System (GIS)", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'gis'), null)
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
  values ('ME', 'short_answer', 'Discuss the various components of GIS in detail. (5 marks)', 'A GIS has five main components that work together:
1. Hardware - the computers and servers on which the GIS runs, plus input and output devices: GPS receivers, total stations, scanners, digitisers, drones, mobile devices, printers and plotters, and network/ storage equipment.
2. Software - the programs that capture, store, manage, analyse and display geographic data: desktop GIS (QGIS, ArcGIS Pro), spatial databases (PostgreSQL/PostGIS), web GIS servers, and image-processing software. They provide tools for data input, editing, querying, spatial analysis and map production.
3. Data - the most important and usually the most costly component: spatial data (vector and raster, e.g. roads, land use, DEMs, satellite images), attribute data in tables, and metadata describing the data. Data come from surveys, remote sensing, digitising and other agencies, and must be accurate and up to date.
4. People - the GIS specialists who design and maintain the system, the analysts and technicians who process data, and the end users and decision makers who apply the results; without trained people a GIS has no value.
5. Methods (procedures) - the well-designed plans, standards, workflows and business rules for data capture, quality control, analysis and output that make results consistent and reliable. Many authors add the network (internet/ intranet) that allows data and maps to be shared.', null, '[{"point": "Hardware: computers/ servers, GPS, digitisers, scanners, plotters, mobile devices", "marks": 1}, {"point": "Software: GIS packages (QGIS, ArcGIS), DBMS, tools for input, storage, analysis, display", "marks": 1}, {"point": "Data: spatial and attribute data, metadata - the most important and costly component", "marks": 1}, {"point": "People: users, analysts, technicians, managers who run and use the system", "marks": 1}, {"point": "Methods/ procedures: standards, workflows, rules, quality control; (network/ organisation as a sixth component)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geographic-information-system-gis'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geographic Information System (GIS)): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Geographic Information System (GIS)", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'gis'), null)
  returning id
)
insert into me_q select 'S2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'S2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'What is a Map Projection? Explain how to choose a proper projection. (5 marks)', 'A map projection is a systematic mathematical transformation that converts geographic coordinates (latitude and longitude) on the curved surface of the Earth (modelled as an ellipsoid) into plane x,y coordinates on a flat map. Because a sphere cannot be flattened without stretching or tearing, every projection distorts at least one of shape, area, distance or direction. Projections are grouped by the developable surface used - cylindrical, conic and azimuthal (planar) - and by the property they preserve.
Choosing a proper projection: (1) Purpose - decide which property matters most: a conformal projection (e.g. Mercator, Transverse Mercator, Lambert Conformal Conic) keeps angles and local shapes, suited to navigation, surveying and large-scale topographic maps; an equal-area projection (e.g. Albers, Lambert Azimuthal Equal Area) keeps areas, suited to thematic maps and area statistics such as forest cover; an equidistant projection keeps distances from a point or along lines; an azimuthal projection keeps directions from the centre. (2) Location and shape of the area - cylindrical projections for areas near the equator, Transverse Mercator for areas elongated north-south (as in UTM zones), conic projections for mid-latitude areas elongated east-west, azimuthal projections for polar or roughly circular areas. (3) Scale and extent - for small areas the choice matters less; for continents or the world a compromise projection may be used. (4) Standards and data compatibility - use the national or organisational standard so that datasets overlay correctly; in Bhutan national mapping uses DRUKREF 03 with a Transverse Mercator projection.', null, '[{"point": "Definition: mathematical transformation of latitude/ longitude on the curved Earth (ellipsoid) to x,y on a flat map; always causes some distortion of shape, area, distance or direction", "marks": 2}, {"point": "Choice by property to preserve: conformal (shape/ angles - navigation, large-scale topographic), equal-area (area - thematic/ land statistics), equidistant (distance), azimuthal (direction)", "marks": 1.5}, {"point": "Choice by location, shape and size of area: cylindrical near the equator or for N-S extent (Transverse Mercator), conic for mid-latitude E-W extent, azimuthal for polar/ circular areas; national standard (e.g. DRUKREF 03 Bhutan TM) and purpose/ scale of the map", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geographic-information-system-gis'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geographic Information System (GIS)): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Geographic Information System (GIS)", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'gis'), null)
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
  values ('ME', 'short_answer', 'What are the sources of error and uncertainty in spatial data? How and when is uncertainty introduced into the data? What can be done to avoid it? (5 marks)', 'Sources of error and uncertainty: positional (geometric) error - features in the wrong place; attribute error - wrong values or classes (e.g. misclassified land cover); temporal error - data out of date; logical inconsistency - topological errors such as gaps, overlaps, dangles and slivers; incompleteness - missing features or attributes; and inherent uncertainty - many natural boundaries (soil types, forest edges) are fuzzy, not sharp lines.
How and when uncertainty is introduced: (1) At collection - instrument and GPS errors, poor satellite geometry, coarse image resolution, cloud and shadow, sampling design and classification mistakes. (2) At input - digitising and scanning errors, poor georeferencing with few control points, keying mistakes in attributes, paper map shrinkage. (3) During processing and analysis - datum and projection transformations, generalisation, resampling and raster-vector conversion, interpolation, overlay of layers of different scales and accuracies (error propagation, sliver polygons). (4) At output and use - using data at a larger scale than intended, poor symbolisation and misinterpretation.
Avoiding or reducing it: use data standards and accurate, calibrated instruments (differential GPS/ RTK); collect ground control and do field verification; keep one datum and projection (DRUKREF 03) and compatible scales; apply quality control - topology rules, validation, double-checking attributes; assess and report accuracy (RMSE, confusion matrix); record metadata and lineage so users know the quality and fitness for use; update data regularly; train staff; and communicate uncertainty (error margins, confidence maps) with the results.', null, '[{"point": "Sources: positional (location) error, attribute error, temporal (out of date), logical inconsistency (topology), incompleteness; inherent fuzziness of boundaries; measurement and instrument limits", "marks": 1.5}, {"point": "How and when introduced: data collection (GPS/ survey error, image resolution, classification), data input (digitising, scanning, georeferencing, typing), processing (projection/ datum transformation, generalisation, resampling, rasterising, overlay slivers, interpolation), and output/ use (scale misuse, wrong interpretation)", "marks": 2}, {"point": "Avoiding/ reducing: standards and accurate instruments, ground control and field checks, quality control (topology rules, validation), metadata and lineage, consistent datum/ projection and scale, accuracy assessment, training, error propagation awareness", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geographic-information-system-gis'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geographic Information System (GIS)): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Geographic Information System (GIS)", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'gis'), null)
  returning id
)
insert into me_q select 'S4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'S4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
Land is a scarce resource in Bhutan. As a rugged country in the Himalayas, most of it is unusable. The Constitution of the Kingdom of Bhutan also stipulates that at least 60% of the country''s geographical area has to be maintained under forest cover for all times to come. There are many protected areas in the form of parks, wildlife sanctuaries and biological corridors, where development is prohibited. There is tremendous amount of pressure on whatever land is available for development by various sectors.
Given this acute scarcity of land and intense competition for access to land, it is important to formulate a long-term and strategic national land use plan in order to achieve the national objectives such as safeguarding the sovereignty, territorial integrity, conservation of culture and environment and achieving balanced and sustainable economic development.

Elaborate how Geographic Information System can be used as a tool to contribute towards formulation of a national land use plan. (50 marks)', 'GIS can serve as the backbone for planning, analysing and monitoring a national land use plan, because almost every issue in land use is spatial.
1. Building the database: inventory and collect all relevant datasets from sectors - land use/ land cover, forest cover and forest management units, protected areas and biological corridors, cadastral land ownership (National Land Commission), settlements and urban plans, roads, hydropower and transmission lines, mines and quarries, agricultural land and irrigation, hazard maps, a DEM, soils, population and socio-economic data, cultural and religious sites, and international boundaries. Standardise them to one datum and projection (DRUKREF 03), common scale and classification, check topology and record metadata; store them in a central enterprise geodatabase as part of a national spatial data infrastructure so all agencies use the same data.
2. Baseline mapping with remote sensing: classify recent satellite imagery to map current land use and land cover; carry out change detection between dates to see trends such as urban expansion, loss of agricultural land and forest change; derive slope, aspect, elevation and drainage from the DEM. This shows how much land is really usable in a rugged country.
3. Constraint mapping: overlay layers of land that cannot be developed - protected areas and corridors, land needed to keep at least 60% forest cover, steep slopes, landslide, flood and GLOF hazard zones, river buffers, watersheds supplying drinking water, cultural and religious sites, and sensitive border areas. Subtracting these gives the land potentially available.
4. Suitability analysis and allocation: for each use (agriculture, urban and settlements, industry, infrastructure, mining, tourism), select criteria with experts, reclassify them and weight them with multi-criteria evaluation (e.g. the analytic hierarchy process), and run a weighted overlay to produce suitability maps. Compare these with projected land demand (population growth, economic plans) and allocate land; overlay sectoral plans to find conflicts (e.g. mining or roads inside forests, urban growth on prime farmland) and use scenario modelling to test alternatives.
5. Participation and decision support: share maps and scenarios with sector agencies, dzongkhags, gewogs and communities through a WebGIS portal and participatory mapping; use the results to discuss trade-offs and reach agreement in line with national objectives - safeguarding sovereignty and territorial integrity, conserving culture and environment and achieving balanced, sustainable development across regions.
6. Outputs, implementation and monitoring: produce a national land use zoning map with clear categories and regulations, linked to dzongkhag and local plans; update it regularly with new imagery and data; monitor compliance and land-use change; and use GIS dashboards to report progress. GIS therefore makes the plan evidence-based, transparent, consistent between sectors and easy to update.', null, '[{"point": "Data inventory and integration: collect sectoral datasets (land use/ land cover, forests, protected areas and corridors, cadastre/ ownership, settlements, roads, hydropower, mining, agriculture, hazards, DEM, population); standardise to one datum/ projection (DRUKREF 03), scale and classification; central geodatabase with metadata (NSDI)", "marks": 10}, {"point": "Remote sensing and baseline mapping: current land use/ land cover from satellite imagery, change detection over time, terrain analysis (slope, aspect, elevation) from DEM", "marks": 8}, {"point": "Constraint mapping: overlay legally protected areas, 60% forest cover, steep slopes, hazard zones (landslide, flood, GLOF), cultural/ religious sites, border areas to find land not available for development", "marks": 8}, {"point": "Suitability and allocation: multi-criteria evaluation (AHP, weighted overlay) for agriculture, urban, industry, infrastructure; land demand projections; conflict analysis between sectors; scenario modelling", "marks": 12}, {"point": "Stakeholder participation and decision support: maps shared with agencies, dzongkhags and communities; WebGIS/ participatory mapping; trade-off analysis supporting national objectives (security, culture, environment, balanced development)", "marks": 7}, {"point": "Outputs, implementation and monitoring: national land use zoning map and plan, regulations, updating with new imagery, monitoring compliance and change", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geographic-information-system-gis'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 50,
    5400, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geographic Information System (GIS)): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Geographic Information System (GIS)", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-gis2021-case1', 1, null, null, (select id from public.specialisations where code = 'gis'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 30.0, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 12.5, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 7.5, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
Thimphu City is yet to have a Street Addressing System (SAS) in place. In the absence of a SAS, it is extremely difficult to locate services and navigate to points of interests, particularly as the city gets more congested. A lot of time and other resources are wasted in trying to get to the desired locations. Rapidly developing e-commerce and associated delivery services also demand an accurate SAS for efficient delivery.

Propose the role of GIS and associated technologies in developing a SAS for Thimphu City. (50 marks)', 'GIS is the core tool for designing, building and maintaining a street addressing system.
1. Planning and standards: define objectives with Thimphu Thromde, the National Land Commission, the postal service, emergency services, utilities and delivery companies. Agree an addressing scheme: rules for naming streets and lanes, a numbering method (for example sequential or metric/ distance-based numbering, with odd numbers on one side and even on the other, increasing away from a reference point), formats for addresses, and a common coordinate system (DRUKREF 03).
2. Base data collection: acquire recent high-resolution satellite imagery or drone orthophotos; digitise building footprints and road centrelines; obtain cadastral parcels; map existing points of interest (offices, schools, hospitals, shops). Field teams use GPS and mobile GIS apps to verify roads, record building entrances and collect local names.
3. GIS processing: build a clean, topologically correct street network (connected, no gaps or dangles); split it into segments and assign each a unique street name and code; generate address numbers automatically along each segment based on distance or sequence; link each building entrance or parcel to its address; store everything in an address geodatabase with attributes (street, number, building ID, zone, postcode) and metadata.
4. Associated technologies: geocoding and reverse geocoding so that typed addresses convert to map locations and vice versa; a web map portal and mobile app for searching and navigating; network analysis for shortest or fastest routes for delivery, taxis, ambulances and fire services; GPS-enabled navigation; QR codes or digital address codes on plaques; and APIs so that e-commerce, banks, utilities and government services can use the address data.
5. Implementation and maintenance: install street name signs and house number plates; run public awareness campaigns; link the address database with civil registration, utility billing, postal codes and emergency call systems; set up procedures so that new buildings and roads receive addresses when permits are issued; update the data regularly with new imagery and field checks; apply quality control and data-sharing agreements. Result: services and points of interest can be found quickly, deliveries become efficient, emergency response is faster, and the city gets a foundation for planning, taxation and service delivery.', null, '[{"point": "Planning and standards: objectives, addressing scheme (street naming and numbering rules, metric/ sequential numbering, odd-even sides), stakeholders (Thimphu Thromde, NLC, postal service, emergency services), common datum DRUKREF 03", "marks": 8}, {"point": "Base data: high-resolution satellite imagery/ drone orthophotos, building footprints, cadastral parcels, road centrelines, existing points of interest; field survey with GPS/ mobile data collection", "marks": 10}, {"point": "GIS processing: build a topologically correct street network, divide into named segments, assign street names and codes, generate address numbers automatically along segments, link building entrances/ parcels to addresses; address geodatabase", "marks": 12}, {"point": "Associated technologies: geocoding/ reverse geocoding, web map and mobile app/ navigation, routing/ network analysis for deliveries and emergency services, QR codes/ plaques on buildings, APIs for e-commerce and services", "marks": 10}, {"point": "Implementation and maintenance: signage installation, public awareness, integration with civil registration/ utilities/ postal codes, updating as the city grows, data sharing and quality control", "marks": 10}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geographic-information-system-gis'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 50,
    5400, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geographic Information System (GIS)): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Geographic Information System (GIS)", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-gis2021-case2', 1, null, null, (select id from public.specialisations where code = 'gis'), null)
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
  values ('ME', 'mcq', 'Which property does the Mercator projection preserve?', null, 'The Mercator is a conformal cylindrical projection: angles and local shapes are kept, while areas are greatly exaggerated towards the poles.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geographic-information-system-gis'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geographic Information System (GIS)): BCSE 2021, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'gis'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Shape of small areas and angles (it is conformal)', true, 1), ('B', 'True direction from the centre point only', false, 2), ('C', 'True distance between any two points', false, 3), ('D', 'Area', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which coordinate system gives positions as X, Y and Z distances from the centre of the Earth?', null, 'ECEF (geocentric Cartesian) coordinates have their origin at the Earth''s centre of mass; GPS computes positions in this system before converting them to latitude and longitude.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geographic-information-system-gis'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geographic Information System (GIS)): BCSE 2021, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'gis'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Polar coordinates on a map sheet', false, 1), ('B', 'Earth-centred, Earth-fixed (geocentric Cartesian) system', true, 2), ('C', 'Universal Transverse Mercator', false, 3), ('D', 'Local plane (grid) system', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A geodetic datum defines', null, 'A geodetic datum fixes a reference ellipsoid (size and shape) and how it is positioned and oriented relative to the Earth, so coordinates can be tied to real locations.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geographic-information-system-gis'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geographic Information System (GIS)): BCSE 2021, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'gis'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'the pixel size of a raster', false, 1), ('B', 'the scale of a map', false, 2), ('C', 'a reference ellipsoid and its position and orientation relative to the Earth', true, 3), ('D', 'the colours and symbols used on a map', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'One degree of latitude on the Earth''s surface is approximately', null, 'The Earth''s circumference is about 40,000 km; 40,000 / 360 ≈ 111 km per degree of latitude.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geographic-information-system-gis'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geographic Information System (GIS)): BCSE 2021, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'gis'), null)
  returning id
)
insert into me_q select 'N4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '11.1 km', false, 1), ('B', '111 km', true, 2), ('C', '1,110 km', false, 3), ('D', '1.11 km', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A GIS operation that creates zones of a specified distance around points, lines or polygons is called', null, 'A buffer is a zone drawn at a set distance around features, e.g. 100 m on each side of a river.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geographic-information-system-gis'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geographic Information System (GIS)): BCSE 2021, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'gis'), null)
  returning id
)
insert into me_q select 'N5', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Clipping', false, 1), ('B', 'Dissolving', false, 2), ('C', 'Buffering', true, 3), ('D', 'Geocoding', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N5';
commit;
