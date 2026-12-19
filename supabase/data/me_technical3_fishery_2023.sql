-- ME Paper III (Technical, Fishery Science): BCSE 2023, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'fishery-science', 'Fishery Science' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'fishery') is null then raise exception 'unknown specialisation fishery'; end if; end $$;
delete from public.paper_blueprint_sections where paper_id = (select id from public.exam_papers where code = 'me-technical-3') and subject_group_id is not distinct from null and specialisation_id is not distinct from (select id from public.specialisations where code = 'fishery');
insert into public.paper_blueprint_sections (paper_id, subject_group_id, specialisation_id, topic_slug, sort_order, title, question_type, question_count, marks_each, answer_any, source) values ((select id from public.exam_papers where code = 'me-technical-3'), null, (select id from public.specialisations where code = 'fishery'), null, 1, 'Section A Part I: Multiple choice questions', 'mcq', 30, 1, null, 'BCSE 2023 Main Examination, Technical Paper III, Fishery Science');
insert into public.paper_blueprint_sections (paper_id, subject_group_id, specialisation_id, topic_slug, sort_order, title, question_type, question_count, marks_each, answer_any, source) values ((select id from public.exam_papers where code = 'me-technical-3'), null, (select id from public.specialisations where code = 'fishery'), null, 2, 'Section A Part II: Short answer questions', 'short_answer', 4, 5, null, 'BCSE 2023 Main Examination, Technical Paper III, Fishery Science');
insert into public.paper_blueprint_sections (paper_id, subject_group_id, specialisation_id, topic_slug, sort_order, title, question_type, question_count, marks_each, answer_any, source) values ((select id from public.exam_papers where code = 'me-technical-3'), null, (select id from public.specialisations where code = 'fishery'), null, 3, 'Section B: Case study (answer either Case I or Case II)', 'passage', 2, 50, 1, 'BCSE 2023 Main Examination, Technical Paper III, Fishery Science');
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'When more than single species of fish is cultured at a time, then the type of culture is called as:', null, 'Polyculture: two or more compatible species stocked together in one pond (e.g. composite carp culture).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Fishery Science", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'M1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Sericulture', false, 1), ('B', 'Aquaculture', false, 2), ('C', 'Monoculture', false, 3), ('D', 'Polyculture', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is NOT an Exotic/Chinese Carp?', null, 'Mrigal (Cirrhinus mrigala) is an Indian major carp; crucian, silver and common carps are exotic/ Chinese carps.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Fishery Science", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'M2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Silver Carp', false, 1), ('B', 'Crucian Carp', false, 2), ('C', 'Mrigal', true, 3), ('D', 'Common Carp', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which fish species is known for its migratory behavior?', null, 'Mahseers make seasonal upstream-downstream migrations for spawning and feeding in Himalayan rivers.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Fishery Science", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'M3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Tilapia', false, 1), ('B', 'Mrigal', false, 2), ('C', 'Stone roller', false, 3), ('D', 'Mahseer', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is the common name of Schizothorax sps?', null, 'Schizothorax species are the snow trouts (asala) of Himalayan rivers.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Fishery Science", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'M4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Trout Barb', false, 1), ('B', 'Brown Trout', false, 2), ('C', 'Himalayan Trout', false, 3), ('D', 'Snow Trout', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is the term for the scientific study of fish?', null, 'Ichthyology is the study of fishes; limnology is the study of inland waters.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Fishery Science", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'M5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Ornithology', false, 1), ('B', 'Ichthyology', true, 2), ('C', 'Herpetology', false, 3), ('D', 'Limnology', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In which country was the 2nd International Mahseer Conference held?', null, 'The 2nd International Mahseer Conference was held at Chiang Mai, Thailand, in February 2020 (the first was in Paro, Bhutan, December 2018).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Fishery Science", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Thailand', true, 1), ('B', 'India', false, 2), ('C', 'Bhutan', false, 3), ('D', 'Nepal', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is the term for the removal of excess fish from a fish population to improve growth and yield in aquaculture?', null, 'Thinning (partial harvesting) removes surplus fish so that the remaining stock grows faster.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Fishery Science", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'M7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Thinning', true, 1), ('B', 'Spawning', false, 2), ('C', 'Grading', false, 3), ('D', 'Stocking', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which agency in Bhutan is responsible for promoting and development of warm water aquaculture?', null, 'The aquaculture centre at Gelephu (National (Research and) Development Centre for Aquaculture) leads warm-water (carp) aquaculture; the riverine and lake fisheries centre deals with cold-water and capture fisheries.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Fishery Science", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'M8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Regional Fish Monitoring Centre', false, 1), ('B', 'National Research and Development Centre for Riverine and Lake Fisheries', false, 2), ('C', 'National Development Centre for Aquaculture', true, 3), ('D', 'National Fish Conservation Centre', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is the process of initiating breeding in fish through the administration of pituitary extracts commonly known as?', null, 'Hypophysation: injection of pituitary gland extract to induce ovulation and spawning.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Fishery Science", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'M9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Hypophysation', true, 1), ('B', 'Induced spawning', false, 2), ('C', 'Ovulation control', false, 3), ('D', 'Hormonal synchronization', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What type of lake is characterized by low primary productivity and nutrient levels?', null, 'Oligotrophic lakes are nutrient-poor, clear and of low productivity.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Fishery Science", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'M10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Oligotrophic lake', true, 1), ('B', 'Mesotrophic lake', false, 2), ('C', 'Eutrophic lake', false, 3), ('D', 'Hypertrophic lake', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is typically NOT considered a food fish?', null, 'The guppy is a small ornamental/ mosquito-control fish, not a food fish.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Fishery Science", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'M11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M11' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Sea Bass', false, 1), ('B', 'Sardine', false, 2), ('C', 'Common Carp', false, 3), ('D', 'Guppy', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Fish that migrate from freshwater to saltwater are known as:', null, 'Catadromous fish (e.g. freshwater eels) live in freshwater and migrate to the sea to spawn.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Fishery Science", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'M13', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M13' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Anadromous', false, 1), ('B', 'Catadromous', true, 2), ('C', 'Potamodromous', false, 3), ('D', 'Diadromous', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is the primary purpose of reducing water temperature during live fish transport?', null, 'Cooling lowers metabolism, so the fish use less oxygen and excrete less ammonia and CO2 during transport.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Fishery Science", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'M14', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M14' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'To lower pH', false, 1), ('B', 'To increase fish metabolism', false, 2), ('C', 'To decrease fish metabolism', true, 3), ('D', 'To keep the fish cool and fresh', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is the top aquaculture producer in the world?', null, 'China produces well over half of the world''s aquaculture output (FAO).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Fishery Science", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'M15', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M15' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'India', false, 1), ('B', 'Russia', false, 2), ('C', 'The USA', false, 3), ('D', 'China', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is the scientific name of Golden Mahseer?', null, 'Golden mahseer is Tor putitora.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Fishery Science", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'M16', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M16' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Tor putitora', true, 1), ('B', 'Tor mosal', false, 2), ('C', 'Tor khudree', false, 3), ('D', 'Tor tor', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which factor does NOT affect the degree of fish spoilage?', null, 'Temperature, fish size and physical damage all affect spoilage, so ''none of the above'' is correct.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Fishery Science", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'M17', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M17' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Size of the fish', false, 1), ('B', 'None of the above', true, 2), ('C', 'Temperature', false, 3), ('D', 'Physical damage', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What does MSY stand for in fisheries management?', null, 'MSY = Maximum Sustainable Yield: the largest catch that can be taken year after year without depleting the stock.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Fishery Science", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'M18', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M18' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Minimum Social Yield', false, 1), ('B', 'Minimum Sustainable Yield', false, 2), ('C', 'Maximum Social Yield', false, 3), ('D', 'Maximum Sustainable Yield', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Sharks belong to which class of fish?', null, 'Sharks are cartilaginous fishes (class Chondrichthyes).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Fishery Science", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'M19', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M19' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Acanthodians', false, 1), ('B', 'Chondrichthyes', true, 2), ('C', 'Placoderms', false, 3), ('D', 'Osteichthyes', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What term is used for microscopic organisms that float near the surface of the water?', null, 'Plankton are small drifting organisms (phytoplankton and zooplankton).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Fishery Science", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'M20', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M20' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Jellyfish', false, 1), ('B', 'Littoral', false, 2), ('C', 'Plankton', true, 3), ('D', 'Benthic', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M20';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What does the catch per unit effort (CPUE) data provide a measure of?', null, 'CPUE is an index of relative abundance: it rises and falls with stock size but does not give absolute numbers.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Fishery Science", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'M21', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M21' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Fishing effort', false, 1), ('B', 'Absolute stock abundance', false, 2), ('C', 'Relative stock abundance', true, 3), ('D', 'None of the above', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Among the listed fish species, which one primarily acts as a scavenger?', null, 'Magur (Clarias batrachus) is a bottom-dwelling, omnivorous catfish that feeds on dead and decaying matter.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Fishery Science", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'M22', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M22' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Magur', true, 1), ('B', 'Silver Carp', false, 2), ('C', 'Catla', false, 3), ('D', 'Rohu', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M22';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In the context of disease in fish, which of the following represents the three important factors involved in the disease interaction?', null, 'Disease results from the interaction of host, pathogen and environment (Snieszko''s three circles).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Fishery Science", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'M23', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M23' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Environment, host, and pathogen', true, 1), ('B', 'Pathogen, host, and Benthos', false, 2), ('C', 'Environment, fish pond, and water', false, 3), ('D', 'Oxygen, carbon-dioxide, and water', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M23';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is the most modern method of fish preservation?', null, 'Freezing (quick freezing and frozen storage) is the most modern of the listed methods; drying and salting are traditional and chilling is short-term.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Fishery Science", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'M25', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M25' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Drying', false, 1), ('B', 'Freezing', true, 2), ('C', 'Salting', false, 3), ('D', 'Chilling', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M25';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What fish species can be used for biological control of mosquitoes?', null, 'Gambusia (mosquito fish) feeds on mosquito larvae.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Fishery Science", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'M26', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M26' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Carp', false, 1), ('B', 'Gambusia', true, 2), ('C', 'Eel', false, 3), ('D', 'Chocolate Mahseer', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M26';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is the scientific name of the Siberian sturgeon?', null, 'Siberian sturgeon is Acipenser baerii (the species farmed in Bhutan); Huso huso is beluga, O. mykiss is rainbow trout.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Fishery Science", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'M27', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M27' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Huso huso', false, 1), ('B', 'Oncorhynchus mykiss', false, 2), ('C', 'Acipenser baerii', true, 3), ('D', 'Acipenser sturio', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M27';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What are the objectives of fisheries management?', null, 'Management aims at sustainable yield, economic yield and keeping enough spawning stock.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Fishery Science", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'M28', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M28' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'MSY (Maximum Sustainable Yield)', false, 1), ('B', 'MEY (Maximum Economic Yield)', false, 2), ('C', 'All of the above', true, 3), ('D', 'Maintenance of minimum spawning stock', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M28';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In fish reproduction, what does the term “broadcast spawning” refer to?', null, 'Broadcast spawners release eggs and sperm into the water at the same time; fertilisation is external.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Fishery Science", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'M29', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M29' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Sequential hermaphroditism', false, 1), ('B', 'The development of embryos inside the female’s body', false, 2), ('C', 'Parental care of eggs and fry', false, 3), ('D', 'The release of eggs and sperm into the water simultaneously', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M29';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is the term for the specialized organ in some fish species that allows them to detect changes in water pressure and vibrations?', null, 'The lateral line system detects water movements, vibrations and pressure changes.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Fishery Science", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'M30', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M30' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Swim bladder', false, 1), ('B', 'Lateral line', true, 2), ('C', 'Otolith', false, 3), ('D', 'Weberian apparatus', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M30';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Explain the principle of aquaculture (5 marks)', 'Aquaculture is the farming of aquatic organisms (fish, prawns, molluscs, plants) in which people intervene in the rearing process to increase production - by stocking, feeding and protecting the animals - and own the stock being farmed. Its basic principle is to raise more fish per unit area than nature would, by controlling the conditions of growth. (1) Control of the environment: select a suitable site (water supply, soil that holds water), prepare the pond (drying, liming, removing predators and weeds) and keep water quality (temperature, dissolved oxygen, pH, ammonia) within the range the species needs. (2) Right species and seed: culture fast-growing, hardy, marketable species that accept artificial feed and breed in captivity, stock healthy seed at a density matched to the pond''s carrying capacity, and combine species that use different food niches (e.g. composite carp culture). (3) Increase the food supply: fertilise with manure and inorganic fertiliser to grow plankton, and give supplementary or complete feed. (4) Protect and harvest: prevent disease and predators, monitor growth and harvest at market size. Good aquaculture also uses land, water and feed efficiently and avoids harming the environment, so it is sustainable.', null, '[{"point": "Definition: farming of aquatic organisms with human intervention (stocking, feeding, protection) and ownership of the stock", "marks": 1}, {"point": "Principle 1: control of the culture environment - suitable site, water quality, pond preparation", "marks": 1}, {"point": "Principle 2: choice of suitable species and quality seed; stocking density and species combination matched to the natural food/ carrying capacity", "marks": 1}, {"point": "Principle 3: enhancing food supply - fertilisation for natural food and supplementary/ formulated feed", "marks": 1}, {"point": "Principle 4: health management and harvesting; sustainability (efficient use of land, water, feed; minimal environmental impact)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Fishery Science", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'S1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'S1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'What is overfishing, and why is it a concern in fisheries management? (5 marks)', 'Overfishing is harvesting fish from a stock faster than the stock can replace itself through reproduction and growth, so that the stock shrinks below the level that gives the maximum sustainable yield. Growth overfishing happens when fish are caught before they have grown to a good size (often due to small mesh); recruitment overfishing happens when so many adults are removed that too few young enter the fishery; ecosystem overfishing changes the balance of species in the ecosystem. It is a concern because: stocks can collapse and take many years to recover (e.g. Atlantic cod); biodiversity and food webs are disturbed and endangered species (such as mahseer in Himalayan rivers) can be lost; average size and catch per unit effort fall, so fishers'' incomes, jobs and the protein supply of poor communities fall; and fishing becomes more costly and conflicts rise. Managers therefore use catch and effort limits, size and mesh limits, closed seasons and areas, licensing (as in Bhutan''s fishing rules) and community-based management to keep fishing sustainable.', null, '[{"point": "Definition: catching fish faster than the stock can replace itself by reproduction and growth (catch beyond MSY)", "marks": 1}, {"point": "Types: growth overfishing (fish caught too small), recruitment overfishing (spawning stock reduced so recruitment falls), ecosystem overfishing", "marks": 1}, {"point": "Concern - ecological: stock collapse, loss of biodiversity, changes in food webs, loss of large/ old spawners", "marks": 1.5}, {"point": "Concern - socio-economic: lower catches and incomes, food and nutrition insecurity, conflicts; harder and costlier recovery", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Fishery Science", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'S2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'S2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Explain the concept of “bycatch” in commercial fishing. (5 marks)', 'Bycatch is the part of a catch that fishers did not intend to take: non-target fish species, undersized juveniles of the target species, and other animals such as turtles, dolphins, seabirds and sharks. Much of it is thrown back (discards), usually dead or dying. It happens mainly with non-selective gears - bottom trawls (especially shrimp trawls), gill nets, longlines and purse seines around floating objects - and with small meshes or fishing in nursery grounds. Bycatch wastes food, kills young fish that would have formed future catches, threatens protected and endangered species and changes ecosystems. It can be reduced by selective gear (larger or square meshes, bycatch reduction devices, turtle excluder devices, circle hooks), closed areas and seasons, bycatch limits and observers, and by using unavoidable bycatch rather than discarding it, as the FAO Code of Conduct for Responsible Fisheries recommends.', null, '[{"point": "Definition: the part of the catch that is not the target species/ size - unwanted fish, juveniles, and non-fish animals (turtles, dolphins, seabirds, sharks)", "marks": 1.5}, {"point": "Causes: non-selective gears such as trawls, gill nets, longlines; wrong mesh size, fishing in nursery areas", "marks": 1}, {"point": "Problems: discards (often dead), waste of resources, threat to endangered species, harm to juveniles and future stocks, ecosystem damage", "marks": 1.5}, {"point": "Reduction: selective gear (larger/ square mesh, bycatch reduction devices, turtle excluder devices), closed areas/ seasons, bycatch quotas, using rather than discarding (FAO Code of Conduct)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Fishery Science", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'S3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'S3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Briefly explain the following: (5 marks)

a) Sustainable fisheries (1 mark)', 'a) Sustainable fisheries: fishing at a level the stock can replace by growth and reproduction (at or below MSY), without damaging the ecosystem, so that fish, jobs and food remain available for future generations.', null, '[{"point": "Fishing that keeps catches within what the stock can replace, protecting the ecosystem and livelihoods for future generations", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Fishery Science", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-fish2023-s4', 1, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'S4a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'S4a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S4a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Briefly explain the following: (5 marks)

b) Selective breeding (1 mark)', 'b) Selective breeding: choosing as parents only the fish with desired traits (fast growth, good body shape, disease resistance) and breeding them generation after generation, so the farmed strain improves (e.g. GIFT tilapia).', null, '[{"point": "Choosing parents with desirable traits (growth, disease resistance) to breed, improving the stock over generations", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Fishery Science", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-fish2023-s4', 2, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'S4b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'S4b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S4b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Briefly explain the following: (5 marks)

c) Monoculture (1 mark)', 'c) Monoculture: culture of only one species in a pond or farm, e.g. rainbow trout in raceways.', null, '[{"point": "Culture of a single species in a pond or farm (e.g. trout)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Fishery Science", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-fish2023-s4', 3, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'S4c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'S4c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S4c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Briefly explain the following: (5 marks)

d) Spawning (1 mark)', 'd) Spawning: the release of eggs by the female and milt (sperm) by the male, usually followed by external fertilisation; it may be natural or induced by hormones.', null, '[{"point": "Release (and fertilisation) of eggs and sperm by fish; the act of reproduction", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Fishery Science", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-fish2023-s4', 4, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'S4d', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'S4d' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S4d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Briefly explain the following: (5 marks)

e) Sexual dimorphism (1 mark)', 'e) Sexual dimorphism: external differences between males and females of the same species, e.g. rough pectoral fins and oozing milt in male carps, bright colours and a hooked jaw (kype) in male trout.', null, '[{"point": "Visible differences between male and female of the same species (colour, shape, size, fins, tubercles)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Fishery Science", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-fish2023-s4', 5, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'S4e', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'S4e' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S4e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I

1. You are employed in a fish hatchery (carp) and your main responsibility are fish breeding and seed production.
a) Describe your daily routine to ensure that your fish seeds/larvae are healthy. (5 marks)', 'Each morning I check water quality in all tanks, jars and nursery ponds - temperature, dissolved oxygen, pH and ammonia - and make sure water flow in hatching jars and tanks is steady and the inlet screens are clear. I watch the larvae for normal swimming and feeding and look for signs of disease (abnormal swimming, colour change, fungus on eggs). Dead eggs and larvae are siphoned out and counted. Larvae are fed several times a day with the right food (egg yolk, plankton, fine powdered feed) in small amounts, and uneaten feed is removed. Tanks, nets and tools are cleaned and disinfected, foot dips kept, and predators (frogs, insects, birds) kept out. Everything - water readings, feeding, mortality, treatments - is written in the hatchery record.', null, '[{"point": "Water quality checks: temperature, DO, pH, ammonia; flow in incubators/ hatching jars", "marks": 1.5}, {"point": "Feeding schedule with right live/ starter feed and quantity; remove uneaten feed", "marks": 1}, {"point": "Observe behaviour and health; remove dead eggs/ larvae; record mortality", "marks": 1}, {"point": "Hygiene: clean tanks, screens and equipment, disinfect, prevent predators; keep records", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Fishery Science", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-fish2023-case1', 1, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I

1. You are employed in a fish hatchery (carp) and your main responsibility are fish breeding and seed production.
b) As part of your answer, illustrate and discuss a typical carp breeding protocol. (10 marks)', 'A flow diagram is drawn: broodstock selection -> conditioning -> hormone injection -> spawning -> egg collection -> incubation -> hatching -> spawn (yolk-sac larvae) -> nursery (fry) -> rearing (fingerlings) -> stocking/ sale.
1. Broodstock: healthy 2-3-year-old fish are kept in separate brood ponds at moderate density and fed a protein-rich diet (about 25-30% protein) for several months before the breeding season. Ripe females have a soft, swollen belly and reddish, swollen vent; males release milt when the belly is gently pressed. 2. Induced breeding: fish are weighed and injected intramuscularly near the dorsal fin with carp pituitary extract (females usually in two doses about 6 hours apart, males one dose) or a single dose of a synthetic GnRH analogue with a dopamine blocker (e.g. Ovaprim about 0.4-0.5 ml/kg female, half for males). 3. Spawning: injected fish are released in pairs or sets (1 female : 2 males) in breeding hapas or a circular (Chinese-type) spawning pool with gentle water flow; spawning happens in about 6-8 hours. Common carp, which lays sticky eggs, is bred on kakabans or by stripping. 4. Incubation: fertilised eggs are moved to hatching jars or a circular hatchery with a constant upwelling flow; hatching takes about 14-24 hours depending on temperature. 5. Larvae absorb the yolk in 2-3 days and are then moved to prepared nursery ponds (limed, manured, predators removed) where they grow to fry (about 15-20 days) and then fingerlings in rearing ponds. Records of doses, spawning, fertilisation and hatching rates are kept.', null, '[{"point": "Broodstock selection and conditioning: healthy mature fish, signs of maturity (soft bulging belly, red vent in female; oozing milt in male), separate conditioning ponds, protein-rich feed", "marks": 2}, {"point": "Induced breeding: hormone (pituitary extract or synthetic GnRH analogue such as Ovaprim/ Ovatide) dose and timing; female two doses/ male one", "marks": 2}, {"point": "Spawning: in breeding hapa/ circular spawning pool (or stripping and dry fertilisation for common carp on kakabans)", "marks": 2}, {"point": "Incubation and hatching: hatching jars/ circular tank, water flow, hatching in 14-24 h depending on temperature", "marks": 2}, {"point": "Larval/ spawn rearing to fry and fingerlings in nursery ponds; flow diagram drawn", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Fishery Science", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-fish2023-case1', 2, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I

2. Discuss the ecological and economic impacts of invasive fish species on native aquatic ecosystem. Provide examples to support your discussion. (15 marks)', 'Invasive fish are non-native species that are introduced - through aquaculture escapes, deliberate stocking, aquarium releases or transport - and then establish, spread and harm the receiving ecosystem.
Ecological impacts: (1) competition with native fish for food and space; (2) predation on native fish, eggs and larvae - e.g. Nile perch introduced to Lake Victoria contributed to the loss of hundreds of endemic cichlid species; (3) habitat change - common carp uproot aquatic plants and stir up sediment, making water turbid and reducing habitat for other species (a serious problem in Australia''s Murray-Darling basin); (4) hybridisation that dilutes native gene pools; (5) introduction of parasites and diseases (e.g. whirling disease and other pathogens spread with stocked salmonids); (6) overall loss of biodiversity and changes in food webs. Brown and rainbow trout stocked in many cold rivers have reduced native fish and amphibians.
Economic impacts: decline of valuable native fisheries and the people who depend on them; large costs for control and eradication (e.g. Asian carp barriers in the USA cost hundreds of millions of dollars); damage to irrigation canals and water quality; loss of tourism and recreational fishing for native species (e.g. mahseer angling). Some introduced species also give food and income (Nile perch exports, carps in Asian aquaculture), so the balance must be judged carefully.
In Bhutan, exotic carps and trout are farmed; escapes into rivers could compete with snow trout and mahseer, so introductions must be controlled.
Management: risk assessment before any introduction (FAO Code of Conduct, ICES code), quarantine and health certification, secure farms to prevent escapes, monitoring, removal programmes, public awareness and legal controls.', null, '[{"point": "Definition: non-native species introduced (aquaculture escape, stocking, aquarium release, ballast) that spread and harm native ecosystems", "marks": 2}, {"point": "Ecological: competition for food/ space, predation on native fish/ eggs, habitat alteration (turbidity, uprooting plants - common carp), hybridisation, spread of disease/ parasites, loss of biodiversity", "marks": 5}, {"point": "Economic: decline of valuable native fisheries, control/ eradication costs, damage to infrastructure/ irrigation, loss of tourism/ recreational fisheries; some benefits (food, income) where controlled", "marks": 4}, {"point": "Examples: Nile perch in Lake Victoria, common carp in Australia, tilapia in Asian lakes, brown trout effects on native fish, Asian carps in the USA, African catfish (Clarias gariepinus) in India; relevance to Bhutan (exotic trout and carps)", "marks": 2}, {"point": "Management: risk assessment before introduction, quarantine, prevent escapes, control/ removal, awareness, laws", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Fishery Science", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-fish2023-case1', 3, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'C1Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'C1Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I

3. You are inspecting a fish pond that has experienced disease outbreak. Evaluate the situation and provide detailed responses to the following:
a) Initial assessment: Describe the steps you would take during the initial assessment of the fish pond. What specific indicators would you look for to determine the severity of the disease outbreak? (10 marks)', '1. Take a history from the farmer: when deaths began, how many fish die each day, which species and sizes are affected, recent stocking or movement of fish, feed type and amount, any treatments or chemicals used, changes in weather or water supply, and what happened in neighbouring farms. 2. Inspect the pond and water: water colour and smell, algal blooms or scum, water level and flow, stocking density, uneaten feed; measure dissolved oxygen, temperature, pH, ammonia and nitrite on the spot - many ''disease'' deaths are really caused by poor water quality. 3. Observe the fish: abnormal behaviour (gasping at the surface, crowding at the inlet, flashing or rubbing, erratic swimming, lethargy, not feeding) and external signs (ulcers, red spots/ haemorrhage, fin and tail rot, cotton-wool fungus, white spots, pale or swollen gills, excess mucus, pop-eye, swollen abdomen). Collect some sick fish for closer examination. 4. Judge severity: daily and cumulative mortality and whether it is rising, the proportion of fish showing signs, whether all species/ sizes or only one are affected, how fast it is spreading and whether nearby ponds are affected. 5. Immediate actions: remove and safely dispose of dead fish, stop or reduce feeding, improve aeration/ water exchange, stop fish movement and disinfect equipment (biosecurity), and inform the dzongkhag livestock/ fisheries officials if a notifiable disease is suspected.', null, '[{"point": "History taking from farmer: when it started, number dead/ day, species and sizes affected, recent stocking, feeding, treatments, weather, water source changes", "marks": 2.5}, {"point": "Observe the pond and water: colour, smell, algal bloom, inflow/ outflow, stocking density, feeding; measure DO, temperature, pH, ammonia, nitrite", "marks": 2.5}, {"point": "Observe fish behaviour and external signs: gasping/ piping, flashing, lethargy, loss of appetite, lesions, ulcers, fin rot, fungus, gill colour, swollen abdomen", "marks": 2.5}, {"point": "Severity indicators: mortality rate and trend, proportion of fish sick, species/ ages affected, speed of spread, presence in neighbouring ponds; immediate actions (stop feeding, isolate, remove dead fish, biosecurity)", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Fishery Science", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-fish2023-case1', 4, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'C1Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'C1Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I

3. You are inspecting a fish pond that has experienced disease outbreak. Evaluate the situation and provide detailed responses to the following:
b) Disease identification: Upon identifying potential disease symptoms, explain how you would go about identifying the specific disease affecting the fish. What diagnostic tools and methods would you use and what samples would you collect for laboratory analysis? (10 marks)', 'Diagnosis combines clinical signs, laboratory tests and the pond history. 1. Clinical and post-mortem examination of freshly dead or moribund fish: external examination of skin, fins, eyes and gills; then open the body cavity and look at the liver, kidney, spleen, gut, gall bladder and swim bladder for haemorrhages, enlargement, nodules, fluid or parasites. 2. Microscopy: wet mounts of skin mucus scrapings, gill and fin clips examined under the microscope for protozoan parasites (Ichthyophthirius, Trichodina, Costia), monogenean flukes (Dactylogyrus, Gyrodactylus), crustacean parasites (Argulus, Lernaea) and fungal hyphae (Saprolegnia). 3. Bacteriology: sterile swabs from kidney, spleen or ulcer edges are cultured on general and selective media; colonies are identified by Gram stain, biochemical tests (or kits/ MALDI where available) and tested for antibiotic sensitivity (e.g. Aeromonas, Pseudomonas, Flavobacterium, Edwardsiella). 4. Virology and molecular tests: PCR/ RT-PCR and cell culture for viral diseases (e.g. KHV, SVC, IHN), and histopathology of tissues fixed in formalin. 5. Samples to send: 5-10 live or moribund fish showing typical signs (or freshly dead fish on ice, never frozen for bacteriology), tissues in 10% buffered formalin for histology, tissues in ethanol for PCR, swabs, and a water sample; all labelled with farm, date, species and a short history, and sent quickly to the veterinary/ fisheries laboratory (e.g. the National Centre for Animal Health). The results are interpreted together with water quality data to confirm the disease and choose treatment and prevention measures.', null, '[{"point": "Clinical examination: external (skin, fins, gills) and internal post-mortem (organs: liver, kidney, spleen, gut, swim bladder)", "marks": 2}, {"point": "Wet mounts/ microscopy of skin scrapings, gill and fin clips for parasites (Ich, Trichodina, Dactylogyrus, Argulus) and fungi", "marks": 2}, {"point": "Bacteriology: swabs from kidney/ lesions cultured, Gram stain, biochemical tests, antibiotic sensitivity; virology/ molecular: PCR, cell culture; histopathology", "marks": 3}, {"point": "Samples: live/ moribund fish (5-10), fresh tissue on ice, tissues in 10% formalin, swabs, water samples; labelled with history; sent quickly to the laboratory (NCAH/ fisheries centre)", "marks": 2}, {"point": "Interpret with water quality and history to confirm diagnosis and choose treatment", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Fishery Science", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-fish2023-case1', 5, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'C1Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'C1Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II

1. The government wants to set up a fish pond (carp). As a fishery expert, you are asked to do a feasibility study. Explain in details how feasibility study would be done? (10 marks)', 'A feasibility study decides whether the carp pond project is technically possible, economically worthwhile, and environmentally and socially acceptable. 1. Define the objectives and scale (area, target production, species - e.g. composite culture of rohu, catla, mrigal, common, grass and silver carp). 2. Technical feasibility: (a) site - a reliable year-round water supply of good quality (test temperature, pH, DO, turbidity, pollution), water-retaining clay or clay-loam soil (soil test), gentle slope for gravity filling and draining, no flood risk, warm climate (carps grow best at about 20-30 °C, so the southern foothills suit them), road and electricity access; (b) availability of quality seed (e.g. from the national aquaculture centre), feed and fertilisers; (c) pond design and construction requirements; (d) trained staff. 3. Market study: local demand for fish, prices, competition from imports, transport and cold chain. 4. Financial and economic analysis: capital costs (land, construction, equipment), operating costs (seed, feed, labour, energy), expected yield and revenue, profit, benefit-cost ratio, net present value and payback period; sensitivity to price and yield changes. 5. Environmental and social assessment: land ownership and water rights, environmental clearance/ EIA, effects on downstream users and wild fish, community and religious views on fish farming, employment benefits. 6. Prepare a report with findings, risks and a recommendation (go/ no-go, or changes) for the government.', null, '[{"point": "Technical feasibility: site selection - water source quantity/ quality and season, soil (clay-loam, water-retaining), topography, climate/ temperature suitable for carps, flood risk, access", "marks": 3}, {"point": "Seed, feed and inputs availability; technology/ design and skilled manpower", "marks": 2}, {"point": "Market and economic/ financial feasibility: demand, price, market access, costs (capital, operating), returns, BCR/ NPV/ payback", "marks": 3}, {"point": "Environmental and social feasibility: EIA/ clearances, land ownership, community acceptance, legal approvals; final report with recommendation", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Fishery Science", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-fish2023-case2', 1, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II

2. In your opinion, what the most pressing challenges and opportunities facing the field of fishery science and aquaculture today? (20 marks)', 'Challenges: (1) Overfishing - a large share of marine stocks is fished at unsustainable levels, and inland stocks are under pressure from illegal and destructive fishing. (2) Climate change - warmer water, changed river flows, floods and droughts change fish distribution and breeding, and hurt cold-water species such as trout and snow trout. (3) Habitat loss and pollution - hydropower dams fragment rivers and block migrations of mahseer and other species; mining, sand extraction, sewage and agricultural runoff degrade habitats. (4) Disease and antimicrobial resistance in aquaculture. (5) Feed - fishmeal and fish oil are limited and expensive; feed is the largest cost (often 50-70%). (6) Seed quality and inbreeding, escapes and invasive species. (7) In Bhutan: small markets and dependence on imported fish, high feed costs, lack of cold chain, few trained fisheries staff, and cultural/ religious reservations about killing fish.
Opportunities: (1) Rising demand for healthy protein - fish is rich in protein, omega-3 fatty acids and micronutrients, and aquaculture now supplies more than half of the aquatic animals eaten worldwide. (2) Technology - selective breeding (e.g. GIFT tilapia), recirculating aquaculture systems, biofloc, IMTA and integrated fish-livestock-crop farming that save water and recycle nutrients. (3) Alternative feeds - insect meal, plant proteins, algae and by-products. (4) Better health management - vaccines, probiotics and rapid molecular diagnosis. (5) Better management - ecosystem-based fisheries management, community-based fisheries such as Harachu in Bhutan, data and remote sensing. (6) For Bhutan: import substitution and self-sufficiency in fish, rural jobs and incomes (especially for youth and women), high-value species such as trout and sturgeon (caviar), recreational fisheries and eco-tourism for golden mahseer, and better nutrition. In my opinion, the key is to grow aquaculture responsibly while protecting wild fish and rivers, guided by the FAO Code of Conduct for Responsible Fisheries.', null, '[{"point": "Challenges (global): overfishing and stock depletion; climate change (warming, floods, droughts); habitat loss, pollution, dams blocking migration; diseases and antimicrobial use", "marks": 5}, {"point": "Challenges (aquaculture/ feed/ Bhutan): dependence on fishmeal/ fish oil, feed cost; seed quality; invasive species/ escapes; limited markets, cold chain and skilled manpower; cultural attitudes to fishing in Bhutan", "marks": 5}, {"point": "Opportunities: growing demand for protein; aquaculture growth (FAO: farmed now exceeds capture for aquatic animals); new species (sturgeon, trout), integrated/ recirculating systems, IMTA, biofloc", "marks": 5}, {"point": "Opportunities: technology - genetics/ selective breeding, alternative feeds (insect, plant, algae), vaccines, data/ remote sensing; ecosystem-based and community management; import substitution, nutrition and rural livelihoods in Bhutan; balanced conclusion", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Fishery Science", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-fish2023-case2', 2, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 12.0, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.0, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.0, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II

3. List out the core functions of the following agencies in Bhutan:
a) National Development Centre for Aquaculture (5 marks)
b) Bhutan Sturgeon Farm (5 marks) (10 marks)', 'a) National (Research and) Development Centre for Aquaculture, Gelephu - the national centre for warm-water aquaculture: carries out research and adaptive trials on carps and other warm-water species (breeding, feeding, culture systems); maintains broodstock and produces and supplies quality fish seed (fry and fingerlings) to farmers and dzongkhags; develops and transfers technologies (pond culture, integrated farming); trains farmers, extension staff and entrepreneurs; and gives technical advice on fish health, feed and farm management.
b) Bhutan Sturgeon Farm (Department of Livestock, at Harachhu in Wangdue Phodrang; the fish were first kept at Haa) - rears and breeds Siberian sturgeon (Acipenser baerii); studies its growth and feed conversion in Bhutan''s mid-elevation conditions; aims to produce caviar and sturgeon meat as a high-value product for import substitution and export; and serves as a demonstration and training site for cold-water aquaculture.', null, '[{"point": "a) Warm-water aquaculture centre (Gelephu): research and development on carp and other warm-water species; production and supply of quality fish seed; broodstock maintenance", "marks": 3}, {"point": "a) Training and extension for farmers and staff, technology transfer, guidance to dzongkhags, feed/ health support", "marks": 2}, {"point": "b) Farming and breeding of Siberian sturgeon (Harachhu, Wangdue; earlier Haa); trials on growth and feeding at mid elevations", "marks": 3}, {"point": "b) Develop caviar and sturgeon meat production for import substitution/ export and income; demonstration and training", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "flag", "issues": ["Uncertain: a fact in this answer could not be confirmed from a reliable source; the subject expert must check it before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Fishery Science", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-fish2023-case2', 3, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II

3. List out the core functions of the following agencies in Bhutan:
c) Regional Centre for Aquaculture (5 marks)
d) National Research and Development Centre for Riverine and Lake Fisheries (5 marks) (10 marks)', 'c) Regional Centre for Aquaculture - a regional unit under the Department of Livestock that brings aquaculture services closer to farmers: maintains broodstock and produces and supplies fish seed for farmers of its region; runs demonstrations and trainings; gives on-farm technical advice on pond construction, feeding and health; monitors farms and collects production data; and links farmers with the national centre for new technologies.
d) National Research and Development Centre for Riverine and Lake Fisheries (Haa) - the national centre for capture and cold-water fisheries: surveys and monitors fish diversity and stocks in rivers and lakes; researches and conserves native and threatened species such as golden mahseer and snow trout; studies the impact of hydropower and other developments on fish and advises on mitigation (fish passes, environmental flows); develops cold-water aquaculture, especially trout breeding and seed supply; and supports fisheries management - fishing rules and permits, community-based fisheries and training.', null, '[{"point": "c) Regional seed production and supply of fish seed to farmers in its region; maintaining broodstock", "marks": 2.5}, {"point": "c) Extension, training and demonstration for farmers in the region; monitoring farms, collecting data, linking with the national centre", "marks": 2.5}, {"point": "d) Research and conservation of riverine and lake (cold-water) fisheries: fish surveys, stock assessment, native species (mahseer, snow trout) conservation, hydropower impact studies", "marks": 3}, {"point": "d) Cold-water aquaculture (trout) seed production and development; management advice, fishing rules/ community fisheries, training", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "flag", "issues": ["Uncertain: a fact in this answer could not be confirmed from a reliable source; the subject expert must check it before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Fishery Science", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-fish2023-case2', 4, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'C2Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'C2Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The giant freshwater prawn, Macrobrachium rosenbergii, belongs to which group of animals?', null, 'It is a decapod crustacean (jointed legs, chitinous exoskeleton); mussels and oysters are molluscs.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2023, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Crustacea', true, 1), ('B', 'Pisces', false, 2), ('C', 'Amphibia', false, 3), ('D', 'Mollusca', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A freshwater fish lives in water that is more dilute than its body fluids. It maintains its salt and water balance by', null, 'Water enters by osmosis, so the kidney passes copious dilute urine while chloride cells in the gills actively absorb ions.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2023, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'storing urea in the blood', false, 1), ('B', 'producing large volumes of dilute urine and taking up salts through the gills', true, 2), ('C', 'drinking sea water and excreting salts through the gills', false, 3), ('D', 'producing small volumes of concentrated urine and drinking a lot of water', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
update public.questions set flagged = true, flag_note = 'Uncertain fact: the subject expert must check the answer before publishing.' where id in (select id from me_q where key in ('C2Q3', 'C2Q4'));
commit;
