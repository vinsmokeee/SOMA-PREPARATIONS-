-- ME Paper III (Technical, Environmental Science): BCSE 2011, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'environmental-science', 'Environmental Science' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'environmental-science') is null then raise exception 'unknown specialisation environmental-science'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The National Environment Protection Act of Bhutan was enacted in the year', null, 'The National Environment Protection Act of Bhutan was passed in 2007.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Environmental Science", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'M1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '2007', true, 1), ('B', '2009', false, 2), ('C', '2008', false, 3), ('D', '2010', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In order to maintain the overall environment, some of the environmental management tools applied are', null, 'Setting emission standards, monitoring pollution and building emission inventories are all environmental management tools.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Environmental Science", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'M2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Monitoring of pollution levels', false, 1), ('B', 'All of the above', true, 2), ('C', 'Regulating the emission standards', false, 3), ('D', 'Developing emission inventories', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What are the natural sources of air emission causing air pollution?', null, 'Volcanoes (SO2, ash) and decomposing organisms (methane, hydrogen sulphide) are natural sources; fossil fuel combustion is man-made.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Environmental Science", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'M5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Volcanoes and decomposing organisms', true, 1), ('B', 'Fossil fuel combustion', false, 2), ('C', 'Decomposing organisms', false, 3), ('D', 'Volcanoes', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In the environment sector, the acronym IEE for environmental assessment stands for', null, 'IEE is the Initial Environmental Examination, a preliminary screening-level assessment used for projects with limited impacts.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Environmental Science", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Initial Environmental Examination', true, 1), ('B', 'Initial Environmental Exit', false, 2), ('C', 'Initial Environmental Exemption', false, 3), ('D', 'Initial Environmental Exchange', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Environmental goods and services have no market, and as a result the market fails. The characteristic of environmental goods and services leading to failure in the market is due to', null, 'Environmental goods are often public goods (non-rival, non-excludable) and their use causes externalities; both lead to market failure.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Environmental Science", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'M7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Monopoly', false, 1), ('B', 'Externalities', false, 2), ('C', 'Public goods', false, 3), ('D', 'Both public goods and externalities', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Bhutan''s approach to development is governed by the Gross National Happiness (GNH) philosophy consisting of four main pillars. Which of the following is NOT one of the four pillars of GNH?', null, 'The four pillars of GNH are sustainable and equitable socio-economic development, environmental conservation, preservation and promotion of culture, and good governance; ''balancing trade'' is not one.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Environmental Science", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'M8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Economic development', false, 1), ('B', 'Balancing trade', true, 2), ('C', 'Environment conservation', false, 3), ('D', 'Preservation of culture and tradition', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Water is made up of', null, 'A water molecule (H2O) has two hydrogen atoms bonded to one oxygen atom.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Environmental Science", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'M10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Two atoms of Oxygen and One atom of Hydrogen', false, 1), ('B', 'Two molecules of Hydrogen and One molecule of Oxygen', false, 2), ('C', 'One atom each of Hydrogen and Oxygen', false, 3), ('D', 'Two atoms of Hydrogen and One atom of Oxygen', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Different options or solutions to prevent market failures for environmental resources are', null, 'Property rights (Coase), taxes or subsidies (Pigou) and laws/ regulations are all ways of correcting environmental market failure.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Environmental Science", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'M11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M11' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Establishing property rights', false, 1), ('B', 'All of the above', true, 2), ('C', 'Legislative approach', false, 3), ('D', 'Taxes or subsidies', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Types of ozone depleting substances are', null, 'CFCs, HCFCs and halons (with carbon tetrachloride and methyl bromide) are all ozone-depleting substances controlled by the Montreal Protocol.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Environmental Science", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'M12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M12' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Halons', false, 1), ('B', 'Hydrochlorofluorocarbons', false, 2), ('C', 'All of the above', true, 3), ('D', 'Chlorofluorocarbons', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The different types of natural cycles in the environment include', null, 'The water (hydrological), oxygen and nitrogen cycles are all natural biogeochemical cycles.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Environmental Science", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'M13', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M13' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The Oxygen Cycle', false, 1), ('B', 'The Nitrogen Cycle', false, 2), ('C', 'The Hydrological Cycle', false, 3), ('D', 'All of the above', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is the function of ozone (O3) in the stratospheric region of the earth''s atmosphere?', null, 'The stratospheric ozone layer absorbs most of the sun''s harmful ultraviolet (UV-B and UV-C) radiation, protecting life on earth.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Environmental Science", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'M15', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M15' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'To decrease the temperature', false, 1), ('B', 'All of the above', false, 2), ('C', 'To supply oxygen', false, 3), ('D', 'To protect life on earth from the sun''s ultraviolet rays', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Eutrophication is caused by', null, 'Eutrophication is enrichment of water with nutrients (nitrogen and phosphorus), which causes algal blooms and oxygen depletion.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Environmental Science", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'M16', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M16' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'All of the above', false, 1), ('B', 'Excessive nutrients in the water bodies', true, 2), ('C', 'Excessive sunlight in the water bodies', false, 3), ('D', 'Excessive sediments in the water bodies', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The different properties of water are characterised by', null, 'Hydrogen bonding gives water a high surface tension, high melting and boiling points and makes it an excellent solvent.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Environmental Science", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'M17', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M17' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Excellent solvent', false, 1), ('B', 'High surface tension', false, 2), ('C', 'High melting and boiling point', false, 3), ('D', 'All of the above', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In determining water quality, different indicators are applied. Of all these, the physical parameters for water quality indicators include', null, 'Turbidity and colour are physical parameters; pH is a chemical parameter.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Environmental Science", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'M18', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M18' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Turbidity and colour', true, 1), ('B', 'Turbidity', false, 2), ('C', 'Colour', false, 3), ('D', 'pH', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In the environment sector, what does the acronym triple R (RRR) stand for?', null, 'The 3Rs are Reduce, Reuse and Recycle - the waste minimisation hierarchy.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Environmental Science", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'M19', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M19' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Reduce, Reassess & Revoke', false, 1), ('B', 'Reduce, Reclaim & Refrain', false, 2), ('C', 'Reduce, Reuse & Recycle', true, 3), ('D', 'Redo, Return & Refine', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The cause of global warming is', null, 'Global warming is caused by rising concentrations of greenhouse gases; the temperature rise is the effect, not the cause.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Environmental Science", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'M21', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M21' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Increase in the concentration of greenhouse gases', true, 1), ('B', 'Decrease in the concentration of greenhouse gases', false, 2), ('C', 'Increase in earth''s temperature', false, 3), ('D', 'Decrease in earth''s temperature', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The possible effects of climate change include', null, 'Glacier melt, more flash floods and upward shifts of species ranges are all expected effects of climate change.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Environmental Science", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'M22', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M22' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Upward migration of plant and animal species', false, 1), ('B', 'All of the above', true, 2), ('C', 'Melting of the glaciers', false, 3), ('D', 'Flash floods', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M22';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'During the Rio Summit in 1992, the blueprint for the sustainable development principles includes', null, 'The Rio Declaration (1992) includes the precautionary principle (15), polluter pays (16), equity between and within generations (3) and public participation (10).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Environmental Science", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'M23', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M23' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Inter-generational and intra-generational equity', false, 1), ('B', 'Polluter Pays principle', false, 2), ('C', 'All of the above', true, 3), ('D', 'Precautionary principle', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M23';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Bhutan is a Party to many international treaties. The multilateral environmental agreements to which Bhutan is a Party include', null, 'Bhutan is a Party to the UNFCCC (1995), the Vienna Convention (2004) and the Basel Convention (national reports to Basel from 2009).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key: Bhutan''s Basel Convention accession date was not found on the web (party reports to Basel exist from 2009) - an expert should confirm Bhutan was a Party in 2011."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Environmental Science", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'M24', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M24' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'United Nations Framework Convention on Climate Change', false, 1), ('B', 'Basel Convention on the Control of Transboundary Movements of Hazardous Wastes and Their Disposal', false, 2), ('C', 'All of the above', true, 3), ('D', 'Vienna Convention for the Protection of the Ozone Layer', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M24';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'There are different types of waste water treatment. These options include', null, 'Activated sludge, trickling filters and waste stabilisation ponds are all common biological wastewater treatment options.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Environmental Science", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'M25', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M25' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Activated sludge process', false, 1), ('B', 'All of the above', true, 2), ('C', 'Trickling filter', false, 3), ('D', 'Waste stabilisation pond', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M25';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is the fundamental difference between aerobic and anaerobic treatment of waste water?', null, 'Aerobic treatment uses micro-organisms in the presence of oxygen; anaerobic treatment works without oxygen (producing biogas).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Environmental Science", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'M26', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M26' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'One is in the presence of oxygen and another in absence of oxygen', true, 1), ('B', 'One is in the presence of sunlight and another in absence of sunlight', false, 2), ('C', 'One is in the presence of water and another in absence of water', false, 3), ('D', 'One is in the presence of bacteria and another in absence of bacteria', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M26';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What are the major man-made precursors for acid rain?', null, 'Sulphur dioxide and nitrogen oxides from burning fuels form sulphuric and nitric acids in the atmosphere.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Environmental Science", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'M27', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M27' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Calcium carbonate and Carbon dioxide', false, 1), ('B', 'All of the above', false, 2), ('C', 'Sulphur dioxide and Nitrogen oxides', true, 3), ('D', 'Water and Carbon dioxide', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M27';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The chief original reactants which result in the formation of photochemical smog are', null, 'Photochemical smog forms when nitrogen oxides (emitted mostly as nitric oxide) and volatile organic compounds react in sunlight.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Environmental Science", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'M28', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M28' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Carbon monoxide and water vapour', false, 1), ('B', 'Water vapour and sunlight', false, 2), ('C', 'Nitric oxide and Volatile organic compounds', true, 3), ('D', 'None of the above', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M28';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The plume coming out of a stack/chimney has different shapes. Depending upon the weather conditions, the shape of the plume could be', null, 'Plume shapes depend on atmospheric stability: fanning (stable), coning (neutral), looping (unstable), also lofting and fumigation.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Environmental Science", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'M29', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M29' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'All of the above', false, 1), ('B', 'Cylindrical, Conical & Straight', false, 2), ('C', 'Vertical, Horizontal & Flat', false, 3), ('D', 'Fanning, Coning & Looping', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M29';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The greenhouse gases included under the Kyoto Protocol are', null, 'The Kyoto Protocol covers CO2, CH4, N2O, HFCs, PFCs and SF6 (NF3 added from 2013).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Environmental Science", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'M30', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M30' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Methane', false, 1), ('B', 'Nitrous oxide', false, 2), ('C', 'All of the above', true, 3), ('D', 'Carbon dioxide', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M30';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'At the Rio Summit in 1992, Agenda 21 set out actions for global sustainable development. Explain each of the following environmental sustainable development principles adopted.

a) Polluter Pays Principle (1 mark)', 'a) Polluter Pays Principle: whoever causes pollution should bear the cost of preventing and controlling it, of cleaning it up and of compensating those harmed. Environmental costs are thus internalised in the price of goods and services instead of being passed on to society (Rio Principle 16). Example: an industry pays for its effluent treatment plant and for restoring a river it polluted.', null, '[{"point": "Polluter pays: the polluter bears the cost of preventing, controlling and cleaning up pollution and of compensating damage; environmental costs are internalised in prices (Rio Principle 16)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Environmental Science", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-envsci2011-s1', 1, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'S1a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'S1a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S1a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'At the Rio Summit in 1992, Agenda 21 set out actions for global sustainable development. Explain each of the following environmental sustainable development principles adopted.

b) Precautionary Principle (1 mark)', 'b) Precautionary Principle: where there are threats of serious or irreversible environmental damage, lack of full scientific certainty must not be used as a reason for postponing cost-effective measures to prevent degradation (Rio Principle 15). Example: restricting a new chemical before all its effects are proven.', null, '[{"point": "Precautionary principle: where there are threats of serious or irreversible damage, lack of full scientific certainty must not be a reason to postpone cost-effective preventive measures (Rio Principle 15)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Environmental Science", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-envsci2011-s1', 2, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'S1b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'S1b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S1b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'At the Rio Summit in 1992, Agenda 21 set out actions for global sustainable development. Explain each of the following environmental sustainable development principles adopted.

c) Right to Sue (1 mark)', 'c) Right to Sue: individuals and groups who suffer, or are threatened by, environmental harm have effective access to judicial and administrative proceedings to stop the harm and obtain redress and compensation (part of Rio Principle 10, ''access to justice''). Some laws also allow public-interest litigation on behalf of the environment.', null, '[{"point": "Right to sue: people affected by environmental harm (or acting for the public) can seek remedies and redress through courts and administrative bodies - access to justice", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Environmental Science", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-envsci2011-s1', 3, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'S1c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'S1c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S1c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'At the Rio Summit in 1992, Agenda 21 set out actions for global sustainable development. Explain each of the following environmental sustainable development principles adopted.

d) Access to Environmental Information (1 mark)', 'd) Access to Environmental Information: each person should have appropriate access to information about the environment held by public authorities, including information on hazardous materials and activities in their communities. Governments should make such information widely available, so people can protect themselves and take part in decisions.', null, '[{"point": "Access to information: the public has a right to environmental information held by authorities, including on hazardous materials and activities", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Environmental Science", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-envsci2011-s1', 4, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'S1d', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'S1d' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S1d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'At the Rio Summit in 1992, Agenda 21 set out actions for global sustainable development. Explain each of the following environmental sustainable development principles adopted.

e) Public Participation (1 mark)', 'e) Public Participation: environmental issues are best handled with the participation of all concerned citizens at the relevant level, for example through consultation and public hearings during EIA and planning. It brings in local knowledge, builds ownership and acceptance, and makes decisions more transparent and accountable.', null, '[{"point": "Public participation: affected citizens take part in decision-making (e.g. EIA hearings, consultation on plans), giving better and more accepted decisions", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Environmental Science", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-envsci2011-s1', 5, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'S1e', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'S1e' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S1e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Public involvement in the Environmental Impact Assessment (EIA) of development projects is very important.

a) Explain the need for public involvement in the development process. (3 marks)', 'a) Need for public involvement: development projects affect the land, water, health and livelihoods of local people, so they have a right to know and to be heard. Their involvement (1) informs and educates the public about the project and its impacts; (2) brings local and traditional knowledge about the area - water sources, sacred sites, grazing land, wildlife - that experts may miss, so important impacts and better alternatives are identified at scoping; (3) improves the design of the project and of mitigation and compensation measures; (4) reduces misunderstanding, conflict, protests and costly delays later; (5) builds trust, a sense of ownership and acceptance of the final decision; and (6) makes decision-making transparent and accountable, which is part of good governance and democracy.', null, '[{"point": "Need: informs and educates the public; brings local and traditional knowledge, identifies concerns and impacts (scoping) and alternatives; better design and mitigation; reduces conflict and delays; builds trust, ownership and acceptance; transparency, accountability, democratic right; fair sharing of benefits and compensation", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Environmental Science", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-envsci2011-s2', 1, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'S2a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'S2a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S2a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S2a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S2a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Public involvement in the Environmental Impact Assessment (EIA) of development projects is very important.

b) List the factors affecting the effectiveness of public involvement. (2 marks)', 'b) Factors affecting effectiveness: timing (involvement must begin early, at scoping, and continue, not just at the end); availability of clear, non-technical information in the local language; adequate notice and enough time to respond; suitable methods (public meetings, hearings, surveys, focus groups); representation of all affected groups, including women, the poor and remote communities; literacy, awareness and confidence of participants; cost and distance of attending; attitude and commitment of the proponent and authorities; feedback showing how comments were used; legal requirements for consultation; and cultural factors such as social hierarchy that may stop people from speaking openly.', null, '[{"point": "Factors: timing (early and continuous), access to clear information in local language, adequate notice and time, methods suited to the people (meetings, hearings), representation of all groups incl. women/ poor/ remote communities, literacy and awareness, cost and distance, trust and willingness of the proponent/ authority, feedback on how views were used, legal provisions, culture/ social hierarchy", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Environmental Science", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-envsci2011-s2', 2, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'S2b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'S2b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S2b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S2b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S2b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'There are generally no markets for the environmental goods and services that our natural environment provides, and as a result the market fails. To prevent this, the government can adopt policy instruments that internalise environmental costs and benefits.

a) List some of the economic policy instruments. (1 mark)', 'a) Economic (market-based) policy instruments include: environmental taxes and charges (emission, effluent, user and product charges), subsidies for clean technology, tradable pollution permits (cap and trade), deposit-refund systems, performance bonds, liability rules and fines, payment for environmental services, and removal of environmentally harmful subsidies.', null, '[{"point": "List: pollution/ environmental taxes and charges (effluent, emission, user charges), subsidies, tradable permits, deposit-refund systems, performance bonds, payment for environmental services, removing harmful subsidies, liability/ fines", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Environmental Science", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-envsci2011-s3', 1, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'S3a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'S3a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S3a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'There are generally no markets for the environmental goods and services that our natural environment provides, and as a result the market fails. To prevent this, the government can adopt policy instruments that internalise environmental costs and benefits.

b) Discuss at least two non-economic policy instruments for internalising environmental costs and benefits. (2 marks)', 'b) Non-economic instruments:
1. Regulation (command and control): the government sets environmental standards (emission and effluent limits, noise levels), bans harmful substances or activities, and issues licences and environmental clearances after EIA. Polluters must comply or face penalties, so they bear the cost of control. It is simple and certain but can be costly and gives no incentive to do better than the standard.
2. Land-use planning and protected areas: zoning, protected areas and biological corridors keep valuable ecosystems out of the market for conversion. Others: education and awareness campaigns, eco-labelling and information disclosure, and voluntary agreements with industry.', null, '[{"point": "Two non-economic (command-and-control/ others) explained: regulations and standards (emission/ effluent standards, bans, licences, EIA clearance), zoning/ land-use planning and protected areas, education and awareness, voluntary agreements, information/ eco-labelling", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Environmental Science", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-envsci2011-s3', 2, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'S3b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'S3b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S3b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S3b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S3b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'There are generally no markets for the environmental goods and services that our natural environment provides, and as a result the market fails. To prevent this, the government can adopt policy instruments that internalise environmental costs and benefits.

c) Discuss at least two economic policy instruments for internalising environmental costs and benefits. (2 marks)', 'c) Economic instruments:
1. Pollution tax or charge (Pigouvian tax): polluters pay a charge per unit of pollution, equal ideally to the external damage. The cost of pollution enters their decisions, so each reduces pollution until abatement becomes more expensive than the tax; total abatement is reached at least cost and revenue can fund environmental programmes.
2. Tradable permits: the government fixes the total allowed pollution (cap) and issues permits that firms can buy and sell. Firms that cut pollution cheaply sell spare permits; the price of permits makes pollution costly.
Also: subsidies or tax relief for clean technology and renewable energy reward positive externalities; deposit-refund systems (on bottles, batteries) encourage return and recycling; payment for environmental services makes downstream users (e.g. a hydropower plant) pay upstream communities for protecting a watershed.', null, '[{"point": "Two economic instruments explained, with how they internalise costs: pollution tax (Pigouvian) - polluter pays per unit, cuts pollution at least cost; tradable permits - cap and trade; subsidies for cleaner technology; deposit-refund; payment for environmental services rewards providers of benefits", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Environmental Science", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-envsci2011-s3', 3, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'S3c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'S3c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S3c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S3c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S3c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on environmental assessment.

a) Explain Strategic Environmental Assessment (SEA) and Environmental Impact Assessment (EIA). (2 marks)', 'a) Strategic Environmental Assessment (SEA) is a systematic process for evaluating the environmental (and related social and economic) consequences of proposed policies, plans and programmes, so that they are considered at the earliest stage of decision-making together with economic and social factors - for example, a national hydropower policy or a Dzongkhag land-use plan.
Environmental Impact Assessment (EIA) is the process of identifying, predicting and evaluating the likely environmental impacts of a specific proposed project (a road, hydropower plant, factory) before a decision is taken, and of designing mitigation measures and an environmental management plan; it leads to an environmental clearance with conditions.', null, '[{"point": "SEA: systematic assessment of environmental (and social) effects of policies, plans and programmes at an early, strategic stage; EIA: assessment of the likely impacts of a specific proposed project before approval, with mitigation and an environmental management plan", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Environmental Science", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-envsci2011-s4', 1, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'S4a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'S4a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S4a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S4a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S4a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on environmental assessment.

b) List the differences between SEA and EIA. (3 marks)', 'b) Differences:
1. Level: SEA - policies, plans and programmes; EIA - individual projects.
2. Timing: SEA - early, upstream in decision-making; EIA - later, when the project is already designed.
3. Scope: SEA - broad, regional or sectoral, considers cumulative and indirect effects; EIA - site-specific impacts.
4. Alternatives: SEA - wide strategic alternatives (e.g. energy options, locations); EIA - limited alternatives of site, design or technology.
5. Detail: SEA - less detailed, more qualitative; EIA - detailed, quantitative data and predictions.
6. Nature: SEA - proactive and continuous, linked to the planning cycle; EIA - reactive, a one-off exercise ending with the decision (plus monitoring).
7. Who prepares: SEA - usually the government agency making the plan; EIA - the project proponent.
8. Output: SEA - recommendations for the plan or policy; EIA - an environmental impact statement and clearance conditions.', null, '[{"point": "Differences (any six, 0.5 each): level (policy/ plan/ programme vs project); timing (early, upstream vs later, just before project approval); scope (broad, regional/ sectoral, cumulative impacts vs site-specific); alternatives (wide strategic options vs limited design/ site options); detail (less detailed, qualitative vs detailed, quantitative); nature (proactive, continuous process vs reactive, one-off/ ends with decision); proponent (government agency vs project developer); output (policy recommendations vs EIS and clearance with conditions)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Environmental Science", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-envsci2011-s4', 2, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'S4b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'S4b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S4b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S4b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S4b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I
With your environmental economics background, select an undeveloped area (for example Phobjikha valley in Wangdue Phodrang Dzongkhag). Based on the area selected, answer the following:

1. List and classify the environmental resources of the area according to the concept of Total Economic Value (use value and non-use value). (15 marks)', 'Total Economic Value (TEV) = Use value + Non-use value.
Use values:
1. Direct use values (resources used or consumed directly): in Phobjikha, pasture for cattle and yaks, potatoes, turnips and other crops grown on the valley slopes, firewood, timber and bamboo from the surrounding forests, drinking and irrigation water from streams, and non-consumptive uses such as tourism and recreation - visitors coming to watch the black-necked cranes, the annual Black-necked Crane Festival, trekking, nature trails, homestays and photography.
2. Indirect use values (benefits from ecosystem functions): the wetland and marshes store and regulate water, reduce floods and recharge groundwater; forests and peat soils store carbon and protect soils from erosion; the valley is winter habitat for the globally threatened black-necked crane and other species; nutrient cycling, pollination and a stable micro-climate support farming.
3. Option value: the value of keeping the resource for possible future use - future ecotourism, medicinal plants, genetic resources, or future water supply.
Non-use (passive use) values:
4. Existence value: the satisfaction people get from knowing the cranes and the wetland exist, even if they never visit.
5. Bequest value: the value of passing the valley on intact to future generations.
Cultural and spiritual values (Gangtey Goenpa, local beliefs that link the cranes to the monastery) are often counted as part of use and non-use values.', null, '[{"point": "TEV = use value + non-use value; use value = direct use + indirect use + option value; non-use = existence + bequest (altruistic) value", "marks": 4}, {"point": "Direct use values of the area listed (e.g. Phobjikha: grazing/ pasture, potatoes and farm crops, firewood and timber, bamboo, drinking/ irrigation water, tourism and recreation - crane festival, trekking, homestays)", "marks": 4}, {"point": "Indirect use values: wetland functions - water regulation, flood control, groundwater recharge, carbon storage, habitat for black-necked cranes, soil protection, nutrient cycling", "marks": 3}, {"point": "Option value (future use: possible ecotourism, medicines, genetic resources); existence value (cranes, wetland exist), bequest value (for future generations), cultural/ spiritual value (Gangtey Goenpa, crane legends)", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Environmental Science", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-envsci2011-case1', 1, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I
With your environmental economics background, select an undeveloped area (for example Phobjikha valley in Wangdue Phodrang Dzongkhag). Based on the area selected, answer the following:

2. Mention and describe the different types of environmental valuation techniques. Choose at least two appropriate techniques for determining the Total Economic Value (TEV) of the area and mention some of the drawbacks of the techniques applied. (20 marks)', 'Valuation techniques:
1. Market-price based (direct) methods: (a) market prices - value goods sold in markets (potatoes, timber); (b) change in productivity/ production function - value an environmental change by its effect on output, e.g. lost crop yield from soil erosion; (c) replacement or restoration cost - cost of replacing an ecosystem service with a man-made one, e.g. a water treatment plant instead of a wetland; (d) preventive or averting expenditure and damage cost avoided - e.g. flood damage avoided by the wetland.
2. Revealed preference methods (behaviour in related markets): (a) travel cost method - visitors'' travel and time costs show the value of a recreation site; (b) hedonic pricing - differences in property prices or wages reflect environmental quality (clean air, view).
3. Stated preference methods (surveys): (a) contingent valuation - people are asked their willingness to pay (WTP) to protect a resource or willingness to accept (WTA) its loss; it can capture non-use values; (b) choice experiments - people choose between bundles of attributes and prices.
4. Benefit transfer - using values estimated in other similar studies.
Techniques chosen for Phobjikha:
(i) Market price/ change in productivity for the direct use values - the quantities of potatoes, crops, grazing, firewood and timber harvested are multiplied by local market prices (net of costs).
(ii) Travel cost method for recreation and tourism - a survey of visitors (tourists and domestic visitors to the crane festival) records their travel costs, time and number of visits to derive a demand curve and consumer surplus.
(iii) Contingent valuation for non-use values - a survey asks Bhutanese and foreign respondents their willingness to pay (e.g. a yearly contribution to a conservation fund) to keep the wetland and crane habitat; replacement cost could value the water regulation function.
Drawbacks: Contingent valuation is hypothetical - stated WTP may differ from real behaviour (hypothetical bias); answers depend on how questions are framed, the starting bid and the payment vehicle; respondents may overstate or understate on purpose (strategic bias) or protest; low incomes limit WTP; surveys are costly and need skill. Travel cost captures only recreational use value; trips with several purposes, the value of travel time and foreign tourists'' package tours are hard to handle; it ignores non-use values. Market prices may be distorted by subsidies and taxes and ignore non-marketed benefits; many local goods are not sold. Replacement cost assumes society would actually pay to replace the service and can over- or under-estimate the value.', null, '[{"point": "Market-price based techniques described: market prices, change in productivity, replacement/ restoration cost, preventive expenditure, damage cost avoided", "marks": 4}, {"point": "Revealed preference: travel cost method, hedonic pricing; stated preference: contingent valuation (WTP/ WTA), choice experiments; benefit transfer", "marks": 4}, {"point": "Two techniques chosen and applied to the area with reasons, e.g. market price/ productivity for direct uses (crops, grazing, firewood), travel cost for tourism/ crane visitors, contingent valuation for existence/ bequest values, replacement cost for water regulation", "marks": 6}, {"point": "Drawbacks of the chosen techniques: CV - hypothetical bias, strategic bias, starting point/ design bias, costly survey, low incomes limit WTP; travel cost - multi-purpose trips, value of time, ignores non-users and non-use values; market price - prices distorted/ subsidies, ignores non-marketed benefits; replacement cost - may over/ under-estimate", "marks": 6}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Environmental Science", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-envsci2011-case1', 2, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 12.0, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.0, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.0, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I
With your environmental economics background, select an undeveloped area (for example Phobjikha valley in Wangdue Phodrang Dzongkhag). Based on the area selected, answer the following:

3. Express the net benefits of development versus conservation based on the TEV, for easier understanding by decision makers. (You do not have to calculate; just state how the net benefits of development and of conservation can be determined.) (15 marks)', 'Using cost-benefit analysis with the Total Economic Value:
Net benefits of development (NBd) = Bd - Cd - (TEV lost)
where Bd are the benefits of development (e.g. income from draining the wetland for farming, housing or other projects), Cd the direct costs of development, and the TEV lost is the value of the environmental benefits destroyed (lost crane tourism, water regulation, existence value, etc.).
Net benefits of conservation (NBc) = TEV kept - Cc - (Bd - Cd)
where the TEV kept is the sum of direct use, indirect use, option and non-use values of the protected area, Cc is the cost of conservation (management, monitoring, compensation to farmers), and (Bd - Cd) is the net development benefit given up - the opportunity cost of conservation.
All benefits and costs occur over many years, so each stream is discounted to a net present value: NPV = sum of (Bt - Ct)/(1 + r)^t.
Decision rule: if the NPV of conservation is greater than the NPV of development (in other words, if the TEV of the conserved area exceeds the net benefits of development), conservation is the better choice; otherwise development may be justified, with mitigation. Decision makers should also consider irreversibility (a drained wetland cannot easily be restored), uncertainty, who gains and who loses (local farmers versus the nation), and values that are hard to put in money terms. A simple table comparing the two options'' benefits, costs and net benefits helps decision makers.', null, '[{"point": "Net benefit of development = benefits of development (e.g. farm/ housing/ hydropower income) - costs of development - TEV lost (environmental costs); over time, discounted to present value", "marks": 5}, {"point": "Net benefit of conservation = TEV kept (direct + indirect + option + non-use values, e.g. tourism, cranes, water) - costs of conservation (management, compensation) - benefits of development forgone (opportunity cost)", "marks": 5}, {"point": "Decision rule: compare NPVs; choose conservation if NB conservation > NB development (i.e. TEV kept > net development benefits); cost-benefit analysis with discounting, irreversibility, uncertainty and distribution of benefits considered", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Environmental Science", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-envsci2011-case1', 3, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'C1Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C1Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II
Any development project has impacts on the natural environment. Environmental Impact Assessment (EIA) is one of the management tools commonly used to assess these impacts. Choose any industrial manufacturing project and answer the following:

1. Mention and briefly explain, in sequential order, the generic steps in carrying out an EIA of the project. (10 marks)', 'Generic EIA steps (example: a cement plant):
1. Project description and screening: decide whether the project needs a full EIA, a limited assessment (IEE) or none, based on its type, size and location (cement plants normally need a full EIA).
2. Scoping: identify the key issues and impacts to study, the study area and time frame, the alternatives and the terms of reference, with early consultation of the public and agencies.
3. Baseline study: describe the existing environment - air quality, water, soil, noise, ecology, land use, and socio-economic and cultural conditions.
4. Impact identification, prediction and evaluation: identify positive and negative impacts during construction, operation and closure; predict their size (using models, checklists, matrices) and judge their significance; compare alternatives (site, technology).
5. Mitigation and environmental management plan (EMP): design measures to avoid, reduce or compensate significant adverse impacts and enhance benefits; set responsibilities, costs, monitoring plan.
6. Reporting: prepare the EIA report/ environmental impact statement (EIS), including public consultation results.
7. Review and decision-making: the competent authority (in Bhutan, the National Environment Commission or the delegated agency) reviews the report and grants or refuses environmental clearance, with conditions.
8. Implementation and follow-up: carry out the EMP, monitoring, surveillance, compliance checks and auditing during construction and operation.', null, '[{"point": "Screening (is EIA needed, what level) and scoping (key issues, boundaries, alternatives, terms of reference, public consultation)", "marks": 3}, {"point": "Baseline study; impact identification, prediction and evaluation of significance; consideration of alternatives", "marks": 3}, {"point": "Mitigation measures and environmental management plan; EIA report/ EIS with public consultation", "marks": 2}, {"point": "Review and decision-making (clearance with conditions); implementation, monitoring, compliance and auditing (follow-up)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Environmental Science", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-envsci2011-case2', 1, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II
Any development project has impacts on the natural environment. Environmental Impact Assessment (EIA) is one of the management tools commonly used to assess these impacts. Choose any industrial manufacturing project and answer the following:

2. Apply the above steps to assess both the positive and negative impacts of the project you have chosen and list them. (15 marks)', 'Project chosen: a cement plant (with limestone quarry) in a southern Dzongkhag.
Applying the steps: screening shows a full EIA is needed (large industry, quarry, emissions); scoping identifies air quality, water, land, ecology, health and social issues; a baseline study measures existing air, water and noise quality, forests, wildlife and the nearby villages; impacts are then predicted for construction and operation, and their significance judged.
Negative impacts:
- Air: dust (particulate matter) from quarrying, crushing, kilns and transport; emissions of CO2, SO2 and NOx from the kiln; respiratory illness among workers and villagers; dust on crops.
- Water: sediment-laden runoff from the quarry and site, waste water and oil spills polluting streams; reduced water availability.
- Noise and vibration from blasting, machinery and heavy trucks.
- Land and soil: removal of vegetation and topsoil, quarry scars, slope instability and landslides, dumping of overburden and waste.
- Ecology: loss of forest and habitat, disturbance of wildlife, impacts on aquatic life.
- Social: loss of farmland, traffic and accident risk, influx of outside workers, pressure on services, occupational health and safety risks, possible impact on cultural or religious sites.
Positive impacts:
- Employment for local people and income for local businesses (transport, shops, suppliers).
- Revenue to the government (taxes, royalties) and import substitution/ export earnings.
- Better infrastructure - roads, electricity, water supply, schools and health facilities.
- Skills development and transfer of technology; corporate social responsibility programmes.', null, '[{"point": "Project named and steps applied briefly (screening, scoping, baseline, prediction) to the chosen industry", "marks": 3}, {"point": "Negative impacts: air (dust, SO2/ NOx, CO2), water (effluent, sediment, oil), noise and vibration, land/ soil (quarrying, waste dumping, land-use change, landslides), ecology (loss of forest, wildlife disturbance), social (health of workers/ nearby people, traffic, influx of workers, loss of farmland, cultural sites)", "marks": 7}, {"point": "Positive impacts: employment and income, local business, revenue/ taxes, import substitution, infrastructure (roads, power, water, schools, health), skills and technology, CSR; local development", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Environmental Science", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-envsci2011-case2', 2, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II
Any development project has impacts on the natural environment. Environmental Impact Assessment (EIA) is one of the management tools commonly used to assess these impacts. Choose any industrial manufacturing project and answer the following:

3. Based on the impacts identified, develop an Environmental Management Plan (EMP). (15 marks)', 'Environmental Management Plan for the cement plant (presented as a table: impact - mitigation - responsibility - timing - cost - monitoring):
1. Dust and air emissions: bag filters or electrostatic precipitators on kiln, mill and crusher stacks; covered conveyors and storage; water sprinkling of roads and stockpiles; covered trucks; a green belt of trees around the plant. Responsibility: plant management; monitoring of stack emissions and ambient PM10/ PM2.5 monthly and continuous stack monitors; reports to the regulator.
2. Noise and vibration: controlled blasting at fixed daytime hours with warnings; silencers and enclosures for machines; ear protection for workers; noise monitoring at the boundary and villages quarterly.
3. Water pollution: drainage and settling ponds for quarry runoff; oil and grease traps; treatment and reuse of waste water; no discharge above effluent standards; monthly testing of stream water upstream and downstream.
4. Land, slopes and ecology: store topsoil for reuse; stabilise slopes with benches, retaining walls and vegetation; dump overburden only at approved, protected sites; rehabilitate and replant mined-out quarry benches progressively; compensatory afforestation for forest cleared; protect wildlife corridors and avoid sensitive areas.
5. Social and health: fair compensation for land; preference for local employment and training; road safety measures and speed limits; occupational health and safety, PPE and regular health check-ups for workers and nearby residents; a grievance redress mechanism; CSR support to the community; protection of cultural sites.
6. Institutional arrangements and budget: an environment unit with a trained environmental officer; an environmental monitoring plan with parameters, locations and frequency; annual environmental reports and audits submitted to the National Environment Commission or the delegated agency; a budget for all measures; emergency and spill response plan; mine closure and rehabilitation plan with a financial guarantee.', null, '[{"point": "EMP format: impact - mitigation measure - responsibility - timing/ phase - cost - monitoring indicator and frequency", "marks": 3}, {"point": "Mitigation for air and noise: dust collectors/ bag filters/ ESPs, water sprinkling, covered conveyors and trucks, green belt; stack monitoring; controlled blasting at fixed hours, silencers, PPE", "marks": 4}, {"point": "Mitigation for water, land and ecology: settling ponds, effluent treatment, oil traps, drainage; slope stabilisation, topsoil storage, proper spoil dumping, progressive quarry rehabilitation and replanting; compensatory afforestation", "marks": 4}, {"point": "Social and monitoring/ institutional: compensation, local employment, road safety, health surveillance, grievance mechanism; environmental unit/ officer, monitoring plan (air, water, noise), reporting to the regulator, budget, audit", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Environmental Science", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-envsci2011-case2', 3, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II
Any development project has impacts on the natural environment. Environmental Impact Assessment (EIA) is one of the management tools commonly used to assess these impacts. Choose any industrial manufacturing project and answer the following:

4. Develop an environmental impact statement (EIS) to be submitted to the decision makers for a decision. (10 marks)', 'Environmental Impact Statement - proposed cement plant (outline with key content):
1. Executive summary (non-technical): what the project is, where, main impacts, main mitigation measures and the recommendation.
2. Project description and need: proponent, location and map, capacity, raw materials (limestone quarry), processes, workforce, schedule and costs; the reasons for the project (import substitution, jobs, revenue).
3. Policy, legal and administrative framework: National Environment Protection Act 2007, Environmental Assessment Act 2000 and regulations, Waste Prevention and Management Act 2009, Water Act 2011, Forest and Nature Conservation Act, environmental standards.
4. Alternatives considered: other sites, technologies (dry versus wet process), and the ''no project'' option, with reasons for the choice.
5. Baseline environment: physical, biological and socio-economic conditions.
6. Impacts: positive and negative impacts in construction, operation and closure, with their significance (e.g. dust - high without mitigation; jobs - positive, moderate).
7. Public consultation: who was consulted, concerns raised and how they were addressed.
8. Mitigation, Environmental Management Plan and monitoring plan, with costs and responsibilities; residual impacts after mitigation.
9. Conclusion and recommendation: the project''s benefits outweigh its residual impacts if the EMP is fully implemented; it is recommended that environmental clearance be granted subject to conditions (emission controls, monitoring, quarry rehabilitation, compensation, annual reporting), or rejected if impacts are unacceptable.
The EIS should be concise, objective and written clearly so decision makers and the public can understand it.', null, '[{"point": "Structure: title, executive (non-technical) summary, project description and need, policy/ legal framework, alternatives considered", "marks": 3}, {"point": "Baseline environment, predicted impacts (positive and negative) and their significance, public consultation results", "marks": 3}, {"point": "Mitigation measures, EMP and monitoring plan, costs; residual impacts", "marks": 2}, {"point": "Conclusion and recommendation for the decision makers (approve with conditions/ reject), with clearance conditions; clear and concise", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Environmental Science", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-envsci2011-case2', 4, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'C2Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C2Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is a primary air pollutant, that is, one emitted directly from its source?', null, 'Primary pollutants (SO2, CO, NO, particulates) are emitted directly; ozone, PAN and sulphuric acid form in the air from other pollutants, so they are secondary.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2011, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Sulphuric acid droplets formed in clouds', false, 1), ('B', 'Peroxyacetyl nitrate (PAN)', false, 2), ('C', 'Ground-level ozone', false, 3), ('D', 'Sulphur dioxide from burning coal', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Environmental noise is usually measured in dB(A). The ''A-weighting'' means that the sound level is', null, 'A-weighting reduces the contribution of very low and very high frequencies, to which the human ear is less sensitive, so dB(A) reflects perceived loudness.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2011, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Measured only for aircraft noise', false, 1), ('B', 'Adjusted to match the sensitivity of the human ear to different frequencies', true, 2), ('C', 'Measured only at night', false, 3), ('D', 'Averaged over one year', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which environmental valuation technique estimates the value of a recreation site, such as a national park, from the money and time visitors spend to reach it?', null, 'The travel cost method uses travel expenses and time as a revealed-preference measure of how much visitors value a site; contingent valuation asks people directly.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2011, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Travel cost method', true, 1), ('B', 'Cost-effectiveness analysis', false, 2), ('C', 'Hedonic pricing', false, 3), ('D', 'Contingent valuation', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Going upward from the earth''s surface, the main layers of the atmosphere in the correct order are', null, 'The troposphere (weather) is lowest, then the stratosphere (ozone layer), the mesosphere and the thermosphere.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2011, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'N4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Troposphere, stratosphere, mesosphere, thermosphere', true, 1), ('B', 'Troposphere, mesosphere, stratosphere, thermosphere', false, 2), ('C', 'Thermosphere, mesosphere, stratosphere, troposphere', false, 3), ('D', 'Stratosphere, troposphere, thermosphere, mesosphere', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N4';
commit;
