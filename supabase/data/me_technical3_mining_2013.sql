-- ME Paper III (Technical, Mining): BCSE 2013, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'mining', 'Mining' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'mining') is null then raise exception 'unknown specialisation mining'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Suppose you are an engineer in a mine. When there is a misfire occurring out of fuse blasting, the first step you will do is:', null, 'After a misfire the first duty is to keep everyone away from the site for the prescribed waiting period (usually at least 30 minutes for safety-fuse shots), because a hang-fire may still explode; only then is it inspected and dealt with.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Mining", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'M2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'As an engineer, immediately inspect the site and verify the situation', false, 1), ('B', 'Inform the mines manager', false, 2), ('C', 'Make sure no person enters the place of blasting for 30 minutes', true, 3), ('D', 'Fire a relieving hole immediately', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Amongst the many methods of winning materials in surface mining, the one commonly used in Bhutan is:', null, 'Most stone quarries and limestone/ dolomite mines in Bhutan break rock by drilling and blasting, then load it with excavators.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Mining", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'M4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Sluicing', false, 1), ('B', 'Drilling and blasting', true, 2), ('C', 'Placer mining', false, 3), ('D', 'Manual mining', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The term ‘lead distance’ in mining is best defined by:', null, 'Lead is the one-way haul distance from the working face to the plant or stack yard (the basis for haulage rates).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Mining", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'M5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'It is the distance travelled by the dumper in a day', false, 1), ('B', 'It is the distance between mine and the office for an engineer to travel', false, 2), ('C', 'It is the one sided distance travelled by dumper in the process of dumping ore body from working face to the processing plant/stack yard', true, 3), ('D', 'It is the to-and-fro distance travelled by dumper in the process of dumping ore body from working face to the processing plant/stack yard', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The specific gravity of quartz mineral is about:', null, 'Quartz has a specific gravity of about 2.65, closest to 2.75 among the options.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Mining", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '1.7', false, 1), ('B', '4.9', false, 2), ('C', '2.0', false, 3), ('D', '2.75', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The selection of method of mining is dependent on number of factors. Which one of the following is the least important factor?', null, 'The mining method is chosen mainly from the deposit''s depth, shape, size, ground conditions, topography and environment; the market affects whether, not how, to mine.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Mining", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'M7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Topography and the environment', false, 1), ('B', 'Market', true, 2), ('C', 'Shape and dimension of the ore body', false, 3), ('D', 'Depth of the ore body', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The ultimate slope angle in an opencast mine is designed to be 45°. The reason for this is:', null, 'The overall slope angle is limited mainly to keep the pit walls stable (safety).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Mining", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'M8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Stability of the slope', true, 1), ('B', 'None of the above', false, 2), ('C', 'To get maximum recovery of mineral', false, 3), ('D', 'It is mandated by mining Act and its regulations', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The mine plan showing details of the mine workings and every surface features will be the best if prepared in scale:', null, 'A detailed working plan needs a large scale: 1:1000 shows mine workings and surface features best among these.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Mining", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'M15', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M15' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '1:10000', false, 1), ('B', '1: 1000', true, 2), ('C', '1:50000', false, 3), ('D', '1: 5000', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The bench height of the mine will depend on:', null, 'Bench height depends on the physical character of the deposit, the selectivity needed between ore and waste, the size of loading equipment, production rate and climatic conditions.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Mining", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'M16', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M16' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Climatic condition', false, 1), ('B', 'All of the above', true, 2), ('C', 'The degree of selectivity required in separating the ore and the waste with loading equipment', false, 3), ('D', 'Physical characteristics of the deposit', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The following are all entrance to mine, except:', null, 'An abutment is a support (e.g. of a dam or bridge), not a mine entrance; shafts, adits and box cuts are entries.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Mining", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'M19', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M19' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Abutment', true, 1), ('B', 'Adit', false, 2), ('C', 'Shaft', false, 3), ('D', 'Box cut', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is not mining equipment?', null, 'A tiller is a farm machine; drills, conveyors and pumps are used in mines.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Mining", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'M20', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M20' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Tiller', true, 1), ('B', 'Pump', false, 2), ('C', 'Conveyor', false, 3), ('D', 'Drill', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M20';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Section 116 of the Mines and Minerals Management Regulations, 2002 states “a detonator may only be taken out from its container when it is required for immediate use”. This is because:', null, 'Detonators are very sensitive to heat, shock and friction, so they are kept in their container until needed to reduce the risk of accidental initiation.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Mining", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'M24', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M24' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Detonators are very sensitive to air and may not function properly if exposed to air for long', false, 1), ('B', 'The container of the detonator contains chemicals to keep it fresh and new', false, 2), ('C', 'Detonators are very sensitive to ignition and such rules reduce the risk of accident', true, 3), ('D', 'Detonators exposed to air for long may self-ignite', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M24';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A dumper in a mine has a volumetric capacity of 270 cft. The specific gravity of the mineral is 2.4. Considering a void loss of 20% the weight of mineral it can carry is:', null, '270 cft × 0.02832 = 7.65 m³; × 2.4 = 18.35 t; less 20% voids = 14.7 t.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Mining", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'M28', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M28' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '15.3 MT', false, 1), ('B', '14.7 MT', true, 2), ('C', '13.1 MT', false, 3), ('D', '12.7 MT', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M28';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Draw a diagram to explain the geometry of a blast hole.', 'Diagram (a vertical section through a bench, and a plan of the holes) labelled with:
- Bench: crest (top edge), toe (bottom edge), free face, bench height (H), bench floor.
- Blast hole: diameter (D), vertical or inclined (often 10-20° from vertical, parallel to the face), drilled to the bench height plus sub-drilling, so hole depth L = H + J.
- Burden (B): distance from the hole to the free face (or between rows), measured at right angles to the face.
- Spacing (S): distance between neighbouring holes in a row (shown in the plan).
- Sub-drilling (J): extra depth below the floor level to break the toe and leave a level floor.
- Charge column: explosive in the lower part of the hole, with the primer/booster and detonator near the bottom.
- Stemming (T): inert material (drill cuttings or crushed stone) filling the top of the hole to confine the gases and prevent fly rock and air blast.
Typical relationships used in design: B = 25-40 D; S = 1.0-1.5 B (staggered pattern common); T = 0.7-1.0 B; J = 0.2-0.3 B; H at least 2-4 B; charge length = L - T. These dimensions control fragmentation, throw, back-break, toe formation and fly rock.', null, '[{"point": "Labelled section through a bench: bench height, crest, toe, free face, hole diameter, hole depth (bench height + sub-drilling), inclination", "marks": 2}, {"point": "Burden, spacing (plan), stemming, charge column, primer/ booster at the bottom, sub-drilling", "marks": 2}, {"point": "Typical ratios: burden 25-40 × diameter; spacing 1-1.5 × burden; stemming 0.7-1 × burden; sub-drill 0.2-0.3 × burden; bench height 2-4 × burden", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Mining", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'S1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'S1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'What are the factors affecting blasting in mining?', 'Blasting results (fragmentation, throw, back-break, vibration, fly rock) depend on three groups of factors:
1. Rock (geological) factors - strength, hardness and density of the rock; its elasticity and abrasiveness; discontinuities - joints, bedding planes, faults, cavities - and their spacing and orientation relative to the face; weathering; presence of water in the ground and in the holes.
2. Explosive factors - type of explosive (ANFO, emulsion, slurry, gelatine), its density, velocity of detonation, energy and gas volume, water resistance and sensitivity; quality of priming (primer/booster) and the initiation system (safety fuse, electric, detonating cord, shock tube).
3. Blast design and operational factors - hole diameter, depth and inclination; bench height; burden and spacing and the drilling pattern (square or staggered); stemming length and material; sub-drilling; number of free faces; charge per hole and per delay; delay interval and firing sequence; powder factor; accuracy of drilling and charging; and site limits such as nearby houses, roads and structures (vibration, air blast and fly-rock control).', null, '[{"point": "Rock mass factors: strength/ hardness, density, elasticity, joints, bedding, faults and their orientation, water in the ground", "marks": 1.5}, {"point": "Explosive factors: type, density, velocity of detonation, energy, water resistance; priming and initiation system", "marks": 1.5}, {"point": "Blast design factors: hole diameter, depth, inclination, burden, spacing, stemming, sub-drilling, bench height, number of free faces, pattern, delay timing/ firing sequence, powder factor, drilling accuracy; environmental limits (vibration, fly rock, nearby structures)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Mining", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'S2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'S2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Write at least 5 disadvantages of surface mining.', '1. It disturbs a large area of land: forests, vegetation and topsoil are removed and wildlife habitat is lost.
2. It leaves visible scars on the landscape (benches, pits, dumps) unless properly restored.
3. It produces dust, noise, ground vibration, air blast and fly rock that affect workers and nearby communities.
4. Large quantities of overburden must be removed and dumped; dumps and cut slopes can cause erosion, landslides and siltation and pollution of streams and rivers.
5. Agricultural land and water sources may be lost or damaged.
6. Operations depend on the weather - heavy monsoon rain stops work and causes slope failures.
7. It is economic only to a limited depth: as the pit deepens the stripping ratio and cost rise sharply.
8. Reclamation and restoration are costly and must be planned and funded (environmental restoration bond).
9. It may displace people or affect their livelihoods, causing social conflict.', null, '[{"point": "Five or more valid disadvantages, 1 mark each: large land disturbance/ deforestation and loss of habitat; landscape scars; dust, noise, vibration and fly rock; overburden dumps, erosion, landslides and siltation/ pollution of streams; loss of topsoil and farmland; weather-dependent (monsoon); uneconomic at depth (high stripping ratio); high reclamation cost; community impacts", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Mining", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'S3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'S3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I
Assume that you are a mining engineer working for Druk Satair Corporation Limited. The company intends to operate a stone quarry located at Kamichu, Wangdue. The site was assessed to be feasible for operation and has the following details.
- Mineable reserve of the quartzite deposit is 5 million MT.
- Average thickness of overburden is 10 m, distributed over an area of 300 m x 100 m.
- The site is accessible by a farm road up to its base; an additional access road of 1 km must be built to reach the top of the deposit.
- The proposed site is a gently sloping, protruding ridge with a dry depression on both sides.
You are assigned the work to process and prepare a preliminary plan. Explain your work based on the following questions.

1. Draw a plan layout and a cross-section, and explain the working plan (the height of the benches should be 5 m and the width no less than the height). (18 marks)', 'Plan layout (drawn to scale, e.g. 1:1000, with north arrow, legend and contours): the lease boundary marked by demarcation pillars; the existing farm road up to the base and the new 1 km access road winding up the ridge (width about 7-8 m, gradient not steeper than about 1 in 16, with drains and passing places) to the top of the deposit; the quarry area on the ridge top with the working benches and ramps; overburden dumps in the dry depressions on either side of the ridge, with toe walls/ check dams; a separate topsoil stockpile; garland drains around the quarry and dumps leading to settling ponds; the crusher and product stockpiles near the base; the explosives magazine well away from the working area and buildings; site office, workshop, store, first-aid room and weighbridge at the entrance.
Cross-section (through the ridge): the original ground profile with the 10 m overburden layer on top of the quartzite; benches 5 m high and at least 5 m wide (6-8 m working width, so the excavator and tippers can work safely), bench face angle about 60-70°, safety berms at the edge, and an overall slope of the final wall about 45° or less for stability; the floor of each bench graded slightly outwards for drainage; the final pit limit and the position of the dumps in the depressions.
Working plan: (1) clear vegetation in stages and store the topsoil; (2) build the access road and drains; (3) remove the overburden from the top of the ridge with an excavator and dozer and place it in the designated dump; (4) develop the first bench at the summit and work top-down, opening each new bench only after the one above has advanced enough to keep the required bench width; (5) drill and blast each bench with a planned pattern, load the broken rock by excavator into tippers and haul it to the crusher/ stockpile; (6) keep haul roads, berms and drains maintained; (7) reclaim worked-out upper benches progressively (backfill, topsoil, planting); (8) prepare year-wise development plans and update the mine plan regularly; observe all safety rules (blasting zone, warning signals, PPE).', null, '[{"point": "Plan layout: lease boundary with demarcation pillars, 1 km access road (gradient about 1 in 16) to the top, benches/ working faces, haul roads and ramps, dump yards in the dry depressions, topsoil stockpile, garland drains, settling pond, crusher/ stockpile, magazine at a safe distance, site office, weighbridge, north arrow, scale, legend", "marks": 6}, {"point": "Cross-section: ridge profile with overburden 10 m on top, benches 5 m high and at least 5 m wide (e.g. 6-8 m working benches), bench face angle about 60-70°, overall slope about 45° or less, final pit limit", "marks": 6}, {"point": "Working plan explained: top-down development from the summit after removing topsoil and overburden; drilling and blasting, loading and haulage; bench advance sequence; drainage; safety berms; progressive reclamation of worked-out benches; year-wise plan", "marks": 6}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 18,
    1944, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["No density, swell or machine data are given: the model answer states its assumptions (quartzite SG 2.7, swell factor 1.5) - other stated, reasonable assumptions are accepted."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Mining", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mining2013-case1', 1, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 11.0, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.5, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.5, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I
Assume that you are a mining engineer working for Druk Satair Corporation Limited. The company intends to operate a stone quarry located at Kamichu, Wangdue. The site was assessed to be feasible for operation and has the following details.
- Mineable reserve of the quartzite deposit is 5 million MT.
- Average thickness of overburden is 10 m, distributed over an area of 300 m x 100 m.
- The site is accessible by a farm road up to its base; an additional access road of 1 km must be built to reach the top of the deposit.
- The proposed site is a gently sloping, protruding ridge with a dry depression on both sides.
You are assigned the work to process and prepare a preliminary plan. Explain your work based on the following questions.

2. You have Punatsangchhu I and II as the potential markets, which need a supply of at least 3000 MT of materials per day from your quarry. Explain the number and kind of machinery you are going to deploy to operate the quarry efficiently and supply the materials. How long do you need to operate the quarry approximately? Show your work. Make your own assumptions where necessary. (18 marks)', 'Assumptions: quartzite SG 2.7 t/m³; swell factor 1.5 (loose density 1.8 t/m³); 300 working days a year; one 8-hour shift with 7 effective hours; 16 t tippers.
Daily output: 3000 t = 3000 / 2.7 = 1111 m³ in place = about 1667 m³ loose.
Drilling and blasting: crawler (wagon) drill with 76 mm holes; burden 2.5 m, spacing 3 m, bench 5 m, sub-drilling 0.5 m. Rock per hole = 2.5 x 3 x 5 = 37.5 m³ x 2.7 = about 100 t. Holes a day = 3000 / 100 = 30; drilling = 30 x 5.5 m = 165 m a day. At about 20-25 m per hour a crawler drill does this in one shift, so deploy 1 crawler drill with compressor plus 1 standby (or a few jackhammers for secondary and small work). Explosive at a powder factor of about 0.3-0.4 kg/m³ = about 330-450 kg a day (ANFO with cartridged emulsion primers, shock-tube or electric initiation).
Loading: hydraulic excavator with a 1.2 m³ bucket, fill factor 0.85, cycle 25 s, efficiency 75%: output = (3600 / 25) x 1.2 x 0.85 x 0.75 = about 110 m³ loose per hour = about 200 t per hour = about 1400 t per 7-hour shift. Excavators needed = 3000 / 1400 = 2.2, so deploy 3 excavators (the third gives margin for breakdowns), one fitted or kept with a rock breaker.
Haulage: loads a day = 3000 / 16 = about 188. For in-pit haulage to the crusher/ stockpile (cycle about 12 minutes, about 5 trips an hour, i.e. about 34 trips per tipper per shift) about 6 tippers are enough; deploy 9 (3 per excavator) to match the loaders. If the company itself delivers to the project sites (assume a 30 km round trip, about 80 minutes a cycle, 5 trips per tipper a day), about 38 tippers plus spares would be needed - usually the projects'' contractors lift from the stockpile, served by 1-2 wheel loaders.
Support: 1 bulldozer (benches, roads, overburden, dump spreading); 1-2 wheel loaders (stockpile); 1 water tanker (dust suppression); a mobile crushing and screening plant (about 250-300 t per hour) if aggregate and sand are required; service vehicle, fuel bowser and workshop.
Life of the quarry: 5,000,000 t / 3000 t a day = about 1667 working days; / 300 days a year = about 5.6 years, i.e. about 6 years (less if the projects take more, more if demand falls).', null, '[{"point": "Assumptions stated: SG 2.7, swell 1.5, 300 working days a year, one 8-h shift (7 effective hours), machine sizes", "marks": 3}, {"point": "Drilling and blasting: e.g. 76 mm crawler drill, burden 2.5 m x spacing 3 m x 5 m bench = 37.5 m³ = about 100 t per hole; about 30 holes and 165 m of drilling a day - 1 crawler drill + 1 standby with compressor; explosives about 0.3-0.4 kg/m³", "marks": 4}, {"point": "Loading: excavator 1.2 m³ bucket, fill 0.85, 25 s cycle, 75% efficiency - about 110 m³ loose = 200 t per hour = about 1400 t per shift; 3 excavators (one as reserve capacity)", "marks": 4}, {"point": "Haulage and support: about 188 loads of 16 t a day - number of tippers from cycle time (e.g. 9 in-pit tippers; more if delivering to the projects); dozer, wheel loader, rock breaker, water tanker, crusher/ screen if aggregate needed", "marks": 4}, {"point": "Life: 5,000,000 / 3000 = about 1667 working days; / 300 = about 5.6 years (about 6 years)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 18,
    1944, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["No density, swell or machine data are given: the model answer states its assumptions (quartzite SG 2.7, swell factor 1.5) - other stated, reasonable assumptions are accepted."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Mining", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mining2013-case1', 2, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 11.0, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.5, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.5, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I
Assume that you are a mining engineer working for Druk Satair Corporation Limited. The company intends to operate a stone quarry located at Kamichu, Wangdue. The site was assessed to be feasible for operation and has the following details.
- Mineable reserve of the quartzite deposit is 5 million MT.
- Average thickness of overburden is 10 m, distributed over an area of 300 m x 100 m.
- The site is accessible by a farm road up to its base; an additional access road of 1 km must be built to reach the top of the deposit.
- The proposed site is a gently sloping, protruding ridge with a dry depression on both sides.
You are assigned the work to process and prepare a preliminary plan. Explain your work based on the following questions.

3. Calculate the quantity of overburden and the stripping ratio. (9 marks)', 'Overburden volume = area x thickness = 300 m x 100 m x 10 m = 300,000 m³ (bank, in place). After excavation it swells (assume about 30% for soil and weathered rock), so about 390,000 m³ loose must be dumped; at an assumed density of 2.0 t/m³ the overburden weighs about 600,000 t.
Mineral volume = 5,000,000 t / 2.7 t/m³ = about 1,851,850 m³.
Stripping ratio (overburden : mineral):
- by volume: 300,000 / 1,851,850 = about 0.16 : 1;
- in cubic metres per tonne: 300,000 / 5,000,000 = 0.06 m³ of overburden per tonne of quartzite (about 0.12 t per tonne by weight).
The ratio is very low, so the deposit is well suited to opencast quarrying.', null, '[{"point": "Overburden = 300 x 100 x 10 = 300,000 m³ (in place); about 390,000 m³ loose (swell about 1.3) to be dumped", "marks": 3}, {"point": "Mineral volume = 5,000,000 / 2.7 = about 1,851,850 m³", "marks": 2}, {"point": "Stripping ratio: 300,000 / 1,851,850 = about 0.16 : 1 (m³ : m³), or 300,000 / 5,000,000 = 0.06 m³ per tonne; low - favourable for opencast", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 9,
    972, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["No density, swell or machine data are given: the model answer states its assumptions (quartzite SG 2.7, swell factor 1.5) - other stated, reasonable assumptions are accepted."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Mining", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mining2013-case1', 3, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'C1Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'C1Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.5, 1 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II
A company intends to operate a quartzite stone quarry at Kamichu, Wangdue. The site was assessed to be feasible for operation and has the following details.
- Mineable reserve of the quartzite deposit is 5 million MT.
- Average thickness of overburden is 10 m, distributed over an area of 300 m x 100 m.
- The site is accessible by a farm road up to its base; an additional access road of 1 km must be built to reach the top of the deposit.
- The proposed site is a gently sloping, protruding ridge with a dry depression on both sides.
All the processing formalities of the quarry are complete and the work order to start operation of the quarry has been issued. The company has all the manpower and machinery ready to commence operation. You are appointed as the mines manager by the company and will have to start the operation of the new quarry. Answer the following questions related to the operation of the quarry.

1. Explain the material winning method and the machines you are going to deploy to extract the materials. You may also include the machine cycle time and design the work accordingly. You can make your own assumptions if necessary. (18 marks)', 'Winning method: opencast, top-down benching of the quartzite ridge with 5 m high benches at least 5 m wide. After topsoil and overburden removal, each bench is drilled and blasted (crawler drill, 76 mm holes, burden 2.5 m x spacing 3 m, ANFO with emulsion primers and non-electric delays); the broken rock is loaded by hydraulic excavators into tippers and hauled to the crusher or stockpile; oversize boulders are broken by a hydraulic rock breaker, not by plaster shooting.
Machines: 1 crawler drill with compressor (+1 standby); 3 hydraulic excavators (1.2 m³); tippers (16 t); 1 bulldozer; 1-2 wheel loaders at the stockpile; 1 rock breaker; 1 water tanker; crushing and screening plant if aggregate is required.
Cycle-time design (assumptions: SG 2.7, loose density 1.8 t/m³, haul 1 km to the crusher):
- Excavator: bucket load = 1.2 x 0.85 = 1.02 m³ loose = about 1.84 t; passes to fill a 16 t tipper = 16 / 1.84 = about 9; loading time = 9 x 25 s = about 3.75 min. Excavator output = (3600 / 25) x 1.02 x 0.75 x 1.8 = about 200 t per hour.
- Tipper cycle: spotting 0.5 min + loading 3.75 min + loaded haul 1 km (15 km/h) 4 min + dumping 1 min + empty return (20 km/h) 3 min = about 12.25 min, i.e. about 4.9 trips an hour = about 78 t per hour per tipper.
- Matching: tippers per excavator = 200 / 78 = about 2.6, so 3 tippers per excavator keep it busy.
- Production: target 3000 t in 7 effective hours = about 430 t per hour; excavators = 430 / 200 = 2.15, so 3 excavators with 9 tippers (3 each); drilling about 30 holes a day. Work is organised so that while one bench is being loaded, the next bench is drilled and charged, and blasting is done at a fixed time (e.g. at the lunch break) when everyone is clear.', null, '[{"point": "Method: opencast, top-down benching (5 m benches), drilling and blasting, loading by excavator, haulage by tippers to crusher/ stockpile; secondary breaking by rock breaker", "marks": 5}, {"point": "Machines: crawler drill + compressor, explosives, hydraulic excavators, tippers, dozer, wheel loader, rock breaker, water tanker, crusher", "marks": 4}, {"point": "Cycle time worked out: e.g. excavator 25 s cycle, about 9 passes (3.75 min) to fill a 16 t tipper; tipper cycle = load + haul + dump + return + spot (about 12 min); trips per hour and output per tipper", "marks": 5}, {"point": "Matching: excavator about 200 t/h, tipper about 78 t/h - about 3 tippers per excavator; numbers for 3000 t/day (3 excavators, 9 tippers)", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 18,
    1944, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["No density, swell or machine data are given: the model answer states its assumptions (quartzite SG 2.7, swell factor 1.5) - other stated, reasonable assumptions are accepted."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Mining", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mining2013-case2', 1, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 11.0, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.5, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.5, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II
A company intends to operate a quartzite stone quarry at Kamichu, Wangdue. The site was assessed to be feasible for operation and has the following details.
- Mineable reserve of the quartzite deposit is 5 million MT.
- Average thickness of overburden is 10 m, distributed over an area of 300 m x 100 m.
- The site is accessible by a farm road up to its base; an additional access road of 1 km must be built to reach the top of the deposit.
- The proposed site is a gently sloping, protruding ridge with a dry depression on both sides.
All the processing formalities of the quarry are complete and the work order to start operation of the quarry has been issued. The company has all the manpower and machinery ready to commence operation. You are appointed as the mines manager by the company and will have to start the operation of the new quarry. Answer the following questions related to the operation of the quarry.

2. Bhutan is a country of GNH and environmental conservation is one of its underpinning principles. Explain how you are going to make the quarry operation environment-friendly and what plan you are going to implement. Assume there is a public complaint about dust generation and noise pollution. How are you going to address this? Use appropriate diagrams if necessary. (18 marks)', 'Environment-friendly operation (Environmental Management Plan): work strictly within the lease area and the conditions of the environmental clearance; clear vegetation only as needed, in stages; strip and stockpile topsoil separately for later use; place overburden in the designated dry depressions in layers, compacted, with toe walls, gabion/ check dams and terraces, and revegetate them; build garland drains around the quarry and dumps leading to settling ponds so that silt does not reach streams or the river; keep oil, fuel and waste in bunded areas and dispose of them properly; plant a green belt along the boundary and road; reclaim worked-out benches progressively (backfill, topsoil, native plants); monitor air, water, noise and vibration and report to the authorities; keep the restoration bond and closure plan up to date. (Diagram: plan showing garland drain, settling pond, dumps with toe wall, green belt and sprinkler points.)
Dust control: regular water sprinkling of haul roads, working faces and stockpiles by a water tanker (more often in the dry season); wet drilling or drills with dust collectors; water sprays and enclosures at the crusher, screens and conveyor transfer points; tarpaulin covers on loaded trucks and speed limits; gravel or blacktop surfacing of the road near houses; wheel washing at the exit; a green belt of trees as a dust barrier; masks for workers.
Noise and vibration control: controlled blasting - correct burden, spacing and stemming, the minimum charge per delay, delay/ shock-tube initiation, no overcharging, muffling mats where needed; blasting only at fixed daytime hours with warning sirens and guards; a rock breaker instead of plaster shooting for boulders; well-maintained machines with silencers; enclosed or barrier-screened crusher; no night operation near settlements; earth bunds or berms as noise barriers.
Addressing the complaint: meet the affected households and local leaders promptly, listen and explain the measures; set up a grievance redress system and a contact person; monitor dust, noise and ground vibration at the nearest houses and share the results; keep levels within the National Environment Commission standards; repair or compensate any damage; and review the measures if complaints continue. This shows respect for the community and the GNH principle of conservation.', null, '[{"point": "Environment-friendly plan: follow the EC/ EMP conditions; clear vegetation in stages; save topsoil; stable dumps in the depressions with toe walls/ check dams; garland drains and settling ponds; protect streams; progressive reclamation and plantation; green belt; waste and oil management; monitoring and reporting", "marks": 6}, {"point": "Dust control: water sprinkling of haul roads, faces and stockpiles; wet drilling or dust collectors; water sprays/ enclosures at the crusher and transfer points; covered (tarpaulin) trucks, speed limits, paved road near houses; green belt; PPE for workers", "marks": 5}, {"point": "Noise and vibration control: controlled blasting (proper design, delays/ shock tube, limited charge per delay, good stemming), fixed daytime blasting with warning, rock breaker instead of plaster shooting, maintained machines with silencers, crusher enclosure, no night work near settlements, earth berms/ barriers", "marks": 4}, {"point": "Addressing the complaint: meet the community, explain measures, grievance system, monitor dust/ noise/ vibration and share results, comply with NEC standards, compensate damage", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 18,
    1944, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["No density, swell or machine data are given: the model answer states its assumptions (quartzite SG 2.7, swell factor 1.5) - other stated, reasonable assumptions are accepted."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Mining", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mining2013-case2', 2, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 11.0, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.5, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.5, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II
A company intends to operate a quartzite stone quarry at Kamichu, Wangdue. The site was assessed to be feasible for operation and has the following details.
- Mineable reserve of the quartzite deposit is 5 million MT.
- Average thickness of overburden is 10 m, distributed over an area of 300 m x 100 m.
- The site is accessible by a farm road up to its base; an additional access road of 1 km must be built to reach the top of the deposit.
- The proposed site is a gently sloping, protruding ridge with a dry depression on both sides.
All the processing formalities of the quarry are complete and the work order to start operation of the quarry has been issued. The company has all the manpower and machinery ready to commence operation. You are appointed as the mines manager by the company and will have to start the operation of the new quarry. Answer the following questions related to the operation of the quarry.

3. What are the problems you are likely to face in operating the quarry? How will you overcome such problems? (9 marks)', 'Likely problems and remedies:
- Bench and slope failure, rockfalls and landslides, especially in the monsoon - design benches and overall slopes correctly, scale loose rock after each blast, keep berms and drains, monitor cracks, stop work in heavy rain.
- Surface runoff, erosion and siltation of streams - garland drains, settling ponds, check dams, stable dumps, quick revegetation.
- Community complaints about dust, noise, vibration and fly rock - controlled blasting, water sprinkling, green belt, grievance system.
- Machine breakdowns and delays in spare parts - preventive maintenance schedules, a stock of critical spares, standby machines, a trained mechanic.
- Shortage of skilled operators, blasters and supervisors - recruit and train local youth, certified blasters, refresher training.
- Supply, transport and storage of explosives - plan orders in advance, a licensed magazine with proper records and security.
- Water shortage on the ridge for dust suppression and drilling - water tanker, storage tanks, rainwater harvesting.
- Accidents (falls, vehicle accidents, misfires) - safety rules, PPE, traffic plan, first aid and training.
- Market and payment risks (demand changes, delays by the projects) - written supply contracts, stockpiling, diversify buyers.
- Damage to the access road by heavy trucks - regular maintenance, drainage, load limits.', null, '[{"point": "Problems (at least four): slope/ bench instability, rockfall and landslides in the monsoon; runoff and siltation; dust/ noise complaints; machine breakdowns and spare parts; shortage of skilled operators/ blasters; explosives supply and storage; water shortage on the ridge; accidents/ fly rock; market or payment delays; access road damage", "marks": 4.5}, {"point": "Solutions matched: proper bench design, scaling, drains; preventive maintenance and spares stock, standby machines; training and certified blasters; planned explosive orders and licensed magazine; water storage/ tanker; safety rules, PPE; stockpiling and contracts; road maintenance", "marks": 4.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 9,
    972, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["No density, swell or machine data are given: the model answer states its assumptions (quartzite SG 2.7, swell factor 1.5) - other stated, reasonable assumptions are accepted."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Mining", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mining2013-case2', 3, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.5, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A small barrier of stones, logs or gabions built across a gully or drain in a quarry area to slow runoff and trap sediment is called a', null, 'A check dam is a small dam across a minor channel or ditch that reduces water velocity and controls erosion and silting.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2013, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Demarcation pillar', false, 1), ('B', 'Haul road berm', false, 2), ('C', 'Check dam', true, 3), ('D', 'Tailings dam', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which machine digs continuously with a rotating wheel of buckets and suits very large outputs of soft material such as sand, clay or lignite?', null, 'A bucket-wheel excavator is a continuous digging machine for soft, unconsolidated material at very high output.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2013, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Motor grader', false, 1), ('B', 'Bucket-wheel excavator', true, 2), ('C', 'Dragline', false, 3), ('D', 'Shearer', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following statements about mining terms is correct?', null, 'Overburden is the soil and rock covering the deposit that must be removed before the mineral can be worked.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2013, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Overburden is the waste material lying over a mineral deposit', true, 1), ('B', 'Royalty is the cost of hiring mine machinery', false, 2), ('C', 'A berm is a vertical mine shaft', false, 3), ('D', 'Ore is any rock whatever its value', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In room-and-pillar (bord-and-pillar) mining, the pillars of coal or ore left in place mainly serve to', null, 'Pillars are left to hold up the roof between the rooms (bords); they may be partly extracted later.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2013, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'N4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'support the roof', true, 1), ('B', 'carry the ventilation fans', false, 2), ('C', 'drain mine water', false, 3), ('D', 'store explosives', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In ANFO, the proportion of fuel oil mixed with ammonium nitrate is about', null, 'ANFO is about 94% ammonium nitrate and 6% fuel oil (oxygen balanced).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2013, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'N5', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '1% by weight', false, 1), ('B', '25% by weight', false, 2), ('C', '50% by weight', false, 3), ('D', '6% by weight', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A royalty charged as a fixed amount for every tonne (or cubic metre) of mineral removed is called a', null, 'A specific (unit-based) royalty depends on quantity; an ad valorem royalty is a percentage of value.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2013, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'N6', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'profit-based royalty', false, 1), ('B', 'ad valorem royalty', false, 2), ('C', 'dead rent', false, 3), ('D', 'specific royalty', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A hill-top deposit with little overburden is usually worked', null, 'A summit deposit is opened from the top and worked downwards in benches, keeping the slopes stable and the roads short.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2013, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'N7', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'by block caving', false, 1), ('B', 'by longwall mining', false, 2), ('C', 'from the top downwards in benches (hillside quarrying)', true, 3), ('D', 'by sinking a vertical shaft from the summit', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Compared with a face in hard, competent rock, a quarry face in loose ground such as gravel, clay or debris should be cut', null, 'Loose, weak material has low shear strength, so it must stand at a flatter angle to stay stable.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2013, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'N8', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'vertically', false, 1), ('B', 'at a steeper slope', false, 2), ('C', 'with an overhang', false, 3), ('D', 'at a flatter slope', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A haul road rises 5 m over a horizontal distance of 80 m. Its gradient is', null, 'Gradient = rise : run = 5 : 80 = 1 in 16 (about 6.25%).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2013, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'N9', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '1 in 16', true, 1), ('B', '1 in 40', false, 2), ('C', '1 in 400', false, 3), ('D', '1 in 8', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A quarry has 400 000 m³ of overburden over 1 000 000 t of stone. The stripping ratio in cubic metres of overburden per tonne of stone is', null, '400 000 / 1 000 000 = 0.4 m³ of overburden per tonne of stone.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2013, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'N10', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '0.04', false, 1), ('B', '4.0', false, 2), ('C', '2.5', false, 3), ('D', '0.4', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Large boulders produced by a primary blast often cannot be handled by the loading equipment or crusher. Answer the following.

a) What is secondary breaking (secondary blasting), and why is it needed? (1 mark)', 'a) Secondary breaking (secondary blasting) is the breaking of oversize boulders, and sometimes toes, left after the primary blast. It is needed because large blocks cannot be loaded by the excavator, carried safely by trucks or accepted by the crusher opening, and they slow production.', null, '[{"point": "Breaking oversize boulders (and toes) left by the primary blast so that they fit the loader/ crusher and are safe to handle", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2013, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-mining2013-s5', 1, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'S5a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S5a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Large boulders produced by a primary blast often cannot be handled by the loading equipment or crusher. Answer the following.

b) Describe the two explosive methods of secondary blasting, with one drawback of each. (2 marks)', 'b) Pop (block-hole) shooting: a short hole is drilled into the boulder (with a jackhammer), charged with a small amount of explosive, stemmed and fired; it uses little explosive but needs drilling and can throw fly rock. Plaster (mud-cap) shooting: the charge is placed on the surface of the boulder, covered with clay or mud and fired; no drilling is needed, but it uses several times more explosive and causes loud noise, air blast and fly rock, so it is avoided near houses.', null, '[{"point": "Pop (block-hole) shooting - small hole drilled into the boulder, small charge, stemmed; plaster (mud-cap) shooting - charge placed on the boulder and covered with clay; drawbacks: drilling cost/ fly rock for pop shooting; much more explosive, loud air blast and noise for plaster shooting", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2013, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-mining2013-s5', 2, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'S5b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S5b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S5b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S5b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Large boulders produced by a primary blast often cannot be handled by the loading equipment or crusher. Answer the following.

c) Describe one non-explosive method and give two ways of reducing the need for secondary breaking. (2 marks)', 'c) Non-explosive method: a hydraulic rock breaker (hammer) fitted to an excavator breaks the boulder without explosives, with less noise and no fly rock (other methods: drop ball, expansive grout or hydraulic splitters). Ways to reduce secondary breaking: improve the primary blast design - correct burden and spacing for the rock, a suitable powder factor, adequate sub-drilling, good delay timing and stemming; drill holes accurately; and adapt the design to joints and hard bands.', null, '[{"point": "Hydraulic rock breaker (hammer) on an excavator, drop ball, expansive grout; reduce oversize by better primary blast design (correct burden/ spacing, smaller hole spacing, sub-drilling, delays, suitable powder factor) and accurate drilling", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2013, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-mining2013-s5', 3, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'S5c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S5c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S5c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S5c';
commit;
