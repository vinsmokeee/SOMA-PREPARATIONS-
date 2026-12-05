-- ME Paper III (Technical, Forestry): BCSE 2010, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'forestry', 'Forestry' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'forestry') is null then raise exception 'unknown specialisation forestry'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The UN General Assembly in 2006 declared which year as the International Year of Forests?', null, 'UN General Assembly resolution 61/193 (2006) declared 2011 the International Year of Forests.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'forestry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Forestry): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Forestry", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'forestry'), null)
  returning id
)
insert into me_q select 'M1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '2011', true, 1), ('B', '2012', false, 2), ('C', '2013', false, 3), ('D', '2010', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'According to the FAO Global Forest Resources Assessment 2010 (FRA 2010), what percentage of the world''s land area is under forest cover?', null, 'FRA 2010: forests covered just over 4 billion ha, 31% of the world''s land area.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'forestry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Forestry): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Forestry", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'forestry'), null)
  returning id
)
insert into me_q select 'M2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '25%', false, 1), ('B', '15%', false, 2), ('C', '40%', false, 3), ('D', '31%', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'According to FAO FRA 2010, the average rate of global deforestation was 16 million hectares per year in the 1990s. The average rate of global deforestation in the 2000s was:', null, 'FRA 2010: deforestation fell from about 16 million ha a year in the 1990s to about 13 million ha a year in 2000-2010.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'forestry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Forestry): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Forestry", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'forestry'), null)
  returning id
)
insert into me_q select 'M3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '20 million ha per year', false, 1), ('B', '13 million ha per year', true, 2), ('C', '25 million ha per year', false, 3), ('D', '10 million ha per year', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Forests store a vast amount of carbon. What, according to FAO FRA 2010, is the total carbon storage in the world''s forests?', null, 'FRA 2010 estimated that the world''s forests store 289 Gt of carbon in their biomass alone.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'forestry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Forestry): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Forestry", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'forestry'), null)
  returning id
)
insert into me_q select 'M4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '150 gigatonnes (Gt) of carbon', false, 1), ('B', '500 gigatonnes (Gt) of carbon', false, 2), ('C', '100 gigatonnes (Gt) of carbon', false, 3), ('D', '289 gigatonnes (Gt) of carbon', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Rainforests play a significant role in maintaining which of the following?', null, 'Rainforests influence regional and global weather, regulate fresh-water supply and hold more species than any other land ecosystem.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'forestry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Forestry): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Forestry", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'forestry'), null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Weather patterns', false, 1), ('B', 'More species of plants and animals than any other ecosystem on Earth', false, 2), ('C', 'All of the above', true, 3), ('D', 'The Earth''s limited supply of drinking and fresh water', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Bhutan in 2010 hosted an important international forestry meeting. Which of the following was it?', null, 'The 23rd session of the FAO Asia-Pacific Forestry Commission was held in Thimphu on 9-11 June 2010.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'forestry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Forestry): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Forestry", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'forestry'), null)
  returning id
)
insert into me_q select 'M7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Expert Meeting on National Forest GHG Inventories - a stock taking', false, 1), ('B', 'Third REDD Readiness Field Dialogue', false, 2), ('C', 'Commonwealth Forestry Conference', false, 3), ('D', '23rd Session of the Asia-Pacific Forestry Commission', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In which year was the Flora of Bhutan Volume 1 Part 1 published?', null, 'Flora of Bhutan Vol. 1 Part 1 (Grierson and Long, Royal Botanic Garden Edinburgh) was published in 1983.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'forestry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Forestry): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Forestry", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'forestry'), null)
  returning id
)
insert into me_q select 'M11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M11' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '1952', false, 1), ('B', '1990', false, 2), ('C', '1983', true, 3), ('D', '1974', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In which year was the concluding part of the Flora of Bhutan, The Orchids of Bhutan (Vol. 3 Part 3), published?', null, 'The Orchids of Bhutan (Pearce and Cribb), Vol. 3 Part 3, the last part of the Flora of Bhutan, was published in 2002.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'forestry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Forestry): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Forestry", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'forestry'), null)
  returning id
)
insert into me_q select 'M12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M12' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '2002', true, 1), ('B', '1999', false, 2), ('C', '1991', false, 3), ('D', '1987', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In which year was the Royal Society for Protection of Nature (RSPN) established?', null, 'RSPN, Bhutan''s first environmental NGO, was established in 1987.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'forestry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Forestry): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Forestry", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'forestry'), null)
  returning id
)
insert into me_q select 'M14', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M14' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '1990', false, 1), ('B', '1995', false, 2), ('C', '1987', true, 3), ('D', '2000', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In which year was the Forestry Development Corporation Limited (FDCL) renamed as the Natural Resources Development Corporation Limited (NRDCL), with Druk Holding and Investments (DHI) taking over its ownership?', null, 'In November 2007 FDCL was restructured as NRDCL by executive order and placed under DHI.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'forestry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Forestry): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Forestry", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'forestry'), null)
  returning id
)
insert into me_q select 'M15', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M15' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '1996', false, 1), ('B', '2008', false, 2), ('C', '2007', true, 3), ('D', '1984', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The Natural Resources Development Corporation Limited (NRDCL) carries out which of the following activities?', null, 'NRDCL harvests and markets timber, extracts and sells sand and stone, and carries out plantation (afforestation/ reforestation) work.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'forestry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Forestry): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Forestry", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'forestry'), null)
  returning id
)
insert into me_q select 'M16', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M16' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Afforestation and reforestation', false, 1), ('B', 'All of the above', true, 2), ('C', 'Extraction and marketing of sand', false, 3), ('D', 'Harvesting and marketing of timber', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In which year was the collection of Cordyceps sinensis legalised for the high-altitude communities in the north?', null, 'Collection of cordyceps by highland communities was legalised in 2004, under rules for collection and sale through auctions.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'forestry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Forestry): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Forestry", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'forestry'), null)
  returning id
)
insert into me_q select 'M18', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M18' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '2004', true, 1), ('B', '2001', false, 2), ('C', '2002', false, 3), ('D', '2000', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Matsutake is an important wild mushroom exported to Japan. What is its name in Dzongkha?', null, 'Matsutake (Tricholoma matsutake) is called Sangay shamu in Dzongkha; it is collected mainly in Bumthang and Genekha and exported to Japan.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'forestry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Forestry): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Forestry", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'forestry'), null)
  returning id
)
insert into me_q select 'M19', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M19' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Jitchu Kangru shamu', false, 1), ('B', 'Sangay shamu', true, 2), ('C', 'Goli shamu', false, 3), ('D', 'Dungshing shamu', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The Latin name of the national animal, the takin, is', null, 'The takin is Budorcas taxicolor; Moschus is musk deer, Neofelis clouded leopard and Capricornis serow.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'forestry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Forestry): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Forestry", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'forestry'), null)
  returning id
)
insert into me_q select 'M21', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M21' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Budorcas taxicolor', true, 1), ('B', 'Neofelis nebulosa', false, 2), ('C', 'Moschus chrysogaster', false, 3), ('D', 'Capricornis sumatraensis', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Plants that have ''naked'' seeds and do not protect their seeds inside fruits are called', null, 'Gymnosperms (conifers, cycads, Ginkgo) carry naked seeds on cone scales; angiosperms enclose seeds in fruits.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'forestry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Forestry): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Forestry", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'forestry'), null)
  returning id
)
insert into me_q select 'M23', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M23' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Angiosperms', false, 1), ('B', 'Gymnosperms', true, 2), ('C', 'Deciduous', false, 3), ('D', 'Vascular plants', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M23';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Aspect is', null, 'Aspect is the compass direction a slope faces (e.g. north-facing); it affects sunlight, moisture and vegetation.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'forestry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Forestry): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Forestry", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'forestry'), null)
  returning id
)
insert into me_q select 'M27', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M27' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'A tree''s sun-facing position', false, 1), ('B', 'None of the above', false, 2), ('C', 'The direction a slope faces', true, 3), ('D', 'The direction of the sun', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M27';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Basal area is', null, 'Basal area is the cross-sectional area of a tree stem at breast height (1.3 m), usually summed per hectare (m2/ha).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'forestry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Forestry): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Forestry", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'forestry'), null)
  returning id
)
insert into me_q select 'M28', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M28' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'A patch of wild, herbaceous material', false, 1), ('B', 'The cross-sectional area of a tree', true, 2), ('C', 'The butt log portion of a tree', false, 3), ('D', 'None of the above', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M28';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A dendrometer is', null, 'A dendrometer measures tree dimensions, chiefly stem diameter (and in some designs height); volume is calculated from these, and photosynthesis is not measured.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'forestry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Forestry): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Forestry", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'forestry'), null)
  returning id
)
insert into me_q select 'M29', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M29' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'An instrument used to measure tree diameter', true, 1), ('B', 'All of the above', false, 2), ('C', 'An instrument used to measure photosynthesis', false, 3), ('D', 'An instrument used to measure tree volume', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M29';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Epicormic branching is', null, 'Epicormic shoots grow from dormant buds under the bark of the main stem, often after sudden exposure to light, thinning or damage.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'forestry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Forestry): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Forestry", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'forestry'), null)
  returning id
)
insert into me_q select 'M30', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M30' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Branching patterns formed by shade', false, 1), ('B', 'Shoots growing rapidly from main stem buds', true, 2), ('C', 'None of the above', false, 3), ('D', 'Disease-infested branches', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M30';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'What is the greenhouse effect, and why does an increased greenhouse effect lead to climate change?', 'The greenhouse effect is a natural process that keeps the Earth warm. Short-wave radiation from the sun passes through the atmosphere and heats the Earth''s surface. The warm surface gives off long-wave (infrared) radiation. Greenhouse gases in the atmosphere - water vapour, carbon dioxide (CO2), methane (CH4), nitrous oxide (N2O) and CFCs - absorb much of this infrared radiation and send part of it back to the surface, like the glass of a greenhouse. Without it the average surface temperature would be about -18 C instead of about +15 C.
The increased (enhanced) greenhouse effect: since the industrial revolution, burning of coal, oil and gas, deforestation and forest degradation, cement making, rice paddies, livestock and fertilisers have raised the concentrations of CO2 (from about 280 to over 400 ppm), methane and nitrous oxide. More infrared radiation is trapped, so the lower atmosphere and the oceans warm (global warming).
Why this leads to climate change: the extra heat changes the whole climate system - average temperatures rise; rainfall patterns and monsoons shift; droughts, heavy rain, floods and storms become more frequent and intense; glaciers and snow melt (in Bhutan, glacial lakes grow and the risk of glacial lake outburst floods rises); sea level rises; and species and forest types move upward, with more pests, diseases and forest fires. Forests matter in both directions: deforestation adds CO2, while growing forests store carbon and help reduce the effect.', null, '[{"point": "Greenhouse effect: short-wave solar radiation passes through the atmosphere and warms the Earth; the Earth gives off long-wave (infrared) radiation, part of which is absorbed and re-emitted back by greenhouse gases (CO2, CH4, N2O, water vapour, CFCs), keeping the Earth about 33 C warmer (about 15 C instead of -18 C)", "marks": 2}, {"point": "Increased (enhanced) greenhouse effect: human activities (burning fossil fuels, deforestation, agriculture, industry) raise greenhouse gas concentrations; more heat is trapped -> global warming", "marks": 1.5}, {"point": "Leads to climate change: rise in temperature changes rainfall patterns, more extreme events (floods, droughts, storms), melting glaciers (GLOFs in Bhutan), sea-level rise, shifts of species and forest zones, pests and fires", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'forestry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Forestry): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Forestry", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'forestry'), null)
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
  values ('ME', 'short_answer', 'The Constitution requires the Royal Government to maintain a minimum of sixty percent of the country''s total land under forest cover for all time. Why is maintaining forest cover important?', 'Maintaining forest cover is important for Bhutan because:
1. Water and hydropower: forests in the catchments regulate the flow of water, keep springs and streams flowing in the dry season and reduce peak floods. Clean, steady water is needed for drinking, irrigation and especially for hydropower, the country''s largest source of revenue.
2. Soil and slope protection: Bhutan is steep and young geologically; tree roots and forest cover reduce soil erosion, landslides and sedimentation of rivers and reservoirs.
3. Biodiversity: Bhutan lies in the Eastern Himalaya biodiversity hotspot; forests are the habitat of species such as the tiger, takin, red panda and White-bellied Heron and of thousands of plants, protected through the network of protected areas and biological corridors.
4. Climate: forests store and absorb carbon, allowing Bhutan to remain carbon negative and to meet its commitment to stay carbon neutral; they also moderate the local climate.
5. Livelihoods and economy: rural people depend on forests for timber, firewood, fodder, leaf litter for manure and non-wood forest products (cordyceps, mushrooms, medicinal plants, bamboo, cane); forests also support ecotourism.
6. Culture and GNH: forests have spiritual and cultural value (sacred groves, abodes of local deities), and environmental conservation is one of the four pillars of Gross National Happiness. The 60% minimum protects these benefits for future generations as development (roads, hydropower, urban areas) increases.', null, '[{"point": "Environmental services: protect watersheds and regulate water flow (springs, rivers for drinking water, irrigation and hydropower), prevent soil erosion, landslides and floods on steep slopes", "marks": 1.5}, {"point": "Biodiversity: habitat for plants and wildlife; Bhutan is in the Eastern Himalaya biodiversity hotspot; protected areas and corridors", "marks": 1}, {"point": "Climate: carbon sink - Bhutan''s carbon-neutral/ negative commitment; regulate local climate", "marks": 1}, {"point": "Livelihoods and economy: timber, firewood, fodder, leaf litter, NWFPs (cordyceps, mushrooms, medicinal plants), ecotourism; cultural and spiritual values (GNH, environmental conservation pillar); future generations", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'forestry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Forestry): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Forestry", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'forestry'), null)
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
  values ('ME', 'short_answer', 'A forest fire is seen as a disaster to be prevented. Are all forest fires bad? Please discuss.', 'Not all forest fires are bad; whether a fire harms or helps depends on the forest type and on the frequency, intensity and season of burning.
Fires that can be useful:
- In some ecosystems fire is a natural process. Chir pine (Pinus roxburghii) forests and many grasslands are fire-adapted: the trees have thick bark, and low ground fires remove grass and litter, expose mineral soil for seed germination and favour pine regeneration over competing species.
- Low-intensity fires recycle nutrients locked in litter, reduce the build-up of fuel and so prevent later, much more destructive crown fires, and can control some pests and diseases.
- Controlled (prescribed) burning - planned, low-intensity fire under chosen weather conditions - is used as a management tool for fuel reduction, fire lines, site preparation and maintaining grazing land and wildlife habitats such as grasslands.
Fires that are harmful:
- Most forest fires in Bhutan are caused by people (escaped agricultural burning, carelessness, cigarettes, burning for fresh grass) and occur in the dry winter and spring. Frequent or intense uncontrolled fires kill seedlings and young trees, destroy regeneration, wildlife and habitats, and change forests into degraded scrub or grassland.
- They leave soils bare, leading to erosion, landslides and reduced water from springs; they release carbon dioxide and smoke; and they threaten villages, dzongs and lives. Broadleaf, mixed conifer and fir forests are not adapted to fire and recover slowly.
Conclusion: fire should not be seen only as a disaster. Uncontrolled wildfires must be prevented through awareness, fire lines, early detection and quick response, while in fire-adapted ecosystems fire can be managed carefully as a natural and useful tool.', null, '[{"point": "Not all fires are bad: fire is a natural ecological process in some forests (e.g. chir pine, grasslands); fire-adapted species (thick bark, serotinous cones, sprouting), fire helps regeneration (bare mineral soil, seed release), recycles nutrients, reduces fuel load and so prevents bigger fires, controls pests/ diseases, maintains habitats (grasslands for wildlife)", "marks": 2}, {"point": "Controlled/ prescribed burning: planned, low-intensity fire under set conditions used as a management tool (fuel reduction, site preparation, pasture, fire lines)", "marks": 1}, {"point": "Harmful fires: uncontrolled, frequent or intense wildfires (most in Bhutan are human-caused) kill seedlings and trees, destroy regeneration and habitats, cause erosion, landslides and loss of water, release CO2 and smoke, damage property/ lives, especially in broadleaf and fir forests not adapted to fire", "marks": 1.5}, {"point": "Balanced conclusion: depends on forest type, frequency, intensity and season; prevent uncontrolled fires and manage fire where it is ecologically useful", "marks": 0.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'forestry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Forestry): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Forestry", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'forestry'), null)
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
  values ('ME', 'passage', 'CASE STUDY I: Changing Perceptions and Attitudes to Conservation
"Our approach to the environment has traditionally been anchored in our Buddhist beliefs and values. We not only respect nature, we also confer upon it a living mysticism. Places are identified with deities, divinities and spirits, and a large part of the landscape is mapped in such terms in our minds.
We must recognize that some of the measures that we have taken to protect and preserve the environment and biodiversity may also have contributed to its erosion. The establishment of nature reserves and protected areas has introduced lines of demarcation between humans and nature that formerly never existed. The introduction of rules and regulations that must be respected have stripped some locations of their mysticism and prevented the communion with nature that was once common. Our belief that we should manage our biodiversity and environment in accordance with international standards may have unwittingly contributed to a hardening of traditional attitudes, perceptions and values."
(An extract from Bhutan 2020: A Vision for Peace, Prosperity and Happiness. Royal Government of Bhutan, Thimphu.)

1. What do you understand by the above extract? Please discuss. (25 marks)', 'The extract, from Bhutan 2020, reflects on how Bhutan''s approach to conservation has changed and warns of an unintended effect of modern conservation measures.
1. Traditional basis of conservation: for centuries the Bhutanese protected nature because of Buddhist values - respect for all sentient beings, non-violence, interdependence - and because the landscape was seen as alive and sacred. Mountains, lakes, rocks, forests and springs are the abodes of deities (such as nyes and tsen) and spirits; disturbing them was believed to bring misfortune. Seasonal bans on entering sacred areas (ri-gya, la-dam), the sacredness of some peaks and lakes and protected groves around temples and villages conserved nature without any law. People lived within nature and felt responsible for it.
2. The paradox: as Bhutan adopted modern conservation - the Forest Act of 1969, the nationalisation of forests, protected areas and biological corridors covering about half of the country, permits, fines and management according to international standards - lines were drawn between people and nature. Areas that were once sacred commons became government property under rules. The relationship of reverence was replaced by a relationship of regulation. People may feel that conservation is the government''s job, see rules as restrictions on their livelihoods, and lose the sense of ownership and the mystical respect that once protected these places. The extract says this may have ''hardened'' traditional attitudes - the very values that made Bhutan''s conservation succeed could be weakened.
3. Discussion: formal conservation has clear benefits - Bhutan has kept over 70% forest cover, a constitutional 60% minimum and rich biodiversity. But it has costs for local people: restrictions on grazing, collection of forest products, shifting cultivation and hunting, crop loss to protected wildlife, and little say in management. If people see no benefit and no ownership, compliance depends only on enforcement, which is costly and weak in remote areas.
4. Way forward: the lesson is to combine the two approaches. Scientific management and laws are needed, but they should build on traditional values and local institutions: community forestry and community-based NWFP management; integrated conservation and development programmes in and around protected areas with benefit sharing (ecotourism, PES); participation of communities in planning and zoning; respect and protection for sacred sites; and awareness that links conservation to Buddhist values and Gross National Happiness. Conservation then remains a shared, living value and not only a set of rules.', null, '[{"point": "Meaning of the extract: traditional conservation in Bhutan rests on Buddhist values and beliefs - respect for all life, nature as sacred (deities, spirits, sacred lakes, mountains, groves, ri-gya/ la-dam); people lived with nature, not apart from it", "marks": 6}, {"point": "Paradox: modern, formal conservation (protected areas, boundaries, permits, rules, international standards) separated people from nature, turned a sacred relationship into a legal one; people may now see conservation as the government''s job and the rules as restrictions -> weakening of traditional values and sense of ownership", "marks": 7}, {"point": "Discussion with examples: protected areas (over half of the country with corridors), restrictions on grazing, collection, hunting; benefits of formal conservation (biodiversity protected, forest cover kept) vs costs to communities; loss of local institutions", "marks": 6}, {"point": "Way forward: combine traditional beliefs and community stewardship with scientific management - community forestry, ICDPs, participatory management, benefit sharing, awareness, respect for sacred sites; Bhutan''s conservation success depends on people''s values", "marks": 6}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'forestry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 25,
    2700, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Forestry): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Forestry", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-forest2010-case1', 1, null, null, (select id from public.specialisations where code = 'forestry'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 15.0, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 6.0, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 4.0, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY I: Changing Perceptions and Attitudes to Conservation
"Our approach to the environment has traditionally been anchored in our Buddhist beliefs and values. We not only respect nature, we also confer upon it a living mysticism. Places are identified with deities, divinities and spirits, and a large part of the landscape is mapped in such terms in our minds.
We must recognize that some of the measures that we have taken to protect and preserve the environment and biodiversity may also have contributed to its erosion. The establishment of nature reserves and protected areas has introduced lines of demarcation between humans and nature that formerly never existed. The introduction of rules and regulations that must be respected have stripped some locations of their mysticism and prevented the communion with nature that was once common. Our belief that we should manage our biodiversity and environment in accordance with international standards may have unwittingly contributed to a hardening of traditional attitudes, perceptions and values."
(An extract from Bhutan 2020: A Vision for Peace, Prosperity and Happiness. Royal Government of Bhutan, Thimphu.)

2. Wildlife-people conflict is a serious policy and social issue in the country. Farmers perceive that forest conservation policies are not people-friendly. Do you agree? Please discuss. (25 marks)', 'I partly agree. Bhutan''s conservation policies have many people-friendly features, but for farmers living next to forests and protected areas the costs of wildlife are real and the policies are often felt to favour animals over people.
Why farmers feel the policies are not people-friendly:
- Crop damage: wild pigs, sambar and barking deer, monkeys, porcupines, bears and, in the south, elephants destroy maize, rice, potatoes and fruit. Farmers spend nights guarding fields; many fields are left fallow (gungtong households and rural-urban migration are partly linked to this).
- Livestock losses: tigers, leopards, wild dogs, Himalayan black bears and snow leopards kill cattle, yaks and horses.
- Restrictions: killing wildlife, even pests, is illegal under the Forest and Nature Conservation Act; timber, firewood, stones and other products need permits; grazing, collection and land use are restricted in protected areas; tseri (shifting cultivation) was phased out.
- Compensation is limited, slow, or not available for crops, and paperwork is difficult.
- Growing forest cover and successful protection mean wildlife numbers near villages have increased.
Why policies are also people-friendly:
- Rural households receive timber at concessional rates for houses, and rights to firewood, leaf litter, fodder and some NWFPs.
- Community forestry and community NWFP groups give legal ownership and income to communities.
- Integrated conservation and development programmes, benefit-sharing from protected areas, ecotourism and payment for environmental services support local livelihoods.
- The government supports electric fencing (with good results in many places), crop and livestock insurance and compensation schemes (e.g. community livestock endowment funds), and rehabilitation of fallow land.
- Conservation of forests protects water, soil, climate and hydropower, on which farmers also depend.
Suggestions to make policy more people-friendly: fair and timely compensation or insurance for crop and livestock losses; support for community-managed electric and solar fencing and its maintenance; land-use planning that keeps farms and wildlife corridors apart; habitat improvement inside forests; changing to less vulnerable crops; allowing controlled removal of problem animals under clear rules; faster permits; involving communities in protected-area management and sharing more benefits with them; and research and awareness. With these, conservation will be seen as a partnership rather than a burden.', null, '[{"point": "Position stated and justified (agree, disagree or partly agree) with a balanced discussion", "marks": 3}, {"point": "Why farmers feel this: crop damage by wild pigs, deer, monkeys, porcupines, elephants; livestock killed by tigers, leopards, wild dogs, bears; fields left fallow, night guarding, rural-urban migration; strict rules - killing wildlife illegal, permits for timber and other products, limits on grazing/ collection/ land use; slow or small compensation", "marks": 8}, {"point": "People-friendly elements of policy: rural timber at subsidised rates, community forests and NWFP groups, rights to firewood/ leaf litter, ICDPs, compensation/ insurance schemes (e.g. livestock endowment funds), electric fencing support, benefit-sharing, PES, ecotourism; conservation protects water, soil and long-term livelihoods", "marks": 8}, {"point": "Suggestions: better compensation and insurance, community-managed electric/ solar fencing, crop guarding and changing crops, land-use planning and habitat management, participatory management, quicker permits, more benefits to local people, research and awareness", "marks": 6}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'forestry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 25,
    2700, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Forestry): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Forestry", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-forest2010-case1', 2, null, null, (select id from public.specialisations where code = 'forestry'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 15.0, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 6.0, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 4.0, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY II: Silvicultural System in Mixed Conifer Forests in Bhutan
"The silvicultural system practised in the mixed conifer forests is the group selection system. The harvesting is done with fixed skyline and gravity line systems. With the use of this system, the impact from road construction is minimised. Cable harvesting also causes far less damage to soils than other harvesting systems. Cable lines can reach up to 1000 m maximum. The minimum inter-spacing of cable lines is 60 m. This system has been introduced in preference to a single tree selection system as an effective way of regenerating the mixed conifer forest type in Bhutan. Small groups are created in the stand, allowing light to reach the forest floor and creating conducive microclimate conditions for seed germination and establishment of seedlings. These small group openings mimic the natural disturbances in the forest ecosystem for the regeneration of shade-tolerant species. The forest managers consider this system appropriate for encouraging natural regeneration.
The group openings alternate on either side of the cable lines. The distance between the groups along the extraction lines is approximately 50 m. The shape and size of the groups can vary, mostly irregular, depending on the site and terrain conditions. The extraction corridors must be as narrow as possible and must not be wider than 4 m, and the maximum size of an opening must be less than 0.2 ha (i.e. one and a half tree lengths in diameter).
The silvicultural system which encourages natural regeneration is considered the most suitable method for sustainable forest management. The size of the group opening was found to exert a marked influence on natural regeneration survival and establishment. In order to meet new silvicultural, ecological and social management objectives, silvicultural systems have evolved beyond their traditional emphasis on timber production to include the broader objectives of protecting sensitive species and sustaining ecosystem functions. Similarly, the goal of a forest management unit has evolved to manage forests on a multiple-use and sustained-yield basis while maintaining the diversity of tree species."
(An extract from ''Natural regeneration at cable crane logged sites in the mixed conifer belt of Gidakom Forest Management Unit, Thimphu, Bhutan'', Shacha Dorji, MSc Thesis 2004, BOKU, Vienna.)

1. (i) What is a silvicultural system? (10 marks) (ii) Why must we determine an appropriate silvicultural system for a particular forest type? (20 marks) (30 marks)', '(i) A silvicultural system is the planned process by which a forest stand is tended, harvested and replaced by a new crop, resulting in a forest of a distinctive form. It covers the whole cycle: the method of regeneration (natural from seed or sprouts, or artificial planting), the pattern and timing of fellings, and the tending operations (weeding, cleaning, thinning). Examples are clear felling, shelterwood (uniform, group or strip), selection (single-tree or group selection) and coppice systems.
(ii) An appropriate system must be chosen for each forest type because:
1. Ecology of the species: species differ in light needs and shade tolerance, seed production and dispersal, and ability to sprout. Light-demanding species (e.g. blue pine, chir pine) need large openings; shade-tolerant species (fir, hemlock, many broadleaves) regenerate under cover or in small gaps. A system that does not match the species'' regeneration ecology causes regeneration failure or a change of species.
2. Site and terrain: on steep slopes, shallow soils and high rainfall areas, large clear fellings cause erosion, landslides and loss of water quality, so small openings or selection fellings are safer; gentle, stable sites allow larger openings.
3. Stand structure: even-aged stands suit clear felling or shelterwood; uneven-aged, mixed stands suit selection or group selection.
4. Management objectives: today forests are managed for multiple uses - timber, firewood, NWFPs, watershed protection, biodiversity, wildlife habitat, carbon, scenery and cultural sites - and for sustained yield. The system must meet these objectives, not only timber production.
5. Economic and technical factors: harvesting technology (cable cranes, roads), costs, markets and the needs of local people (rural timber, firewood) influence which system is practical.
6. Policy and law: Bhutan''s forest policy and FMU management plans require sustainable management and the maintenance of forest cover.
A wrong system leads to poor or no regeneration, species shifts, soil erosion, pest and fire problems and degraded forests. That is why Bhutan applies, for example, group selection with cable logging in mixed conifer forests, shelterwood or strip systems in blue pine, and selection fellings in broadleaf forests.', null, '[{"point": "(i) Definition: the planned process (programme) by which a forest crop is tended, harvested (removed) and replaced by a new crop, giving a forest of distinctive form; covers regeneration method, tending and harvesting pattern (clear felling, shelterwood, selection, group selection, coppice)", "marks": 10}, {"point": "(ii) Because forest types differ in: species'' light requirements/ shade tolerance and regeneration ecology (seed, sprouting), site and terrain (slope, soil, erosion risk), stand structure (even/ uneven-aged); the system must secure regeneration and sustained yield", "marks": 8}, {"point": "(ii) Management objectives and constraints: timber and NWFP production, watershed and soil protection, biodiversity and wildlife habitat, scenic/ cultural values, local needs; harvesting technology and costs (cable cranes, roads); legal/ policy rules (e.g. FMU plans)", "marks": 7}, {"point": "(ii) Consequences of a wrong system: regeneration failure, species shift, erosion and landslides, pest/ disease or fire problems, degradation - so the system is chosen per forest type (e.g. group selection in mixed conifer, shelterwood/ clear-strip in blue pine, selection in broadleaf, coppice for firewood)", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'forestry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 30,
    3240, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Forestry): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Forestry", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-forest2010-case2', 1, null, null, (select id from public.specialisations where code = 'forestry'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 18.0, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 7.5, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 4.5, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY II: Silvicultural System in Mixed Conifer Forests in Bhutan
"The silvicultural system practised in the mixed conifer forests is the group selection system. The harvesting is done with fixed skyline and gravity line systems. With the use of this system, the impact from road construction is minimised. Cable harvesting also causes far less damage to soils than other harvesting systems. Cable lines can reach up to 1000 m maximum. The minimum inter-spacing of cable lines is 60 m. This system has been introduced in preference to a single tree selection system as an effective way of regenerating the mixed conifer forest type in Bhutan. Small groups are created in the stand, allowing light to reach the forest floor and creating conducive microclimate conditions for seed germination and establishment of seedlings. These small group openings mimic the natural disturbances in the forest ecosystem for the regeneration of shade-tolerant species. The forest managers consider this system appropriate for encouraging natural regeneration.
The group openings alternate on either side of the cable lines. The distance between the groups along the extraction lines is approximately 50 m. The shape and size of the groups can vary, mostly irregular, depending on the site and terrain conditions. The extraction corridors must be as narrow as possible and must not be wider than 4 m, and the maximum size of an opening must be less than 0.2 ha (i.e. one and a half tree lengths in diameter).
The silvicultural system which encourages natural regeneration is considered the most suitable method for sustainable forest management. The size of the group opening was found to exert a marked influence on natural regeneration survival and establishment. In order to meet new silvicultural, ecological and social management objectives, silvicultural systems have evolved beyond their traditional emphasis on timber production to include the broader objectives of protecting sensitive species and sustaining ecosystem functions. Similarly, the goal of a forest management unit has evolved to manage forests on a multiple-use and sustained-yield basis while maintaining the diversity of tree species."
(An extract from ''Natural regeneration at cable crane logged sites in the mixed conifer belt of Gidakom Forest Management Unit, Thimphu, Bhutan'', Shacha Dorji, MSc Thesis 2004, BOKU, Vienna.)

2. Please discuss the environmental benefits of timber harvesting and transport by cable cranes. (20 marks)', 'Cable crane (skyline and gravity line) systems carry logs through the air or partly suspended along a cable from the felling site to a landing on a road. Their environmental benefits are:
1. Fewer forest roads: because a cable line can reach up to about 1000 m, a large area can be logged from one road, so far fewer roads and skid trails are needed. Road construction on steep Himalayan slopes is the main cause of erosion, landslides, sedimentation of streams and loss of forest cover in logging; reducing it is the biggest benefit.
2. Less soil damage: logs are lifted and do not need to be dragged by tractors or animals across the slope. Soil compaction, rutting, gullying and disturbance of the litter layer are much reduced, so the soil keeps its structure, water infiltration and fertility, and the seedbed for natural regeneration is protected.
3. Less damage to the remaining stand: narrow extraction corridors (not wider than 4 m) and small group openings (less than 0.2 ha) mean that residual trees, advance regeneration and seedlings are less injured, which helps the group selection system and natural regeneration succeed.
4. Watershed and water protection: with less erosion and fewer roads, streams stay clearer and the water regulating function of the forest is kept - important for drinking water, irrigation and hydropower downstream.
5. Biodiversity and landscape: the forest remains a continuous cover with small, scattered openings that imitate natural gaps, so wildlife habitats, sensitive species and the landscape are maintained.
6. Access to steep terrain with low impact: cable systems allow sustainable harvesting on slopes where ground-based methods would be very destructive.
(Limitations: high equipment cost and the need for skilled crews and careful planning of lines; these are economic rather than environmental drawbacks.)', null, '[{"point": "Fewer and shorter roads: logs carried along skylines to roadside landings, so fewer forest roads and skid trails are built - less cutting into steep slopes, less erosion, landslides and sediment in streams", "marks": 6}, {"point": "Less soil damage: logs lifted/ partly suspended, no tractors or dragging on the slope - little soil compaction, rutting, disturbance; keeps soil structure, litter and seedbed", "marks": 5}, {"point": "Less damage to the remaining stand and regeneration: narrow corridors (max 4 m), small group openings (<0.2 ha), less injury to residual trees and seedlings; supports natural regeneration and the group selection system", "marks": 5}, {"point": "Other: protects water quality and watersheds, wildlife habitat and biodiversity (forest cover kept), works on steep terrain where other methods would be destructive, lower fuel use than long road networks; limitation - needs skilled crews and planning (credit for balanced points)", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'forestry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Forestry): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Forestry", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-forest2010-case2', 2, null, null, (select id from public.specialisations where code = 'forestry'), null)
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 12.0, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.0, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.0, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following statements about rainforests is correct?', null, 'Besides tropical rainforests there are temperate rainforests (e.g. the Pacific north-west of North America, southern Chile, New Zealand); rainforests are very diverse but their soils are often poor, with nutrients held in the vegetation.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'forestry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Forestry): BCSE 2010, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'forestry'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Rainforests occur in temperate as well as tropical regions wherever rainfall is high throughout the year', true, 1), ('B', 'Rainforests usually have deep soils very rich in nutrients', false, 2), ('C', 'Rainforests have low plant and animal diversity', false, 3), ('D', 'Rainforests are found only within 5 degrees of the equator', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In community forestry, the forest is managed mainly by', null, 'Community forestry hands over the management of a defined area of government forest to a local community group, which uses and protects it under an approved management plan and by-laws.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'forestry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Forestry): BCSE 2010, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'forestry'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'A local community group following an approved management plan', true, 1), ('B', 'Individual households, each owning a share of the land', false, 2), ('C', 'A private logging company holding a long lease', false, 3), ('D', 'An international organisation on behalf of the government', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The Department of Forests of Bhutan (now the Department of Forests and Park Services) was first set up in', null, 'The Department of Forests was established in 1952; the first Forest Act followed in 1969.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'forestry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Forestry): BCSE 2010, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'forestry'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '1974', false, 1), ('B', '1969', false, 2), ('C', '1961', false, 3), ('D', '1952', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A conservation trust fund such as the Bhutan Trust Fund for Environmental Conservation mainly', null, 'A conservation trust fund keeps its capital invested and spends the returns on long-term conservation (protected areas, training, research), giving steady funding that does not depend on yearly budgets.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'forestry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Forestry): BCSE 2010, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'forestry'), null)
  returning id
)
insert into me_q select 'N4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Lends money to industries at low interest', false, 1), ('B', 'Collects fines from people who break forest rules', false, 2), ('C', 'Invests an endowment and uses the income to pay for conservation work over the long term', true, 3), ('D', 'Sells timber from protected areas to raise money', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In forest research, permanent sample plots are mainly used to', null, 'Permanent sample plots are marked and remeasured at intervals, giving data on increment, yield, mortality and regeneration for growth models and management plans.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'forestry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Forestry): BCSE 2010, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'forestry'), null)
  returning id
)
insert into me_q select 'N5', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Mark the boundary of a forest management unit', false, 1), ('B', 'Store seeds of rare tree species', false, 2), ('C', 'Grow seedlings for planting', false, 3), ('D', 'Remeasure the same trees over many years to study growth, mortality and regeneration', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The form factor of a tree is the ratio of', null, 'Form factor = stem volume / (basal area x height); multiplying basal area, height and form factor gives the tree''s volume.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'forestry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Forestry): BCSE 2010, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'forestry'), null)
  returning id
)
insert into me_q select 'N6', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Crown width to tree height', false, 1), ('B', 'Tree height to stem diameter', false, 2), ('C', 'Bark thickness to stem diameter', false, 3), ('D', 'Tree volume to the volume of a cylinder with the same basal area and height', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N6';
commit;
