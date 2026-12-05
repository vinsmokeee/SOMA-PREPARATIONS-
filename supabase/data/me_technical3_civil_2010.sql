-- ME Paper III (Technical, Civil Engineering): BCSE 2010, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'civil-engineering', 'Civil Engineering' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'civil-engineering') is null then raise exception 'unknown specialisation civil-engineering'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The bearing capacity of a water logged soil can be improved by', null, 'Draining a waterlogged soil lowers the pore water pressure and raises the effective stress, so its shear strength and bearing capacity increase.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Civil Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'M2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Grouting', false, 1), ('B', 'Compacting the soil', false, 2), ('C', 'Increasing the depth of the foundation', false, 3), ('D', 'Draining the soil', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Aspect ratio of building plan in seismic resistant design should be', null, 'IS 4326 and good seismic practice: a building plan should be simple and compact, with length not more than about three times the width.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Civil Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'M3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Less than two', false, 1), ('B', 'Greater than three', false, 2), ('C', 'Less than or equal to three', true, 3), ('D', 'Equal to one', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Bearing capacity of soil depends on', null, 'Bearing capacity depends on the soil and also on the size, shape and depth of the footing and on the type and nature of loading (inclination, eccentricity, rate).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Civil Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'M4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Size of the footing', false, 1), ('B', 'The nature of load', false, 2), ('C', 'All of the above', true, 3), ('D', 'Kind of load', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The longitudinal shearing stresses acting on the surface between the steel and concrete are called', null, 'Bond stress is the longitudinal shear stress along the surface between the reinforcing bar and the surrounding concrete.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Civil Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Bond stresses', true, 1), ('B', 'Compressive stresses', false, 2), ('C', 'Shear stresses', false, 3), ('D', 'Tensile stresses', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Steel is preferred as reinforcing materials in concrete because', null, 'Steel and concrete have almost the same coefficient of thermal expansion (about 12 x 10^-6 per degree C), so temperature changes do not break the bond between them.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Civil Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'M7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'It forms a good bond', false, 1), ('B', 'It is the cheapest and good in strength', false, 2), ('C', 'It is easily available', false, 3), ('D', 'The coefficient of thermal expansion of steel and concrete is almost same', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A reinforced concrete beam is designed for the limit states of collapse in flexure and shear, which of the following limit states of serviceability have to be checked', null, 'IS 456 requires checks of the serviceability limit states of deflection and cracking after design for collapse.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Civil Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'M8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Durability', false, 1), ('B', 'Deflection', false, 2), ('C', 'Cracking', false, 3), ('D', 'Deflection and cracking', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In a cantilever beam, tensile reinforcement is provided', null, 'A cantilever bends with hogging moment, so tension is at the top and the main reinforcement is placed near the top face.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Civil Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'M9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'On the bottom of the beam', false, 1), ('B', 'On the top and bottom of the beam', false, 2), ('C', 'On the top of the beam', true, 3), ('D', 'In the middle of the beam', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Bleeding in concrete can be reduced by using', null, 'Bleeding is reduced by a lower water content, finer sand (more fines), and fine inert or pozzolanic materials, all of which hold water in the mix.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Civil Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'M11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M11' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Lesser water', false, 1), ('B', 'Adding finely ground inert materials', false, 2), ('C', 'All of the above', true, 3), ('D', 'Finer sand', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Camber in road is provided for', null, 'Camber (cross slope) is provided mainly to drain rainwater quickly off the carriageway; superelevation counteracts centrifugal force.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Civil Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'M13', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M13' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Having proper sight distance', false, 1), ('B', 'Effective drainage', true, 2), ('C', 'All of the above', false, 3), ('D', 'Counteracting the centrifugal force', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Abrasion test is conducted to find', null, 'The Los Angeles abrasion test measures the hardness (resistance to wear) of aggregates; the impact test measures toughness.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Civil Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'M14', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M14' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Hardness of aggregates', true, 1), ('B', 'Toughness of aggregates', false, 2), ('C', 'Durability of aggregates', false, 3), ('D', 'Strength of aggregates', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'To transfer wheel load at expansion joints from one slab to the other', null, 'Dowel bars across expansion joints of concrete pavements transfer wheel load from one slab to the next while allowing movement; tie bars are used at longitudinal joints.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Civil Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'M15', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M15' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Hanger bars are used', false, 1), ('B', 'Dowel bars are used', true, 2), ('C', 'Bitumen fillers are used', false, 3), ('D', 'Tie bars are used', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In a hilly road like ours, minimum sight distance required is', null, 'On hill roads the minimum sight distance to be provided everywhere is the stopping sight distance; overtaking sight distance is seldom possible.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Civil Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'M16', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M16' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Stopping sight distance', true, 1), ('B', 'All of the above', false, 2), ('C', 'Braking distance', false, 3), ('D', 'Passing sight distance', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Disinfection of swimming pool water is usually done by', null, 'Swimming pool water is normally disinfected with chlorine (or chlorine compounds) because it leaves a residual that keeps disinfecting.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Civil Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'M18', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M18' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Chlorine', true, 1), ('B', 'Ultraviolet rays', false, 2), ('C', 'Ozone', false, 3), ('D', 'Alum', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The salinity of water can be reduced by', null, 'Dissolved salts pass through filters and are not removed by coagulation; reverse osmosis (a semi-permeable membrane under pressure) removes them.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Civil Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'M19', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M19' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Flocculation and sedimentation', false, 1), ('B', 'Filtration', false, 2), ('C', 'Reverse osmosis', true, 3), ('D', 'All of the above', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The waste water from the bathrooms, kitchen, etc. is called', null, 'Sullage is waste water from bathrooms, kitchens and washing, without human excreta; sewage includes excreta.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Civil Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'M20', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M20' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Garbage', false, 1), ('B', 'Sewage', false, 2), ('C', 'Refuse', false, 3), ('D', 'Sullage', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M20';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Scale on which three dimensions can be measured is known as', null, 'A diagonal scale reads three units (e.g. metres, decimetres and centimetres) - three successive dimensions.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Civil Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'M21', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M21' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Chord scale', false, 1), ('B', 'Diagonal scale', true, 2), ('C', 'Plain scale', false, 3), ('D', 'Vernier scale', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Principle of surveying followed to prevent accumulation of errors is', null, 'Working from the whole to the part - establishing a main framework first - localises errors and prevents their accumulation.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Civil Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'M22', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M22' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'All of the above', false, 1), ('B', 'To work from part to whole', false, 2), ('C', 'To work from whole to the part', true, 3), ('D', 'To work from part to part', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M22';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The two or three point problems are methods of', null, 'In plane tabling, the two-point and three-point problems are used to orient the table and locate its position by resection.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Civil Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'M23', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M23' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Traversing', false, 1), ('B', 'Resection', false, 2), ('C', 'Orientation', false, 3), ('D', '(a) and (b)', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M23';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is an activity', null, 'An activity is a task that consumes time and resources (excavation for foundation); ''concrete cured'' and ''wall plastered'' describe events (completion states).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Civil Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'M25', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M25' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Concrete cured', false, 1), ('B', 'Excavation for foundation', true, 2), ('C', 'Wall plastered', false, 3), ('D', 'All of the above', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M25';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The most serious type of water loss from a canal is', null, 'Percolation (seepage) into the ground through the bed and sides is the largest canal loss; evaporation is small.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Civil Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'M26', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M26' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Evaporation', false, 1), ('B', 'Percolation', true, 2), ('C', 'Absorption', false, 3), ('D', 'All of the above', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M26';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A ball of mass 10 kilogram is dropped from a height of 10 meter on to the cantilever beam. The energy is totally converted into kinetic energy. The velocity of the ball at the instant of hitting the cantilever beam is (Take g = 9.8 m/s2)', null, 'v = sqrt(2gh) = sqrt(2 x 9.8 x 10) = 14.0 m/s.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Civil Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'M27', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M27' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '15 m/s', false, 1), ('B', 'None of the above', false, 2), ('C', '14.5 m/s', false, 3), ('D', '14 m/s', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M27';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'If Ec and Es are the modulus of elasticity of concrete and steel respectively, then the modular ratio can be calculated by', null, 'Modular ratio m = Es/Ec (in working stress design m = 280/(3 x sigma_cbc)).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Civil Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'M29', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M29' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Es/Ec', true, 1), ('B', '4Es/Ec', false, 2), ('C', '4Ec/Es', false, 3), ('D', 'Ec/Es', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M29';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Although the compressive strength of concrete cube tested in the laboratory is 26 MPa, yet the strength used for the structural design is much less than the above because of', null, 'Design uses the characteristic strength (statistical variation), allows for the difference between small cubes and the structure (size effect) and divides by the partial safety factor (1.5) for concrete.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Civil Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'M30', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M30' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'All of the above', true, 1), ('B', 'Size effect', false, 2), ('C', 'Partial safety factor for the material', false, 3), ('D', 'Statistical variation of strength of concrete cube', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M30';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A reinforced concrete column of length 3.2 m has a square cross-section of 400 mm x 400 mm, as shown in the figure. A steel bar of 25 mm diameter is embedded at each corner. The column is to withstand an axial load of 2500 kN. Assuming strain compatibility between the steel and concrete (no slip), what are the stresses in the steel and concrete when the load is first applied? Determine the axial shortening of the column. Assume the elastic modulus of steel and concrete as 200,000 MPa and 30,000 MPa respectively.', 'Areas: steel As = 4 x (pi/4) x 25^2 = 1963.5 mm2; gross area = 400 x 400 = 160,000 mm2; concrete Ac = 160,000 - 1963.5 = 158,036.5 mm2.
Modular ratio m = Es/Ec = 200,000/30,000 = 6.667.
Strain compatibility (no slip): strain in steel = strain in concrete, so sigma_s/Es = sigma_c/Ec, i.e. sigma_s = m x sigma_c.
Equilibrium: P = sigma_c Ac + sigma_s As = sigma_c (Ac + m As) = sigma_c (158,036.5 + 6.667 x 1963.5) = sigma_c x 171,126 mm2.
sigma_c = 2,500,000 N / 171,126 mm2 = 14.6 MPa (compressive).
sigma_s = 6.667 x 14.61 = 97.4 MPa (compressive).
Strain = 14.61/30,000 = 4.87 x 10^-4.
Axial shortening = strain x L = 4.87 x 10^-4 x 3200 mm = 1.56 mm.', null, '[{"point": "Areas: As = 4 x (pi/4) x 25^2 = 1963.5 mm2; Ac = 160,000 - 1963.5 = 158,036.5 mm2; modular ratio m = 200,000/30,000 = 6.67", "marks": 1}, {"point": "Compatibility: strain equal, so sigma_s = m x sigma_c; equilibrium P = sigma_c (Ac + m As) = sigma_c x 171,126 mm2", "marks": 1}, {"point": "sigma_c = 2,500,000/171,126 = 14.6 MPa (compression)", "marks": 1}, {"point": "sigma_s = 6.67 x 14.6 = 97.4 MPa (compression)", "marks": 1}, {"point": "Shortening = sigma_c L / Ec = 14.61 x 3200/30,000 = 1.56 mm (same from steel: 97.4 x 3200/200,000)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Civil Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), '/papers/me/tech3-civil-2010-column.png')
  returning id
)
insert into me_q select 'S1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'S1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A heavy concrete bridge girder is being lifted by two cables suspended from a steel I-beam such that the vertical separation z between the two is 6 m, as shown in the figure. If the concrete girder is rotated 90 degrees relative to the steel beam, what now is the vertical separation z between the concrete girder and the steel beam?', 'Before rotation the two cables hang vertically, so each cable is 6 m long. The cables are attached to the steel beam and to the girder at points 5 m apart, i.e. 2.5 m on either side of the centre (as drawn).
When the girder is rotated through 90 degrees in plan about the vertical axis through the centre, each cable now runs from a point on the beam (x = 2.5 m, y = 0) to a point on the girder (x = 0, y = 2.5 m).
Horizontal projection of each cable = sqrt(2.5^2 + 2.5^2) = 2.5 x sqrt(2) = 3.54 m.
The cable length is unchanged (6 m), so the vertical separation is
z = sqrt(6^2 - 3.54^2) = sqrt(36 - 12.5) = sqrt(23.5) = 4.85 m.
The girder therefore rises by about 6 - 4.85 = 1.15 m (and the cables now pull inward, twisting the girder back unless it is held).', null, '[{"point": "Cable length = 6 m (vertical cables, attachment points 5 m apart on both beam and girder, i.e. 2.5 m from the centre)", "marks": 1}, {"point": "After 90 degree rotation in plan, each cable runs from a beam point (2.5, 0) to a girder point (0, 2.5): horizontal projection = sqrt(2.5^2 + 2.5^2) = 3.54 m", "marks": 2}, {"point": "z = sqrt(6^2 - 3.54^2) = sqrt(36 - 12.5) = sqrt(23.5) = 4.85 m (girder rises by about 1.15 m)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Assumes the cable points on the beam and on the girder are both 5 m apart, as drawn."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Civil Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), '/papers/me/tech3-civil-2010-girder.png')
  returning id
)
insert into me_q select 'S2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'S2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Water flows in a 1 m wide open channel which has a horizontal bed except for a short section where it rises by 0.5 m over a distance of 10 m and then falls again over a distance of 10 m. The flow in the channel is 10 m3/s and the depth is 3.33 m. Calculate the depth and velocity at the crest of the bed rise. Sketch the profile of the water surface along the channel.', 'Discharge per unit width q = 10 m3/s per 1 m = 10 m2/s.
Upstream: V1 = q/y1 = 10/3.33 = 3.00 m/s; velocity head = 3.00^2/(2 x 9.81) = 0.459 m; specific energy E1 = 3.33 + 0.459 = 3.79 m.
Froude number Fr1 = 3.00/sqrt(9.81 x 3.33) = 0.53 < 1: subcritical flow.
Critical depth yc = (q^2/g)^(1/3) = (100/9.81)^(1/3) = 2.17 m; minimum specific energy Emin = 1.5 x 2.17 = 3.25 m.
At the crest (neglecting losses): E2 = E1 - dz = 3.79 - 0.50 = 3.29 m. Since E2 > Emin the hump does not choke the flow and the upstream depth is not affected.
Depth at the crest from y + q^2/(2g y^2) = 3.29, i.e. y + 5.097/y^2 = 3.29, on the subcritical branch (y > 2.17 m): y = 2.42 m (check: 2.42 + 5.097/5.85 = 2.42 + 0.87 = 3.29).
Velocity at the crest V2 = 10/2.42 = 4.14 m/s.
Water surface profile: because the flow is subcritical, the water surface drops over the hump. Above the datum, the surface at the crest is 0.5 + 2.42 = 2.92 m, compared with 3.33 m upstream - a dip of about 0.41 m. The surface falls gradually over the 10 m rise, is lowest at the crest, and rises again over the 10 m fall back to 3.33 m downstream (sketch: horizontal bed, trapezoidal hump, water surface with a smooth depression above it).', null, '[{"point": "Upstream: q = 10 m3/s/m, V1 = 10/3.33 = 3.00 m/s, E1 = 3.33 + 3.00^2/(2 x 9.81) = 3.79 m; Fr1 = 0.53 (subcritical)", "marks": 1}, {"point": "Critical depth yc = (q^2/g)^(1/3) = 2.17 m, Emin = 1.5 yc = 3.25 m; E at crest = 3.79 - 0.5 = 3.29 m > Emin, so no choking", "marks": 1}, {"point": "Solve y + q^2/(2g y^2) = 3.29 on the subcritical branch: y2 = 2.42 m", "marks": 1.5}, {"point": "V2 = 10/2.42 = 4.14 m/s", "marks": 0.5}, {"point": "Sketch: subcritical flow - water surface dips over the hump (surface level 0.5 + 2.42 = 2.92 m, about 0.41 m below upstream level) and recovers to 3.33 m downstream", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Civil Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'S3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'S3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'In a deep deposit of clay the water table lies 3 m below the soil surface. Assuming that the soil remains fully saturated above the water table, and that the saturated unit weight of the soil is 16.5 kN/m3, what is the effective stress at depths of 2 m, 3 m and 5 m below the surface? What is the pore pressure (suction) developed at the ground surface due to the presence of the water table at 3 m depth?', 'Total stress sigma = gamma_sat x z (soil saturated throughout). Pore pressure u = gamma_w (z - 3): positive below the water table and negative (suction, held by capillarity) above it. Effective stress sigma'' = sigma - u. Take gamma_w = 9.81 kN/m3.
At 2 m: sigma = 16.5 x 2 = 33.0 kPa; u = 9.81 x (2 - 3) = -9.81 kPa; sigma'' = 33.0 - (-9.81) = 42.8 kPa.
At 3 m (water table): sigma = 16.5 x 3 = 49.5 kPa; u = 0; sigma'' = 49.5 kPa.
At 5 m: sigma = 16.5 x 5 = 82.5 kPa; u = 9.81 x 2 = 19.6 kPa; sigma'' = 82.5 - 19.6 = 62.9 kPa.
At the ground surface: u = 9.81 x (0 - 3) = -29.4 kPa, i.e. a suction of about 29.4 kPa (with gamma_w = 10 kN/m3: -30 kPa). The suction increases the effective stress above the water table.', null, '[{"point": "Method: sigma = gamma_sat z; u = gamma_w (z - 3) (negative above the water table - capillary suction); sigma'' = sigma - u", "marks": 1}, {"point": "z = 2 m: sigma = 33.0 kPa, u = -9.81 kPa, sigma'' = 42.8 kPa", "marks": 1}, {"point": "z = 3 m: sigma = 49.5 kPa, u = 0, sigma'' = 49.5 kPa", "marks": 1}, {"point": "z = 5 m: sigma = 82.5 kPa, u = +19.6 kPa, sigma'' = 62.9 kPa", "marks": 1}, {"point": "Surface: u = -3 x 9.81 = -29.4 kPa (suction of about 29.4 kPa); (gamma_w = 10 gives 43.0, 49.5, 62.5 kPa and -30 kPa - also accepted)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Civil Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'S4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'S4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I (Question 1)
A four-storeyed residential building was designed incorporating all seismic resistant features and in accordance with the latest design codes. The design was carried out assuming a flat ground surface, and the columns were designed as short columns. However, during construction it was found that the land profile is not flat as assumed in the initial design but slopes. Some of the footings needed to be placed at different levels, and in doing so some of the columns became slender. Moreover, the septic tank design and drawings for the building were not included in the initial design. The owner of the building has asked about the possible impact on the structure of the change in land profile and has asked for the additional design.

1. How do you determine short and long columns? (2 marks)', 'By the slenderness ratio: the effective length (from the unsupported length and end restraint, IS 456 Table 28) divided by the least lateral dimension. Under IS 456, a column is short when both lex/D and ley/b are less than 12, and long (slender) when either ratio is 12 or more. Slender columns must be designed for additional moments due to buckling (IS 456 cl. 39.7).', null, '[{"point": "Slenderness ratio = effective length / least lateral dimension (lex/D, ley/b); IS 456: short if both ratios < 12, long (slender) if either is 12 or more", "marks": 1.5}, {"point": "Effective length from end conditions (IS 456 Table 28); slender columns need additional moments", "marks": 0.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Septic tank answer assumes 80% of supply as sewage, 24-hour detention and yearly desludging; other reasonable code-based assumptions earn full marks."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Civil Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-civil2010-case1', 1, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I (Question 1)
A four-storeyed residential building was designed incorporating all seismic resistant features and in accordance with the latest design codes. The design was carried out assuming a flat ground surface, and the columns were designed as short columns. However, during construction it was found that the land profile is not flat as assumed in the initial design but slopes. Some of the footings needed to be placed at different levels, and in doing so some of the columns became slender. Moreover, the septic tank design and drawings for the building were not included in the initial design. The owner of the building has asked about the possible impact on the structure of the change in land profile and has asked for the additional design.

2. What is the possible mode of failure of long columns other than material failure? (3 marks)', 'Long columns fail mainly by buckling - elastic instability. Under axial load they deflect sideways and the deflection creates additional bending moments (P-delta effect), so they fail at a load well below the crushing strength of the material. The critical (Euler) load is Pcr = pi^2 EI / le^2, so the longer the effective length, the lower the buckling load. In RC, the failure is by combined compression and the extra bending from lateral deflection.', null, '[{"point": "Buckling (elastic instability) - lateral deflection under axial load at a load lower than the crushing load", "marks": 2}, {"point": "Explanation: Euler critical load Pcr = pi^2 EI / le^2; P-delta (additional moment) effect; failure by combined bending and compression", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Septic tank answer assumes 80% of supply as sewage, 24-hour detention and yearly desludging; other reasonable code-based assumptions earn full marks."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Civil Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-civil2010-case1', 2, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I (Question 1)
A four-storeyed residential building was designed incorporating all seismic resistant features and in accordance with the latest design codes. The design was carried out assuming a flat ground surface, and the columns were designed as short columns. However, during construction it was found that the land profile is not flat as assumed in the initial design but slopes. Some of the footings needed to be placed at different levels, and in doing so some of the columns became slender. Moreover, the septic tank design and drawings for the building were not included in the initial design. The owner of the building has asked about the possible impact on the structure of the change in land profile and has asked for the additional design.

3. As a civil engineer, what solution would you propose at site to avoid slender columns? (3 marks)', '1. Provide tie (plinth) beams connecting the columns at the level of the upper footings and, where the columns are tall, intermediate tie beams, so that the unsupported (effective) length is reduced and the columns become short again.
2. Alternatively increase the column cross-section so that le/D is below 12, or step the foundations and use retaining walls and compacted fill to bring the footings up to a common level where possible.
3. If none of these is possible, redesign the affected columns as slender columns with additional moments, and check the frame for the short-column effect on sloping ground (uneven stiffness under earthquake loads).', null, '[{"point": "Reduce effective length: provide plinth/ tie beams at the level of the higher footings (stepped tie beams), bracing between columns", "marks": 1.5}, {"point": "Or increase column size; or lower the higher footings/ step the foundation, retaining walls and fill; or redesign as slender columns with additional moments; check with designer", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Septic tank answer assumes 80% of supply as sewage, 24-hour detention and yearly desludging; other reasonable code-based assumptions earn full marks."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Civil Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-civil2010-case1', 3, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'C1Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C1Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I (Question 1)
A four-storeyed residential building was designed incorporating all seismic resistant features and in accordance with the latest design codes. The design was carried out assuming a flat ground surface, and the columns were designed as short columns. However, during construction it was found that the land profile is not flat as assumed in the initial design but slopes. Some of the footings needed to be placed at different levels, and in doing so some of the columns became slender. Moreover, the septic tank design and drawings for the building were not included in the initial design. The owner of the building has asked about the possible impact on the structure of the change in land profile and has asked for the additional design.

4. For footings placed at different levels, how do you determine whether or not the upper-level footing will impose additional load on the lower-level footing? (3 marks)', 'Draw a line from the lower edge of the upper footing spreading downward at the angle of load dispersion (commonly 45 degrees, or 2 vertical : 1 horizontal, and not steeper than the angle of repose of the soil). If the lower footing falls inside this zone - within the pressure bulb of the upper footing - it receives additional stress. Good practice (IS 1904) is to keep the clear horizontal distance between the footings at least equal to the difference in their founding levels. If this cannot be achieved, calculate the stress increase on the lower footing (2:1 method or Boussinesq) and design it for the extra load, or deepen the upper footing or build a retaining wall between them.', null, '[{"point": "Draw the line of load spread from the base edge of the upper footing (e.g. 45 degrees, 2V:1H or the angle of repose/ internal friction); if the lower footing lies inside this zone (pressure bulb) it carries extra load", "marks": 1.5}, {"point": "Rule: clear horizontal distance between footings at least equal to the difference in levels (or as per IS 1904); otherwise compute the stress increase (2:1 method or Boussinesq) and design for it, or provide a retaining wall/ step", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Septic tank answer assumes 80% of supply as sewage, 24-hour detention and yearly desludging; other reasonable code-based assumptions earn full marks."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Civil Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-civil2010-case1', 4, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'C1Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C1Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C1Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I (Question 1)
A four-storeyed residential building was designed incorporating all seismic resistant features and in accordance with the latest design codes. The design was carried out assuming a flat ground surface, and the columns were designed as short columns. However, during construction it was found that the land profile is not flat as assumed in the initial design but slopes. Some of the footings needed to be placed at different levels, and in doing so some of the columns became slender. Moreover, the septic tank design and drawings for the building were not included in the initial design. The owner of the building has asked about the possible impact on the structure of the change in land profile and has asked for the additional design.

5. Suppose an edge column falls next to the property line. How would you provide the footing for the column? Sketch the plan view as well as the elevation of the footing. (3 marks)', 'The footing cannot project beyond the property line, so a concentric footing is not possible. I would provide a strap (cantilever) footing: an eccentric footing under the edge column, flush with the property line, connected by a rigid strap beam to the footing of the nearest interior column. The strap beam carries the moment from the eccentricity and keeps the soil pressure under both footings uniform. If the columns are close, a combined rectangular or trapezoidal footing under both columns is an alternative.
Sketch: plan showing the property line, the edge footing (longer along the boundary), the interior footing and the strap beam between them; elevation showing both columns, both footings and the strap beam above the soil (not bearing on it).', null, '[{"point": "Strap (cantilever) footing: eccentric footing at the edge column connected by a rigid strap beam to the footing of the adjacent interior column; or a combined (rectangular/ trapezoidal) footing with the interior column", "marks": 2}, {"point": "Sketches: plan - two footings and strap beam, property line; elevation - strap beam not bearing on soil, footings, columns", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Septic tank answer assumes 80% of supply as sewage, 24-hour detention and yearly desludging; other reasonable code-based assumptions earn full marks."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Civil Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-civil2010-case1', 5, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'C1Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C1Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C1Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I (Question 1)
A four-storeyed residential building was designed incorporating all seismic resistant features and in accordance with the latest design codes. The design was carried out assuming a flat ground surface, and the columns were designed as short columns. However, during construction it was found that the land profile is not flat as assumed in the initial design but slopes. Some of the footings needed to be placed at different levels, and in doing so some of the columns became slender. Moreover, the septic tank design and drawings for the building were not included in the initial design. The owner of the building has asked about the possible impact on the structure of the change in land profile and has asked for the additional design.

6. What is the most likely mode of failure of the above footing? (3 marks)', 'Because the load acts eccentrically on the edge footing, the most likely failure is rotation (tilting) of the footing with excessive pressure and settlement at the property-line edge, i.e. differential settlement and bearing failure at that edge, which tilts the column. In a strap footing this is prevented only if the strap beam is stiff and strong enough, so the other likely failure is bending or shear failure of the strap beam (or uplift/ reduced pressure under the interior footing if the loads are not balanced).', null, '[{"point": "Eccentric edge footing: rotation/ tilting and differential settlement from non-uniform soil pressure (high pressure at the property-line edge), overturning of the column", "marks": 1.5}, {"point": "In a strap footing: flexural/ shear failure of the strap beam or uplift of the interior footing if not designed; bearing failure at the loaded edge", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Septic tank answer assumes 80% of supply as sewage, 24-hour detention and yearly desludging; other reasonable code-based assumptions earn full marks."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Civil Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-civil2010-case1', 6, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'C1Q6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C1Q6' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'C1Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C1Q6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I (Question 1)
A four-storeyed residential building was designed incorporating all seismic resistant features and in accordance with the latest design codes. The design was carried out assuming a flat ground surface, and the columns were designed as short columns. However, during construction it was found that the land profile is not flat as assumed in the initial design but slopes. Some of the footings needed to be placed at different levels, and in doing so some of the columns became slender. Moreover, the septic tank design and drawings for the building were not included in the initial design. The owner of the building has asked about the possible impact on the structure of the change in land profile and has asked for the additional design.

7. Design a square isolated footing to carry a serviceable axial load of 1000 kN, a moment about the z-axis Mz = 100 kNm and a moment about the x-axis Mx = 110 kNm. The load factor for ultimate strength is 1.5. The column is 450 mm x 450 mm square. The safe bearing capacity of the soil is 150 kN/m2. The base of the footing is 1500 mm below ground level. Unit weight of soil = 18 kN/m3. Use fck = 20 MPa and fy = 415 MPa. Shear strength of concrete in punching tau_c = 0.25 sqrt(fck). Design shear strength of concrete (100As/bd : tau_c in MPa): 0.15 : 0.28; 0.25 : 0.36; 0.50 : 0.48; 0.75 : 0.56; 1.00 : 0.62; 1.25 : 0.67; 1.50 : 0.72; 1.75 : 0.75; 2.00 : 0.79; 2.25 : 0.81; 2.50 : 0.82. (20 marks)', '1. Size of footing (service loads): weight of footing and soil above it about 1.5 m x 18 kN/m3 = 27 kN/m2.
q_max = P/B^2 + 27 + 6Mz/B^3 + 6Mx/B^3 <= 150 kN/m2, i.e. 1000/B^2 + 1260/B^3 <= 123.
B = 3.3 m: 91.8 + 35.1 = 126.9 > 123 (not OK); B = 3.4 m: 86.5 + 32.1 = 118.6 <= 123 (OK).
Adopt a 3.4 m x 3.4 m footing: q_max = 145.6 kN/m2 < 150; q_min = 86.5 + 27 - 32.1 = 81.4 kN/m2 > 0 (no tension).
2. Factored net upward pressure: Pu = 1.5 x 1000 = 1500 kN; Muz = 150 kNm; Mux = 165 kNm.
qu = 1500/11.56 +/- 6 x (150 + 165)/3.4^3 = 129.8 +/- 48.1 = 177.8 (max) and 81.7 (min) kN/m2. Use qu = 177.8 kN/m2 over the footing (conservative).
3. Bending at the face of the column: cantilever = (3.4 - 0.45)/2 = 1.475 m.
Mu = 177.8 x 1.475^2 / 2 = 193.5 kNm per metre width.
Depth for bending: d = sqrt(193.5 x 10^6 / (0.138 x 20 x 1000)) = 265 mm. Shear will govern, so try overall depth D = 600 mm, effective depth d = 540 mm (cover 50 mm, 16 mm bars).
4. Punching (two-way) shear at d/2 from the column face: perimeter side = 450 + 540 = 990 mm.
Vu = 177.8 x (3.4^2 - 0.99^2) = 177.8 x 10.58 = 1882 kN.
Resistance = 0.25 x sqrt(20) x 4 x 990 x 540 = 1.118 x 2,138,400 = 2391 kN > 1882 kN - OK.
5. Reinforcement: Mu/bd^2 = 193.5 x 10^6 / (1000 x 540^2) = 0.66 N/mm2.
pt = 100 x (fck/2fy)[1 - sqrt(1 - 4.6 Mu/(fck b d^2))] = 0.19%; Ast = 0.0019 x 1000 x 540 = 1034 mm2/m (> minimum 0.12% x 1000 x 600 = 720 mm2/m).
Provide 16 mm bars at 180 mm c/c both ways (1117 mm2/m; pt = 0.21%), i.e. 19 bars each way across 3.4 m.
6. One-way shear at d from the column face: distance = 1.475 - 0.54 = 0.935 m.
Vu = 177.8 x 3.4 x 0.935 = 565 kN; tau_v = 565,000/(3400 x 540) = 0.31 N/mm2.
For pt = 0.21%, tau_c = 0.28 + (0.21 - 0.15)/(0.25 - 0.15) x (0.36 - 0.28) = 0.33 N/mm2 > 0.31 - OK.
7. Development length: Ld = 0.87 x 415 x 16 / (4 x 1.92) = 752 mm < available 1475 - 50 = 1425 mm - OK.
8. Bearing at the column base is adequate (footing area much larger than column area). Result: 3.4 m x 3.4 m x 600 mm footing at 1.5 m depth, M20, 16 mm @ 180 c/c both ways at the bottom, 50 mm clear cover (sketch plan and section with bars).', null, '[{"point": "Size: footing + soil weight about 1.5 x 18 = 27 kN/m2; q_max = P/B^2 + 27 + 6(Mz + Mx)/B^3 <= 150 gives B = 3.4 m (q_max = 145.6, q_min = 81.4 kPa > 0)", "marks": 5}, {"point": "Factored net pressure: Pu = 1500 kN, Muz = 150, Mux = 165 kNm; qu_max = 1500/11.56 + 6 x 315/39.3 = 177.8 kPa (used conservatively); cantilever 1.475 m; Mu = 177.8 x 1.475^2/2 = 193.5 kNm/m", "marks": 4}, {"point": "Depth: bending d >= sqrt(193.5e6/(0.138 x 20 x 1000)) = 265 mm; shear governs - adopt D = 600 mm, d = 540 mm; punching at d/2: Vu = 177.8 x (11.56 - 0.99^2) = 1882 kN < 0.25 sqrt20 x 4 x 990 x 540 = 2391 kN OK", "marks": 4}, {"point": "Steel: pt = 0.19% - Ast = 1034 mm2/m (> 0.12% min); provide 16 mm @ 180 c/c both ways (1117 mm2/m, pt 0.21%)", "marks": 3}, {"point": "One-way shear at d from face: Vu = 177.8 x 3.4 x 0.935 = 565 kN, tau_v = 0.31 MPa < tau_c = 0.33 MPa (pt 0.21%) OK; development length 47 phi = 752 mm < 1425 mm available; sketch", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Septic tank answer assumes 80% of supply as sewage, 24-hour detention and yearly desludging; other reasonable code-based assumptions earn full marks."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Civil Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-civil2010-case1', 7, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'C1Q7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C1Q7' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 12.0, 1 from me_q where key = 'C1Q7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.0, 2 from me_q where key = 'C1Q7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.0, 3 from me_q where key = 'C1Q7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I (Question 1)
A four-storeyed residential building was designed incorporating all seismic resistant features and in accordance with the latest design codes. The design was carried out assuming a flat ground surface, and the columns were designed as short columns. However, during construction it was found that the land profile is not flat as assumed in the initial design but slopes. Some of the footings needed to be placed at different levels, and in doing so some of the columns became slender. Moreover, the septic tank design and drawings for the building were not included in the initial design. The owner of the building has asked about the possible impact on the structure of the change in land profile and has asked for the additional design.

8. List the modes of failure of the footing slab. (3 marks)', '1. Flexural failure - bending of the slab as a cantilever about the face of the column.
2. One-way (beam) shear failure on a section at distance d from the column face.
3. Two-way (punching) shear failure on a perimeter at d/2 around the column.
4. Bond (anchorage) failure of the bars if the development length is not enough, and bearing failure of the concrete at the column-footing junction.
(Soil failures - bearing capacity failure and excessive settlement - concern the foundation rather than the slab itself.)', null, '[{"point": "Flexure (bending) failure at the face of the column", "marks": 0.75}, {"point": "One-way (beam) shear at d from the column face", "marks": 0.75}, {"point": "Two-way (punching) shear at d/2 from the column face", "marks": 0.75}, {"point": "Bond/ anchorage (development length) failure; bearing failure at the column-footing interface", "marks": 0.75}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Septic tank answer assumes 80% of supply as sewage, 24-hour detention and yearly desludging; other reasonable code-based assumptions earn full marks."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Civil Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-civil2010-case1', 8, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'C1Q8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C1Q8' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'C1Q8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C1Q8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I (Question 1)
A four-storeyed residential building was designed incorporating all seismic resistant features and in accordance with the latest design codes. The design was carried out assuming a flat ground surface, and the columns were designed as short columns. However, during construction it was found that the land profile is not flat as assumed in the initial design but slopes. Some of the footings needed to be placed at different levels, and in doing so some of the columns became slender. Moreover, the septic tank design and drawings for the building were not included in the initial design. The owner of the building has asked about the possible impact on the structure of the change in land profile and has asked for the additional design.

9. Design a septic tank for a population of 150 persons. The rate of water supply is 135 litres/person/day. Also sketch the septic tank you have designed. (10 marks)', 'Data: 150 persons, water supply 135 L/person/day.
1. Sewage flow: assume 80% of the supply reaches the tank: Q = 0.8 x 135 x 150 = 16,200 L/day = 16.2 m3/day.
2. Liquid (settling) capacity: detention time 24 hours: 16.2 m3.
3. Sludge and scum storage: rate about 30 L/person/year; desludging once a year: 0.03 x 150 x 1 = 4.5 m3.
4. Total capacity = 16.2 + 4.5 = 20.7 m3.
5. Dimensions: take liquid depth 1.5 m: plan area = 20.7/1.5 = 13.8 m2; with length about three times width: B = sqrt(13.8/3) = 2.15 m, L = 6.4 m - adopt 6.5 m x 2.15 m, liquid depth 1.5 m, freeboard 0.3 m, total internal depth 1.8 m.
6. Details: two compartments - first 2/3 of the length (about 4.3 m), second 1/3 (about 2.2 m) - separated by a partition wall with openings at mid-depth; inlet and outlet through T-pipes (100-150 mm), the outlet invert about 50-75 mm below the inlet; ventilating pipe about 2 m above the roof; manholes in the cover slab over each compartment; RCC or masonry walls with waterproof plaster and a sloping floor towards the inlet. Effluent goes to a soak pit or dispersion trench at least about 18 m away from any water source.
Sketch: plan (two compartments, inlet, outlet, manholes, dimensions 6.5 m x 2.15 m) and longitudinal section (liquid depth 1.5 m, freeboard 0.3 m, scum and sludge zones, tees, baffle wall, vent pipe).', null, '[{"point": "Sewage flow: 80% of supply = 0.8 x 135 x 150 = 16,200 L/day = 16.2 m3/day; detention 24 h gives 16.2 m3", "marks": 3}, {"point": "Sludge storage: about 30 L/person/year x 150 x 1 year = 4.5 m3 (desludging interval stated); total capacity about 20.7 m3", "marks": 3}, {"point": "Dimensions: liquid depth about 1.5 m, area 13.8 m2, L:B about 3:1 - 6.5 m x 2.15 m x 1.5 m + 0.3 m freeboard = 1.8 m total; two compartments (2/3 and 1/3); inlet and outlet tees, vent pipe, manholes, soak pit/ dispersion trench", "marks": 2}, {"point": "Sketch: plan and section showing compartments, baffle/ partition wall, inlet and outlet levels (outlet about 50-75 mm below inlet), scum and sludge zones, vent, cover slabs, dimensions", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Septic tank answer assumes 80% of supply as sewage, 24-hour detention and yearly desludging; other reasonable code-based assumptions earn full marks."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Civil Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-civil2010-case1', 9, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'C1Q9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C1Q9' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q9';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q9';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II (Question 2)
Since the early 1980s the Government of Bhutan has undertaken several major hydropower projects, notably at Chukha, Basochu, Kurichu and Tala. At present (2010), the Punatsangchhu hydropower project is underway, and many such projects will be initiated in due course to meet the target of supplying over 10,000 megawatts of power by 2020. As a civil engineer you are involved in one of the hydropower projects in the near future, and you have been asked to provide a comprehensive technical report on the establishment of such a project at one particular location in Bhutan. As part of your report you are required to answer the following.

1. What sorts of assessments would you need to undertake at the proposed project site before the commencement of the project? (3 marks)', 'Before starting, the following assessments are needed: (1) topographic surveys of the dam, tunnel and powerhouse areas; (2) hydrological studies - river flow records, design flood, sediment load and GLOF risk; (3) geological and geotechnical investigations - surface mapping, drill holes, rock mass quality, faults and shear zones, seismic hazard; (4) environmental and social impact assessment (EIA) with clearance from the National Environment Commission, impact on fish, forests, communities and sacred sites, land acquisition; (5) technical and economic feasibility - pre-feasibility report, detailed project report, cost, power market and transmission; (6) availability of construction materials, access roads and power.', null, '[{"point": "Technical: topographic survey; hydrological (flow records, design flood, sediment); geological and geotechnical investigations (drilling, seismic, rock quality, faults); seismic hazard; GLOF risk", "marks": 1.5}, {"point": "Environmental and social impact assessment (EIA/ SIA, clearance from NEC), land acquisition and resettlement; economic/ financial feasibility (PFR, DPR); access, construction materials, power evacuation", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Case II printed 38 marks; re-marked to 50. Numerical answers assume full uplift (no drains) and include the small tailwater forces."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Civil Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-civil2010-case2', 1, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II (Question 2)
Since the early 1980s the Government of Bhutan has undertaken several major hydropower projects, notably at Chukha, Basochu, Kurichu and Tala. At present (2010), the Punatsangchhu hydropower project is underway, and many such projects will be initiated in due course to meet the target of supplying over 10,000 megawatts of power by 2020. As a civil engineer you are involved in one of the hydropower projects in the near future, and you have been asked to provide a comprehensive technical report on the establishment of such a project at one particular location in Bhutan. As part of your report you are required to answer the following.

2. List three major construction activities of a hydropower project. (3 marks)', 'Major construction activities: (1) river diversion through a diversion tunnel with upstream and downstream cofferdams, followed by construction of the concrete dam (or barrage) and spillway with intake and desilting chambers; (2) excavation and lining of the headrace tunnel, surge shaft and pressure shafts/ penstocks; (3) excavation of the underground powerhouse and transformer caverns and the tailrace tunnel, followed by installation of the turbines, generators and switchyard. (Infrastructure such as access roads, bridges, colonies and transmission lines is also built.)', null, '[{"point": "Any three, 1 each: river diversion (diversion tunnel and cofferdams); construction of the dam/ barrage and spillway; desilting arrangements; headrace tunnel and surge shaft; pressure shafts/ penstocks; underground powerhouse and transformer cavern; tailrace tunnel; installation of turbines/ generators; access roads and switchyard/ transmission lines", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Case II printed 38 marks; re-marked to 50. Numerical answers assume full uplift (no drains) and include the small tailwater forces."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Civil Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-civil2010-case2', 2, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II (Question 2)
Since the early 1980s the Government of Bhutan has undertaken several major hydropower projects, notably at Chukha, Basochu, Kurichu and Tala. At present (2010), the Punatsangchhu hydropower project is underway, and many such projects will be initiated in due course to meet the target of supplying over 10,000 megawatts of power by 2020. As a civil engineer you are involved in one of the hydropower projects in the near future, and you have been asked to provide a comprehensive technical report on the establishment of such a project at one particular location in Bhutan. As part of your report you are required to answer the following.

3. Sketch a few possible types of dam that you might propose. (3 marks)', 'Possible types (sketch cross-sections): (1) concrete gravity dam - triangular section with vertical upstream face, resists water pressure by its weight (e.g. Tala, Punatsangchhu); (2) concrete arch dam - curved in plan, suited to narrow gorges with strong abutments; (3) earth or rockfill embankment dam - trapezoidal section with an impervious clay core or concrete face, suited to wide valleys and weaker foundations; (4) barrage/ diversion weir with radial gates for run-of-river schemes (e.g. Chukha diversion). Buttress dams are another option.', null, '[{"point": "Sketches (cross-sections) of at least three types, 1 each: concrete gravity dam; arch dam (plan curved in a narrow rocky gorge); buttress dam; earth/ rockfill embankment dam with clay core; barrage/ diversion weir with gates (run-of-river, e.g. Tala, Chukha)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Case II printed 38 marks; re-marked to 50. Numerical answers assume full uplift (no drains) and include the small tailwater forces."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Civil Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-civil2010-case2', 3, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II (Question 2)
Since the early 1980s the Government of Bhutan has undertaken several major hydropower projects, notably at Chukha, Basochu, Kurichu and Tala. At present (2010), the Punatsangchhu hydropower project is underway, and many such projects will be initiated in due course to meet the target of supplying over 10,000 megawatts of power by 2020. As a civil engineer you are involved in one of the hydropower projects in the near future, and you have been asked to provide a comprehensive technical report on the establishment of such a project at one particular location in Bhutan. As part of your report you are required to answer the following.

4. Apart from the dam, other major structures of hydropower projects are in most cases constructed beneath the surface of the earth. What could be the possible reasons? (3 marks)', 'Reasons: (1) Bhutan''s valleys are steep and narrow, with little flat land for large surface structures, and headrace tunnels can cut across river bends to gain a large head over a short distance; (2) underground structures are protected from landslides, rockfall, floods and GLOFs, snow and avalanches, and are less affected by earthquake shaking and by sabotage; (3) they need less land acquisition and forest clearing and have little visual impact, which protects the environment; (4) competent rock provides natural support and stable temperature for equipment.', null, '[{"point": "Topography: steep, narrow valleys - no space for surface powerhouses/ penstocks; tunnels shorten the water route and gain head across river bends", "marks": 1}, {"point": "Safety: protection from landslides, rockfall, floods/ GLOFs, earthquakes (underground structures shake less), avalanches, sabotage", "marks": 1}, {"point": "Environment and economy: less land acquisition and forest clearing, less visual impact, sound rock gives support, stable year-round conditions", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Case II printed 38 marks; re-marked to 50. Numerical answers assume full uplift (no drains) and include the small tailwater forces."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Civil Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-civil2010-case2', 4, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'C2Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C2Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C2Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II (Question 2)
Since the early 1980s the Government of Bhutan has undertaken several major hydropower projects, notably at Chukha, Basochu, Kurichu and Tala. At present (2010), the Punatsangchhu hydropower project is underway, and many such projects will be initiated in due course to meet the target of supplying over 10,000 megawatts of power by 2020. As a civil engineer you are involved in one of the hydropower projects in the near future, and you have been asked to provide a comprehensive technical report on the establishment of such a project at one particular location in Bhutan. As part of your report you are required to answer the following.

5. How can the construction of a dam be achieved right in the middle of a fast-flowing river? (3 marks)', 'By diverting the river. First a diversion tunnel (or open channel) is excavated through one abutment during the lean season. Then an upstream cofferdam is built to push the river into the tunnel, and a downstream cofferdam prevents backflow; the area between them is pumped dry. The foundation is excavated and the dam is built in the dry. In wide rivers, staged diversion is used: one part of the riverbed is enclosed and built while the river flows through the other part, then flow passes through openings left in the completed part. When the dam is complete, the diversion tunnel is plugged with concrete and the reservoir is filled.', null, '[{"point": "River diversion: diversion tunnel(s) or channel through the abutment, built in the dry season", "marks": 1}, {"point": "Upstream and downstream cofferdams to dewater the dam site; pumping; construct foundation and dam in the dry pit", "marks": 1}, {"point": "Or staged diversion (part of river closed at a time, through sluices/ openings in the dam); plugging the tunnel at the end; scheduling in lean season, flood protection", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Case II printed 38 marks; re-marked to 50. Numerical answers assume full uplift (no drains) and include the small tailwater forces."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Civil Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-civil2010-case2', 5, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'C2Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C2Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C2Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II (Question 2)
Since the early 1980s the Government of Bhutan has undertaken several major hydropower projects, notably at Chukha, Basochu, Kurichu and Tala. At present (2010), the Punatsangchhu hydropower project is underway, and many such projects will be initiated in due course to meet the target of supplying over 10,000 megawatts of power by 2020. As a civil engineer you are involved in one of the hydropower projects in the near future, and you have been asked to provide a comprehensive technical report on the establishment of such a project at one particular location in Bhutan. As part of your report you are required to answer the following.

6. What other benefits are expected from the dam once constructed, besides the generation of electricity? (3 marks)', 'Besides electricity, a dam can provide: flood control and regulation of river flow; water for irrigation and drinking supply; a crossing (road over the dam) and better local infrastructure (access roads, schools, health centres) built for the project; employment and business opportunities; tourism, recreation and fisheries in the reservoir; and, for Bhutan, revenue from power export to India and clean, renewable energy that avoids carbon emissions.', null, '[{"point": "Any three: flood control/ regulation; irrigation and drinking water supply; recreation and tourism; fisheries; roads/ bridges across the dam, local infrastructure (roads, schools, hospitals) and employment; navigation (elsewhere); revenue/ export earnings; carbon-free energy - climate benefit", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Case II printed 38 marks; re-marked to 50. Numerical answers assume full uplift (no drains) and include the small tailwater forces."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Civil Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-civil2010-case2', 6, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'C2Q6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C2Q6' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'C2Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C2Q6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II (Question 2)
Since the early 1980s the Government of Bhutan has undertaken several major hydropower projects, notably at Chukha, Basochu, Kurichu and Tala. At present (2010), the Punatsangchhu hydropower project is underway, and many such projects will be initiated in due course to meet the target of supplying over 10,000 megawatts of power by 2020. As a civil engineer you are involved in one of the hydropower projects in the near future, and you have been asked to provide a comprehensive technical report on the establishment of such a project at one particular location in Bhutan. As part of your report you are required to answer the following.

Dam analysis. Suppose you proposed to provide a concrete gravity dam for the project, as shown in the figure: upstream face vertical; top width 10 m; the downstream face is vertical for the top 15 m and then slopes to the toe over the lower 60 m (total height 75 m); base width 60 m; headwater depth 70 m; tailwater depth 5 m; O is the heel; Rx and Ry are the base reactions and x the distance of Ry from O. The possible forces acting on the dam are due to the concrete, the water, the foundation pressure and the hydrostatic uplift. For simplicity, hydrodynamic pressure, earthquake loading, earth pressure, etc. are ignored. Assume unit weight of concrete = 24 kN/m3 and unit weight of water = 9.8 kN/m3. Consider a unit length of dam.

7. Part (i): Sketch the profile of hydrostatic pressure and uplift for the dam, assuming that the hydrostatic uplift beneath the dam varies linearly between the upstream edge and the downstream edge of the dam. (3 marks)', 'Upstream face: hydrostatic pressure increases linearly from zero at the headwater surface to gamma_w x 70 = 9.8 x 70 = 686 kN/m2 at the heel (a triangle).
Downstream: tailwater pressure increases from zero at the tailwater surface to 9.8 x 5 = 49 kN/m2 at the toe (small triangle on the sloping face).
Uplift: under the base it varies linearly from 686 kN/m2 at the heel (O) to 49 kN/m2 at the toe - a trapezoid of width 60 m (total uplift U = (686 + 49)/2 x 60 = 22,050 kN/m, acting 21.33 m from the heel).', null, '[{"point": "Upstream hydrostatic pressure: triangle from 0 at the water surface to 9.8 x 70 = 686 kPa at the heel; tailwater triangle 0 to 49 kPa at the toe", "marks": 1.5}, {"point": "Uplift: trapezoid under the base from 686 kPa at the heel to 49 kPa at the toe (linear)", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Case II printed 38 marks; re-marked to 50. Numerical answers assume full uplift (no drains) and include the small tailwater forces."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Civil Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-civil2010-case2', 7, null, null, (select id from public.specialisations where code = 'civil-engineering'), '/papers/me/tech3-civil-2010-dam.png')
  returning id
)
insert into me_q select 'C2Q7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C2Q7' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'C2Q7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C2Q7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II (Question 2)
Since the early 1980s the Government of Bhutan has undertaken several major hydropower projects, notably at Chukha, Basochu, Kurichu and Tala. At present (2010), the Punatsangchhu hydropower project is underway, and many such projects will be initiated in due course to meet the target of supplying over 10,000 megawatts of power by 2020. As a civil engineer you are involved in one of the hydropower projects in the near future, and you have been asked to provide a comprehensive technical report on the establishment of such a project at one particular location in Bhutan. As part of your report you are required to answer the following.

Dam analysis. Suppose you proposed to provide a concrete gravity dam for the project, as shown in the figure: upstream face vertical; top width 10 m; the downstream face is vertical for the top 15 m and then slopes to the toe over the lower 60 m (total height 75 m); base width 60 m; headwater depth 70 m; tailwater depth 5 m; O is the heel; Rx and Ry are the base reactions and x the distance of Ry from O. The possible forces acting on the dam are due to the concrete, the water, the foundation pressure and the hydrostatic uplift. For simplicity, hydrodynamic pressure, earthquake loading, earth pressure, etc. are ignored. Assume unit weight of concrete = 24 kN/m3 and unit weight of water = 9.8 kN/m3. Consider a unit length of dam.

8. Part (ii): Calculate the factor of safety against overturning of the dam. (7 marks)', 'Forces per metre length (x measured from the heel O):
Concrete: W1 = 10 x 75 x 24 = 18,000 kN at x = 5 m; W2 = 0.5 x 50 x 60 x 24 = 36,000 kN at x = 10 + 50/3 = 26.67 m.
Headwater thrust H1 = 0.5 x 9.8 x 70^2 = 24,010 kN, acting 70/3 = 23.33 m above the base.
Tailwater thrust H2 = 0.5 x 9.8 x 5^2 = 122.5 kN at 1.67 m; weight of tailwater on the sloping face Ww = 0.5 x 4.17 x 5 x 9.8 = 102 kN at x = 58.6 m.
Uplift U = (686 + 49)/2 x 60 = 22,050 kN at x = 21.33 m (38.67 m from the toe).
Moments about the toe (x = 60 m):
Overturning: H1 x 23.33 = 560,230 kNm; U x 38.67 = 852,600 kNm; total = 1,412,830 kNm.
Resisting: W1 x 55 = 990,000; W2 x 33.33 = 1,200,000; H2 x 1.67 = 204; Ww x 1.39 = 142; total = 2,190,350 kNm.
FOS against overturning = 2,190,350/1,412,830 = 1.55 (> 1.5): safe against overturning.', null, '[{"point": "Weights: W1 (10 x 75 x 24) = 18,000 kN at 5 m from heel; W2 (0.5 x 50 x 60 x 24) = 36,000 kN at 26.67 m", "marks": 2}, {"point": "Water: H1 = 0.5 x 9.8 x 70^2 = 24,010 kN at 23.33 m height; uplift U = 22,050 kN at 21.33 m from heel (38.67 m from toe); tailwater H2 = 122.5 kN, wedge weight about 102 kN", "marks": 2}, {"point": "Moments about the toe: overturning = 24,010 x 23.33 + 22,050 x 38.67 = 1,412,800 kNm; resisting = 18,000 x 55 + 36,000 x 33.33 (+ tailwater) = 2,190,000 kNm", "marks": 2}, {"point": "FOS = 2,190,000/1,412,800 = 1.55 (> 1.5, safe)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 7,
    756, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Case II printed 38 marks; re-marked to 50. Numerical answers assume full uplift (no drains) and include the small tailwater forces."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Civil Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-civil2010-case2', 8, null, null, (select id from public.specialisations where code = 'civil-engineering'), '/papers/me/tech3-civil-2010-dam.png')
  returning id
)
insert into me_q select 'C2Q8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C2Q8' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 4.0, 1 from me_q where key = 'C2Q8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C2Q8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II (Question 2)
Since the early 1980s the Government of Bhutan has undertaken several major hydropower projects, notably at Chukha, Basochu, Kurichu and Tala. At present (2010), the Punatsangchhu hydropower project is underway, and many such projects will be initiated in due course to meet the target of supplying over 10,000 megawatts of power by 2020. As a civil engineer you are involved in one of the hydropower projects in the near future, and you have been asked to provide a comprehensive technical report on the establishment of such a project at one particular location in Bhutan. As part of your report you are required to answer the following.

Dam analysis. Suppose you proposed to provide a concrete gravity dam for the project, as shown in the figure: upstream face vertical; top width 10 m; the downstream face is vertical for the top 15 m and then slopes to the toe over the lower 60 m (total height 75 m); base width 60 m; headwater depth 70 m; tailwater depth 5 m; O is the heel; Rx and Ry are the base reactions and x the distance of Ry from O. The possible forces acting on the dam are due to the concrete, the water, the foundation pressure and the hydrostatic uplift. For simplicity, hydrodynamic pressure, earthquake loading, earth pressure, etc. are ignored. Assume unit weight of concrete = 24 kN/m3 and unit weight of water = 9.8 kN/m3. Consider a unit length of dam.

9. Part (iii): Calculate the reactions Rx and Ry and the position x of Ry. (8 marks)', 'Horizontal equilibrium: Rx = H1 - H2 = 24,010 - 122.5 = 23,887.5 kN, acting at the base towards upstream (friction/ shear resistance).
Vertical equilibrium: Ry = W1 + W2 + Ww - U = 18,000 + 36,000 + 102 - 22,050 = 32,052 kN (upward).
Moments about the heel O (clockwise positive):
Ry x = 18,000 x 5 + 36,000 x 26.67 + 102 x 58.6 + 24,010 x 23.33 - 22,050 x 21.33 - 122.5 x 1.67
= 90,000 + 960,000 + 5,980 + 560,230 - 470,400 - 204 = 1,145,600 kNm.
x = 1,145,600/32,052 = 35.7 m from the heel.
Eccentricity from the centre of the base e = 35.74 - 30 = 5.74 m; the middle third extends from 20 m to 40 m, so the resultant lies within it.', null, '[{"point": "Rx = H1 - H2 = 24,010 - 122.5 = 23,887.5 kN (acting upstream at the base)", "marks": 2}, {"point": "Ry = W1 + W2 + Ww - U = 18,000 + 36,000 + 102 - 22,050 = 32,052 kN (upward)", "marks": 2}, {"point": "Moments about O: Ry x = 18,000 x 5 + 36,000 x 26.67 + 102 x 58.6 + 24,010 x 23.33 - 22,050 x 21.33 - 122.5 x 1.67 = 1,145,600 kNm", "marks": 3}, {"point": "x = 1,145,600/32,052 = 35.7 m from the heel (eccentricity 5.74 m, within the middle third 20-40 m)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 8,
    864, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Case II printed 38 marks; re-marked to 50. Numerical answers assume full uplift (no drains) and include the small tailwater forces."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Civil Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-civil2010-case2', 9, null, null, (select id from public.specialisations where code = 'civil-engineering'), '/papers/me/tech3-civil-2010-dam.png')
  returning id
)
insert into me_q select 'C2Q9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C2Q9' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.0, 1 from me_q where key = 'C2Q9';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C2Q9';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II (Question 2)
Since the early 1980s the Government of Bhutan has undertaken several major hydropower projects, notably at Chukha, Basochu, Kurichu and Tala. At present (2010), the Punatsangchhu hydropower project is underway, and many such projects will be initiated in due course to meet the target of supplying over 10,000 megawatts of power by 2020. As a civil engineer you are involved in one of the hydropower projects in the near future, and you have been asked to provide a comprehensive technical report on the establishment of such a project at one particular location in Bhutan. As part of your report you are required to answer the following.

Dam analysis. Suppose you proposed to provide a concrete gravity dam for the project, as shown in the figure: upstream face vertical; top width 10 m; the downstream face is vertical for the top 15 m and then slopes to the toe over the lower 60 m (total height 75 m); base width 60 m; headwater depth 70 m; tailwater depth 5 m; O is the heel; Rx and Ry are the base reactions and x the distance of Ry from O. The possible forces acting on the dam are due to the concrete, the water, the foundation pressure and the hydrostatic uplift. For simplicity, hydrodynamic pressure, earthquake loading, earth pressure, etc. are ignored. Assume unit weight of concrete = 24 kN/m3 and unit weight of water = 9.8 kN/m3. Consider a unit length of dam.

10. Part (iv): Although the pressure distribution beneath the foundation is complex in real life, it is customary to assume that the foundation pressure varies linearly under the base of the dam, with minimum foundation pressure under the upstream edge and maximum foundation pressure under the downstream edge. Assuming that the pressure is a trapezoid with a volume equal to the reaction Ry, determine the minimum and maximum foundation pressure. If the allowable bearing capacity of the underlying stratum is 1000 kPa, will your dam fail in subsidence (bearing pressure)? Will there be tension at the upstream edge of the dam? (8 marks)', 'Linear (trapezoidal) pressure: p = (Ry/B)(1 +/- 6e/B), with Ry = 32,052 kN, B = 60 m, e = 5.74 m (towards the toe).
Ry/B = 534.2 kN/m2; 6e/B = 6 x 5.74/60 = 0.574.
Maximum pressure (downstream edge, toe): p_max = 534.2 x (1 + 0.574) = 841 kPa.
Minimum pressure (upstream edge, heel): p_min = 534.2 x (1 - 0.574) = 227 kPa.
Check: (841 + 227)/2 x 60 = 32,040 kN = Ry.
Since 841 kPa < 1000 kPa, the dam will not fail in bearing (subsidence). Since p_min is positive (e = 5.74 m < B/6 = 10 m), there is no tension at the upstream edge.', null, '[{"point": "p = (Ry/B)(1 +/- 6e/B), Ry/B = 32,052/60 = 534.2 kPa, 6e/B = 6 x 5.74/60 = 0.574", "marks": 3}, {"point": "p_max (toe) = 534.2 x 1.574 = 841 kPa; p_min (heel) = 534.2 x 0.426 = 227 kPa", "marks": 3}, {"point": "841 kPa < 1000 kPa - no bearing failure; p_min positive (e < B/6 = 10 m) - no tension at the upstream edge", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 8,
    864, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Case II printed 38 marks; re-marked to 50. Numerical answers assume full uplift (no drains) and include the small tailwater forces."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Civil Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-civil2010-case2', 10, null, null, (select id from public.specialisations where code = 'civil-engineering'), '/papers/me/tech3-civil-2010-dam.png')
  returning id
)
insert into me_q select 'C2Q10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C2Q10' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.0, 1 from me_q where key = 'C2Q10';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C2Q10';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II (Question 2)
Since the early 1980s the Government of Bhutan has undertaken several major hydropower projects, notably at Chukha, Basochu, Kurichu and Tala. At present (2010), the Punatsangchhu hydropower project is underway, and many such projects will be initiated in due course to meet the target of supplying over 10,000 megawatts of power by 2020. As a civil engineer you are involved in one of the hydropower projects in the near future, and you have been asked to provide a comprehensive technical report on the establishment of such a project at one particular location in Bhutan. As part of your report you are required to answer the following.

Dam analysis. Suppose you proposed to provide a concrete gravity dam for the project, as shown in the figure: upstream face vertical; top width 10 m; the downstream face is vertical for the top 15 m and then slopes to the toe over the lower 60 m (total height 75 m); base width 60 m; headwater depth 70 m; tailwater depth 5 m; O is the heel; Rx and Ry are the base reactions and x the distance of Ry from O. The possible forces acting on the dam are due to the concrete, the water, the foundation pressure and the hydrostatic uplift. For simplicity, hydrodynamic pressure, earthquake loading, earth pressure, etc. are ignored. Assume unit weight of concrete = 24 kN/m3 and unit weight of water = 9.8 kN/m3. Consider a unit length of dam.

11. Part (v): If the coefficient of friction between the concrete and the riverbed is 0.55, will your proposed dam slide? If it slides, what possible solutions would you recommend to prevent it from sliding? (3 marks)', 'Frictional resistance = mu x Ry = 0.55 x 32,052 = 17,630 kN, while the horizontal force Rx = 23,888 kN. Factor of safety against sliding = 17,630/23,888 = 0.74 < 1, so the dam would slide on friction alone.
Remedies: (1) reduce uplift with a grout curtain near the heel and a drainage gallery with drain holes - this increases Ry substantially; (2) provide a shear key or key the base into sound rock, or make the foundation stepped or sloping upward towards the downstream side; (3) increase the weight or base width of the dam; (4) use the shear strength (cohesion) of the rock-concrete bond (shear friction factor) by good foundation preparation, or rock anchors.', null, '[{"point": "Friction resistance = 0.55 x 32,052 = 17,630 kN < Rx = 23,888 kN; FOS = 0.74 < 1 - the dam slides", "marks": 1.5}, {"point": "Remedies (any three): shear key/ keying the base into rock, inclined or stepped foundation; drainage gallery and drain holes, grout curtain to reduce uplift; increase weight/ base width; anchors/ prestressed tendons; rely on shear friction (cohesion of rock-concrete bond)", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Case II printed 38 marks; re-marked to 50. Numerical answers assume full uplift (no drains) and include the small tailwater forces."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Civil Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-civil2010-case2', 11, null, null, (select id from public.specialisations where code = 'civil-engineering'), '/papers/me/tech3-civil-2010-dam.png')
  returning id
)
insert into me_q select 'C2Q11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C2Q11' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'C2Q11';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q11';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C2Q11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II (Question 2)
Since the early 1980s the Government of Bhutan has undertaken several major hydropower projects, notably at Chukha, Basochu, Kurichu and Tala. At present (2010), the Punatsangchhu hydropower project is underway, and many such projects will be initiated in due course to meet the target of supplying over 10,000 megawatts of power by 2020. As a civil engineer you are involved in one of the hydropower projects in the near future, and you have been asked to provide a comprehensive technical report on the establishment of such a project at one particular location in Bhutan. As part of your report you are required to answer the following.

Dam analysis. Suppose you proposed to provide a concrete gravity dam for the project, as shown in the figure: upstream face vertical; top width 10 m; the downstream face is vertical for the top 15 m and then slopes to the toe over the lower 60 m (total height 75 m); base width 60 m; headwater depth 70 m; tailwater depth 5 m; O is the heel; Rx and Ry are the base reactions and x the distance of Ry from O. The possible forces acting on the dam are due to the concrete, the water, the foundation pressure and the hydrostatic uplift. For simplicity, hydrodynamic pressure, earthquake loading, earth pressure, etc. are ignored. Assume unit weight of concrete = 24 kN/m3 and unit weight of water = 9.8 kN/m3. Consider a unit length of dam.

12. Part (vi): From your site assessment you found that the stratum beneath the dam is permeable and that you need to minimise the seepage loss. Suggest the structural modifications required or other structural components to be attached to the dam (with sketches) to minimise seepage loss. Roughly sketch the flow net beneath the dam after incorporating the modification. (3 marks)', 'To reduce seepage through a permeable foundation: (1) provide a cut-off at the upstream heel - a sheet pile, concrete diaphragm wall or cut-off trench extending into impervious strata, or a grout curtain if the rock is fissured; (2) add an upstream impervious blanket (clay or concrete apron) to lengthen the seepage path; (3) a downstream cut-off or sheet pile and inverted filters with relief drains at the toe control exit gradients and piping.
Sketch: dam cross-section with a vertical cut-off below the heel; the flow net shows flow lines starting from the upstream bed, passing down and around the tip of the cut-off and under the base to emerge downstream, with equipotential lines crossing them at right angles to form curvilinear squares - the longer path and more equipotential drops reduce seepage and uplift.', null, '[{"point": "Modifications: cut-off wall/ sheet pile or diaphragm wall at the heel (and toe); grout curtain; upstream impervious blanket; longer creep length - drains and filters downstream", "marks": 1.5}, {"point": "Sketch: dam with cut-off at heel; flow net of curvilinear squares - flow lines passing under the cut-off, equipotential lines at right angles, longer flow path", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Case II printed 38 marks; re-marked to 50. Numerical answers assume full uplift (no drains) and include the small tailwater forces."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Civil Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-civil2010-case2', 12, null, null, (select id from public.specialisations where code = 'civil-engineering'), '/papers/me/tech3-civil-2010-dam.png')
  returning id
)
insert into me_q select 'C2Q12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C2Q12' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'C2Q12';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q12';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C2Q12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The self-weight of a floor slab together with its permanent floor finishes is classified as', null, 'Permanent, fixed loads - self-weight of members, finishes, fixed partitions - are dead loads (IS 875 Part 1); people and movable contents are imposed loads.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2010, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Impact load', false, 1), ('B', 'Wind load', false, 2), ('C', 'Live (imposed) load', false, 3), ('D', 'Dead load', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'According to IS 456, the effective length of a column that is effectively held in position and restrained against rotation at both ends is', null, 'IS 456 Table 28 recommends 0.65 L for a column fixed at both ends (theoretical 0.5 L); 2 L is for a cantilever column.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2010, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '0.65 L', true, 1), ('B', '2.00 L', false, 2), ('C', '0.80 L', false, 3), ('D', '1.00 L', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Compared with reinforced concrete, a main disadvantage of structural steel members is', null, 'Steel loses strength quickly at high temperature and rusts, so it needs fire protection and painting/ galvanising; its strength-to-weight ratio and speed of erection are advantages.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2010, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'inability to be prefabricated', false, 1), ('B', 'poor fire resistance and the need for protection against corrosion', true, 2), ('C', 'slow erection at site', false, 3), ('D', 'low strength-to-weight ratio', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In breakpoint chlorination, chlorine is added to water', null, 'Beyond the breakpoint, chlorine has oxidised ammonia and other demand, and any further dose appears as free residual chlorine, giving reliable disinfection.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2010, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'N4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'at a fixed dose of 0.2 mg/L regardless of demand', false, 1), ('B', 'until the chlorine demand is met and free residual chlorine starts to appear', true, 2), ('C', 'before coagulation only, to remove turbidity', false, 3), ('D', 'only until the water smells of chlorine', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A structure built across a canal to raise the water level upstream and to regulate the flow into off-taking channels is called a', null, 'A cross regulator heads up water in the main canal so that distributaries can draw their share; aqueducts and super passages are cross drainage works.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2010, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'N5', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Aqueduct', false, 1), ('B', 'Super passage', false, 2), ('C', 'Cross regulator', true, 3), ('D', 'Level crossing', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N5';
commit;
