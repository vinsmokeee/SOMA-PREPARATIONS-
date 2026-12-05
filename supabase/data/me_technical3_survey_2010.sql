-- ME Paper III (Technical, Survey Engineering): BCSE 2010, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'survey-engineering', 'Survey Engineering' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'survey-engineering') is null then raise exception 'unknown specialisation survey-engineering'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Circumpolar stars are those that are', null, 'A circumpolar star is close enough to the celestial pole that it never sets: it is always above the horizon at that latitude.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'survey-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Survey Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Survey Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'survey-engineering'), null)
  returning id
)
insert into me_q select 'M3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Always near the horizon', false, 1), ('B', 'Always below the horizon', false, 2), ('C', 'Always perpendicular to the central meridian', false, 3), ('D', 'Always above the horizon', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The planet which is nearest to the sun is', null, 'Mercury is the planet closest to the sun.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'survey-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Survey Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Survey Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'survey-engineering'), null)
  returning id
)
insert into me_q select 'M4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Jupiter', false, 1), ('B', 'Mercury', true, 2), ('C', 'Earth', false, 3), ('D', 'Pluto', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A tilted photograph is defined as an aerial photograph', null, 'A ''vertical'' photograph with a small, unintentional tilt of the camera axis is a tilted photograph; an intentional tilt gives an oblique photograph.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'survey-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Survey Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Survey Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'survey-engineering'), null)
  returning id
)
insert into me_q select 'M10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Whose camera axis had been intentionally tilted during photography', false, 1), ('B', 'Whose camera axis had been unintentionally tilted during exposure', true, 2), ('C', 'That is tilted due to an error in the camera', false, 3), ('D', 'Taken with the exposure station obliquely placed', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'On a vertical photograph, the isocentre and the photo nadir point coincide with the', null, 'On a truly vertical photograph the principal point, the isocentre and the nadir point are the same point.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'survey-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Survey Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Survey Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'survey-engineering'), null)
  returning id
)
insert into me_q select 'M11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M11' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Principal point', true, 1), ('B', 'Principal plane', false, 2), ('C', 'Nadir point', false, 3), ('D', 'Principal line', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In the electromagnetic spectrum, the wavelength 0.4 µm - 0.6 µm corresponds to the', null, 'Visible light covers about 0.4-0.7 µm, so 0.4-0.6 µm (blue to green-yellow) is in the visible spectrum.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'survey-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Survey Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Survey Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'survey-engineering'), null)
  returning id
)
insert into me_q select 'M12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M12' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'X-rays', false, 1), ('B', 'Infrared spectrum', false, 2), ('C', 'Visible spectrum', true, 3), ('D', 'Microwave spectrum', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In a closed traverse, the measured data are the', null, 'In traversing the lengths of the legs and the angles between them are measured; bearings, latitudes/ departures and coordinates are computed from them.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'survey-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Survey Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Survey Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'survey-engineering'), null)
  returning id
)
insert into me_q select 'M14', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M14' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Latitude and longitude', false, 1), ('B', 'Azimuth and length of a line', false, 2), ('C', 'The bearing of the traversed side', false, 3), ('D', 'Length and the angle of the traversed sides', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The WorldView-1 satellite imagery has a panchromatic image resolution of', null, 'WorldView-1 collects panchromatic images with a ground sample distance of about 0.5 m (50 cm) at nadir.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'survey-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Survey Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Survey Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'survey-engineering'), null)
  returning id
)
insert into me_q select 'M17', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M17' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '80 centimetres', false, 1), ('B', '1 metre', false, 2), ('C', '50 centimetres', true, 3), ('D', '2 metres', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The National Cadastral Resurvey Programme started in', null, 'The nationwide cadastral resurvey (NCRP) started in 2008 (in June 2008 from Lhuntse), after the royal command of 2007 (NLCS newsletters).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'survey-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Survey Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Survey Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'survey-engineering'), null)
  returning id
)
insert into me_q select 'M19', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M19' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '2008', true, 1), ('B', '2007', false, 2), ('C', 'June 2006', false, 3), ('D', '2009', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The online land transaction system of the National Land Commission (NLC), which facilitates land transfer and transactions, is called', null, 'e-Sakor is the NLC''s online land transaction system (rural e-Sakor from 2012, urban e-Sakor from 2013).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'survey-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Survey Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Survey Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'survey-engineering'), null)
  returning id
)
insert into me_q select 'M21', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M21' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'E-SAKOR', true, 1), ('B', 'THRAM CONSOLIDATION', false, 2), ('C', 'SA-GYEL NYENZHU', false, 3), ('D', 'LAND INFORMATION SYSTEM', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'If the focal length of an aerial camera is 150 mm and the flying height is 900 metres above datum, then the scale of the aerial photograph (at datum) is', null, 'Scale = f/H = 0.150 m/900 m = 1/6,000.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'survey-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Survey Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Survey Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'survey-engineering'), null)
  returning id
)
insert into me_q select 'M26', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M26' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '1:5,000', false, 1), ('B', '1:3,000', false, 2), ('C', '1:4,500', false, 3), ('D', '1:6,000', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M26';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A Distomat is a', null, 'The Distomat (Wild) is an electronic distance measuring (EDM) instrument.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'survey-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Survey Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Survey Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'survey-engineering'), null)
  returning id
)
insert into me_q select 'M28', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M28' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Angle measuring device', false, 1), ('B', 'Height measuring device', false, 2), ('C', 'Distance measuring device', true, 3), ('D', 'All of the above', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M28';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on orthophotos.

a) What is an orthophoto? (1 mark)', 'a) An orthophoto is an aerial or satellite photograph that has been geometrically corrected (orthorectified) for camera tilt, lens distortion and relief (height) displacement using a DEM, so that every feature is shown in its true orthogonal (planimetric) position at a uniform scale. It is therefore geometrically equivalent to a map: distances, areas and coordinates can be measured on it directly.', null, '[{"point": "A photograph (image) corrected for tilt and relief displacement so that features are in their true orthogonal (planimetric) position at a uniform scale - geometrically equivalent to a map", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'survey-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Survey Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Survey Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-survey2010-s1', 1, null, null, (select id from public.specialisations where code = 'survey-engineering'), null)
  returning id
)
insert into me_q select 'S1a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'S1a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S1a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on orthophotos.

b) List some of the differences between an orthophoto and a map. (3 marks)', 'b) Differences between an orthophoto and a map:
- An orthophoto shows the actual images of all visible features; a map shows selected features by lines, symbols and colours, plotted to scale, generalised and classified.
- An orthophoto can be read easily even by a layman because it is pictorial; a map needs some training and a legend to read.
- A map carries names, administrative boundaries, feature types and other annotation; a plain orthophoto has none unless they are overlaid.
- A map shows relief by contours and spot heights; an orthophoto contains no height information (unless contours are added).
- An orthophoto is quicker and cheaper to produce and update from new imagery, but it also shows temporary objects, shadows and clouds; hidden features (e.g. under trees) are missing from both unless field-completed on the map.', null, '[{"point": "Image of the actual features vs lines and symbols; may show everything visible vs selected, generalised and classified features (1)", "marks": 1}, {"point": "Easy to interpret by a layman vs needs training/ a legend; no names, boundaries or labels unless added vs annotated (1)", "marks": 1}, {"point": "Both measurable at scale, but a map shows height by contours/ spot heights while a plain orthophoto has no height information; orthophoto quick to produce and update (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'survey-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Survey Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Survey Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-survey2010-s1', 2, null, null, (select id from public.specialisations where code = 'survey-engineering'), null)
  returning id
)
insert into me_q select 'S1b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'S1b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S1b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on the Differential Global Positioning System (DGPS).

a) What is DGPS? (2 marks)', 'a) Differential GPS (DGPS) is a technique for improving the accuracy of GPS positions in which one or more reference (base) receivers placed at points of known coordinates measure the errors in the GPS signals, and corrections are transmitted to (or applied later for) users'' receivers.', null, '[{"point": "A technique that improves GPS accuracy: one or more reference receivers at known positions measure the errors in the GPS signals and corrections are transmitted to users", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'survey-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Survey Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Survey Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-survey2010-s2', 1, null, null, (select id from public.specialisations where code = 'survey-engineering'), null)
  returning id
)
insert into me_q select 'S2a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'S2a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S2a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S2a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S2a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on the Differential Global Positioning System (DGPS).

b) Briefly explain the concept of DGPS. (2 marks)', 'b) Concept: errors from satellite clocks and orbits and from the ionosphere and troposphere are almost the same for two receivers a few tens of kilometres apart. The base receiver at a known point compares the ranges (or position) it computes from the satellites with the true values and works out a correction for each satellite. These corrections are sent by radio or the internet (or applied in post-processing) to the rover receiver at the unknown point, which applies them to its own observations. The common errors cancel, improving accuracy from several metres to sub-metre (code DGPS) or to centimetres (carrier-phase/ RTK). Corrections can also come from a network of reference stations (CORS) or from satellite-based augmentation systems.', null, '[{"point": "Base station at a known point computes range/ position corrections (true minus observed), sends them (radio/ internet, or post-processing) to the rover at the unknown point; common errors (satellite clock and orbit, ionosphere, troposphere) cancel over short distances, giving sub-metre to centimetre accuracy", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'survey-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Survey Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Survey Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-survey2010-s2', 2, null, null, (select id from public.specialisations where code = 'survey-engineering'), null)
  returning id
)
insert into me_q select 'S2b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'S2b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S2b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S2b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S2b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Zoning is strongly emphasised in Bhutan''s national land policy.

a) How would you categorise the different land types for zoning purposes? (2 marks)', 'a) Land types for zoning, each with a main purpose:
- Agricultural zone: protection of chhuzhing (wetland) and good kamzhing (dryland) for food security.
- Urban/ settlement zone: areas delineated for planned urban growth within thromde and town boundaries; rural settlement clusters.
- Economic/ industrial zone: special economic or industrial areas, often on government land leased for commercial use.
- Forest, biodiversity and protected areas: protected areas, biological corridors and forests to maintain the constitutional forest cover (at least 60%).
- Watershed and water-source zones: catchments of drinking water sources and rivers, with land-use planning at the river-basin level.
- Hazard zones (landslide, flood, GLOF) and mining/ quarry areas.', null, '[{"point": "Zones such as agricultural (protect chhuzhing/ wetland for food security), urban/ settlement (planned growth within boundaries), economic/ industrial (lease of government land for commercial use), forest/ biodiversity and protected areas (forest cover), watershed/ water-source areas, hazard zones, mining areas", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'survey-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Survey Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Survey Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-survey2010-s3', 1, null, null, (select id from public.specialisations where code = 'survey-engineering'), null)
  returning id
)
insert into me_q select 'S3a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'S3a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S3a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S3a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S3a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Zoning is strongly emphasised in Bhutan''s national land policy.

b) Elaborate some of the conditions that you would impose to sustain the different land uses, in line with the relevant Acts in the country (e.g. the Land Act, the Local Government Act, forest and nature conservation law and mines and minerals law). (2 marks)', 'b) Conditions to sustain the uses (in line with the land, local government, forest and environment and mining laws):
- No conversion of chhuzhing to other uses, and no buildings on agricultural land, except with approval under the Land Act and its rules.
- Construction only according to approved structure plans and local area plans of the thromdes and local governments, with building rules and setbacks.
- Government land leased for commercial purposes with conditions, time limits and cancellation if unused.
- No development inside protected areas, buffer zones along rivers and around water sources; forest clearance only with permits and compensatory planting.
- Mining and industry only with environmental clearance, slope stability measures and land rehabilitation after use.
- Change of land use only with approval, monitored and enforced by local governments and the NLC.', null, '[{"point": "Conditions: restrictions on conversion of chhuzhing and on building in agricultural zones; development only under approved urban/ local area plans; leases with conditions and time limits; no-go and buffer areas for forests, parks, rivers and water sources; environmental clearance and rehabilitation for mines and industry; land-use change only with approval; enforcement through local governments", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'survey-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Survey Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Survey Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-survey2010-s3', 2, null, null, (select id from public.specialisations where code = 'survey-engineering'), null)
  returning id
)
insert into me_q select 'S3b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'S3b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S3b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S3b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S3b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'The National Cadastral Resurvey Programme (NCRP) was aimed at developing a multipurpose cadastre system.

a) In terms of cadastral data, how is this programme different from the earlier cadastral surveys? (2 marks)', 'a) Earlier cadastral surveys were largely analogue: plots were surveyed with chain, compass or plane table on local or no common coordinate systems, recorded on paper sheets, with inaccurate areas and boundaries and no reliable link to the Thram, so the data served only land registration. The NCRP resurveyed every plot with modern instruments (total stations and GNSS) on the national geodetic datum (DRUKREF 03), produced digital cadastral maps with accurate boundaries and areas, gave each plot a unique ID linked to the digital Thram (land record), and collected additional information (land use and category, structures, ownership details), so that the database can be used for many purposes beyond registration - a multipurpose cadastre.', null, '[{"point": "Earlier: analogue/ paper sheets, plane table/ chain or local systems, inaccurate areas and boundaries, not linked to the Thram; NCRP: digital, accurate (total station/ GNSS) on the national datum DRUKREF 03, plot IDs linked to the digital Thram, additional attributes (land use, structures etc.) - a multipurpose cadastre", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'survey-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Survey Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Survey Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-survey2010-s4', 1, null, null, (select id from public.specialisations where code = 'survey-engineering'), null)
  returning id
)
insert into me_q select 'S4a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'S4a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S4a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S4a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S4a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'The National Cadastral Resurvey Programme (NCRP) was aimed at developing a multipurpose cadastre system.

b) Which line agencies would benefit from and effectively use the NCRP data? Elaborate. (2 marks)', 'b) Users of the NCRP data:
- Agriculture and livestock: land use and cropping, irrigation and land development, food security planning.
- Forests and environment: forest boundaries, protected areas, land-use change and conservation planning.
- Works, human settlement and thromdes: urban and local area plans, road alignment, utilities and land acquisition.
- Hydropower and energy, and mining: project planning, acquisition and compensation.
- Health and education: planning the location of facilities by population and access.
- The statistics bureau: sampling frames and household location for surveys and census.
- Revenue and local governments: land tax, gewog planning and service delivery; disaster management: risk and damage assessment.', null, '[{"point": "Agencies and uses: agriculture (land use, irrigation, food security planning), forests and environment, works and human settlement/ thromdes (urban planning, roads, utilities), hydropower and energy, health and education (facility planning), statistics bureau (sampling frames), local governments, revenue (land tax), disaster management, census", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'survey-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Survey Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Survey Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-survey2010-s4', 2, null, null, (select id from public.specialisations where code = 'survey-engineering'), null)
  returning id
)
insert into me_q select 'S4b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'S4b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S4b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S4b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S4b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
After the fire accident in Chamkhar town, a new township has to be identified and the affected shopkeepers relocated to it. There are 77 affected shopkeepers, and each of them should be allotted a standard plot size of 4,000 square feet.
Using the resurveyed cadastral data, the available Thram records of Bumthang Dzongkhag and other relevant information, you are asked by the office of the Royal Secretariat to identify land under the following conditions:
- The new township should be accessible by motor road and within the existing municipal boundary.
- The township should not be more than 5 km from the existing service facilities such as schools, the Dzong, the hospital, etc.
- As much as possible, acquiring private land, especially chhuzhing, should be avoided.
- The cost of the land at the new township will be as per the existing PAVA rate.

1. Prepare a chronological sequence of events on how you would go about the task of identifying a suitable location for the new township. (9 marks)', '1. Understand the brief and set up a team: surveyors, land record (Thram) officials, an urban planner, the Dzongkhag and municipal (thromde) officials and local leaders.
2. Estimate the land required: 77 plots x 4,000 sq ft = 308,000 sq ft ≈ 28,600 m² ≈ 2.9 ha (about 7.1 acres) for plots alone; adding about 25-35% for roads, drains, parking, open space and utilities gives roughly 3.6-4 ha.
3. Collect data: the NCRP digital cadastral maps and Thram records of Bumthang (ownership, land category, area), the municipal boundary, road network, locations of schools, the Dzong, hospital and other services, topographic data/ DEM, hazard (flood, landslide) and protected-area maps, existing plans, and PAVA rates.
4. GIS site analysis: within the municipal boundary, select land within 5 km of the service facilities (buffer/ network distance) and accessible from motor roads; rank by land ownership - government land first, then private kamzhing, avoiding chhuzhing; exclude steep slopes, flood plains, riverside buffers and forest/ protected areas. Shortlist candidate sites large enough for about 4 ha.
5. Field verification of the shortlisted sites: ownership on the ground, boundaries, slope, drainage, access, utilities (water, power), encroachments.
6. Consult the Dzongkhag, municipality, affected shopkeepers and landowners; compare options (area, cost of any private land at PAVA rates and substitution, development cost, distance to services).
7. Recommend the best site with maps and a report to the Royal Secretariat; after approval, prepare the township layout plan, acquire land if needed, and demarcate and register the 77 plots.', null, '[{"point": "Inception: understand the brief, form a team (survey, land records, planning, Dzongkhag/ thromde, local leaders), collect the resurveyed cadastral data, Thram records, municipal boundary, road network, facility locations, PAVA rates, topographic/ hazard data (2)", "marks": 2}, {"point": "Area needed: 77 x 4,000 sq ft = 308,000 sq ft ≈ 28,600 m² (about 2.9 ha, about 7.1 acres) plus roads, drains and open space (about 25-35% more, roughly 4 ha) (2)", "marks": 2}, {"point": "GIS analysis: overlay municipal boundary, 5 km buffer from facilities, road access, land ownership/ category (government land first, exclude chhuzhing), slope, hazard and protected areas; shortlist sites (3)", "marks": 3}, {"point": "Field verification, consultation, comparison of options and costs (PAVA for any private land), recommendation and report to the Royal Secretariat; then layout plan and plot demarcation (2)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'survey-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 9,
    972, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Survey Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Survey Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-survey2010-case1', 1, null, null, (select id from public.specialisations where code = 'survey-engineering'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.5, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
After the fire accident in Chamkhar town, a new township has to be identified and the affected shopkeepers relocated to it. There are 77 affected shopkeepers, and each of them should be allotted a standard plot size of 4,000 square feet.
Using the resurveyed cadastral data, the available Thram records of Bumthang Dzongkhag and other relevant information, you are asked by the office of the Royal Secretariat to identify land under the following conditions:
- The new township should be accessible by motor road and within the existing municipal boundary.
- The township should not be more than 5 km from the existing service facilities such as schools, the Dzong, the hospital, etc.
- As much as possible, acquiring private land, especially chhuzhing, should be avoided.
- The cost of the land at the new township will be as per the existing PAVA rate.

2. What would be the various surveying techniques and tools that you would use to achieve your goal? Explain the methodology. (9 marks)', 'Techniques and tools:
- GIS (ArcGIS or QGIS) with the NCRP cadastral layer linked to Thram records, the municipal boundary, roads, facility locations, land use and a DEM; recent high-resolution satellite imagery or orthophotos. Used for overlay, buffering (5 km from facilities, distance from roads), slope analysis and multi-criteria suitability mapping.
- GNSS receivers (static, DGPS or RTK, using the national CORS/ control) to establish control points on DRUKREF 03 / the national grid.
- Total station for detailed topographic and boundary survey; digital level where drainage gradients are critical.
- UAV (drone) photogrammetry for a fast, up-to-date orthophoto and DEM of the candidate sites.
- CAD/ GIS for the layout design and area computation; field computers/ data collectors.
Methodology:
1. Desk study and GIS suitability analysis to shortlist sites (question 1).
2. Establish control points at the chosen site with GNSS tied to the national network.
3. Detailed survey: drone flight and/ or total station survey of spot heights, existing structures, roads, streams and cadastral boundaries; produce a contour plan (e.g. 1 m interval) and orthophoto.
4. Check existing plot boundaries against the cadastral data and Thram; identify government and private land precisely.
5. Prepare the township layout: roads, drains, utilities, open spaces and 77 plots of 4,000 sq ft each, with plot areas computed by coordinates.
6. Set out the plots on the ground with total station or RTK GNSS from the design coordinates, fix boundary pillars, and verify areas.
7. Update the cadastral database and issue new Thram/ lease records through the NLC.', null, '[{"point": "Desk tools: GIS (ArcGIS/ QGIS) with cadastral, Thram, road, facility and DEM layers; recent satellite imagery/ orthophotos; overlay, buffer and suitability analysis (3)", "marks": 3}, {"point": "Field tools: GNSS (RTK/ DGPS) tied to DRUKREF 03 control and total station for detailed topographic survey of the chosen site (spot heights, contours, existing features, boundaries); UAV/ drone mapping for a quick orthophoto and DEM (3)", "marks": 3}, {"point": "Methodology: control points, detail survey, contour plan, plot layout design (CAD/ GIS), setting out and pegging plots with total station/ RTK, area computation by coordinates, updating cadastral data and Thram (3)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'survey-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 9,
    972, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Survey Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Survey Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-survey2010-case1', 2, null, null, (select id from public.specialisations where code = 'survey-engineering'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.5, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
After the fire accident in Chamkhar town, a new township has to be identified and the affected shopkeepers relocated to it. There are 77 affected shopkeepers, and each of them should be allotted a standard plot size of 4,000 square feet.
Using the resurveyed cadastral data, the available Thram records of Bumthang Dzongkhag and other relevant information, you are asked by the office of the Royal Secretariat to identify land under the following conditions:
- The new township should be accessible by motor road and within the existing municipal boundary.
- The township should not be more than 5 km from the existing service facilities such as schools, the Dzong, the hospital, etc.
- As much as possible, acquiring private land, especially chhuzhing, should be avoided.
- The cost of the land at the new township will be as per the existing PAVA rate.

3. In the event that you are not able to identify enough plots for all the affected shopkeepers, list some of the criteria you would use to allot the plots. (7 marks)', 'Allotment would follow criteria approved in advance, applied by a committee in a transparent way, with a public lottery where applicants are equal:
1. Eligibility: only verified fire victims - holders of trade licences or owners/ tenants of shops in Chamkhar town at the time of the fire, confirmed against municipal and Thram records.
2. Priority to those who lost their own building (owners) over tenants, or as decided by the authority, with tenants given other help.
3. Applicants who own no other land or building in the town or Dzongkhag first; those with other urban property later.
4. Dependence on the business as the main source of livelihood, number of dependants and the size of the loss.
5. Vulnerable groups: elderly, persons with disabilities, single parents and low-income families.
6. Length of time in business in Chamkhar.
7. For the remaining shopkeepers: smaller or shared plots, a second phase on additional land, temporary or rented shop space, or other compensation - all decided openly and recorded.', null, '[{"point": "Transparent, fair and approved criteria; a committee and lottery where claims are equal (1)", "marks": 1}, {"point": "Criteria: genuine victims verified (licence holders/ owners in Chamkhar at the time of the fire), extent of loss, no other land or building in the town/ Dzongkhag, dependence on the business for livelihood (3)", "marks": 3}, {"point": "Vulnerable groups first (elderly, disabled, single parents, low income), number of dependants, length of business; smaller or shared plots/ phasing and alternatives (rented shops, future phase) for the rest (3)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'survey-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 7,
    756, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Survey Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Survey Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-survey2010-case1', 3, null, null, (select id from public.specialisations where code = 'survey-engineering'), null)
  returning id
)
insert into me_q select 'C1Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C1Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 4.0, 1 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
The production of 1:25,000 base maps of the country was a priority of the Topographical Division under the NLC during the 10th Five Year Plan. This could not be achieved because of the priority given to the National Cadastral Resurvey Programme (NCRP), for which manpower from the Topographical Division had to be deployed. Despite this constraint in manpower, you have been entrusted with this huge responsibility to produce the base maps and achieve the objective of the Five Year Plan.

1. How would you plan and execute the work to achieve the objective with the available human resources? (12 marks)', 'Planning:
1. Define the objective and scope: number of 1:25,000 sheets covering the country on the national grid (DRUKREF 03), sheet layout, specifications (accuracy - about ±5-10 m horizontal, 10 m contour interval), feature catalogue and symbology, and products (digital database and printed sheets).
2. Prioritise areas (e.g. towns, development corridors, hydropower areas, then the rest) and break the work into phases and tasks with a Gantt chart, milestones and budget.
3. Assess the available staff and their skills, and the equipment and data already in hand (imagery, DEMs, control, earlier maps).
Using limited manpower:
4. Organise a production line: small specialised teams for control and field checks, image processing/ photogrammetry, feature capture, field verification and names, cartography, and quality control; set daily/ monthly targets and run equipment in shifts where possible.
5. Train staff (multi-skilling) so that people can move between tasks as needed; involve NCRP staff as they are released.
6. Outsource parts of the work (e.g. aerial/ satellite data processing, feature extraction) to private firms or institutions under NLC specifications and quality checks; seek technical assistance from partner agencies.
7. Reuse existing data: roads, rivers, settlements and boundaries from other agencies and the NCRP database, so field work is reduced.
Execution and control:
8. Monitor progress monthly against the plan, manage risks (weather, staff turnover), apply quality control at each stage (positional accuracy against check points, completeness, topology), and publish sheets as they are completed, with a plan for regular updating.', null, '[{"point": "Planning: define the scope (number of 1:25,000 sheets, sheet layout on the national grid, specifications, feature catalogue, accuracy), work breakdown, schedule and budget; priority areas first (2-3)", "marks": 3}, {"point": "Human resources: assess available staff and skills, reorganise into specialised teams (control, photogrammetry/ image processing, feature capture, field verification, cartography, QC); training; production-line workflow, shifts and targets (3)", "marks": 3}, {"point": "Augmenting capacity: outsourcing/ contracting private firms or universities for data capture, partnerships and technical assistance, use of existing data from other agencies; recruit or redeploy staff after NCRP (3)", "marks": 3}, {"point": "Execution and monitoring: phased production, quality control, progress monitoring against milestones, risk management, final printing/ dissemination and updating plan (3)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'survey-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 12,
    1296, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Survey Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Survey Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-survey2010-case2', 1, null, null, (select id from public.specialisations where code = 'survey-engineering'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 7.0, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 3.0, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
The production of 1:25,000 base maps of the country was a priority of the Topographical Division under the NLC during the 10th Five Year Plan. This could not be achieved because of the priority given to the National Cadastral Resurvey Programme (NCRP), for which manpower from the Topographical Division had to be deployed. Despite this constraint in manpower, you have been entrusted with this huge responsibility to produce the base maps and achieve the objective of the Five Year Plan.

2. Describe in detail how you would effectively utilise the latest technology in hand at the NLC to meet your goal. (13 marks)', '1. Geodetic control: use the national geodetic network and GNSS receivers - static GNSS and RTK from the Continuously Operating Reference Stations (CORS) - to fix ground control and check points quickly on DRUKREF 03, instead of slow conventional triangulation and traversing.
2. Imagery: acquire high-resolution satellite imagery (stereo pairs where possible) for the country, supplemented by aerial photography or UAV flights for priority areas; orthorectify it with a DEM and the GNSS control to produce orthophotos as the base for feature capture.
3. Digital photogrammetry and remote sensing software: aerial triangulation/ block adjustment; automatic generation of DEMs/ DTMs from stereo imagery (or use of existing DEMs) and contours at 10 m interval; semi-automatic classification and extraction of features such as forests, rivers, roads and buildings, edited by operators - far faster than manual plotting.
4. GIS and spatial database: capture features directly into a GIS database with a standard feature catalogue and codes; integrate existing digital data (the NCRP cadastral database, road and river networks, administrative boundaries, place names from other agencies); build topology and attributes; run automated checks.
5. Field verification with mobile GIS/ GNSS tablets: check classification, add names and invisible features, collect check points for accuracy assessment.
6. Cartography and dissemination: automated map production in the GIS (templates for the 1:25,000 sheet series with grid, legend, marginal information), print on large-format plotters, and publish the data through a national geoportal/ web map services with metadata, so that users can access the base maps and the NLC can update them regularly.
Together these technologies let a small team produce and maintain the 1:25,000 base maps in far less time than conventional methods.', null, '[{"point": "Geodetic control: national network and GNSS/ CORS (RTK, static) on DRUKREF 03 for ground control points (2)", "marks": 2}, {"point": "Imagery: high-resolution satellite imagery and/ or aerial photography/ UAV; orthorectification with a DEM; stereo imagery for heights (3)", "marks": 3}, {"point": "Digital photogrammetry and remote sensing software: aerial triangulation, DEM/ DTM generation, automatic/ semi-automatic feature extraction, contour generation (3)", "marks": 3}, {"point": "GIS and spatial database: integrate existing data (NCRP cadastre, roads, rivers), topology, attribute coding, map production and cartographic finishing, web map/ geoportal (3)", "marks": 3}, {"point": "Field verification with GNSS-enabled tablets/ mobile GIS; quality control; data standards/ metadata (2)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'survey-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 13,
    1404, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Survey Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Survey Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-survey2010-case2', 2, null, null, (select id from public.specialisations where code = 'survey-engineering'), null)
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 8.0, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 3.0, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The whole circle bearing of a line is 225°. Its reduced (quadrantal) bearing is', null, '225° lies between 180° and 270° (south-west quadrant): reduced bearing = 225° - 180° = 45°, written S 45° W.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'survey-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Survey Engineering): BCSE 2010, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'survey-engineering'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'N 45° E', false, 1), ('B', 'S 45° W', true, 2), ('C', 'S 45° E', false, 3), ('D', 'N 45° W', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The fore bearing (whole circle bearing) of a line is 70°. Its back bearing is', null, 'Back bearing = fore bearing ± 180°; 70° + 180° = 250°.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'survey-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Survey Engineering): BCSE 2010, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'survey-engineering'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '250°', true, 1), ('B', '290°', false, 2), ('C', '110°', false, 3), ('D', '160°', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A triangular plot has corners at (0, 0), (100, 0) and (0, 50), in metres. Its area is', null, 'Area = ½ x 100 x 50 = 2,500 m² = 0.25 ha (1 ha = 10,000 m²).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'survey-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Survey Engineering): BCSE 2010, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'survey-engineering'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '5 ha', false, 1), ('B', '2.5 ha', false, 2), ('C', '0.25 ha', true, 3), ('D', '0.5 ha', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is NOT a vector feature type in a GIS?', null, 'Vector data use points, lines and polygons; a pixel (cell) is the unit of raster data.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'survey-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Survey Engineering): BCSE 2010, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'survey-engineering'), null)
  returning id
)
insert into me_q select 'N4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Line', false, 1), ('B', 'Polygon', false, 2), ('C', 'Point', false, 3), ('D', 'Pixel', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A traverse leg is 100.00 m long with a whole circle bearing of 60°. Its latitude (northing difference) and departure (easting difference) are', null, 'Latitude = L cos θ = 100 x 0.5 = 50.00 m; departure = L sin θ = 100 x 0.866 = 86.60 m.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'survey-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Survey Engineering): BCSE 2010, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'survey-engineering'), null)
  returning id
)
insert into me_q select 'N5', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '86.60 m and 50.00 m', false, 1), ('B', '50.00 m and 86.60 m', true, 2), ('C', '100.00 m and 60.00 m', false, 3), ('D', '57.74 m and 100.00 m', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'For a closed traverse with no observational errors, the algebraic sum of the latitudes (northing differences) of all its legs is', null, 'A closed traverse returns to its starting point, so the total change in northing (ΣΔN) and in easting (ΣΔE) must both be zero; any remainder is the closing error.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'survey-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Survey Engineering): BCSE 2010, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'survey-engineering'), null)
  returning id
)
insert into me_q select 'N6', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Equal to the sum of the departures', false, 1), ('B', 'Equal to the perimeter', false, 2), ('C', 'Zero', true, 3), ('D', '360°', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Face left and face right observations with a theodolite or total station are averaged mainly to eliminate', null, 'Changing face reverses the effect of collimation error and trunnion (horizontal) axis tilt, so the mean of the two faces is free of them; centring and booking errors are not removed.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'survey-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Survey Engineering): BCSE 2010, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'survey-engineering'), null)
  returning id
)
insert into me_q select 'N7', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Booking errors', false, 1), ('B', 'Collimation (line of sight) and trunnion axis errors', true, 2), ('C', 'Errors due to a staff that is not vertical', false, 3), ('D', 'Errors in centring over the station', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Radiometric resolution of a sensor refers to', null, 'Radiometric resolution is the sensitivity to differences in energy, e.g. 8 bits = 256 levels; the others are spatial, temporal and spectral resolution.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'survey-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Survey Engineering): BCSE 2010, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'survey-engineering'), null)
  returning id
)
insert into me_q select 'N8', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The number of brightness levels (bits) it can record', true, 1), ('B', 'How often it images the same place', false, 2), ('C', 'The size of the ground area covered by one pixel', false, 3), ('D', 'The number and width of its spectral bands', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'WAAS (USA), EGNOS (Europe) and GAGAN (India) are examples of', null, 'SBAS use geostationary satellites to broadcast corrections and integrity data that improve GNSS (GPS) positions over a region.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'survey-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Survey Engineering): BCSE 2010, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'survey-engineering'), null)
  returning id
)
insert into me_q select 'N9', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Ground-based laser ranging systems', false, 1), ('B', 'Map projections', false, 2), ('C', 'Global navigation satellite constellations', false, 3), ('D', 'Satellite-Based Augmentation Systems (SBAS)', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The Transverse Mercator projection, used for national grids such as Bhutan''s, is a', null, 'Transverse Mercator is conformal: angles and local shapes are preserved, while scale grows with distance from the central meridian.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'survey-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Survey Engineering): BCSE 2010, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'survey-engineering'), null)
  returning id
)
insert into me_q select 'N10', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Conformal projection that keeps shapes (angles) correct locally', true, 1), ('B', 'Equal-area projection', false, 2), ('C', 'Azimuthal projection', false, 3), ('D', 'Equidistant projection in all directions', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'GLONASS is the global navigation satellite system operated by', null, 'GLONASS is Russian; GPS belongs to the USA, Galileo to the European Union and BeiDou (formerly Compass) to China.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'survey-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Survey Engineering): BCSE 2010, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'survey-engineering'), null)
  returning id
)
insert into me_q select 'N11', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The European Union', false, 1), ('B', 'Russia', true, 2), ('C', 'The United States', false, 3), ('D', 'China', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on corrections in levelling.

a) Explain why corrections for the curvature of the earth and for atmospheric refraction are needed in levelling over long sights, and state how they affect the staff reading. (2 marks)', 'a) The line of sight of a level is horizontal (a straight line tangent to the level surface at the instrument), but the level surface of the earth curves away from it. At a distant staff the line of sight therefore cuts the staff higher than the level line, so the reading is too large: the curvature correction is 0.0785 D² m (D in km) and is subtractive. Atmospheric refraction bends the ray slightly downwards, towards the earth, which reduces the error; the refraction correction is about one-seventh of the curvature correction, 0.0112 D² m, and is additive. The combined correction, 0.0673 D² m, is subtracted from the staff reading. In ordinary levelling it is cancelled by keeping backsight and foresight distances equal, and across rivers by reciprocal levelling.', null, '[{"point": "The line of sight is horizontal but the level surface curves away, so the staff reading is too large (curvature, 0.0785 D² m); refraction bends the ray down towards the earth, reducing the effect by about one-seventh (0.0112 D² m); combined correction is subtractive from the staff reading; cancelled by equal sights/ reciprocal levelling", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'survey-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Survey Engineering): BCSE 2010, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-survey2010-s5', 1, null, null, (select id from public.specialisations where code = 'survey-engineering'), null)
  returning id
)
insert into me_q select 'S5a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S5a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S5a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S5a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on corrections in levelling.

b) Compute the combined curvature and refraction correction for a sight of 800 m. (2 marks)', 'b) D = 800 m = 0.8 km. Combined correction = 0.0673 x 0.8² = 0.0673 x 0.64 = 0.0431 m (about 43 mm), to be subtracted from the observed staff reading. (Curvature alone = 0.0785 x 0.64 = 0.0502 m; refraction = 0.0112 x 0.64 = 0.0072 m.)', null, '[{"point": "Combined correction = 0.0673 D² (D in km) = 0.0673 x 0.8² = 0.043 m, subtracted from the staff reading", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'survey-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Survey Engineering): BCSE 2010, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-survey2010-s5', 2, null, null, (select id from public.specialisations where code = 'survey-engineering'), null)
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
A water supply line is to be laid from a reservoir site near benchmark BM A (reduced level, RL, 2300.000 m) to a distribution tank near benchmark BM B (RL 2302.777 m). You ran a line of differential levelling from BM A to BM B (total length 1.2 km) with an automatic level, and booked the following staff readings (m), in order:
BM A: backsight 1.425
P1: intermediate sight 2.105
P2 (change point): foresight 0.865, backsight 2.310
P3: intermediate sight 1.540
P4 (change point): foresight 0.775, backsight 1.950
P5: intermediate sight 2.640
BM B: foresight 1.280
The specification allows a closing error of ±12√K mm, where K is the length of the levelling line in km. The horizontal distance from P2 to P4 is 180 m, and the proposed formation (pipe trench bed) level at P3 is 2300.800 m.

1. Reduce the levels of all points by the rise and fall method and apply the arithmetic checks. (10 marks)', 'Rise or fall = previous reading - next reading (on the same set-up):
BM A to P1: 1.425 - 2.105 = -0.680 (fall) -> RL P1 = 2300.000 - 0.680 = 2299.320
P1 to P2: 2.105 - 0.865 = +1.240 (rise) -> RL P2 = 2300.560
P2 to P3: 2.310 - 1.540 = +0.770 (rise) -> RL P3 = 2301.330
P3 to P4: 1.540 - 0.775 = +0.765 (rise) -> RL P4 = 2302.095
P4 to P5: 1.950 - 2.640 = -0.690 (fall) -> RL P5 = 2301.405
P5 to BM B: 2.640 - 1.280 = +1.360 (rise) -> RL BM B (observed) = 2302.765
Arithmetic checks: ΣBS = 1.425 + 2.310 + 1.950 = 5.685; ΣFS = 0.865 + 0.775 + 1.280 = 2.920; ΣBS - ΣFS = 2.765.
ΣRise = 1.240 + 0.770 + 0.765 + 1.360 = 4.135; ΣFall = 0.680 + 0.690 = 1.370; ΣRise - ΣFall = 2.765.
Last RL - first RL = 2302.765 - 2300.000 = 2.765. All three agree, so the reductions are arithmetically correct.', null, '[{"point": "Rises/ falls: P1 fall 0.680; P2 rise 1.240; P3 rise 0.770; P4 rise 0.765; P5 fall 0.690; BM B rise 1.360 (4)", "marks": 4}, {"point": "Reduced levels: P1 2299.320, P2 2300.560, P3 2301.330, P4 2302.095, P5 2301.405, BM B 2302.765 (4)", "marks": 4}, {"point": "Checks: ΣBS - ΣFS = 5.685 - 2.920 = 2.765 = ΣRise - ΣFall = 4.135 - 1.370 = last RL - first RL = 2302.765 - 2300.000 (2)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'survey-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Survey Engineering): BCSE 2010, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-survey2010-case3', 1, null, null, (select id from public.specialisations where code = 'survey-engineering'), null)
  returning id
)
insert into me_q select 'C3Q1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C3Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C3Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C3Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE III
A water supply line is to be laid from a reservoir site near benchmark BM A (reduced level, RL, 2300.000 m) to a distribution tank near benchmark BM B (RL 2302.777 m). You ran a line of differential levelling from BM A to BM B (total length 1.2 km) with an automatic level, and booked the following staff readings (m), in order:
BM A: backsight 1.425
P1: intermediate sight 2.105
P2 (change point): foresight 0.865, backsight 2.310
P3: intermediate sight 1.540
P4 (change point): foresight 0.775, backsight 1.950
P5: intermediate sight 2.640
BM B: foresight 1.280
The specification allows a closing error of ±12√K mm, where K is the length of the levelling line in km. The horizontal distance from P2 to P4 is 180 m, and the proposed formation (pipe trench bed) level at P3 is 2300.800 m.

2. Compute the closing error of the levelling and state whether it is within the allowable limit. (4 marks)', 'Closing error = observed RL of BM B - known RL = 2302.765 - 2302.777 = -0.012 m (12 mm too low). Allowable error = ±12√K mm = ±12√1.2 = ±13.1 mm. Since 12 mm < 13.1 mm, the levelling is acceptable and the error can be distributed.', null, '[{"point": "Closing error = observed RL of BM B - known RL = 2302.765 - 2302.777 = -0.012 m (2)", "marks": 2}, {"point": "Allowable = ±12√1.2 = ±13.1 mm; 12 mm < 13.1 mm, so acceptable (2)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'survey-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 4,
    432, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Survey Engineering): BCSE 2010, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-survey2010-case3', 2, null, null, (select id from public.specialisations where code = 'survey-engineering'), null)
  returning id
)
insert into me_q select 'C3Q2', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 2.5, 1 from me_q where key = 'C3Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C3Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C3Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE III
A water supply line is to be laid from a reservoir site near benchmark BM A (reduced level, RL, 2300.000 m) to a distribution tank near benchmark BM B (RL 2302.777 m). You ran a line of differential levelling from BM A to BM B (total length 1.2 km) with an automatic level, and booked the following staff readings (m), in order:
BM A: backsight 1.425
P1: intermediate sight 2.105
P2 (change point): foresight 0.865, backsight 2.310
P3: intermediate sight 1.540
P4 (change point): foresight 0.775, backsight 1.950
P5: intermediate sight 2.640
BM B: foresight 1.280
The specification allows a closing error of ±12√K mm, where K is the length of the levelling line in km. The horizontal distance from P2 to P4 is 180 m, and the proposed formation (pipe trench bed) level at P3 is 2300.800 m.

3. Distribute the closing error and give the adjusted reduced levels of P1 to P5 and BM B. (6 marks)', 'Total correction = +0.012 m. There are three instrument set-ups (BM A-P2, P2-P4, P4-BM B), so the correction is +0.004 m per set-up, applied cumulatively. (Distributing in proportion to distance from BM A is also acceptable when distances are known.)
Set-up 1: P1 2299.320 + 0.004 = 2299.324; P2 2300.560 + 0.004 = 2300.564
Set-up 2: P3 2301.330 + 0.008 = 2301.338; P4 2302.095 + 0.008 = 2302.103
Set-up 3: P5 2301.405 + 0.012 = 2301.417; BM B 2302.765 + 0.012 = 2302.777 (= known RL, check).', null, '[{"point": "Correction +0.012 m distributed equally over the 3 instrument set-ups: +0.004 m per set-up, cumulative (+0.004 for P1, P2; +0.008 for P3, P4; +0.012 for P5, BM B) - or in proportion to distance (2)", "marks": 2}, {"point": "Adjusted RLs: P1 2299.324, P2 2300.564, P3 2301.338, P4 2302.103, P5 2301.417, BM B 2302.777 (4)", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'survey-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 6,
    648, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Survey Engineering): BCSE 2010, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-survey2010-case3', 3, null, null, (select id from public.specialisations where code = 'survey-engineering'), null)
  returning id
)
insert into me_q select 'C3Q3', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.5, 1 from me_q where key = 'C3Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.5, 2 from me_q where key = 'C3Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C3Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE III
A water supply line is to be laid from a reservoir site near benchmark BM A (reduced level, RL, 2300.000 m) to a distribution tank near benchmark BM B (RL 2302.777 m). You ran a line of differential levelling from BM A to BM B (total length 1.2 km) with an automatic level, and booked the following staff readings (m), in order:
BM A: backsight 1.425
P1: intermediate sight 2.105
P2 (change point): foresight 0.865, backsight 2.310
P3: intermediate sight 1.540
P4 (change point): foresight 0.775, backsight 1.950
P5: intermediate sight 2.640
BM B: foresight 1.280
The specification allows a closing error of ±12√K mm, where K is the length of the levelling line in km. The horizontal distance from P2 to P4 is 180 m, and the proposed formation (pipe trench bed) level at P3 is 2300.800 m.

4. Using the adjusted levels, find the average gradient of the ground between P2 and P4, and the depth of cut or fill needed at P3 to reach the proposed formation level. (5 marks)', 'Difference in level from P2 to P4 = 2302.103 - 2300.564 = 1.539 m (rising towards P4).
Average gradient = 1.539/180 = 0.00855, i.e. about 1 in 117 (0.86%) rising from P2 to P4.
At P3 the adjusted ground level is 2301.338 m and the formation level is 2300.800 m, so the ground is higher: depth of cut = 2301.338 - 2300.800 = 0.538 m.', null, '[{"point": "Difference in level P2 to P4 = 2302.103 - 2300.564 = 1.539 m (rise) (1)", "marks": 1}, {"point": "Gradient = 1.539/180 = 0.00855 = 1 in 117 rising (0.86%) (2)", "marks": 2}, {"point": "At P3: ground 2301.338 - formation 2300.800 = 0.538 m of cut (2)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'survey-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Survey Engineering): BCSE 2010, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-survey2010-case3', 4, null, null, (select id from public.specialisations where code = 'survey-engineering'), null)
  returning id
)
insert into me_q select 'C3Q4', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C3Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C3Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C3Q4';
commit;
