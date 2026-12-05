-- ME Paper III (Technical, Environmental Science): BCSE 2010, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'environmental-science', 'Environmental Science' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'environmental-science') is null then raise exception 'unknown specialisation environmental-science'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Decomposers include', null, 'Bacteria and fungi break down dead organic matter and return nutrients to the soil.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Typed from a scan - compare with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Environmental Science", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'M2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Fungi', false, 1), ('B', 'Bacteria', false, 2), ('C', 'Animals', false, 3), ('D', 'Both bacteria and fungi', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Abiotic environment does not include', null, 'Plants are living (biotic); air, water and soil are abiotic (non-living) components.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Typed from a scan - compare with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Environmental Science", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'M3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Air', false, 1), ('B', 'Water', false, 2), ('C', 'Plants', true, 3), ('D', 'Soil', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is not biodegradable?', null, 'Aluminium foil is a metal and is not broken down by micro-organisms; vegetables, fruits and earthworms are organic.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Typed from a scan - compare with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Environmental Science", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'M4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Fruits', false, 1), ('B', 'Earthworms', false, 2), ('C', 'Aluminium foil', true, 3), ('D', 'Vegetables', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Air pollution is caused by', null, 'Smoke (particles and gases from burning) pollutes the air; loudspeakers cause noise pollution and insecticides mainly pollute soil and water.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Typed from a scan - compare with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Environmental Science", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'M5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Animals', false, 1), ('B', 'Loudspeakers', false, 2), ('C', 'Insecticides', false, 3), ('D', 'Smoke', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'If waste materials contaminate the source of drinking water, which of the following diseases will spread?', null, 'Typhoid is a water- and food-borne disease spread when faecal waste contaminates drinking water; malaria is spread by mosquitoes, scurvy and anaemia are deficiency conditions.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Typed from a scan - compare with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Environmental Science", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Scurvy', false, 1), ('B', 'Typhoid', true, 2), ('C', 'Anaemia', false, 3), ('D', 'Malaria', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following wastes cannot be decomposed by bacteria to form compost?', null, 'Plastics and polythene are not biodegradable; kitchen waste, dead plants and insect bodies are decomposed by micro-organisms.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Typed from a scan - compare with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Environmental Science", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'M7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Bodies of insects living in the soil', false, 1), ('B', 'Dead plants', false, 2), ('C', 'Plastic and polythene bags', true, 3), ('D', 'Kitchen wastes', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following problems is not created by noise pollution?', null, 'Noise causes hearing loss, stress, irritation and raised blood pressure; diarrhoea is caused by infection or contaminated food and water.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Typed from a scan - compare with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Environmental Science", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'M8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Irritation', false, 1), ('B', 'Diarrhoea', true, 2), ('C', 'Hypertension', false, 3), ('D', 'Deafness', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'When trees are cut, the amount of oxygen', null, 'Trees release oxygen by photosynthesis; cutting them reduces oxygen production (and carbon dioxide uptake).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Typed from a scan - compare with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Environmental Science", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'M9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Increases', false, 1), ('B', 'None of the above', false, 2), ('C', 'Decreases', true, 3), ('D', 'Remains the same', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is an example of non-renewable resources?', null, 'Coal and minerals form over millions of years and are used up; wind, water and vegetation are renewable.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Typed from a scan - compare with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Environmental Science", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'M10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Coal and minerals', true, 1), ('B', 'Wind', false, 2), ('C', 'Water', false, 3), ('D', 'Vegetation', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following soils is the best for plant growth?', null, 'Loam, a balanced mix of sand, silt and clay with humus, holds water and nutrients yet drains and aerates well.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Typed from a scan - compare with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Environmental Science", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'M11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M11' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Sandy soil', false, 1), ('B', 'Gravel', false, 2), ('C', 'Clay', false, 3), ('D', 'Loamy soil', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The death of the last individual of a species is called', null, 'A species is extinct when its last individual dies.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Typed from a scan - compare with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Environmental Science", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'M13', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M13' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Natural disaster', false, 1), ('B', 'Loss of species diversity', false, 2), ('C', 'Extinction', true, 3), ('D', 'Natural process', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which one of the following is not a fossil fuel?', null, 'Uranium is a nuclear fuel (a mineral), not a fossil fuel; natural gas, petrol (from oil) and coal come from ancient organisms.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Typed from a scan - compare with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Environmental Science", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'M14', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M14' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Natural gas', false, 1), ('B', 'Uranium', true, 2), ('C', 'Petrol', false, 3), ('D', 'Coal', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is the harm from the depletion of the Earth''s ozone layer?', null, 'Stratospheric ozone absorbs ultraviolet radiation; when it thins, more UV-B reaches the earth''s surface.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Typed from a scan - compare with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Environmental Science", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'M17', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M17' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'An increased amount of ultraviolet radiation will reach the earth''s surface', true, 1), ('B', 'The oxygen content of the atmosphere will decrease', false, 2), ('C', 'The average temperature of the earth''s surface will increase gradually', false, 3), ('D', 'Sea levels will rise as the polar ice caps gradually melt', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is a prime health risk associated with greater UV radiation through the atmosphere due to depletion of stratospheric ozone?', null, 'More UV-B raises the risk of skin cancer (and cataracts and weakened immunity).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Typed from a scan - compare with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Environmental Science", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'M19', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M19' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Increased skin cancer', true, 1), ('B', 'Increased liver cancer', false, 2), ('C', 'Damage to the digestive system', false, 3), ('D', 'Neurological disorder', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The most serious environmental effect posed by hazardous wastes is', null, 'Hazardous chemicals leaching from dumps and landfills into groundwater are hard to detect and clean up and threaten drinking water over long periods.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Typed from a scan - compare with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Environmental Science", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'M20', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M20' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Destruction of habitat', false, 1), ('B', 'Contamination of groundwater', true, 2), ('C', 'Increased use of land for landfills', false, 3), ('D', 'Air pollution', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M20';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is not a primary contributor to the greenhouse effect?', null, 'Carbon monoxide is a toxic air pollutant but not a significant direct greenhouse gas; CO2, CFCs and methane absorb infrared radiation.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Typed from a scan - compare with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Environmental Science", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'M21', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M21' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Chlorofluorocarbons', false, 1), ('B', 'Carbon dioxide', false, 2), ('C', 'Methane gas', false, 3), ('D', 'Carbon monoxide', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Municipal and industrial discharge pipes are examples of', null, 'A point source discharges pollution from a single, identifiable place such as a pipe or outfall; runoff from farms and streets is non-point.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Typed from a scan - compare with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Environmental Science", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'M22', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M22' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'None of the above', false, 1), ('B', 'Point sources of pollution', true, 2), ('C', 'Non-point sources of pollution', false, 3), ('D', 'Storm water drainage system', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M22';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The presence of high coliform counts in water indicates', null, 'Coliform bacteria, especially faecal (E. coli) coliforms, indicate contamination by human or animal faeces and the possible presence of pathogens.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Typed from a scan - compare with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Environmental Science", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'M23', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M23' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Contamination by human wastes', true, 1), ('B', 'Hydrocarbon contamination', false, 2), ('C', 'Decreased biological oxygen demand', false, 3), ('D', 'Phosphorus contamination', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M23';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'How is the biological oxygen demand affected by an increased presence of organic matter in water?', null, 'Micro-organisms use oxygen to break down organic matter, so more organic matter means a higher BOD.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Typed from a scan - compare with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Environmental Science", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'M24', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M24' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The oxygen demand decreases', false, 1), ('B', 'The oxygen demand increases', true, 2), ('C', 'None of the above', false, 3), ('D', 'The oxygen demand remains unchanged', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M24';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The stage in which biological processes are used to purify water in a wastewater treatment plant is called', null, 'Secondary treatment uses micro-organisms (activated sludge, trickling filters, ponds) to remove dissolved and suspended organic matter; primary treatment is physical settling.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Typed from a scan - compare with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Environmental Science", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'M25', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M25' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Primary sewage treatment', false, 1), ('B', 'Wastewater reduction', false, 2), ('C', 'Biochemical reduction', false, 3), ('D', 'Secondary sewage treatment', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M25';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following biomes exhibits the greatest diversity in plant species?', null, 'Tropical rain forests have the greatest plant species diversity of all biomes.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Typed from a scan - compare with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Environmental Science", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'M26', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M26' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Alpine', false, 1), ('B', 'Grassland', false, 2), ('C', 'Tropical rain forest', true, 3), ('D', 'Deciduous forest', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M26';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The Environmental Assessment Act of Bhutan was enacted on', null, 'The Environmental Assessment Act 2000 states that it comes into force on 14 July 2000 (13th day of the 5th month of the Iron Dragon year); its regulations date from April 2002.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key: the Act''s own text gives 14 July 2000 as the date it comes into force (Ecolex, https://www.ecolex.org/details/legislation/environmental-assessment-act-2000-lex-faoc061169/); the date the National Assembly passed it was not found - an expert should confirm option c. Typed from a scan - compare with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Environmental Science", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'M27', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M27' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '14 August 2000', false, 1), ('B', '4 April 2002', false, 2), ('C', '20 February 1999', false, 3), ('D', '14 July 2000', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M27';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Bhutan ratified the United Nations Framework Convention on Climate Change in', null, 'Bhutan ratified the UNFCCC in 1995.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Typed from a scan - compare with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Environmental Science", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'M30', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M30' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '1995', true, 1), ('B', '1993', false, 2), ('C', '1994', false, 3), ('D', '1992', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M30';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'What is a sanitary landfill? Explain.', 'A sanitary landfill is an engineered facility for the final disposal of solid waste on land, designed and operated so that the waste is isolated from the surrounding environment and causes no harm to public health or the environment. It differs from an open dump, where waste is simply thrown and left uncovered.
Main features:
1. Site selection: away from rivers, springs, drinking water sources and settlements, on stable land not prone to flooding or landslides, with suitable soil and access.
2. Liner: the base and sides are sealed with compacted clay and/or a synthetic membrane so that leachate (polluted liquid from the waste) cannot seep into the soil and groundwater.
3. Daily operation: waste is spread in thin layers, compacted by machines to save space, and covered with a layer of soil at the end of each day (forming cells). This controls odour, flies, rodents, stray animals, scattering by wind and fire.
4. Leachate and gas control: pipes collect leachate for treatment; landfill gas (mainly methane and carbon dioxide from anaerobic decomposition) is vented, flared or used for energy.
5. Closure and after-care: a final impermeable cover with topsoil and vegetation; groundwater, leachate and gas are monitored for many years.
In Bhutan the Memelakha landfill serves Thimphu; the aim is that only waste that cannot be reduced, reused, recycled or composted goes to landfill.', null, '[{"point": "Definition: an engineered site where solid waste is disposed of on land in a way that protects health and the environment - waste isolated from surroundings", "marks": 1}, {"point": "Siting and liner: away from water sources, settlements and flood/ unstable land; impermeable base liner (compacted clay/ geomembrane) to stop leachate reaching groundwater", "marks": 1}, {"point": "Operation: waste spread in thin layers, compacted and covered with soil daily (cells) - controls odour, flies, rodents, litter and fire", "marks": 1}, {"point": "Leachate collection and treatment; landfill gas (methane) vented, flared or used for energy; surface drainage", "marks": 1}, {"point": "Final cover, closure and monitoring of groundwater and gas; contrast with open dumping; e.g. Memelakha landfill, Thimphu", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Environmental Science", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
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
  values ('ME', 'short_answer', 'Is public consultation important in Environmental Impact Assessment (EIA)? Explain.', 'Yes. Public consultation is an essential part of EIA.
1. Right to participate: development projects affect the land, water, health and livelihoods of local people, so they have a right to be informed and to have their views considered. Consultation makes the process transparent and democratic, and EIA procedures require it.
2. Better information: local people know the area - springs and irrigation channels, grazing land, community forests, sacred sites, landslide-prone slopes, wildlife movements - which consultants may miss. Their concerns help define the scope of the study and suggest alternatives.
3. Better decisions and design: issues raised (for example loss of farmland, dust, traffic, access to water) lead to better mitigation measures, fair compensation and sharing of benefits such as jobs.
4. Fewer conflicts: people who are consulted early are more likely to accept the project; this avoids protests, court cases and costly delays.
5. Accountability: informed communities can monitor whether the developer follows the environmental management plan and report problems.
Example: before a hydropower project or a farm road is approved, public meetings with the affected Gewog and village communities record their concerns, which are reflected in the EIA report and the clearance conditions.', null, '[{"point": "Yes: affected people have a right to know and to be heard; required by EIA procedures (transparency, democratic decision-making)", "marks": 1}, {"point": "Brings local and traditional knowledge (water sources, sacred sites, grazing land, wildlife) and identifies concerns and alternatives at scoping", "marks": 1}, {"point": "Improves the quality of the EIA and the design: better mitigation, fair compensation, benefit sharing", "marks": 1}, {"point": "Reduces conflict, delays and later opposition; builds trust, ownership and acceptance of the project", "marks": 1}, {"point": "Accountability and monitoring: communities help check that the EMP is followed; example given (e.g. hydropower or road project in a Dzongkhag)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Environmental Science", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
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
  values ('ME', 'short_answer', 'Discuss some of the potential threats of climate change to Bhutan.', 'Bhutan contributes very little to greenhouse gas emissions but is highly vulnerable to climate change because of its fragile mountain environment and its dependence on climate-sensitive sectors.
1. Glacier melt and GLOFs: Himalayan glaciers in the north are retreating and glacial lakes are growing. A glacial lake outburst flood can destroy settlements, farms, roads and hydropower plants downstream - the 1994 Lugge Tsho outburst caused deaths and damage in Punakha.
2. Water resources and hydropower: hydropower is Bhutan''s main source of revenue. Changes in glacier melt and rainfall patterns change river flows (more in the short term, less in the long term, and more variable), affecting power generation, drinking water and irrigation; many springs are drying up.
3. Extreme weather and disasters: heavier and more intense monsoon rains bring flash floods, landslides and road blocks; windstorms damage houses; drier winters increase forest fires.
4. Agriculture and food security: most Bhutanese depend on farming; erratic rain, drought, hail, new pests and diseases reduce yields and threaten food security and rural incomes.
5. Biodiversity and forests: species shift to higher altitudes, alpine meadows and habitats shrink and invasive species spread; this affects ecosystem services and livelihoods such as cordyceps collection.
6. Health: warmer temperatures can spread vector-borne diseases such as malaria and dengue to higher altitudes; water-borne diseases rise after floods; heat stress.
These threats also hit tourism, infrastructure and the economy, so adaptation (early warning systems, climate-resilient infrastructure and farming, watershed protection) is a priority.', null, '[{"point": "Glacier retreat and glacial lake outburst floods (GLOFs), e.g. 1994 Lugge Tsho flood in Punakha; threat to settlements and hydropower downstream", "marks": 1}, {"point": "Water and hydropower: changes in river flows and seasonal water availability affect hydropower (main source of revenue), drinking water and irrigation; drying springs", "marks": 1}, {"point": "Extreme events: heavier monsoon rain, flash floods, landslides, windstorms damaging roads, farms and infrastructure; forest fires in dry winters", "marks": 1}, {"point": "Agriculture and food security: erratic rainfall, drought, new pests and diseases, crop losses for subsistence farmers", "marks": 1}, {"point": "Biodiversity, forests and health: upward shift of species, loss of alpine habitats; spread of vector-borne diseases (malaria, dengue) to higher altitudes; impacts on tourism and livelihoods", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Environmental Science", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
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
  values ('ME', 'short_answer', 'Mention some of the hazardous wastes that Bhutan generates and suggest their management.', 'Hazardous wastes generated in Bhutan include:
1. Medical (health-care) waste - used needles and other sharps, infectious waste (blood-stained dressings, cultures), body parts, expired and unused medicines and laboratory chemicals from hospitals, Basic Health Units and clinics.
2. Industrial hazardous waste - dust, slag and sludge from ferro-alloy, cement, calcium carbide and chemical industries; used oil and grease from workshops and vehicles.
3. Electronic waste - old computers, phones, televisions and fluorescent lamps containing lead, mercury and cadmium; used batteries, especially lead-acid vehicle batteries.
4. Agricultural chemicals - obsolete pesticides and empty pesticide containers.
Management:
1. Reduce and segregate at source: hazardous waste is kept separate from ordinary waste in labelled, colour-coded containers (e.g. for health-care waste) and stored safely.
2. Safe collection and transport by trained and licensed handlers.
3. Treatment and disposal: infectious health-care waste disinfected by autoclaving or burnt in a proper incinerator; sharps in sharps pits or encapsulated; chemicals neutralised; residues disposed of in a secure, lined landfill cell.
4. Recycling and take-back: used oil re-refined; lead-acid batteries and e-waste sent to authorised recyclers, or exported for recycling following the Basel Convention rules; take-back schemes by sellers (extended producer responsibility).
5. Laws and institutions: the Waste Prevention and Management Act 2009 and its regulations set duties for generators and handlers; agencies license, inspect and monitor; the polluter-pays principle applies; an inventory of hazardous waste and awareness and training for health workers, industries and the public.', null, '[{"point": "Examples: medical/ health-care waste (sharps, infectious waste, expired drugs) from hospitals and BHUs", "marks": 1}, {"point": "Examples: industrial wastes from ferro-alloy, cement, chemical and other industries (dust, slag, chemicals, used oil); e-waste (computers, phones, batteries, fluorescent lamps); used lead-acid batteries; pesticide containers and obsolete pesticides; laboratory chemicals", "marks": 1}, {"point": "Management at source: reduce, segregate at source by colour-coded containers, label, store safely; separate from municipal waste", "marks": 1}, {"point": "Treatment/ disposal: autoclaving/ incineration of infectious medical waste, sharps pits, encapsulation; secure (hazardous) landfill; recycling/ take-back of e-waste and batteries by authorised recyclers or export under the Basel Convention", "marks": 1}, {"point": "Legal and institutional: Waste Prevention and Management Act 2009 and its regulations, licensing and monitoring of handlers, polluter pays/ extended producer responsibility, awareness and training, inventory", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Environmental Science", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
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
  values ('ME', 'passage', 'Case I
Bhutan has set aside a huge chunk of land under Protected Areas (PAs) and these areas are under tremendous pressure from socio-economic development. Further, Bhutan has pledged to maintain 60 percent of its land under forest cover for all time to come. Given this scenario, answer the following:

1. Discuss the advantages and disadvantages of maintaining such PAs from the environmental point of view. (20 marks)', 'Advantages (environmental view):
1. Biodiversity conservation: PAs protect large, intact habitats and the species in them - Bengal tiger, snow leopard, takin, red panda, golden langur, black-necked crane, rare plants and medicinal herbs - and their genetic diversity. Biological corridors connect the PAs so animals can move and populations stay healthy.
2. Watershed and water: forests in PAs regulate the flow of rivers, recharge springs and keep water clean, supporting drinking water, irrigation and hydropower, which is the backbone of the economy.
3. Soil and disaster protection: vegetation on steep slopes reduces erosion, landslides, sedimentation of reservoirs and flash floods.
4. Climate: forests store and absorb carbon, keeping Bhutan carbon negative and helping it adapt to climate change.
5. Other benefits: ecotourism and recreation, scientific research and education, protection of sacred mountains, lakes and cultural landscapes, sustainable use of non-timber forest products, and international recognition.
Disadvantages:
1. Human-wildlife conflict: protected wildlife (wild pigs, deer, bears, tigers, leopards) raids crops and kills livestock, causing losses and anger among farmers living in or near PAs.
2. Restrictions on residents: limits on timber, firewood, grazing, land conversion and hunting reduce livelihood options.
3. Development limits: roads, power lines, mining and industries are restricted or cost more because of the extra environmental requirements, slowing development of remote communities.
4. Costs and enforcement: managing large PAs needs staff, money and equipment; poaching and illegal logging are hard to control in rugged terrain.
5. Unequal costs and benefits: local communities bear most costs while benefits (water, carbon, tourism revenue) go mainly to others, unless benefit sharing is arranged.', null, '[{"point": "Advantages: conserve biodiversity - habitats, endangered and endemic species (tiger, snow leopard, takin, red panda, black-necked crane), genetic resources; biological corridors link PAs", "marks": 5}, {"point": "Advantages: ecosystem services - watershed protection, clean and regular water for drinking, irrigation and hydropower; soil and slope protection against landslides and floods; carbon storage/ climate regulation (carbon-negative Bhutan)", "marks": 5}, {"point": "Advantages: ecotourism and recreation, research and education, cultural/ spiritual sites, non-timber forest products used sustainably, international reputation", "marks": 3}, {"point": "Disadvantages: human-wildlife conflict (crop raiding, livestock predation), restrictions on resource use (timber, grazing, land), limits on roads, power lines, mining and farm expansion", "marks": 4}, {"point": "Disadvantages: management costs, enforcement difficulties (poaching), possible conflicts with residents, unequal sharing of costs and benefits, opportunity cost of development forgone", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Environmental Science", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-envsci2010-case1', 1, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 12.0, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.0, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.0, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I
Bhutan has set aside a huge chunk of land under Protected Areas (PAs) and these areas are under tremendous pressure from socio-economic development. Further, Bhutan has pledged to maintain 60 percent of its land under forest cover for all time to come. Given this scenario, answer the following:

2. If you were the decision maker, would you allow or prohibit socio-economic development within the protected areas? Justify your answer. (15 marks)', 'Position: I would allow carefully controlled, sustainable socio-economic development within protected areas, but not development that destroys their core values.
Justification and conditions:
1. People live inside many PAs and depend on them. Under GNH, they have the same right to schools, health services, electricity, safe water, farm roads and income as other citizens. Prohibiting all development would be unfair and would turn people against conservation.
2. Zoning: each PA should have a management plan with zones - core zones strictly protected (no roads, settlements or extraction), and buffer and multiple-use zones where communities can farm, graze and build basic infrastructure.
3. Environmental safeguards: every project needs an EIA and environmental clearance, the least damaging route or site, small footprints, mitigation (e.g. wildlife crossings, slope stabilisation) and monitoring. Large mining, heavy industry and large dams should not be allowed in core areas.
4. Development that supports conservation: ecotourism and homestays, community forests and sustainable harvesting of non-wood forest products, cordyceps rules, payment for ecosystem services, and compensation or insurance for crop and livestock losses give people income and a reason to protect the PA.
5. Participation: communities should take part in planning and benefit from PA revenue.
Thus integrated conservation and development balances the GNH pillars of environmental conservation and socio-economic development; an outright ban or open development would both fail.', null, '[{"point": "Clear position taken (e.g. allow limited, sustainable development under conditions) with justification", "marks": 3}, {"point": "Zoning: core zones strictly protected; buffer/ multiple-use zones allow community development (farm roads, schools, BHUs, electricity, water supply) for people living inside PAs", "marks": 4}, {"point": "Conditions: EIA and environmental clearance, conservation management plans, minimal footprint, mitigation, monitoring; no large mining/ industry in core areas", "marks": 4}, {"point": "Justification: people live inside PAs and have a right to development (GNH, equity); integrated conservation and development - ecotourism, community forests, NWFP, payment for ecosystem services, compensation for wildlife damage give people a stake in conservation", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Environmental Science", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-envsci2010-case1', 2, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I
Bhutan has set aside a huge chunk of land under Protected Areas (PAs) and these areas are under tremendous pressure from socio-economic development. Further, Bhutan has pledged to maintain 60 percent of its land under forest cover for all time to come. Given this scenario, answer the following:

3. Given the pressure from the increase in population and development, will Bhutan be able to live up to its commitment of maintaining 60 percent of its land under forest cover for all time to come? Discuss. (15 marks)', 'The 60% minimum forest cover is a constitutional duty (Article 5 of the Constitution of the Kingdom of Bhutan, 2008: a minimum of 60 percent of the country''s total land shall be maintained under forest for all time). Today forest cover is about 70%, so there is a buffer.
Pressures that threaten it:
1. Population growth and urbanisation - land for housing, towns and industrial estates.
2. Infrastructure - hydropower projects, reservoirs, roads, farm roads and transmission lines clear forest.
3. Mining and quarrying, especially in the south.
4. Agriculture - expansion of farmland and commercial crops; grazing.
5. Demand for timber and firewood, forest fires, and climate change (pests, drought).
Why Bhutan can meet the commitment:
1. Strong commitment of the Kings, the Government and the people; conservation is a GNH pillar and part of Buddhist values.
2. Laws and institutions: the Forest and Nature Conservation Act, environmental assessment and clearance, compensatory afforestation, and penalties for illegal felling.
3. More than half the country is in protected areas and biological corridors.
4. Community forestry and sustainable forest management give people a stake in forests; plantations on degraded land.
5. Electricity and LPG replace firewood; rural-urban migration and fewer farming households reduce pressure in many areas; population density is low.
Conclusion: Bhutan can maintain at least 60% forest cover if it continues careful land-use planning, avoids unnecessary forest clearing, enforces laws, restores degraded land, controls forest fires and regularly monitors forest cover (e.g. national forest inventory). Without such efforts, the pressures could gradually erode the buffer, so vigilance is needed.', null, '[{"point": "Constitutional basis: Article 5 of the Constitution (2008) requires a minimum of 60% of land under forest cover for all time; present cover well above (about 70%) gives a buffer", "marks": 3}, {"point": "Pressures: population growth and urbanisation, hydropower, roads and transmission lines, mining, farm expansion, timber and firewood demand, forest fires, climate change", "marks": 4}, {"point": "Reasons it can be met: strong political and cultural commitment, Forest and Nature Conservation Act, PAs and corridors (over half the country), EIA/ clearance, compensatory afforestation, community forestry, alternative energy (electricity replacing firewood), low population density, rural-urban migration reducing pressure", "marks": 5}, {"point": "Balanced conclusion with conditions: possible if land-use planning, sustainable forest management, control of fires, monitoring of forest cover and enforcement continue", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Environmental Science", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-envsci2010-case1', 3, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'C1Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C1Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II
One of the emerging environmental problems in Bhutan is waste, due to the increase in population and socio-economic development. Currently, Bhutan is managing its solid waste by composting, landfill and incineration. Describe some advantages and disadvantages of the following methods:

1. Composting. (12 marks)', 'Composting is the controlled aerobic decomposition of organic waste (kitchen and food waste, vegetable waste from markets, garden waste) by micro-organisms into a stable, humus-like product called compost.
Advantages:
1. A large share of Bhutan''s municipal waste is organic, so composting greatly reduces the amount of waste sent to landfill and extends landfill life.
2. Compost is a valuable organic manure that improves soil structure and fertility and can replace chemical fertilisers - in line with organic farming goals.
3. Simple, low-cost technology that can be done at household, school, community or municipal level; creates some jobs.
4. Reduces methane that organic waste would produce in landfills, and reduces leachate.
Disadvantages:
1. Works only for biodegradable waste and needs good segregation at source; mixed waste gives poor compost contaminated with plastics, glass and heavy metals.
2. It is slow (weeks to months) and needs space, labour, turning and moisture control; cold winters slow it down.
3. If badly managed it produces odour, flies, rodents and leachate, causing complaints from neighbours.
4. Needs a market or users for the compost; quality and demand may be low.', null, '[{"point": "Definition: aerobic biological decomposition of organic (biodegradable) waste into humus-like compost", "marks": 2}, {"point": "Advantages: reduces volume of waste going to landfill (organic share of Bhutan''s waste is high), produces manure that improves soil and replaces chemical fertiliser, low cost and simple technology, can be done at home/ community, reduces methane from landfills, creates jobs", "marks": 5}, {"point": "Disadvantages: needs segregation at source; only biodegradable waste; slow (weeks to months); odour, flies, leachate if badly managed; needs space and labour; contaminated (plastic, glass, heavy metals) compost has low value; market for compost needed; cold climate slows it", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 12,
    1296, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Environmental Science", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-envsci2010-case2', 1, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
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
  values ('ME', 'passage', 'Case II
One of the emerging environmental problems in Bhutan is waste, due to the increase in population and socio-economic development. Currently, Bhutan is managing its solid waste by composting, landfill and incineration. Describe some advantages and disadvantages of the following methods:

2. Landfill. (12 marks)', 'A landfill is a site where waste is disposed of on land. A sanitary landfill is engineered: a lined base, waste compacted in layers and covered daily with soil, leachate and gas collection, and monitoring (e.g. Memelakha landfill for Thimphu). Open dumping is uncontrolled and should be avoided.
Advantages:
1. Can receive almost all types of mixed solid waste, and the residues of other methods (ash, rejects).
2. Simpler and usually cheaper to build and operate than incineration.
3. Landfill gas (methane) can be collected and used for energy.
4. A closed and restored landfill can be used as a park or green space.
Disadvantages:
1. Needs large areas of flat, stable land, which is scarce and costly in mountainous Bhutan; people oppose landfills near them.
2. Leachate can pollute groundwater, springs and rivers if the liner fails or the site is badly run.
3. Decomposing organic waste produces methane (a strong greenhouse gas), which can also cause fires and explosions.
4. Odour, flies, rodents, stray dogs and birds, and windblown litter; slope failures on steep sites.
5. Needs long after-care and monitoring after closure; resources in the waste are lost instead of being recycled.', null, '[{"point": "Definition: disposal of waste on land; sanitary landfill engineered with liner, daily cover, leachate and gas control vs open dumping", "marks": 2}, {"point": "Advantages: can take most kinds of mixed waste, relatively simple and cheaper than incineration, landfill gas can be used for energy, closed site can be reused (park), needed for residues from other methods", "marks": 5}, {"point": "Disadvantages: needs large land - scarce in mountainous Bhutan, siting conflicts; leachate pollutes groundwater/ rivers; methane emissions (greenhouse gas) and fire; odour, flies, stray dogs, birds; slope instability; long after-care; valuable materials lost", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 12,
    1296, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Environmental Science", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-envsci2010-case2', 2, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 7.0, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 3.0, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II
One of the emerging environmental problems in Bhutan is waste, due to the increase in population and socio-economic development. Currently, Bhutan is managing its solid waste by composting, landfill and incineration. Describe some advantages and disadvantages of the following methods:

3. Incineration. (12 marks)', 'Incineration is the controlled burning of waste at high temperature (usually above 850 degrees C) in a furnace, which converts it into ash, flue gases and heat.
Advantages:
1. Reduces the volume of waste by about 90% and its mass by about 70-80%, saving scarce landfill space.
2. Destroys pathogens and hazardous organic substances - the preferred method for infectious health-care waste (as used for hospital waste).
3. Heat can be recovered to produce steam or electricity (waste-to-energy).
4. Needs little land and treats waste quickly; reduces odour and pests compared with dumping.
Disadvantages:
1. High capital, operating and maintenance costs and need for skilled operators.
2. Air pollution: burning plastics and mixed waste releases dioxins, furans, heavy metals (mercury, lead), acid gases and particles unless costly pollution control equipment is used and monitored.
3. The ash (especially fly ash) is toxic and must be disposed of in a secure landfill.
4. Bhutan''s municipal waste is largely wet organic waste with low calorific value, so it burns poorly and may need extra fuel; small-scale or open burning is very polluting.
5. Discourages waste reduction and recycling, emits carbon dioxide, and the public often opposes incinerators.', null, '[{"point": "Definition: controlled burning of waste at high temperature, reducing it to ash, flue gas and heat", "marks": 2}, {"point": "Advantages: reduces waste volume by about 90% (mass about 70-80%), saves landfill space, destroys pathogens - suited to infectious medical waste, energy recovery possible, quick, small land area", "marks": 5}, {"point": "Disadvantages: high capital and operating cost and skilled staff; air pollution - dioxins, furans, heavy metals, particulates, acid gases - needs costly pollution control; toxic ash needs safe disposal; Bhutan''s waste is wet/ organic with low calorific value; discourages recycling; CO2 emissions", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 12,
    1296, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Environmental Science", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-envsci2010-case2', 3, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 7.0, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 3.0, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II
One of the emerging environmental problems in Bhutan is waste, due to the increase in population and socio-economic development. Currently, Bhutan is managing its solid waste by composting, landfill and incineration. Describe some advantages and disadvantages of the following methods:

4. Which method would you recommend for Bhutan, and why? (14 marks)', 'Recommendation: no single method is enough. Bhutan should use an integrated solid waste management system based on the waste hierarchy - reduce, reuse and recycle first, then composting, and landfill only for what is left - with incineration limited to special wastes.
1. Waste reduction and recycling: reduce plastics and packaging, reuse, and collect paper, cardboard, PET bottles, metals and glass for recycling through private and community enterprises.
2. Composting as the main treatment method for the organic fraction, which is the largest share of municipal waste: home composting in rural areas, community and school composting, and municipal composting plants in towns. It is cheap, simple, reduces the load on landfills and produces manure for farming, supporting Bhutan''s organic farming goals.
3. Sanitary landfill for residual waste only: open dumps should be upgraded to properly sited and engineered landfills (lined, covered daily, leachate and gas control), shared regionally where possible, because land is scarce.
4. Incineration only for infectious health-care waste and some hazardous waste, in proper incinerators or with autoclaving; it is not recommended for mixed municipal waste because of high cost, air pollution and the wet, low-calorific waste.
Why: this combination suits Bhutan''s small, dispersed settlements and waste composition, saves scarce land and money, protects air, water and health, and fits GNH values. It needs segregation at source, collection services, fees (polluter pays), awareness campaigns and enforcement of the Waste Prevention and Management Act 2009 and its regulations.', null, '[{"point": "Recommendation: an integrated approach following the waste hierarchy (reduce, reuse, recycle first) rather than one method", "marks": 3}, {"point": "Composting for the large organic fraction (at home, community and municipal level) with segregation at source - suits Bhutan''s waste composition and organic farming", "marks": 4}, {"point": "Sanitary landfill only for residual, non-recyclable waste (upgrade open dumps); incineration limited to medical/ hazardous waste in proper incinerators or autoclaves, not for mixed municipal waste", "marks": 4}, {"point": "Reasons and support: land scarcity, cost, pollution, small volumes and dispersed settlements; needs Waste Prevention and Management Act 2009 enforcement, awareness, recycling enterprises, fees, polluter pays", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 14,
    1512, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Environmental Science", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-envsci2010-case2', 4, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'C2Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C2Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 8.5, 1 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 3.5, 2 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C2Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which practice in a river catchment most reduces the risk of floods downstream?', null, 'Forests and their litter intercept rain and let it infiltrate, slowing runoff; clearing, ploughing down-slope and removing riverside vegetation speed runoff and erosion.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["New question written by Claude to replace a 2010 MCQ (see module notes); please check."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2010, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Keeping forest cover on the upper slopes so that rain soaks into the soil', true, 1), ('B', 'Removing riverside vegetation', false, 2), ('C', 'Ploughing straight up and down the slope', false, 3), ('D', 'Clearing forests for grazing on steep slopes', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Acid rain is formed mainly from which pair of gases?', null, 'Sulphur dioxide and nitrogen oxides from burning fuels are oxidised in the air to sulphuric and nitric acids, which fall as acid rain.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["New question written by Claude to replace a 2010 MCQ (see module notes); please check."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2010, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Oxygen and nitrogen', false, 1), ('B', 'Sulphur dioxide and nitrogen oxides', true, 2), ('C', 'Methane and ozone', false, 3), ('D', 'Carbon monoxide and methane', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In the hierarchy of hazard controls used in occupational health and safety, which control is the MOST effective?', null, 'The hierarchy runs elimination, substitution, engineering controls, administrative controls and finally PPE; removing the hazard is most effective.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["New question written by Claude to replace a 2010 MCQ (see module notes); please check."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2010, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Warning signs', false, 1), ('B', 'Administrative controls such as rotating workers', false, 2), ('C', 'Elimination of the hazard', true, 3), ('D', 'Personal protective equipment', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Strategic Environmental Assessment (SEA) is applied mainly to', null, 'SEA assesses the environmental effects of policies, plans and programmes early in decision-making; EIA is applied to individual projects.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["New question written by Claude to replace a 2010 MCQ (see module notes); please check."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2010, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'N4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Policies, plans and programmes', true, 1), ('B', 'Daily operation of a factory', false, 2), ('C', 'Monitoring air quality at a site', false, 3), ('D', 'Individual construction projects only', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N4';
commit;
