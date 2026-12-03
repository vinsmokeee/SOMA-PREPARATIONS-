-- ME Paper III (Technical, Environmental Science): BCSE 2012, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'environmental-science', 'Environmental Science' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'environmental-science') is null then raise exception 'unknown specialisation environmental-science'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following greenhouse gases has the greatest heat-trapping ability per molecule?', null, 'CFC molecules trap thousands of times more heat than a CO2 molecule (global warming potentials of several thousand); methane is about 25-30 times CO2; carbon monoxide is not a significant direct greenhouse gas.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Environmental Science", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'M1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Carbon monoxide', false, 1), ('B', 'Chlorofluorocarbon', true, 2), ('C', 'Methane', false, 3), ('D', 'Carbon dioxide', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The Stockholm conference on environmental protection was held in', null, 'The UN Conference on the Human Environment was held in Stockholm in June 1972; it led to UNEP and World Environment Day.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Environmental Science", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'M3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '1973', false, 1), ('B', '1972', true, 2), ('C', '1992', false, 3), ('D', '1987', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is a major pollutant causing acid rain?', null, 'Sulphur dioxide (with nitrogen oxides) forms sulphuric acid in the atmosphere, the main cause of acid rain.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Environmental Science", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'M4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Sulphur dioxide', true, 1), ('B', 'Hydrogen peroxide', false, 2), ('C', 'Carbon monoxide', false, 3), ('D', 'Carbon dioxide', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The concept that species have changed over long period of time is known as', null, 'Organic evolution is the gradual change of species over long periods of time.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Environmental Science", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'M5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Embryology', false, 1), ('B', 'Spontaneous generation', false, 2), ('C', 'Ecology', false, 3), ('D', 'Organic evolution', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What does the process of photosynthesis produce?', null, 'Photosynthesis makes glucose, which plants join by dehydration synthesis into more complex carbohydrates such as sucrose, starch and cellulose.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Environmental Science", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Starch, which is metabolized into less complex molecules by dehydration synthesis', false, 1), ('B', 'Glycerol, which is metabolized into more complex carbohydrates by dehydration synthesis', false, 2), ('C', 'Glucose, which is metabolized into more complex carbohydrates by dehydration synthesis', true, 3), ('D', 'Protein, which is metabolized into less complex molecules by dehydration synthesis', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is LEAST likely to be an effect of global warming?', null, 'More CO2 and longer growing seasons tend to raise, not lower, photosynthesis in many plants; delta flooding, changed rainfall and extinctions are expected effects.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Environmental Science", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'M7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Decreased rate of photosynthesis in vegetation', true, 1), ('B', 'Extinction of some species that have narrow temperature requirements', false, 2), ('C', 'Change in global patterns of precipitation', false, 3), ('D', 'Loss of fertile delta regions for agriculture', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Before being washed and reused, all discarded (disposed), infectious and contaminated materials should be made non-infectious by soaking these contaminated items for', null, 'Standard infection-prevention practice: decontaminate items by soaking them in 0.5% chlorine solution for 10 minutes before cleaning.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Environmental Science", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'M8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '10 minutes in 0.5% chlorine solution', true, 1), ('B', '8 minutes in 0.5% chlorine solution', false, 2), ('C', '5 minutes in 0.5% chlorine solution', false, 3), ('D', '15 minutes in 0.5% chlorine solution', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The ''Waste Prevention and Management Act of Bhutan 2009'' is based on which of the following three guiding principles:', null, 'The Act''s principles chapter lists the precautionary principle, the polluter pays principle and the principle of 3Rs (reduce, reuse, recycle) with the waste minimisation hierarchy.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Environmental Science", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'M9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Precautionary actions, Polluters pay principle and Good Governance', false, 1), ('B', 'Principles of reduce, reuse, recycle, Intergenerational equity principle and Good Governance', false, 2), ('C', 'Precautionary actions, Intergenerational equity principle and Good Governance', false, 3), ('D', 'Polluters pay principle, Principles of reduce, reuse, recycle and Precautionary actions', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'NAMA is a new mechanism under the UN Framework Convention on Climate Change. What does the acronym NAMA stand for?', null, 'NAMA stands for Nationally Appropriate Mitigation Actions - voluntary emission-reduction actions by developing countries under the UNFCCC.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Environmental Science", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'M10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'National Action Mitigation Adaptation', false, 1), ('B', 'Nationally Appropriate Mitigation Actions', true, 2), ('C', 'Nationally Appropriate Measures Achievements', false, 3), ('D', 'None of the above', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'According to the laws of thermodynamics, which of the following can be recycled?', null, 'Matter is conserved and can be recycled; energy is degraded to low-quality heat at each conversion (second law), so it cannot be recycled.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Environmental Science", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'M11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M11' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Both matter and energy', false, 1), ('B', 'Energy', false, 2), ('C', 'Matter', true, 3), ('D', 'Neither matter nor energy', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which trophic level is incorrectly defined?', null, 'Molds, yeasts and mushrooms are fungi - decomposers; omnivores eat both plants and animals.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Environmental Science", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'M12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M12' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Herbivores - primary consumer', false, 1), ('B', 'Omnivores - molds, yeasts and mushrooms', true, 2), ('C', 'Decomposers - microbial heterotrophs', false, 3), ('D', 'Carnivores - secondary or tertiary consumer', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The energy from the sun travels to the earth as', null, 'Solar energy reaches the Earth as electromagnetic radiation (ultraviolet, visible and infrared together); no other way of heat transfer crosses empty space.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Environmental Science", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'M13', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M13' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Infrared rays', false, 1), ('B', 'Ultraviolet rays', false, 2), ('C', 'Radiation', true, 3), ('D', 'Visible light', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following found in Bhutan is not a globally threatened species?', null, 'Blue sheep (bharal) is Least Concern on the IUCN Red List; golden langur, dhole and wild water buffalo are Endangered.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Environmental Science", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'M15', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M15' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Dhole (wild dogs)', false, 1), ('B', 'Blue sheep', true, 2), ('C', 'Asiatic water buffalo', false, 3), ('D', 'Golden langur', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Bhutan lies in one of the most seismically active zones in the world, classified under seismic zone', null, 'Bhutan lies in seismic zones IV and V (the highest-hazard zones) of the Indian seismic code IS 1893.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Environmental Science", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'M16', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M16' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'IV and V', true, 1), ('B', 'I and II', false, 2), ('C', 'III and IV', false, 3), ('D', 'II and III', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following rocks are susceptible to damage due to acid deposition?', null, 'Limestone (and marble) is calcium carbonate, which dissolves in acid; granite and slate are much more resistant.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Environmental Science", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'M18', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M18' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Slate', false, 1), ('B', 'All of the above', false, 2), ('C', 'Limestone', true, 3), ('D', 'Granite', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A disadvantage in using an old landfill site for cropland or pastureland is', null, 'Old landfills may hold heavy metals and other toxic chemicals that crops and pasture plants can take up and pass into the food chain.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Environmental Science", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'M19', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M19' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The possible incorporation of toxic chemicals into plant tissues', true, 1), ('B', 'Low soil pH conditions that result in proper plant growth', false, 2), ('C', 'The absence of many important micronutrients needed for proper plant growth', false, 3), ('D', 'The development of highly porous soils that drain away water too rapidly', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The rate at which biomass becomes available to consumers is called', null, 'Net primary productivity (gross production minus plant respiration) is the rate at which new biomass becomes available to consumers.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Environmental Science", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'M20', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M20' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Net primary productivity', true, 1), ('B', 'Ecosystem productivity', false, 2), ('C', 'Net density', false, 3), ('D', 'Gross primary production', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M20';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is the most energy efficient?', null, 'Passive solar heating uses sunlight directly through building design with almost no conversion losses; power plants, engines and incandescent bulbs waste most of their energy as heat.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Environmental Science", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'M21', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M21' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Internal combustion engine', false, 1), ('B', 'Coal-burning power plant', false, 2), ('C', 'Incandescent light bulbs', false, 3), ('D', 'Passive solar heating', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The Water Act of Bhutan was enacted on', null, 'The Water Act of Bhutan 2011 is dated 31 May 2011 (in force 5 July 2011); 31 June does not exist.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key: the Water Act text is dated 31 May 2011 in most databases (one gives 30 May 2011) - an expert should confirm the enactment date."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Environmental Science", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'M22', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M22' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '31 May 2010', false, 1), ('B', '31 May 2011', true, 2), ('C', '31 June 2009', false, 3), ('D', '31 June 2012', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M22';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The Clean Development Mechanism (CDM) is a flexible mechanism under the Kyoto Protocol that allows', null, 'Under the CDM, projects in developing countries earn Certified Emission Reductions (CERs) that industrialised (Annex I) countries buy to meet part of their Kyoto targets.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Environmental Science", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'M23', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M23' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Emission reduction projects for the developing countries to earn Certified Emission Reductions which can be sold and used by developing countries to meet part of their emission reduction target under the Kyoto Protocol', false, 1), ('B', 'Emission reduction projects to earn Certified Emission Reductions which can be sold and used by all the countries to meet part of their emission reduction target under the Kyoto Protocol', false, 2), ('C', 'Emission reduction projects in developed countries to earn Certified Emission Reductions which can be sold and used by developing countries to meet part of their emission reduction target under the Kyoto Protocol', false, 3), ('D', 'Emission reduction projects in developing countries to earn Certified Emission Reductions which can be sold and used by industrialized countries to meet part of their emission reduction target under the Kyoto Protocol', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M23';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Chapter II of the National Environment Protection Act of Bhutan (NEPA) 2007 deals with the principles applicable to environmental protection. Explain at least five environmental principles of NEPA, Bhutan, 2007.', 'Chapter II of the National Environment Protection Act 2007 sets out principles that guide all environmental decisions in Bhutan. Important ones are:
1. Intergenerational equity: the present generation must make sure that the health, diversity and productivity of the environment are kept or improved for the benefit of future generations.
2. Middle Path: in line with the government''s Middle Path strategy, economic development and environmental conservation receive equal priority - development must not destroy the environment, and conservation should support people''s wellbeing.
3. Precautionary principle: where there is a threat of serious or irreversible damage, lack of full scientific certainty must not be used as a reason to postpone measures to prevent environmental harm; impacts should be avoided or limited from the start, including by applying reduce, reuse and recycle.
4. Polluter pays principle: a person who pollutes the environment or causes ecological harm is responsible for the costs of avoidance, containment, abatement, medical compensation, mitigation, remediation and restoration.
5. Payment for environmental services: those who benefit from ecosystem services (such as clean water from a protected watershed) should pay or reward those who maintain them.
6. Right to information, participation and access to justice: people have a right to environmental information, to take part in decisions that affect their environment, and to seek remedies.
Behind all of these is the fundamental right of every person to a safe and healthy environment, with an equal duty to protect it.', null, '[{"point": "Intergenerational equity: the present generation must keep the health, diversity and productivity of the environment for future generations", "marks": 1}, {"point": "Middle Path: economic development and environmental conservation get equal priority", "marks": 1}, {"point": "Precautionary principle: where there is a threat of serious or irreversible damage, lack of full scientific certainty is no reason to delay preventive measures; forestall/ limit impacts from the start, consider reduce, reuse, recycle", "marks": 1}, {"point": "Polluter pays: whoever pollutes or causes ecological harm bears the costs of avoidance, containment, abatement, medical compensation, mitigation, remediation and restoration", "marks": 1}, {"point": "Any one more: payment for environmental services (beneficiaries of ecosystem services pay those who provide them); right to information and public participation/ access to justice; fundamental right to a safe and healthy environment with a duty to protect it", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Environmental Science", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'S1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'S1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'How do the following aspects of Environmental Impact Assessment (EIA) provide checks on the Environmental Impact Statement (EIS) and the EIA process? Explain and provide a relevant example for each of the following:

a) Monitoring (2 marks)', 'a) Monitoring is the systematic and repeated measurement of environmental parameters before, during and after a project. It checks whether actual impacts stay within the levels predicted in the EIS and permitted in the clearance, and whether mitigation measures work; it gives early warning so corrective action can be taken. Example: regular measurement of turbidity, dissolved oxygen and minimum environmental flow below a hydropower dam, or of dust and noise near a stone quarry.', null, '[{"point": "Monitoring: repeated measurement of environmental parameters (baseline, during construction and operation) to check that actual impacts stay within predicted levels and mitigation works; e.g. measuring river water turbidity/ dissolved oxygen downstream of a hydropower project or dust levels near a mine", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Environmental Science", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-envsci2012-s2', 1, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'S2a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'S2a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S2a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S2a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S2a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'How do the following aspects of Environmental Impact Assessment (EIA) provide checks on the Environmental Impact Statement (EIS) and the EIA process? Explain and provide a relevant example for each of the following:

b) Surveillance (1.5 marks)', 'b) Surveillance is the oversight of the project by the competent authority or an independent body to make sure that the terms and conditions of the environmental clearance and the environmental management plan are actually being carried out on the ground. Example: inspectors visiting a road construction site to check that spoil is dumped only at approved sites, that slopes are protected and that streams are not blocked.', null, '[{"point": "Surveillance: oversight/ inspection by the regulator or proponent to see that the conditions of the environmental clearance and the environmental management plan are actually carried out; e.g. site inspections of a road project to check spoil disposal and slope protection", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1.5,
    162, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Environmental Science", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-envsci2012-s2', 2, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'S2b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'S2b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S2b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S2b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'How do the following aspects of Environmental Impact Assessment (EIA) provide checks on the Environmental Impact Statement (EIS) and the EIA process? Explain and provide a relevant example for each of the following:

c) Auditing (1.5 marks)', 'c) Auditing is a systematic, documented and independent examination, usually after the project is running, comparing predicted with actual impacts and checking compliance. It judges how accurate the EIS was, how well the EIA process and mitigation performed, and gives lessons to improve future EIAs. Example: an environmental compliance audit of an industrial estate or a completed hydropower project, after which the regulator can order corrective measures or penalties.', null, '[{"point": "Auditing: a systematic, independent check after implementation comparing predicted and actual impacts and compliance, judging the accuracy of the EIS and effectiveness of mitigation, giving lessons for future EIAs; e.g. an environmental audit of a cement plant or a completed hydropower project", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1.5,
    162, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Environmental Science", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-envsci2012-s2', 3, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'S2c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'S2c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S2c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S2c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Explain why an "ozone hole" has appeared only over Antarctica when ozone-depleting substances are present throughout the stratosphere.', 'Ozone-depleting chlorine and bromine compounds are spread through the whole stratosphere, but large-scale loss needs special conditions that occur mainly over Antarctica.
1. Polar vortex: during the long Antarctic winter a strong ring of westerly winds forms around the continent. It isolates the air over the pole for months, so it cannot mix with warmer, ozone-rich air from lower latitudes.
2. Extreme cold and polar stratospheric clouds: inside the vortex the stratosphere becomes extremely cold (below about -78 °C), so polar stratospheric clouds of ice and nitric acid form.
3. Chemistry on cloud surfaces: on these cloud particles, normally harmless reservoir compounds (hydrogen chloride and chlorine nitrate) react to release chlorine gas and hypochlorous acid. The clouds also remove nitrogen compounds that would otherwise lock chlorine away again.
4. Return of sunlight: when the sun returns in spring (September-October), ultraviolet light splits these molecules into chlorine atoms, which destroy ozone in fast catalytic cycles (one chlorine atom can destroy thousands of ozone molecules). The ozone hole forms and lasts until the vortex breaks up in late spring.
The Arctic is warmer and its vortex weaker and shorter-lived because of the surrounding land and mountains, so polar stratospheric clouds are fewer and ozone losses there are usually smaller.', null, '[{"point": "Polar vortex: in the Antarctic winter a strong, stable circulation isolates very cold air over the pole for months", "marks": 1.25}, {"point": "Extreme cold (below about -78 °C) forms polar stratospheric clouds (PSCs)", "marks": 1.25}, {"point": "On PSC surfaces, chlorine reservoirs (HCl, ClONO2) are converted to active chlorine (Cl2, HOCl); denitrification removes nitrogen that would lock chlorine away", "marks": 1.25}, {"point": "When sunlight returns in spring (September-October) UV releases Cl atoms that destroy ozone in catalytic cycles very quickly; the Arctic is warmer and its vortex weaker, so losses there are smaller", "marks": 1.25}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Environmental Science", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'S3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'S3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Coinciding with World Environment Day on 5 June (2012), the Royal Government of Bhutan passed an order declaring all Tuesdays as Pedestrian Day throughout the country. Discuss its long-term benefits and negative impacts on the country''s environment.', 'Pedestrian Day (from 5 June 2012) banned private vehicles from the core areas of towns on Tuesdays.
Long-term benefits for the environment: with fewer vehicles on the roads, less petrol and diesel is burnt, so emissions of carbon dioxide and of local pollutants (particulate matter, carbon monoxide, nitrogen oxides) and traffic noise fall in the towns, especially in Thimphu''s valley where pollution collects. It saves imported fuel and foreign currency and supports Bhutan''s pledge to remain carbon neutral. People walk and cycle more, which is healthy; the day raises environmental awareness and can change attitudes, encourage public transport, car-pooling and walkable town planning, and make streets safer and more pleasant.
Negative impacts: the environmental gain is small if people simply drive more on other days or make detours around the restricted areas. It caused hardship for businesses, office-goers who live far away, the sick and elderly, and in emergencies; taxis and the few buses were overcrowded, and some people bought extra vehicles or used them outside the core areas. Without good public transport it can be seen as a burden, and resentment may weaken support for other environmental measures.
Conclusion: the idea is good for the environment, but lasting benefits need reliable public transport, footpaths and cycle lanes, and cleaner (electric) vehicles. Because of public hardship, the government changed it to the first Sunday of each month from December 2012, and the new Cabinet lifted it in August 2013.', null, '[{"point": "Benefits: fewer vehicles - less fuel burnt, lower CO2 and air pollution (PM, NOx, CO) and noise in towns; lower fuel imports", "marks": 1.5}, {"point": "Benefits: healthier lifestyle (walking, cycling), awareness and change in attitudes, more use of public transport, safer streets, supports Bhutan''s carbon neutral pledge and GNH", "marks": 1}, {"point": "Negative impacts: vehicles used more on other days or detours, so savings small; hardship for businesses, the sick, elderly and emergencies; taxis/ few buses overloaded", "marks": 1.5}, {"point": "Balanced view: real long-term gains need better public transport, walkable towns, electric vehicles; the measure was reduced to one Sunday a month (Dec 2012) and lifted in Aug 2013", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Environmental Science", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'S4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'S4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I
Even though Bhutan is endowed with plenty of fresh renewable water resources, with one of the highest per capita water availabilities, localised water scarcity is seen as an emerging issue in some parts of the country due to ever increasing conflicting demands from agriculture, industry, urban water supply and energy production. Therefore, the Integrated Water Resources Management (IWRM) approach has been accepted internationally as the way forward for efficient, equitable and sustainable development and management of the world''s limited water resources. Given this scenario, answer the following:

1. What do you understand by Integrated Water Resources Management? Discuss the theoretical basis for Integrated Water Resources Management. (15 marks)', 'Integrated Water Resources Management (IWRM) is, in the definition of the Global Water Partnership, a process that promotes the coordinated development and management of water, land and related resources in order to maximise the resulting economic and social welfare in an equitable manner without compromising the sustainability of vital ecosystems. Instead of each sector (irrigation, hydropower, drinking water, industry) planning separately, all uses are planned together.
Theoretical basis: IWRM rests on the Dublin Principles (1992), endorsed at Rio: (1) fresh water is a finite and vulnerable resource, essential to sustain life, development and the environment; (2) water development and management should be participatory, involving users, planners and policy-makers at all levels, with decisions taken at the lowest appropriate level; (3) women play a central part in providing, managing and safeguarding water; (4) water has an economic value in all its competing uses and should be recognised as an economic good, while access to safe water and sanitation is also a basic human right.
It aims at the ''three Es'': economic efficiency (getting the most benefit from scarce water), social equity (fair access for all, including the poor and downstream users) and environmental sustainability (keeping enough water and quality for ecosystems).
It integrates: land and water management (forests and watersheds control water yield and sediment); upstream and downstream interests; surface water and groundwater; water quantity and quality; and all sectors. The natural unit for planning is the river basin or watershed, supported by three pillars - an enabling environment (policies and laws), institutions (such as river basin committees) and management instruments (assessment, allocation, pricing, monitoring, information).', null, '[{"point": "Definition (GWP): a process that promotes the coordinated development and management of water, land and related resources to maximise economic and social welfare equitably without compromising the sustainability of vital ecosystems", "marks": 4}, {"point": "Dublin principles (1992): fresh water is finite and vulnerable; participatory approach at all levels; central role of women; water has economic value (and is a social good)", "marks": 5}, {"point": "Three Es: economic efficiency, social equity, environmental sustainability; enabling environment, institutions, management instruments", "marks": 3}, {"point": "Integration: river basin/ watershed as the planning unit; land and water, upstream and downstream, surface and groundwater, quantity and quality, all sectors (agriculture, hydropower, drinking water, industry, environment)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Environmental Science", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-envsci2012-case1', 1, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I
Even though Bhutan is endowed with plenty of fresh renewable water resources, with one of the highest per capita water availabilities, localised water scarcity is seen as an emerging issue in some parts of the country due to ever increasing conflicting demands from agriculture, industry, urban water supply and energy production. Therefore, the Integrated Water Resources Management (IWRM) approach has been accepted internationally as the way forward for efficient, equitable and sustainable development and management of the world''s limited water resources. Given this scenario, answer the following:

2. In your opinion, what are the major constraints in applying the Integrated Water Resources Management process in Bhutan? (15 marks)', 'Major constraints in applying IWRM in Bhutan include:
1. Institutional fragmentation: water is handled by many agencies - hydropower and energy, irrigation (agriculture), rural and urban drinking water, forests and watershed management, environment, disaster management and local governments (Dzongkhags, Gewogs, Thromdes). Mandates overlap and coordination is weak; river basin committees and the national water framework set up under the Water Act 2011 were new and still finding their role.
2. Lack of data and capacity: there are few hydrological and meteorological stations and little long-term data on river flows, springs, groundwater, water use and water quality, so allocation and planning are difficult. There are few trained water-resource professionals, especially at local level.
3. Physical and economic difficulties: the terrain is steep and rugged; the large rivers flow in deep valleys far below villages and farmland, so water that is plentiful nationally is hard to reach locally. Infrastructure for storage, pumping and distribution is expensive, and the population is scattered. Flows are very seasonal, with most water during the monsoon and shortages in the dry season, and climate change (glacier retreat, erratic rainfall, GLOF risk) adds uncertainty.
4. Policy and social factors: the belief that Bhutan has abundant water reduces urgency; water is cheap or free, so there is little incentive to save; priority is often given to hydropower revenue over other uses; public awareness and participation of communities and women in planning are limited; traditional water-sharing rights cause disputes between villages; and enforcement of laws and regulations is weak.
5. Funding: limited budget for integrated basin plans, watershed protection and monitoring.', null, '[{"point": "Institutional: many agencies with overlapping mandates (hydropower, irrigation, drinking water, forests, environment, local governments); weak coordination; basin bodies new", "marks": 4}, {"point": "Data and knowledge: limited hydro-meteorological and groundwater data, few gauging stations, little water-use and water-quality data; limited trained staff", "marks": 4}, {"point": "Physical/ economic: rugged terrain, water in deep valleys far below villages and fields; high cost of infrastructure; seasonal (monsoon) flows; climate change and GLOFs", "marks": 3}, {"point": "Policy/ social: perception of abundance, low water tariffs, sectoral priority to hydropower revenue, limited public participation/ awareness, traditional water-sharing rights and disputes, weak enforcement of laws", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Environmental Science", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-envsci2012-case1', 2, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I
Even though Bhutan is endowed with plenty of fresh renewable water resources, with one of the highest per capita water availabilities, localised water scarcity is seen as an emerging issue in some parts of the country due to ever increasing conflicting demands from agriculture, industry, urban water supply and energy production. Therefore, the Integrated Water Resources Management (IWRM) approach has been accepted internationally as the way forward for efficient, equitable and sustainable development and management of the world''s limited water resources. Given this scenario, answer the following:

3. Is there an urgency to manage water resources in an integrated manner in Bhutan? What will be the benefits for the different sectors? (20 marks)', 'Yes, there is an urgency. Although Bhutan has one of the highest per capita water availabilities in the world, many communities already face shortages: springs and streams are drying, towns such as Thimphu, Phuntsholing and others face dry-season drinking-water shortages, and villages quarrel over irrigation water. Demand is growing quickly from urbanisation, industry and the many hydropower projects, while roads, mining, overgrazing and forest fires degrade watersheds and urban waste pollutes rivers. Climate change is shrinking glaciers, making rainfall more erratic and increasing floods, landslides and GLOF risk. Because hydropower is the backbone of the economy, poor water management threatens national revenue as well as livelihoods. Managing water sector by sector cannot resolve these competing demands; an integrated, basin-wide approach is needed now, before problems become serious.
Benefits for different sectors:
- Hydropower and energy: protected forests and watersheds give steady flows and less sediment, reducing turbine wear and reservoir silting and extending plant life; basin planning allows cascades to be designed together and to share data.
- Agriculture: fair and reliable allocation of irrigation water, efficient irrigation (canal lining, drip and sprinkler), better use of rainwater, and so more food security and farm income.
- Drinking water, sanitation and health: drinking water and sanitation get first priority; source protection and pollution control give safe water and fewer water-borne diseases.
- Industry: planned allocation and clear permits, with treatment of effluents so rivers are not polluted.
- Environment and forests: environmental flows keep rivers, fish and wetlands alive; watershed conservation is linked to water benefits (and can be paid for through payment for environmental services).
- Tourism and culture: clean rivers, rafting and fishing, sacred lakes and scenic beauty are kept.
- Disaster management and climate adaptation: shared data, early warning, flood and GLOF planning and land-use zoning reduce losses.
- Governance: fewer conflicts between users and agencies, better data, participation of communities and women, and better use of scarce public money.', null, '[{"point": "Urgency (yes): local drying springs and dry-season shortages, growing urban demand (Thimphu, Phuntsholing), many hydropower projects, competing uses, watershed degradation, pollution, climate change, conflicts between users", "marks": 6}, {"point": "Hydropower/ energy: protected watersheds give steady flows and less sediment; longer plant life; coordinated basin planning of cascades", "marks": 3}, {"point": "Agriculture: fair, reliable irrigation allocation; efficient irrigation; food security", "marks": 3}, {"point": "Urban and rural water supply/ health: safe drinking water and sanitation priority; less pollution; fewer water-borne diseases", "marks": 3}, {"point": "Industry, environment, tourism and disaster management: planned allocation, effluent control; environmental flows for fish/ wetlands; flood and GLOF preparedness; less conflict, better governance", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Environmental Science", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-envsci2012-case1', 3, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'C1Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C1Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 12.0, 1 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.0, 2 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.0, 3 from me_q where key = 'C1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II
The referral hospital in Thimphu produces around 20-30 kilograms (kg) of infectious medical waste and around 10 kg of other waste materials, mostly comprising broken glass, every day. Disposal of medical waste is an environmental concern, as many medical wastes are classified as infectious or biohazardous and require specific treatment and management prior to final disposal. On this note, answer the following questions:

1. Classify medical wastes and discuss each class briefly. (15 marks)', 'Following the WHO classification, health-care waste is divided into general (non-hazardous) waste and hazardous waste.
1. General (non-hazardous) waste - about 75-90% of the total: paper, cardboard, packaging, food waste from kitchens and wards, and other waste that has not touched patients'' blood or body fluids. It can be handled like municipal waste (recycling, composting, landfill).
2. Infectious waste: waste suspected to contain pathogens in enough quantity to cause disease - material soiled with blood or body fluids (dressings, swabs, gloves, tubing), cultures and stocks from laboratories, waste from isolation wards and used disposable items from infected patients.
3. Pathological (anatomical) waste: human tissues, organs, body parts, placentas, blood and body fluids, and animal carcasses from laboratories.
4. Sharps: items that can cut or pierce - needles, syringes with needles, scalpels, blades, infusion sets, broken glass (such as the broken glassware in this hospital''s waste). They are dangerous because they both injure and infect.
5. Pharmaceutical waste: expired, unused or contaminated medicines, vaccines and sera, and the bottles and boxes that held them.
6. Cytotoxic (genotoxic) waste: anticancer drugs and the urine, faeces and vomit of patients treated with them; they can cause mutations and cancer.
7. Chemical waste: laboratory reagents, film developer, disinfectants and solvents, some of them toxic, corrosive or flammable.
8. Waste with high heavy-metal content: broken mercury thermometers and blood-pressure gauges, batteries, cadmium-containing items.
9. Pressurised containers: gas cylinders, cartridges and aerosol cans, which may explode if burnt or punctured.
10. Radioactive waste: material contaminated with radionuclides from radiotherapy, nuclear medicine and laboratory work.', null, '[{"point": "General (non-hazardous) waste, about 75-90%: paper, packaging, food waste - like household waste", "marks": 3}, {"point": "Infectious waste (blood, body fluids, swabs, dressings, cultures, isolation wards) and pathological/ anatomical waste (tissues, organs, body parts, placenta)", "marks": 4}, {"point": "Sharps: needles, syringes, scalpels, blades, broken glass", "marks": 2}, {"point": "Chemical and pharmaceutical waste (expired drugs, disinfectants, laboratory reagents), cytotoxic/ genotoxic waste (anticancer drugs)", "marks": 3}, {"point": "Radioactive waste; waste with high heavy-metal content (mercury thermometers, batteries); pressurised containers (gas cylinders, aerosol cans)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Environmental Science", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-envsci2012-case2', 1, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II
The referral hospital in Thimphu produces around 20-30 kilograms (kg) of infectious medical waste and around 10 kg of other waste materials, mostly comprising broken glass, every day. Disposal of medical waste is an environmental concern, as many medical wastes are classified as infectious or biohazardous and require specific treatment and management prior to final disposal. On this note, answer the following questions:

2. What are the risks associated with hazardous medical wastes for health and the environment? (15 marks)', 'Health risks: the people most at risk are doctors, nurses, cleaners, waste collectors, workers at disposal sites, scavengers and patients and visitors. Sharps can cause needle-stick injuries that transmit blood-borne viruses - hepatitis B, hepatitis C and HIV. Infectious waste can spread other infections: wound, skin, respiratory, gastro-intestinal (cholera, typhoid) and others, including antibiotic-resistant bacteria. Discarded syringes and medicines can be scavenged and reused or resold, spreading infection and causing poisoning. Chemicals and disinfectants can cause burns, poisoning and fires; cytotoxic drugs can cause cancer and birth defects; mercury from broken thermometers is a nerve poison; and radioactive waste can cause radiation injury.
Environmental risks: medical waste dumped with municipal waste or in open pits produces leachate containing pathogens, pharmaceutical residues, chemicals and heavy metals, which pollute soil, groundwater, streams and rivers used downstream for drinking. Open burning or poorly run incinerators release dioxins and furans (from burning PVC plastics), particulate matter, acid gases and mercury and other heavy metals into the air, which can accumulate in food chains. Waste at dumps attracts stray dogs, rats, crows and flies that carry pathogens to people. Badly managed waste also spoils the landscape, causes bad odour and creates fear and public complaints.', null, '[{"point": "Health - infections: needle-stick and sharps injuries transmit hepatitis B and C and HIV; other infections (wound, respiratory, gastro-intestinal) to health workers, cleaners, waste handlers, rag pickers and the public; spread of antibiotic-resistant organisms", "marks": 5}, {"point": "Health - chemical/ drug/ radiation: burns and poisoning from chemicals and disinfectants; cytotoxic drugs; mercury; radiation injury; reuse of discarded syringes and drugs", "marks": 3}, {"point": "Environment - water and soil: leachate from dumps carries pathogens, drugs, chemicals and heavy metals into soil, groundwater and rivers", "marks": 3}, {"point": "Environment - air: open burning/ poor incinerators release dioxins, furans, particulates, mercury and other heavy metals; scavenging animals and flies spread disease; aesthetic and public nuisance", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Environmental Science", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-envsci2012-case2', 2, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II
The referral hospital in Thimphu produces around 20-30 kilograms (kg) of infectious medical waste and around 10 kg of other waste materials, mostly comprising broken glass, every day. Disposal of medical waste is an environmental concern, as many medical wastes are classified as infectious or biohazardous and require specific treatment and management prior to final disposal. On this note, answer the following questions:

3. Discuss the methods of prevention and management of medical wastes. Which methods would you recommend for Bhutan and why? (20 marks)', 'Prevention and minimisation: the best approach is to produce less hazardous waste - buy items with less packaging, avoid PVC plastics and mercury devices (use digital thermometers and BP gauges), manage stocks so medicines do not expire, use safe reusable items where possible after sterilisation, and avoid unnecessary injections.
Segregation at source: the single most important step. Waste is separated where it is produced into colour-coded bins and bags (for example black/ green for general waste, yellow or red for infectious waste, puncture-proof containers for sharps), so only the small hazardous part (10-25%) needs special treatment and general waste can be recycled or composted.
Safe handling: labelling, closed and leak-proof containers, collection on fixed routes, secure storage for short periods, safe transport to treatment sites, protective clothing, hepatitis B vaccination and training of all staff, and a waste management committee and plan in every hospital.
Treatment and disposal methods: (1) autoclaving (steam sterilisation) and microwaving, followed by shredding, for infectious waste and sharps; (2) chemical disinfection, e.g. 0.5% chlorine solution for reusable items and liquid waste; (3) incineration at high temperature (above 850-1,100 °C) with air-pollution control, for pathological, pharmaceutical and cytotoxic waste; (4) encapsulation or inertisation of sharps and drugs in cement in drums; (5) sharps pits and placenta/ burial pits lined and fenced, for small rural facilities; (6) needle cutters/ destroyers at the point of use; (7) take-back of expired medicines to suppliers; (8) disposal of treated waste in a sanitary landfill.
Recommendations for Bhutan: (a) strict segregation at source in all hospitals and BHUs with colour-coded bins, as it reduces the volume and cost of treatment; (b) autoclaves with shredders at the national referral and regional hospitals, because they treat infectious waste and broken glass without the dioxins and heavy metals released by burning, suit the small quantities produced (about 20-30 kg a day at the referral hospital) and protect Bhutan''s clean air; (c) for remote BHUs and outreach clinics, needle destroyers, sharps pits and placenta pits, since transport over long mountain roads is costly; (d) encapsulation and return to suppliers for pharmaceutical and chemical waste, and safe storage of mercury items; (e) no open burning and no small, poorly operated incinerators; (f) recycling of clean general waste such as paper and cardboard; and (g) national guidelines and rules (under the Waste Prevention and Management Act 2009 and its regulation), training, monitoring by the regulator and enough budget. These choices are affordable, simple to operate, safe for health workers and suited to Bhutan''s small volumes, difficult terrain and commitment to a clean environment.', null, '[{"point": "Prevention/ minimisation: purchasing policy, less packaging, avoid PVC and mercury devices (digital thermometers), good stock management, reusable items where safe, injection safety (fewer injections)", "marks": 4}, {"point": "Segregation at source with colour-coded bins/ bags and puncture-proof sharps containers; labelling, safe collection, storage and transport; staff training and protective equipment; hepatitis B vaccination", "marks": 5}, {"point": "Treatment and disposal options: autoclaving/ steam, microwave, chemical disinfection (chlorine), well-run incineration with pollution control, encapsulation and sharps pits, deep burial/ placenta pits, needle destroyers; recycling of non-infected general waste", "marks": 5}, {"point": "Recommendation for Bhutan with reasons: segregation plus autoclaving and shredding at hospitals (no dioxins, suits small volumes), sharps pits/ encapsulation and placenta pits for rural BHUs, return of expired drugs, avoid open burning and small poor incinerators; national guidelines, monitoring, training, funding", "marks": 6}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Environmental Science", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-envsci2012-case2', 3, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 12.0, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.0, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.0, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The water-quality test that uses a strong chemical oxidant such as potassium dichromate to find the oxygen needed to oxidise the organic and inorganic matter in a sample is the', null, 'COD uses boiling acidic dichromate to oxidise almost all oxidisable matter, including material microbes cannot break down, so COD is normally higher than BOD.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2012, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Total dissolved solids (TDS) test', false, 1), ('B', 'Dissolved oxygen (DO) test', false, 2), ('C', 'Chemical oxygen demand (COD) test', true, 3), ('D', 'Biochemical oxygen demand (BOD) test', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The largest cause of the rise in atmospheric carbon dioxide since the Industrial Revolution is', null, 'Burning coal, oil and gas (with land-use change such as deforestation) has raised CO2 from about 280 ppm to over 420 ppm.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2012, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Burning of fossil fuels', true, 1), ('B', 'Evaporation from the oceans', false, 2), ('C', 'Volcanic eruptions', false, 3), ('D', 'Respiration of animals', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Bhutan''s first community-based ecotourism trail, the Nabji-Korphu trail opened in 2006, lies in which protected area?', null, 'The Nabji-Korphu trail in Trongsa lies in Jigme Singye Wangchuck National Park; part of the tourism income goes to community development funds.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2012, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Royal Manas National Park', false, 1), ('B', 'Jigme Singye Wangchuck National Park', true, 2), ('C', 'Sakteng Wildlife Sanctuary', false, 3), ('D', 'Jigme Dorji National Park', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The first organisms to colonise bare rock during primary succession are usually', null, 'Lichens (and mosses) are pioneer species: they grow on bare rock, weather it and start soil formation for later plants.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2012, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'N4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Trees', false, 1), ('B', 'Grazing mammals', false, 2), ('C', 'Shrubs', false, 3), ('D', 'Lichens', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The air pollutant ''PM2.5'' refers to', null, 'PM2.5 is fine particulate matter 2.5 µm or smaller; it reaches deep into the lungs and is linked to heart and lung disease.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2012, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'N5', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Particles larger than 2.5 millimetres', false, 1), ('B', 'Ozone measured at 2.5 parts per million', false, 2), ('C', 'Smoke produced after 2.5 hours of burning', false, 3), ('D', 'Particles with a diameter of 2.5 micrometres or less', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Greenhouse gases warm the Earth mainly by', null, 'The surface gives off infrared radiation; greenhouse gases absorb it and re-emit part back down, warming the lower atmosphere.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2012, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'N6', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Absorbing outgoing infrared (long-wave) radiation from the Earth''s surface', true, 1), ('B', 'Producing heat by chemical reactions in the air', false, 2), ('C', 'Reflecting incoming sunlight back to space', false, 3), ('D', 'Destroying the ozone layer', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is an example of a non-point source of water pollution?', null, 'Non-point pollution comes from diffuse sources such as farm and urban runoff; pipes and single outfalls are point sources.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2012, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'N7', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'An oil spill from one damaged tank', false, 1), ('B', 'A sewage treatment plant outfall', false, 2), ('C', 'A factory''s effluent pipe', false, 3), ('D', 'Runoff of fertilisers from farmland over a whole valley', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is a secondary air pollutant?', null, 'Ground-level ozone is not emitted directly; it forms when nitrogen oxides and volatile organic compounds react in sunlight.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2012, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'N8', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Carbon monoxide from vehicle exhaust', false, 1), ('B', 'Sulphur dioxide from a chimney', false, 2), ('C', 'Ground-level ozone', true, 3), ('D', 'Dust from an unpaved road', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The layer of the atmosphere in which nearly all weather (clouds, rain, storms) occurs is the', null, 'The troposphere, the lowest layer (about 8-16 km thick), holds almost all water vapour, so weather happens there.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2012, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'N9', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Mesosphere', false, 1), ('B', 'Thermosphere', false, 2), ('C', 'Troposphere', true, 3), ('D', 'Stratosphere', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N9';
commit;
