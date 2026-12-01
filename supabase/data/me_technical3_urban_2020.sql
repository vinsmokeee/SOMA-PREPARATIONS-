-- ME Paper III (Technical, Urban Planning): BCSE 2020, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'urban-planning', 'Urban Planning' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'urban-planning') is null then raise exception 'unknown specialisation urban-planning'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '________________________ is the main reason why the nomadic existence of mankind opted to settle for village life which later gave birth to towns/cities.', null, 'Farming produced a food surplus, so people could settle permanently, store food and support non-farmers (crafts, trade, rulers) - the base of the first towns.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Urban Planning", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'M1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Spiritual calling', false, 1), ('B', 'Sustainable development', false, 2), ('C', 'Military Might', false, 3), ('D', 'Agricultural surplus', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which one of the following planning model emphasizes that the role of the planner is not just to serve the interest of the general public but also to actively represent the interest of the least fortunate or the oppressed section of the society?', null, 'Advocacy planning (Paul Davidoff, 1965): planners openly represent the interests of the poor and powerless groups.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Urban Planning", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'M5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Transactive planning', false, 1), ('B', 'Sustainable planning', false, 2), ('C', 'Participatory planning', false, 3), ('D', 'Advocacy planning', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Gentrification process normally results in', null, 'Gentrification raises property and land values, usually comes with new amenities (parks, cycle lanes, cafes) and displaces lower-income residents.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Urban Planning", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'increase of property & land value.', false, 1), ('B', 'All of the above.', true, 2), ('C', 'displacement of lower income residents.', false, 3), ('D', 'better parks and cycling lanes.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '‘Letchworth & Welwyn’ are product of the', null, 'Letchworth (1903) and Welwyn (1920) were the two garden cities built on Ebenezer Howard''s ideas.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Urban Planning", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'M7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Broadacre City', false, 1), ('B', 'Radiant City', false, 2), ('C', 'City Beautiful movement', false, 3), ('D', 'Garden City movement', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'City Beautiful movement is associated with', null, 'Daniel Burnham led the City Beautiful movement (1893 Chicago fair, 1909 Plan of Chicago).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Urban Planning", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'M9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Daniel Burnham', true, 1), ('B', 'Le Corbusier', false, 2), ('C', 'Ebenezer Howard', false, 3), ('D', 'Frank Lloyd Wright', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The ethical theory that focuses on judging the moral worth by the end result: ‘since the urban plan benefited the residents, the process leading to plan finalization/implementation is immaterial.’ is', null, 'Consequentialism judges an action only by its results (outcomes), not by the process or duties involved.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Urban Planning", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'M10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Consequentialism', true, 1), ('B', 'Kantianism', false, 2), ('C', 'Deontology', false, 3), ('D', 'Social justice theory', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '‘Megatechnics & Biotechnics’ are words associated with', null, 'Lewis Mumford contrasted ''megatechnics'' (large, power-centred technology) with ''biotechnics'' (life-centred technology).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Urban Planning", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'M11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M11' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Frank Gehry', false, 1), ('B', 'Jane Jacobs', false, 2), ('C', 'Lewis Mumford', true, 3), ('D', 'Patrick Geddes', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The AuthaGraph world map projection, which keeps the relative sizes of land and sea areas, was developed by', null, 'Japanese architect Hajime Narukawa created the AuthaGraph projection (1999).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Urban Planning", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'M13', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M13' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Hajime Narukawa', true, 1), ('B', 'Arthur Robinson', false, 2), ('C', 'John Paul Goode', false, 3), ('D', 'Gerardus Mercator', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which one of the following is NOT an element of the ‘Topographic Map’?', null, 'Topographic maps show relief (contours), rivers, forests and buildings; legal parcel boundaries belong on cadastral maps.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Urban Planning", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'M14', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M14' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Contour lines', false, 1), ('B', 'Parcel boundary', true, 2), ('C', 'River & forest', false, 3), ('D', 'Buildings', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is the coverage of a two storied residential building measuring 10m x 10.12m on a 10 decimal plot?', null, 'Coverage = footprint / plot area. 10 x 10.12 = 101.2 m²; 10 decimals = 10 x 40.47 = 404.7 m²; 101.2 / 404.7 = 25%. The number of storeys does not change coverage.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Urban Planning", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'M16', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M16' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '50%', false, 1), ('B', '45%', false, 2), ('C', '25%', true, 3), ('D', '35%', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The figure below illustrates the _______________________ of planning.', null, 'The figure shows the rural-to-urban transect: zones T1 (natural) to T6 (urban core), used in form-based codes.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Urban Planning", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'urban-planning'), '/papers/me/tech3-urban-2020-transect.png')
  returning id
)
insert into me_q select 'M17', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M17' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'compact city development', false, 1), ('B', 'transit oriented development', false, 2), ('C', 'transect model', true, 3), ('D', 'multiple nuclei model', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which factor is mostly attributed to the growth of urban population in Bhutan?', null, 'Urban growth in Bhutan comes mainly from internal (rural-to-urban) in-migration, not from international immigration.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Urban Planning", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'M22', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M22' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'In-migration', true, 1), ('B', 'High birth rate', false, 2), ('C', 'Immigration', false, 3), ('D', 'Low death rate', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M22';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which is NOT the principle of Intelligent Urbanism propagated by Christopher Benninger?', null, 'Benninger''s ten principles of Intelligent Urbanism include human scale, balanced movement and institutional integrity; ''let it be'' is not one of them.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Urban Planning", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'M30', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M30' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Balanced movement', false, 1), ('B', 'Institutional integrity', false, 2), ('C', 'Human scale', false, 3), ('D', 'Let it be', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M30';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on zoning and precincts.

a) Define Zoning & Precinct. (2 marks)', 'a) Zoning is the legal division of a town or city into zones, each with its own permitted and prohibited land uses and building controls (height, coverage, floor area ratio, setbacks), so that incompatible uses are separated and growth follows the plan. A precinct is a smaller, clearly defined area within a town that has a distinct character or function - for example a core commercial area, a residential neighbourhood, an institutional area or a heritage area - and has its own detailed development and design rules. Precinct-based planning (as in the Thimphu Structure Plan) gives more detailed control than broad zoning.', null, '[{"point": "Zoning: dividing a town into zones by law, each with permitted land uses and building controls (height, coverage, FAR, setbacks) to separate incompatible uses (1); Precinct: a smaller, defined area with a distinct character or function (e.g. core, residential, institutional, heritage) that has its own detailed development and design rules (1)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Urban Planning", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-urban2020-s1', 1, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'S1a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'S1a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S1a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on zoning and precincts.

b) Which land use system would you adopt for regulating development around Jigme Dorji Wangchuck National Referral Hospital (JDWNRH)? Justify your choice with related development control regulation (DCR) to achieve the desired urban form, density and safety. (3 marks)', 'b) I would adopt a precinct (or special overlay zone) approach: an institutional/ health precinct for the hospital and its campus, surrounded by a buffer precinct where only compatible, low-impact uses are allowed - pharmacies, clinics, guest houses for patients'' attendants, small shops and staff housing - while noisy, polluting or hazardous uses (workshops, bars, fuel depots, heavy traffic generators) are kept out. Related development control regulations: limits on height, coverage and floor area ratio to keep moderate density, light and air and protect the hospital''s setting; setbacks and building lines to keep space for road widening; wide access roads, a clear ambulance and emergency route, drop-off areas and adequate parking so traffic does not block the hospital; open spaces and green buffers for patients; strict fire safety, earthquake-resistant design and access for persons with disabilities; and controls on signboards and noise. This gives an orderly urban form, a suitable density and a safe, calm environment around the country''s main referral hospital.', null, '[{"point": "A reasoned choice: e.g. an institutional/ health precinct (or special/ overlay zone) around the hospital with a controlled mixed-use buffer for compatible support uses (pharmacies, guest houses, shops) and no polluting or noisy uses (1); DCRs to justify: height and coverage/ FAR limits for moderate density and light and air, setbacks and building lines, wide access roads and emergency/ ambulance routes kept clear, parking and drop-off, open space, fire safety and earthquake-safe construction, noise and design controls (2)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Urban Planning", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-urban2020-s1', 2, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'S1b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'S1b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S1b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on land pooling.

a) Define land pooling and guided land development. (2 marks)', 'a) Land pooling (land readjustment) is a technique in which the owners of many irregular parcels in an area pool their land; the whole area is re-planned with roads, drains, utilities and open spaces; each owner contributes a share of land for these and gets back a smaller but regular, serviced plot, usually in or near the original location, that is worth more than before. Guided land development is a technique in which the authority plans and lays out (and often builds) the main roads and trunk infrastructure in advance on privately owned land, with owners giving the land needed for the roads, so that private development follows a planned layout without full re-plotting of the area.', null, '[{"point": "Land pooling: owners in an area pool their parcels; the area is re-planned with roads, services and open space, each owner contributes a share of land and gets back a smaller, regular, serviced plot (1); Guided land development: the authority lays out and builds (or guides) the main roads and trunk services in advance on privately owned land, with owners giving land for roads, so private development follows a planned pattern without full re-plotting (1)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Urban Planning", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-urban2020-s2', 1, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'S2a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'S2a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S2a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S2a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S2a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on land pooling.

b) What is meant by ''Betterment Charges''? (1 mark)', 'b) Betterment charges are levies collected from landowners to recover part of the increase in land value (the ''betterment'') that results from public investment or planning decisions - for example a new road, water supply or rezoning - so that the public shares in the value it created.', null, '[{"point": "A levy on landowners to recover part of the increase in land value (betterment) caused by public works or planning decisions such as new roads, services or rezoning", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Urban Planning", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-urban2020-s2', 2, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'S2b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'S2b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S2b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on land pooling.

c) State two reasons why land pooling is a better land acquisition model than the earlier state acquisition of private land to carry out urban development works. (2 marks)', 'c) (1) Owners keep land in the same area and share in the increased value, so the method is fairer and causes fewer disputes and displacement than compulsory acquisition. (2) Government needs little or no cash for compensation, because land for roads, services and public use comes from owners'' contributions, so development is cheaper and faster. Also: owners take part in the planning, so the scheme is more acceptable, and every plot gets regular shape, access and services.', null, '[{"point": "Any two (1 each): owners keep land in the same place and share in the higher value (fair, fewer disputes); little or no cash compensation needed, so cheaper for government; land for roads/ services/ public use obtained by contribution; owners participate, so faster and more acceptable; regular plots with access and services for all", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Urban Planning", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-urban2020-s2', 3, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'S2c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'S2c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S2c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S2c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S2c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on safe streets.

a) What is meant by ''eyes on the street''? (1 mark)', 'a) ''Eyes on the street'' is Jane Jacobs'' term (The Death and Life of Great American Cities, 1961) for natural surveillance: when residents, shopkeepers and passers-by can see and use the street, their informal watching discourages crime and makes the street feel safe.', null, '[{"point": "Jane Jacobs'' idea of natural surveillance: people in buildings and on the street (residents, shopkeepers, passers-by) watching the street, which deters crime and makes people feel safe", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Urban Planning", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-urban2020-s3', 1, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'S3a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'S3a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S3a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on safe streets.

b) Mention four physical design elements and explain how each could improve the security of the urban streetscape. (4 marks)', 'b) (1) Buildings that face the street with windows, balconies and entrances, instead of blank walls, allow people inside to watch the street. (2) Active, mixed-use ground floors - shops, cafes, offices with homes above - keep people on the street at different times of day and night. (3) Good, even street lighting removes dark spots so people can see and be seen at night. (4) Clear sight lines - low walls and fences, trimmed trees and hedges, no hidden corners or blind underpasses - leave no places for offenders to hide. Others: clear boundaries between public and private space so residents feel ownership; pleasant footpaths, seating and small plazas that attract people; good maintenance (fixing broken lights, removing graffiti and litter) that shows the space is cared for; and CCTV and emergency call points at key locations.', null, '[{"point": "Any four, each with how it helps (1 each): windows, balconies and doors facing the street (natural surveillance); active ground floors/ mixed use (shops, cafes) keeping people around day and night; good street lighting; clear sight lines, low fences and trimmed planting (no hiding places); well-defined public/ private space (territoriality); well-used footpaths, seating, plazas; maintenance of the space (no broken windows/ graffiti); CCTV at key points", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Urban Planning", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-urban2020-s3', 2, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'S3b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'S3b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 2.5, 1 from me_q where key = 'S3b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S3b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S3b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Why are walkable neighbourhoods important? Give five reasons. (5 marks)', 'Walkable neighbourhoods are important because: (1) Health - walking as part of daily life gives regular physical activity and reduces obesity, heart disease and diabetes, and cleaner air helps everyone. (2) Environment - fewer short car trips mean lower fuel use, greenhouse gas emissions, air pollution and noise (and, for Bhutan, fewer fuel imports). (3) Economy - local shops and services get more customers, households spend less on cars and fuel, and towns spend less land and money on roads and parking. (4) Social life and safety - people meet on the street, community ties grow, and more ''eyes on the street'' make places safer. (5) Equity and access - children, the elderly, people with disabilities and people without cars can reach schools, shops, health centres and transport on their own. They also reduce traffic congestion and road accidents and make efficient use of scarce land through compact, mixed-use development.', null, '[{"point": "Any five, briefly explained (1 each): health (daily physical activity, less obesity and disease); environment (less car use, lower emissions and air pollution, less fuel import); economy (local shops and businesses gain, cheaper for households, less money on roads/ parking); social life (people meet, community ties, eyes on the street and safety); equity and access (children, elderly, people without cars or with disabilities reach services); less congestion and road accidents; efficient use of land (compact, mixed use)", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Urban Planning", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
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
  values ('ME', 'passage', 'CASE I: Paro Valley Plan
Paro is one of the most picturesque and historic valleys of Bhutan. The lush paddy fields with elegant traditional structures, religious sites and the presence of the airport make it the most sought-after tourist destination. Due to its relatively flat terrain and the proximity to the nation''s capital, there is tremendous potential and pressure for growth. However, there are mixed feelings on the growth of urban centres similar to that of the capital city. Therefore, it is very crucial and timely for an appropriate planning intervention to be adopted so as to meet the current demand without compromising the future of the valley. Your role as the planner is to come up with an appropriate planning model to safeguard the wider national interest without overtly impacting the immediate needs of the local community. The proposal must include but not be limited to the following components.

a) Analysis: (i) study of the existing situation; (ii) identification of issues; (iii) opportunities and constraints. (15 marks)', '(i) Existing situation: Paro lies in a broad, relatively flat valley along the Pa Chhu, with terraced paddy fields and traditional farmhouses that give the valley its character. Paro town is the main urban centre, with smaller settlements spread along the river and the roads up and down the valley. The valley holds major heritage and sacred sites - Rinpung Dzong, Ta Dzong (National Museum), Kyichu Lhakhang, Taktsang and Drukgyel Dzong - and the country''s international airport, whose runway, approach paths and noise areas shape where and how high one can build. The economy rests on farming, tourism (hotels, guides, crafts) and services, and the valley is about an hour''s drive from Thimphu, so growth pressure is strong.
(ii) Issues: paddy fields being converted to houses and hotels; scattered and ribbon development along roads that is costly to service and spoils the landscape; rising, speculative land prices; loss of traditional architecture and open views; crowding around sacred and heritage sites; buildings rising under the airport approach and in noise areas; development on the flood plain of the Pa Chhu; traffic and parking problems at tourist sites; limited water supply, sewage and waste systems; and the conflict between landowners'' wish to build and the national interest in keeping Paro''s heritage, food production and airport safe.
(iii) Opportunities: a world-famous scenic and cultural landscape; high-value tourism and the airport gateway role; relatively flat land that suits compact, walkable nodes; productive farmland (red rice, vegetables, fruit) and potential for agri- and heritage tourism; and nearness to Thimphu, which can share services. Constraints: limited flat land that farming, the airport and urban growth all compete for; airport safety and noise limits on height and use; flood-prone land along the river; heritage protection needs; private land ownership and owners'' expectations; earthquake risk; and the cost of roads and utilities.', null, '[{"point": "(i) Existing situation: broad, relatively flat Pa Chhu valley; paddy fields (prime farmland) and traditional farmhouses; Paro town and scattered settlements along the river and roads; Rinpung Dzong, Kyichu Lhakhang, Taktsang and other sacred sites; international airport and its flight paths; tourism, hotels, farming; road link to Thimphu; population and land use trends", "marks": 5}, {"point": "(ii) Issues: conversion of paddy fields to buildings, ribbon/ scattered development along roads, speculative land prices, loss of traditional character and views, pressure on sacred and heritage sites, building controls needed under airport flight paths and noise areas, flood risk near the river, traffic and parking at tourist spots, water, sewage and waste, unplanned hotels, local needs vs national interest", "marks": 5}, {"point": "(iii) Opportunities: scenic and cultural landscape, high-value tourism, airport and gateway role, flat land suited to compact nodes, agriculture (red rice, vegetables), heritage and agri-tourism, proximity to Thimphu; constraints: limited flat land shared by farming/ airport/ growth, airport safety and noise limits, flood plain, heritage protection, land ownership and expectations of owners, seismic risk, infrastructure costs", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Urban Planning", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-urban2020-case1', 1, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I: Paro Valley Plan
Paro is one of the most picturesque and historic valleys of Bhutan. The lush paddy fields with elegant traditional structures, religious sites and the presence of the airport make it the most sought-after tourist destination. Due to its relatively flat terrain and the proximity to the nation''s capital, there is tremendous potential and pressure for growth. However, there are mixed feelings on the growth of urban centres similar to that of the capital city. Therefore, it is very crucial and timely for an appropriate planning intervention to be adopted so as to meet the current demand without compromising the future of the valley. Your role as the planner is to come up with an appropriate planning model to safeguard the wider national interest without overtly impacting the immediate needs of the local community. The proposal must include but not be limited to the following components.

b) Goal setting: (i) visioning or theme; (ii) planning principles to be adopted. (10 marks)', '(i) Vision, prepared with residents, the Dzongkhag, the airport authority, tourism and heritage agencies: "Paro - a living heritage valley of green fields, sacred sites and compact, liveable towns that welcome the world." The theme is ''grow without losing the valley'': growth is accepted but guided into the right places.
(ii) Planning principles: protect prime agricultural land and the open landscape with clear urban growth boundaries; concentrate growth in compact, mixed-use, walkable nodes (Paro town and a few village nodes) instead of scattered building - a transect from natural and farm zones to the town centre; conserve heritage and sacred sites with buffer and view protection and require traditional architecture; respect airport safety and noise zones; keep development out of the flood plain and other hazard areas; balance the national interest with local needs by fair tools such as land pooling, transfer of development rights, incentives and support for farming income; promote high-value, low-impact tourism; provide infrastructure before or with growth; involve the community; and implement in phases.', null, '[{"point": "(i) A clear vision/ theme developed with the community, e.g. ''Paro - a living heritage valley: green fields, sacred sites and compact, liveable towns''", "marks": 3}, {"point": "(ii) Principles: protect prime farmland and the landscape (growth boundaries); compact, mixed-use nodes instead of sprawl; conserve heritage and sacred sites and traditional architecture; airport safety and noise zones respected; avoid hazard areas (flood plain); balance national interest and local livelihoods (land pooling, transfer of development rights, compensation/ incentives); sustainable tourism; adequate infrastructure; community participation; phased implementation", "marks": 7}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Urban Planning", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-urban2020-case1', 2, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I: Paro Valley Plan
Paro is one of the most picturesque and historic valleys of Bhutan. The lush paddy fields with elegant traditional structures, religious sites and the presence of the airport make it the most sought-after tourist destination. Due to its relatively flat terrain and the proximity to the nation''s capital, there is tremendous potential and pressure for growth. However, there are mixed feelings on the growth of urban centres similar to that of the capital city. Therefore, it is very crucial and timely for an appropriate planning intervention to be adopted so as to meet the current demand without compromising the future of the valley. Your role as the planner is to come up with an appropriate planning model to safeguard the wider national interest without overtly impacting the immediate needs of the local community. The proposal must include but not be limited to the following components.

c) Plan proposals: use sketches to illustrate your idea. (25 marks)', '(1) Valley land use plan and growth boundary: zone the valley into conservation (forests, sacred sites, river), agricultural (paddy and orchards), village, town and special zones (airport), with a firm urban growth boundary around Paro town and a few village nodes. Sketch: the valley map with the river, the airport, the town, the nodes and the protected fields.
(2) Protect the paddy fields: no conversion of prime farmland outside the nodes; support farmers through better irrigation, markets, red rice branding and agri-tourism (farmstays), so farming stays worthwhile; where owners lose building rights, use transfer of development rights or land swaps into the nodes.
(3) Compact nodes: plan Paro town''s expansion and the village nodes by land pooling, with mixed-use cores, local services, traditional-style buildings of limited height and walkable streets. Sketch: a transect from natural zone to town centre.
(4) Heritage and views: buffers and view corridors around Rinpung Dzong, Kyichu Lhakhang, Ta Dzong, Taktsang and Drukgyel Dzong; design, colour and height controls; and no large hotels in sensitive settings. Sketch: section showing the view to the Dzong kept open.
(5) Airport safeguarding: height limits under the approach and take-off paths and around the runway, and only noise-compatible uses (farms, warehouses, parks) in the noisiest areas. Sketch: section of the approach slope with building heights below it.
(6) Tourism management: hotel and tourism zones within the nodes, visitor centres, parking at the edge with shuttles to busy sites, trails and cultural circuits, and limits in fragile areas.
(7) River and environment: keep the Pa Chhu flood plain as a green, open corridor with paths; no building in flood-prone land; protect forests and springs.
(8) Infrastructure: water supply and sewage treatment for the nodes, solid waste management, improved roads, public transport between the airport, the town, the villages and Thimphu, and footpaths and cycle lanes.
Implementation: phasing, a valley development authority or coordination committee (Dzongkhag, municipality, airport, heritage and tourism agencies), regular consultation with the community, and monitoring of farmland loss, visitor numbers and service levels.', null, '[{"point": "Relevant proposals explained (about 4 marks each, at least five), e.g.: valley land use plan with urban growth boundary and zones (conservation, agriculture, village, town, special/ airport); agricultural land protection (no conversion of paddy, incentives, agri-tourism, transfer of development rights); compact nodes - Paro town expansion by land pooling, mixed use, satellite village nodes; heritage and view corridors with buffers and design/ height controls; airport safeguarding zones (height limits, noise-compatible uses); tourism management (hotel zones, visitor centres, parking and shuttles, trails); river and flood plain as green corridor; infrastructure (water, sewerage, waste, roads, public transport, walking/ cycling)", "marks": 20}, {"point": "Sketches: e.g. valley land use map with growth boundary and nodes, transect diagram, section showing heritage view corridor or airport height limits; plus phasing, institutions and community participation", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 25,
    2700, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Urban Planning", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-urban2020-case1', 3, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'C1Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C1Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 15.0, 1 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 6.0, 2 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 4.0, 3 from me_q where key = 'C1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II: Thimphu Thromde Plan
Thimphu Thromde is the largest urban centre in Bhutan and is also the nation''s capital. The city is not just a mere place to live, work and retire but the projection of the unique culture, tradition and the very image of Bhutan. In 2002, the Royal Government of Bhutan, with an aspiration to make it a ''dream city'' for all, initiated the Thimphu Structure Plan 2002-27. However, after almost two decades of developmental activities, the plan seems to have aggravated the imbalances of urban living. Today, we are all grappling with the after-effects of haphazard growth with starkly visible conflict with nature, shortage of affordable housing etc. Your role in 2021 is to revamp the whole planning model and recommend strategies to make Thimphu the 21st century capital city that we can all be proud of. The proposal must include but not be limited to the following components.

a) Analysis: (i) study of the existing situation; (ii) identification of issues; (iii) opportunities and constraints. (15 marks)', '(i) Existing situation: Thimphu is the capital and the largest urban centre, stretched along the narrow Wang Chhu valley with a dense core around Norzin Lam and neighbourhoods and urban villages spreading up the slopes and along the valley to the north and south. The Expressway and the river form its spine. The Thimphu Structure Plan 2002-27 guided growth through precincts, urban villages and land pooling and gave the city new roads and serviced plots, but the city grew faster than expected through migration, and much development has not followed the plan''s intentions.
(ii) Issues: haphazard growth with buildings on steep slopes, along streams and in former wetlands and forests (conflict with nature); a shortage of affordable housing and high rents for low- and middle-income families; traffic congestion, parking shortage and weak public transport; seasonal water shortages, flash floods and poor drainage, and solid waste problems; loss of open and public spaces and of the traditional character of the city; slow and partial implementation of plans, weak enforcement and fragmented responsibilities; and earthquake and landslide risk.
(iii) Opportunities: the review of the structure plan; the urban village framework and land pooling experience; some government land; a young, educated population; clean hydropower for electric transport; a linear valley form that suits a transit spine; strong cultural identity and the GNH philosophy; and digital planning tools. Constraints: steep terrain and very little buildable land, high land prices and private ownership, limited funds and technical capacity, seismic and flood risk, and continuing in-migration.', null, '[{"point": "(i) Existing situation: capital and largest city, long narrow Wang Chhu valley, core area and urban villages/ neighbourhoods on the slopes, Expressway and river as spine; Thimphu Structure Plan 2002-27 (precincts, urban villages, land pooling) and what was achieved; rapid migration and growth; land use, housing, services, transport", "marks": 5}, {"point": "(ii) Issues: haphazard growth beyond plan intentions; building on steep slopes, streams, wetlands and forests (conflict with nature); shortage of affordable housing, high rents; traffic congestion and parking, weak public transport; water shortage, drainage/ flooding, waste; loss of open/ public space and cultural character; slow plan implementation, weak enforcement, fragmented agencies; disaster risk", "marks": 5}, {"point": "(iii) Opportunities: plan review/ revision, existing urban village framework and land pooling experience, government land, young population, clean hydropower, valley form suited to transit, cultural identity and GNH, digital tools; constraints: steep terrain and little land, high land prices and private ownership, limited funds and capacity, seismic and flood risk, continuing migration", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Urban Planning", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-urban2020-case2', 1, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II: Thimphu Thromde Plan
Thimphu Thromde is the largest urban centre in Bhutan and is also the nation''s capital. The city is not just a mere place to live, work and retire but the projection of the unique culture, tradition and the very image of Bhutan. In 2002, the Royal Government of Bhutan, with an aspiration to make it a ''dream city'' for all, initiated the Thimphu Structure Plan 2002-27. However, after almost two decades of developmental activities, the plan seems to have aggravated the imbalances of urban living. Today, we are all grappling with the after-effects of haphazard growth with starkly visible conflict with nature, shortage of affordable housing etc. Your role in 2021 is to revamp the whole planning model and recommend strategies to make Thimphu the 21st century capital city that we can all be proud of. The proposal must include but not be limited to the following components.

b) Goal setting: (i) visioning or theme; (ii) planning principles to be adopted. (10 marks)', '(i) Vision, developed with residents, the Thromde, ministries and the private sector: "Thimphu - a green, affordable and proud capital that grows in harmony with nature and culture." The theme is ''a city in balance'': people, nature and culture together.
(ii) Planning principles: work with nature - protect steep slopes, streams, wetlands, forests and ridges as a blue-green network; compact, mixed-use growth concentrated around transit nodes instead of sprawl up the slopes; affordable and diverse housing for all income groups; public transport, walking and cycling first; resilient infrastructure (water, drainage, waste, energy) and disaster safety; Bhutanese architecture, heritage and public spaces as the image of the capital; balanced regional development so that growth is shared with other towns; participatory, transparent planning with simple, enforceable rules; and realistic phasing and financing.', null, '[{"point": "(i) A clear vision/ theme developed with citizens, e.g. ''Thimphu - a green, affordable and proud capital that grows in harmony with nature and culture''", "marks": 3}, {"point": "(ii) Principles: work with nature (protect slopes, streams, forests, ecological corridors); compact, mixed-use, transit-oriented growth; affordable housing for all; efficient public transport and walkability; resilient infrastructure and disaster safety; heritage and Bhutanese identity in urban design; balanced regional development to ease migration; participatory, transparent and enforceable planning; realistic phasing and financing", "marks": 7}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Urban Planning", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-urban2020-case2', 2, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II: Thimphu Thromde Plan
Thimphu Thromde is the largest urban centre in Bhutan and is also the nation''s capital. The city is not just a mere place to live, work and retire but the projection of the unique culture, tradition and the very image of Bhutan. In 2002, the Royal Government of Bhutan, with an aspiration to make it a ''dream city'' for all, initiated the Thimphu Structure Plan 2002-27. However, after almost two decades of developmental activities, the plan seems to have aggravated the imbalances of urban living. Today, we are all grappling with the after-effects of haphazard growth with starkly visible conflict with nature, shortage of affordable housing etc. Your role in 2021 is to revamp the whole planning model and recommend strategies to make Thimphu the 21st century capital city that we can all be proud of. The proposal must include but not be limited to the following components.

c) Plan proposals: use sketches to illustrate your idea. (25 marks)', '(1) Blue-green network: map and protect steep slopes, landslide areas, ridges, streams, wetlands and forests as no-build or low-impact zones; restore stream buffers and wetlands; link parks, riverside walks and trails into a continuous green network. Sketch: valley map showing the green fingers down the slopes and the river corridor.
(2) Compact, transit-oriented nodes: concentrate new homes, jobs and services in mixed-use nodes along the valley spine (e.g. the core, Babesa, Olakha, Changzamtog, Taba, Dechencholing) with higher density near transit stops, active ground floors and public squares, while low-density, green edges are kept on the slopes.
(3) Affordable housing: public rental housing and housing for low-income families on government land; a share of affordable units in large private developments; housing cooperatives; serviced plots from land pooling; and fair tenancy management. Locate it near transit and jobs.
(4) Mobility: an electric bus or bus rapid transit spine from Babesa to Dechencholing with feeder routes to the slopes; parking management and park-and-ride; continuous footpaths, safe crossings and cycle lanes. Sketch: a street section with a bus lane, cycle lane and wide footpath.
(5) Infrastructure and resilience: reliable water supply with storage and leak control; storm water drainage and sustainable drainage (rain gardens, permeable paving); sewerage and waste management with recycling; earthquake-safe building checks and early warning for floods and landslides.
(6) Urban design and identity: design codes that keep Bhutanese architecture and human scale, protected views to Tashichho Dzong and the ridges, quality public spaces, and heritage protection.
(7) Governance and finance: a revised, simplified plan with clear, enforced rules; GIS-based land and permit systems; regular public participation; land value capture (betterment charges, sale of reserve plots) to fund services; coordination of agencies; and balanced regional development to ease migration pressure on the capital.
Implementation: phased projects with priorities, budgets and responsible agencies, and indicators (housing affordability, green cover, travel time, service coverage) to monitor progress.', null, '[{"point": "Relevant strategies explained (about 4 marks each, at least five), e.g.: blue-green network (no-build zones on steep slopes, stream buffers, restored wetlands, parks and trails); compact transit-oriented nodes with mixed use and higher density near stations/ stops; affordable housing programme (public/ rental housing, inclusionary rules, land pooling plots, cooperatives, rent and tenancy management); mobility (bus rapid transit/ e-bus spine, parking management, footpaths, cycle lanes); infrastructure and resilience (water supply and storage, storm drainage, waste, earthquake-safe buildings, early warning); urban design and heritage (public squares, design codes, view corridors to dzong/ ridges); governance (plan review, enforcement, GIS, participation, finance - land value capture)", "marks": 20}, {"point": "Sketches: e.g. valley map with green network and transit nodes, street section with bus lane and footpaths, section showing no-build slope and stream buffer; plus phasing and monitoring notes", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 25,
    2700, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Urban Planning", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-urban2020-case2', 3, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 15.0, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 6.0, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 4.0, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The gridiron (grid) street plan of ancient Greek towns such as Miletus and Priene is usually credited to', null, 'Hippodamus of Miletus (5th century BC) is called the father of the grid plan.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Ptolemy', false, 1), ('B', 'Pericles', false, 2), ('C', 'Vitruvius', false, 3), ('D', 'Hippodamus', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Baron Haussmann''s renovation of Paris (1853-1870) is best known for', null, 'Haussmann rebuilt Paris with broad boulevards, squares, parks, water supply and sewers.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'a ring of green belt around the city', false, 1), ('B', 'the first garden city', false, 2), ('C', 'wide straight boulevards, parks and new sewers cut through the old medieval streets', true, 3), ('D', 'high-rise towers in open space', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'GPS (USA), GLONASS (Russia), Galileo (Europe) and BeiDou (China) are all examples of a', null, 'They are satellite systems that give position and time anywhere on Earth; together they are called GNSS.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'land use plan', false, 1), ('B', 'map projection', false, 2), ('C', 'Global Navigation Satellite System (GNSS)', true, 3), ('D', 'Geographic Information System (GIS)', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Long-term spatial plans are reviewed at fixed intervals mainly to', null, 'Regular review keeps the plan relevant as growth, needs and conditions change.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'N4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'remove all land use controls', false, 1), ('B', 'update them to changes in population, economy and conditions', true, 2), ('C', 'avoid public consultation', false, 3), ('D', 'allow any building anywhere', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A building line (setback) along a road is mainly kept so that', null, 'Setbacks protect future road space and give light, air, visibility and room for services.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'N5', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'buildings can encroach on the road', false, 1), ('B', 'space remains for road widening, utilities, safety and light', true, 2), ('C', 'the plot area becomes larger', false, 3), ('D', 'parking is allowed on the carriageway', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The ''high flood level'' used to fix river setbacks is', null, 'Setbacks are measured from the high flood level so buildings stay clear of floods.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'N6', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'the level of the river bed', false, 1), ('B', 'the normal winter water level', false, 2), ('C', 'the highest water level reached, or expected, in a flood of a chosen return period', true, 3), ('D', 'the height of the nearest bridge', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A country has 750,000 people and a land area of 38,000 km². Its population density is about', null, '750,000 / 38,000 = 19.7, about 20 persons per km².', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'N7', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '2,000 persons/km²', false, 1), ('B', '20 persons/km²', true, 2), ('C', '200 persons/km²', false, 3), ('D', '2 persons/km²', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A written tenancy (lease) agreement mainly', null, 'A lease records the agreed rent, period, deposits, repairs and notice, which helps avoid disputes.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'N8', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'fixes the market price of land', false, 1), ('B', 'transfers ownership of the house to the tenant', false, 2), ('C', 'sets out the rent, duration and the rights and duties of landlord and tenant', true, 3), ('D', 'is needed only for commercial buildings', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In a land pooling scheme, ''reserve plots'' are kept mainly so that the agency can', null, 'Reserve plots help finance roads and services and give land for future public facilities.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'N9', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'sell or lease them to recover infrastructure costs, or use them for public needs', true, 1), ('B', 'leave them empty forever', false, 2), ('C', 'return them to the forest department', false, 3), ('D', 'give them free to the largest landowner', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In an urban road hierarchy, roads that mainly give direct access to individual plots are', null, 'Local (access) roads carry low traffic to plots; arterials and highways carry through traffic.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'N10', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'local access roads', true, 1), ('B', 'arterial roads', false, 2), ('C', 'national highways', false, 3), ('D', 'expressways', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A 600 m² plot has a three-storey building with a footprint of 180 m² on each floor. Its ground coverage is', null, 'Coverage = footprint / plot = 180 / 600 = 30%; the number of floors affects FAR, not coverage.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'N11', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '60%', false, 1), ('B', '30%', true, 2), ('C', '10%', false, 3), ('D', '90%', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A building colour code for a town is a tool of', null, 'Colour codes control the look of buildings to keep a harmonious, traditional townscape.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'N12', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'land use zoning', false, 1), ('B', 'design (aesthetic) control', true, 2), ('C', 'traffic management', false, 3), ('D', 'population control', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'International accessibility guidelines commonly set the maximum gradient of a wheelchair ramp at about', null, 'A slope of 1:12 (one unit rise in 12 units of length) is the usual maximum for ramps used by wheelchair users.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'N13', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '1:12', true, 1), ('B', '1:8', false, 2), ('C', '1:4', false, 3), ('D', '1:6', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Land laws usually set a minimum plot size for subdivision mainly because very small plots', null, 'A minimum size keeps plots buildable with access, light and services and limits fragmentation.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'N14', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'cannot be shown on maps', false, 1), ('B', 'are always too expensive to register', false, 2), ('C', 'are needed only for farming', false, 3), ('D', 'cannot meet setbacks, access and services, which leads to poor development', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N14';
commit;
