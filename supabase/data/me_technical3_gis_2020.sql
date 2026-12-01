-- ME Paper III (Technical, Geographic Information System (GIS)): BCSE 2020, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'geographic-information-system-gis', 'Geographic Information System (GIS)' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'gis') is null then raise exception 'unknown specialisation gis'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'All of the following are the major ways to represent the world or geographic phenomena in ArcGIS EXCEPT', null, 'ArcGIS represents the world with features (points, lines, polygons), attributes, imagery and surfaces; a spreadsheet without coordinates is not geographic data.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geographic-information-system-gis'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geographic Information System (GIS)): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Geographic Information System (GIS)", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'gis'), null)
  returning id
)
insert into me_q select 'M1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Attributes (associated features).', false, 1), ('B', 'Spreadsheet without coordinates attached to the data.', true, 2), ('C', 'Remotely sensed data or imagery.', false, 3), ('D', 'Features (collection of lines, points and polygons).', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In the context of query in GIS, we use a number of logical operators. Which one or more of the following statements is/are TRUE about logical operators?', null, 'AND is TRUE only when both are true, OR when one or both are true, NOT reverses the value - all three statements are correct.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geographic-information-system-gis'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geographic Information System (GIS)): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Geographic Information System (GIS)", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'gis'), null)
  returning id
)
insert into me_q select 'M3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'AND operator returns TRUE if both expressions a and b are true.', false, 1), ('B', 'NOT operator returns TRUE if expression is false.', false, 2), ('C', 'OR operator returns TRUE if one or both of the expressions a and b are true.', false, 3), ('D', 'All of the above.', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'All of the following are true regarding the differences between the raster and vector models of a GIS EXCEPT', null, 'It is the other way round: raster suits a field view and vector suits an object (discrete feature) view.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geographic-information-system-gis'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geographic Information System (GIS)): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Geographic Information System (GIS)", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'gis'), null)
  returning id
)
insert into me_q select 'M5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Grid resolution is important for a raster model, but does not apply to a vector Database.', false, 1), ('B', 'The raster model is more focused on the continuous fields whereas the vector model is more focused on the discrete fields.', false, 2), ('C', 'Data can be stored more precisely in a vector model.', false, 3), ('D', 'The raster model is more akin to an "object" view while the vector model is more akin to a "field" view.', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A satellite image has 0.50 m ground sampling distance. It refers to', null, 'Ground sampling distance (the ground size of one pixel) is the spatial resolution.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geographic-information-system-gis'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geographic Information System (GIS)): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Geographic Information System (GIS)", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'gis'), null)
  returning id
)
insert into me_q select 'M7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Spatial resolution', true, 1), ('B', 'Temporal resolution', false, 2), ('C', 'Radiometric resolution', false, 3), ('D', 'Spectral resolution', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Geo-referencing refers to', null, 'Georeferencing links spatial data (a scanned map or image) to a real-world coordinate system.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geographic-information-system-gis'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geographic Information System (GIS)): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Geographic Information System (GIS)", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'gis'), null)
  returning id
)
insert into me_q select 'M10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'relating spatial with non-spatial data.', false, 1), ('B', 'linking spatial information to a coordinate system.', true, 2), ('C', 'geodetic network adjustment.', false, 3), ('D', 'defining four corners of a map.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which one of the following is not a high-resolution satellite imagery?', null, 'Landsat has 15-30 m pixels (medium resolution); GeoEye-1, IKONOS and QuickBird are sub-metre to 1 m high-resolution satellites.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geographic-information-system-gis'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geographic Information System (GIS)): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Geographic Information System (GIS)", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'gis'), null)
  returning id
)
insert into me_q select 'M13', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M13' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Landsat', true, 1), ('B', 'IKONOS', false, 2), ('C', 'Quick bird', false, 3), ('D', 'GeoEye-1', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'To derive continuous surface as a raster DEM from point data, which one of the following method can be used?', null, 'IDW (inverse distance weighted) interpolation estimates a continuous raster surface from scattered points; the contour tool makes lines, not a raster.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geographic-information-system-gis'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geographic Information System (GIS)): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Geographic Information System (GIS)", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'gis'), null)
  returning id
)
insert into me_q select 'M15', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M15' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'IDW interpolation', true, 1), ('B', 'Contour tool in ArcGIS to produce isolines', false, 2), ('C', 'None of the above', false, 3), ('D', 'Binary polygons', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The mathematical process used for generation of contour maps using a set of spot heights is', null, 'Contours are drawn by interpolating between spot heights of known elevation.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geographic-information-system-gis'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geographic Information System (GIS)): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Geographic Information System (GIS)", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'gis'), null)
  returning id
)
insert into me_q select 'M18', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M18' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Linearization', false, 1), ('B', 'Adjustment', false, 2), ('C', 'Interpolation', true, 3), ('D', 'Extrapolation', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What does NSDI stand for?', null, 'NSDI = National Spatial Data Infrastructure.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geographic-information-system-gis'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geographic Information System (GIS)): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Geographic Information System (GIS)", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'gis'), null)
  returning id
)
insert into me_q select 'M22', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M22' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'National Spatial Data Integration', false, 1), ('B', 'National Spatial Data Interface', false, 2), ('C', 'National Spatial Data Information', false, 3), ('D', 'National Spatial Data Infrastructure', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M22';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'To examine which crops grow on which types of soil based on an agricultural land use and a soil map, you should apply', null, 'Land use and soil units are both polygons, so a polygon-on-polygon overlay (e.g. intersect/ union) shows which crops grow on which soils.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geographic-information-system-gis'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geographic Information System (GIS)): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Geographic Information System (GIS)", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'gis'), null)
  returning id
)
insert into me_q select 'M30', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M30' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'completely contain.', false, 1), ('B', 'line in polygon overlay.', false, 2), ('C', 'point in polygon overlay.', false, 3), ('D', 'polygon on polygon overlay.', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M30';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'What are the different basic resources that you would need if you were to start up a GIS consultancy firm? (5 marks)', 'To start a GIS consultancy firm I would need:
1. People: qualified and experienced GIS analysts, remote sensing and surveying specialists, a database or web developer/ programmer, field technicians, and a manager able to win and manage projects; staff need continuing training.
2. Hardware and equipment: powerful workstations (good processor, RAM, graphics card and large storage), a server or network storage with backup, a reliable internet connection, field equipment such as GNSS receivers (preferably RTK/ DGPS), a total station and a survey drone, and output devices such as a large-format printer/ plotter and scanner.
3. Software: GIS and image processing software (licensed ArcGIS Pro/ ERDAS/ ENVI or open-source QGIS, GRASS), a spatial database (PostgreSQL with PostGIS), web mapping and mobile data-collection tools, and office/ project management software.
4. Data: base maps and topographic data, satellite imagery and DEMs, national datasets obtained under data-sharing agreements (e.g. with the National Land Commission), all in the national reference system DRUKREF 03, with metadata and data standards.
5. Financial, legal and organisational resources: start-up capital and a business plan, a business licence and registration, office space, internal procedures and quality standards, insurance, and marketing to build a client network (government agencies, hydropower, municipalities, NGOs).', null, '[{"point": "Human resources: qualified GIS analysts, remote sensing and surveying specialists, programmers/ database staff, a manager with business and project skills", "marks": 1}, {"point": "Hardware and equipment: workstations with good graphics and storage, server/ backup, GNSS receivers/ total station, drone, printer/ plotter, internet", "marks": 1}, {"point": "Software: GIS and remote sensing software (ArcGIS Pro, QGIS, ERDAS/ ENVI), DBMS (PostgreSQL/ PostGIS), licences, web mapping tools", "marks": 1}, {"point": "Data: base maps, satellite imagery, DEMs, national datasets and data-sharing agreements, metadata standards (DRUKREF 03)", "marks": 1}, {"point": "Financial, legal and organisational resources: start-up capital, business licence and registration, office space, procedures/ quality standards, marketing and client network", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geographic-information-system-gis'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geographic Information System (GIS)): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Geographic Information System (GIS)", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'gis'), null)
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
  values ('ME', 'short_answer', 'Suppose you have downloaded a vegetation map from the Internet. However, the map is much larger than your study area. Describe the steps you will follow to extract the vegetation map within the boundary for your study area. (5 marks)', '1. Examine the downloaded vegetation map: is it vector (polygons) or raster? Read its metadata - coordinate system, scale/ resolution, date, classification and accuracy - and load it into GIS software (ArcGIS or QGIS).
2. Prepare the study-area boundary as a polygon layer: obtain it from an official source (e.g. dzongkhag or gewog boundary) or digitise it.
3. Make sure both layers are in the same coordinate system: if a layer has no projection defined, define it; if they differ, project one (for Bhutan normally DRUKREF 03 / Bhutan TM) so that they overlay correctly.
4. Extract the part inside the boundary: for a vector map use the Clip tool (input features = vegetation map, clip features = study-area boundary); for a raster use Extract by Mask or Clip raster with the boundary polygon as the mask.
5. Check the output: overlay it on the boundary, check that the edges follow the boundary and the attributes/ classes are kept, recalculate polygon areas (the old area field is no longer correct after clipping), and save it as a new layer with updated metadata for further analysis.', null, '[{"point": "Check the downloaded data: format (vector/ raster), metadata, coordinate system, date and accuracy", "marks": 1}, {"point": "Prepare the study-area boundary polygon (digitise or obtain it) and make sure both layers use the same coordinate system - define/ project if needed (e.g. DRUKREF 03)", "marks": 1.5}, {"point": "Extract: vector - Clip tool (input = vegetation map, clip feature = boundary); raster - Extract by Mask/ Clip raster with the boundary", "marks": 1.5}, {"point": "Check and save the result: verify overlay and attributes, recalculate areas, save as a new layer with metadata", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geographic-information-system-gis'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geographic Information System (GIS)): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Geographic Information System (GIS)", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'gis'), null)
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
  values ('ME', 'short_answer', 'What kinds of information should a text file, containing point data have so that the text file can be imported in ArcGIS to map correctly? (5 marks)', 'A text (e.g. .csv or .txt) file can be added to ArcGIS with ''XY Table to Point'' (Display XY Data) only if it contains:
1. Coordinates for every point, in two separate numeric fields: X (longitude or easting) and Y (latitude or northing), in decimal degrees or projected units such as metres. Degrees-minutes-seconds written as text must first be converted to decimal degrees.
2. Knowledge of the coordinate system: the datum and projection in which the coordinates were recorded (e.g. GCS WGS 84 from a GPS, or DRUKREF 03 Bhutan TM), which must be specified on import; otherwise the points will plot in the wrong place.
3. Optionally a Z field (elevation) if 3D points are needed.
4. A unique identifier for each point and the attribute fields to be mapped (e.g. name, type, sample value, date).
5. A clean table structure: the first row as a header with short field names that start with a letter and have no spaces or special characters; a consistent delimiter (comma or tab); one record per row with no blank or merged rows, totals or notes; numbers stored as numbers; and a consistent number of fields in every row.', null, '[{"point": "X and Y coordinates (longitude/ easting and latitude/ northing) in separate fields, in decimal degrees or metres - not degrees-minutes-seconds text", "marks": 1.5}, {"point": "The coordinate system/ datum of the coordinates must be known and defined on import (e.g. WGS 84 or DRUKREF 03)", "marks": 1}, {"point": "Optional Z (elevation) field; a unique ID for each point; attribute fields (name, type, value)", "marks": 1}, {"point": "Correct file structure: header row with short field names without spaces/ special characters, consistent delimiter (comma/ tab), numeric fields as numbers, one record per row, no blank/ merged rows", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geographic-information-system-gis'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geographic Information System (GIS)): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Geographic Information System (GIS)", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'gis'), null)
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
  values ('ME', 'short_answer', 'What are the main processes that can be applied to vector data? Give an example of vector and raster data each. (5 marks)', 'Main processes applied to vector data:
1. Data entry and management: digitising and editing features, building and cleaning topology (removing dangles, overshoots, slivers), attribute queries (select by attribute), table joins and relates, field calculation, and projection or coordinate transformation.
2. Overlay: intersect, union, identity, clip, erase and split, to combine two layers and their attributes (e.g. land use with soils).
3. Proximity analysis: buffer (zones around features), near and point distance, Thiessen polygons.
4. Other geoprocessing and analysis: dissolve (merge polygons with the same value), merge and append, select by location (spatial query), spatial join, network analysis (shortest route, service areas), line generalisation (simplify/ smooth) and measurement of length and area.
Examples: vector data - roads and rivers (lines), schools or hospitals (points), land parcels or dzongkhag boundaries (polygons); raster data - a satellite image, a digital elevation model (DEM) or a land-cover grid.', null, '[{"point": "Data management/ editing processes: digitising and editing, topology building and cleaning, attribute queries and joins, projection/ transformation", "marks": 1}, {"point": "Overlay processes: intersect, union, identity, clip, erase, split", "marks": 1}, {"point": "Proximity and other analysis: buffer, near/ distance, dissolve, merge/ append, select by location, network analysis, generalisation", "marks": 2}, {"point": "Examples: vector - roads, rivers (lines), schools (points), land parcels (polygons); raster - satellite image, DEM, land-cover grid", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geographic-information-system-gis'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geographic Information System (GIS)): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Geographic Information System (GIS)", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'gis'), null)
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
The Ministry of Education wants to establish a new school in one of the Dzongkhags in Bhutan. However, the Ministry has no idea where should the school be suitably located.

Describe how you would use the application of GIS to do a suitability analysis to determine the best sites for a new school. Describe and explain necessary steps and the methodology or framework that you would like to adopt to produce the desired output. (50 marks)', 'I would use a GIS-based multi-criteria evaluation (MCE) suitability analysis, following these steps:
1. Define the problem and framework: the objective is to find the most suitable sites for a new school in the selected dzongkhag. Agree with the Ministry of Education, the Dzongkhag Administration and the National Land Commission on the type of school, the land area needed (e.g. 2-5 acres for buildings, playground and hostels) and the criteria. Framework: data collection -> criteria and constraints -> standardisation (reclassification) -> weighting -> weighted overlay -> candidate sites -> field verification -> final selection.
2. Choose the criteria (factors and constraints), each with a reason:
- Slope: gentle slopes (< 15-20%) are cheaper and safer for construction and playgrounds.
- Access: close to a motorable road (but not on a busy highway, for safety and noise).
- Demand: close to settlements with many school-age children (census and EMIS enrolment data) so walking distances are short.
- Existing schools: far enough from existing schools to serve an unserved catchment and avoid overlap.
- Safety: outside landslide, flood, GLOF and rockfall hazard zones; away from river banks (buffer), and from fault/ unstable slopes.
- Land: government land available and suitable land cover; not in protected areas, biological corridors or forests that must be kept, and not on prime agricultural land if possible.
- Services: near water supply, electricity and telecommunication lines, and health facilities.
- Environment: away from noise and pollution sources (industries, dumping sites).
3. Collect and prepare data: DEM (slope and aspect), road network, settlements and population, existing schools, cadastral parcels and land ownership (NLC), land use/ land cover from satellite imagery, hazard maps, protected areas, rivers, utilities; collect missing data with GPS in the field. Check quality and metadata, bring all layers into DRUKREF 03 (Bhutan TM), clip them to the dzongkhag boundary and convert them to rasters with the same cell size (e.g. 10-30 m).
4. Derive the criterion layers: compute slope from the DEM; Euclidean or network (road) distance to roads, settlements, existing schools, rivers and utilities; population density surfaces; buffer zones around rivers and hazards.
5. Constraints: create Boolean (0/1) masks to exclude unsuitable land - slopes above about 30%, hazard zones, river buffers, protected areas, private or built-up land.
6. Standardise factors: reclassify each factor to a common suitability scale, e.g. 1 (least) to 5 (most suitable) - for example slope 0-10% = 5, 10-20% = 4 ... > 30% = excluded; distance to road 0-500 m = 5 ... > 3 km = 1.
7. Weight the factors: use expert opinion or the Analytic Hierarchy Process (pairwise comparison, consistency ratio below 0.1) - for example slope 0.25, distance to settlements 0.25, distance to road 0.20, hazard 0.15, distance to existing schools 0.10, utilities 0.05.
8. Weighted overlay: suitability = sum of (weight x reclassified factor) multiplied by the constraint masks, producing a suitability map classified as highly suitable, suitable, marginally suitable and unsuitable.
9. Select candidate sites: extract highly suitable cells, convert to polygons and keep only contiguous areas larger than the required size and on government land; rank them by score.
10. Validate and finalise: run a sensitivity analysis (change the weights and see whether the ranking changes), visit the top sites in the field (ground truthing - access, soil, water, land disputes), consult the community, local leaders and the Ministry, and then present maps (suitability map, candidate sites with scores, catchment/ service-area maps) and a short report recommending the best site.
This approach is transparent, repeatable and easy to update, and it ensures the school is safe, accessible and located where children need it.', null, '[{"point": "Problem definition and framework: objective, study area (dzongkhag), multi-criteria evaluation (MCE/ AHP) suitability framework with a flow chart (data -> criteria -> standardise -> weight -> overlay -> select -> validate)", "marks": 6}, {"point": "Criteria with reasons: slope, elevation/ aspect, distance from roads, distance from settlements/ school-age population, distance from existing schools (catchment, avoid overlap), land availability/ ownership, hazards (landslide, flood, river buffer), protected areas/ forest, utilities (water, electricity), noise/ pollution sources", "marks": 10}, {"point": "Data collection and preparation: DEM, roads, settlements and population (census/ EMIS enrolment), existing schools, cadastre (NLC), land cover, hazard maps, utilities; GPS field data; one coordinate system (DRUKREF 03), clip to study area, convert to rasters of equal cell size", "marks": 8}, {"point": "Analysis: constraints as Boolean masks (exclude steep slopes > ~30%, hazard zones, protected areas, river buffers, private/ built-up land); factors derived (slope, Euclidean/ network distance, density) and reclassified to a common suitability scale (e.g. 1-5)", "marks": 10}, {"point": "Weighting and overlay: weights from experts/ AHP pairwise comparison (consistency check), weighted overlay/ weighted sum, multiply by constraints, suitability map classes", "marks": 8}, {"point": "Site selection, validation and output: minimum area (e.g. contiguous parcels of required size), rank candidate sites, field verification and stakeholder consultation, sensitivity analysis, final maps and report to the Ministry", "marks": 8}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geographic-information-system-gis'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 50,
    5400, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geographic Information System (GIS)): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Geographic Information System (GIS)", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-gis2020-case1', 1, null, null, (select id from public.specialisations where code = 'gis'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 30.0, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 12.5, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 7.5, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
The year of 2020 began with a huge challenge called Covid-19 across the world including Bhutan. Although there was just one casualty in Bhutan until now, the number of Covid-19 cases detected has kept on increasing daily. Due to its impact, Bhutan is losing its economic strength and its GDP has dropped to negative value.

Describe how you would use GIS and Remote Sensing Technology to help the government in managing Covid-19 pandemic. (50 marks)', 'GIS and remote sensing can support the government at every stage of managing the pandemic:
1. Build a spatial database: geocode confirmed cases, tests and contacts by village/ town (with personal details removed to protect privacy), and combine them with health facilities, flu clinics, quarantine and isolation facilities, population by age (census), vulnerable groups, settlements, roads, border crossings and points of entry. All data are kept in one coordinate system and updated daily.
2. Surveillance and mapping: produce daily maps of cases, clusters and their spread; use hotspot analysis (kernel density, Getis-Ord Gi*) and space-time analysis to find where transmission is increasing; publish a web GIS dashboard so that the National Covid-19 Task Force, Ministry of Health and dzongkhags see the same picture, and inform the public.
3. Risk and vulnerability mapping: combine population density, mobility, proximity to the porous southern border and points of entry, and the share of elderly or people with chronic disease to produce risk maps; use them to define containment zones (red, yellow, green zones), buffers around clusters and checkpoints for movement control during lockdowns.
4. Contact tracing support: map movement histories of cases (with consent) and places visited to identify exposure sites and people to test.
5. Health system planning: service-area and accessibility analysis to see which communities are far from hospitals and flu clinics; location-allocation to site quarantine centres, isolation wards, testing sites and later vaccination centres; route planning for ambulances, sample transport and vaccine cold chain; monitoring of hospital bed and oxygen capacity on a map.
6. Remote sensing: very high-resolution satellite images and drones to monitor the border areas and crowding in towns, check that lockdown measures are followed, and plan temporary facilities; night-time light data to estimate changes in economic activity; land cover and crop monitoring to support food self-sufficiency and agriculture expansion programmes; atmospheric data to see changes in air quality during lockdowns.
7. Logistics during lockdown: map and plan the distribution of food, medicines and essential goods to zones and households, delivery routes and the location of shops and warehouses.
8. Economic impact and recovery: map affected sectors and businesses (tourism, construction, cottage industries), job losses and support schemes; use GIS to plan and target recovery programmes (e.g. infrastructure and agriculture projects) and monitor them.
9. Governance: share data among the Ministry of Health, NLC, Dzongkhags and security agencies through agreed standards, protect personal privacy, and use the maps for evidence-based, quick decisions.
Together, GIS and remote sensing turn case data into maps that show where and when to act, helping the government to contain the virus, use limited health resources well and reduce the economic damage.', null, '[{"point": "Data and spatial database: geocoded cases, tests, contacts, quarantine/ isolation facilities, health facilities, population and vulnerable groups, roads, borders and points of entry; dashboard with privacy protection", "marks": 8}, {"point": "Mapping and surveillance: case and cluster maps, hotspot analysis (kernel density, Getis-Ord Gi*), space-time trends, real-time dashboard (e.g. web GIS) for decision makers and the public", "marks": 10}, {"point": "Risk and vulnerability mapping and zoning: high-risk areas (density, border towns, elderly/ comorbidity), red/ yellow/ green zones for lockdown, containment buffers, movement control", "marks": 8}, {"point": "Health system planning: access/ service-area analysis to hospitals and flu clinics, location of quarantine and isolation centres, testing sites, vaccination centres and supply routing, ambulance routing", "marks": 8}, {"point": "Remote sensing applications: high-resolution imagery/ drones for monitoring borders, crowding and lockdown compliance; night-time lights and land use for economic impact; crop and food security monitoring; air quality change", "marks": 8}, {"point": "Economic recovery and logistics: mapping food and essential supplies distribution, supply chains, affected businesses/ tourism; planning and evaluating recovery; data sharing, privacy and coordination (MoH, NLC, Dzongkhags)", "marks": 8}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geographic-information-system-gis'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 50,
    5400, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geographic Information System (GIS)): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Geographic Information System (GIS)", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-gis2020-case2', 1, null, null, (select id from public.specialisations where code = 'gis'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 30.0, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 12.5, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 7.5, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In a GIS, the table that stores the characteristics of each feature (such as name, type or population) and is linked to the feature by a unique ID is the', null, 'The attribute table holds the non-spatial (descriptive) data, one record per feature, linked to the geometry by a feature ID.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geographic-information-system-gis'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geographic Information System (GIS)): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'gis'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Spatial index', false, 1), ('B', 'Attribute table', true, 2), ('C', 'Projection file', false, 3), ('D', 'Raster catalogue', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A GPS receiver works out its position mainly by', null, 'Each satellite signal gives a range (distance) from its travel time; intersecting the ranges from four or more satellites gives position and receiver clock error.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geographic-information-system-gis'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geographic Information System (GIS)): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'gis'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'measuring its distances to several satellites from the travel time of their signals (trilateration)', true, 1), ('B', 'matching the view of the ground with a stored base map', false, 2), ('C', 'measuring the directions (angles) to the satellites with a compass', false, 3), ('D', 'measuring the elevation angle of the sun', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A Digital Surface Model (DSM) represents', null, 'A DSM is the first surface seen from above (roofs, canopy); a bare-earth model (DTM) removes these objects.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geographic-information-system-gis'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geographic Information System (GIS)): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'gis'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'the depth of rivers and lakes', false, 1), ('B', 'only the heights of buildings above the ground', false, 2), ('C', 'the top surface, including buildings and the tree canopy', true, 3), ('D', 'only the bare ground with buildings and trees removed', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The geoid is best described as', null, 'The geoid is the gravity equipotential surface that approximates mean sea level; orthometric heights (above MSL) are measured from it, while GPS gives heights above the ellipsoid.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geographic-information-system-gis'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geographic Information System (GIS)): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'gis'), null)
  returning id
)
insert into me_q select 'N4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'the equipotential surface of the Earth''s gravity field that best fits mean sea level', true, 1), ('B', 'the actual rugged land surface of the Earth', false, 2), ('C', 'a flat plane on which a map is drawn', false, 3), ('D', 'a mathematically defined ellipsoid used for map projections', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A panchromatic band of a satellite sensor records', null, 'A panchromatic band is a single wide band (usually visible to near infrared) shown in grey tones; it usually has a finer spatial resolution than the multispectral bands.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geographic-information-system-gis'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geographic Information System (GIS)): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'gis'), null)
  returning id
)
insert into me_q select 'N5', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'many narrow bands of the spectrum separately', false, 1), ('B', 'only thermal infrared radiation', false, 2), ('C', 'one broad band covering much of the visible range, giving a black-and-white image', true, 3), ('D', 'only microwave radiation', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which global navigation satellite system belongs to the European Union?', null, 'Galileo is the EU''s GNSS; GLONASS is Russian, BeiDou Chinese and NavIC an Indian regional system.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geographic-information-system-gis'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geographic Information System (GIS)): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'gis'), null)
  returning id
)
insert into me_q select 'N6', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'BeiDou', false, 1), ('B', 'Galileo', true, 2), ('C', 'GLONASS', false, 3), ('D', 'NavIC', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'When a land-cover classification raster is reprojected, which resampling method should be used so that the class codes are not changed?', null, 'Nearest neighbour copies the value of the closest input cell, so categorical codes stay valid; bilinear and cubic average values and create meaningless codes.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geographic-information-system-gis'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geographic Information System (GIS)): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'gis'), null)
  returning id
)
insert into me_q select 'N7', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Inverse distance weighting', false, 1), ('B', 'Nearest neighbour', true, 2), ('C', 'Cubic convolution', false, 3), ('D', 'Bilinear interpolation', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A map scale of 1 cm to 500 m, written as a representative fraction, is', null, '500 m = 50,000 cm, so 1 cm on the map = 50,000 cm on the ground: 1:50,000.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geographic-information-system-gis'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geographic Information System (GIS)): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'gis'), null)
  returning id
)
insert into me_q select 'N8', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '1:5,000', false, 1), ('B', '1:500', false, 2), ('C', '1:50,000', true, 3), ('D', '1:500,000', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N8';
commit;
