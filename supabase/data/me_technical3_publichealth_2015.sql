-- ME Paper III (Technical, Public Health): BCSE 2015, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'public-health', 'Public Health' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'public-health') is null then raise exception 'unknown specialisation public-health'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The recent outbreak of Ebola in West Africa sent scares around the world. From a public health perspective, Ebola as an epidemic is best classified as a', null, 'Ebola spreads person to person, so it behaves as a propagated epidemic; a common-source epidemic comes from one exposure (e.g. contaminated water).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Public Health", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'M1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Propagated epidemic', true, 1), ('B', 'Mixed epidemic', false, 2), ('C', 'Pandemic', false, 3), ('D', 'Common-source epidemic', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Disease X was reported for the first time in a population and was notified to an epidemiologist. In epidemiological concept disease X becomes the', null, 'The index case is the first case that comes to the attention of the investigator; the primary case is the first case that introduced the disease into the population.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Public Health", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'M2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Secondary case.', false, 1), ('B', 'Index case.', true, 2), ('C', 'Primary case.', false, 3), ('D', 'Suspect case.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Quarantine includes', null, 'Quarantine restricts the movement of healthy people who have been exposed to a disease; isolation separates people who are ill.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Public Health", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'M3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Screening and separation of healthy individuals.', false, 1), ('B', 'Separation of people who have been exposed to an illness.', true, 2), ('C', 'Separation of individuals who exhibits symptoms from healthy individuals.', false, 3), ('D', 'Separation and treatment of actively ill individuals.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Careful arraying of data and sequential assessment of risk and benefit in public health upholds the ethics of', null, 'Beneficence means maximising benefit and minimising harm, which needs a careful, sequential assessment of risks and benefits.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Public Health", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'M4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Beneficence.', true, 1), ('B', 'Respect of person.', false, 2), ('C', 'Social justice.', false, 3), ('D', 'Deontology.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'As per Annual Health Bulletin (AHB) of Bhutan, 2014 diarrheal diseases is reported to be the number one cause of morbidity in and hospitalization of population, especially in summer season. As per descriptive epidemiology the above case best answers the factor of', null, 'Diarrhoea being most common in the summer season describes the time pattern (''when'') of disease in descriptive epidemiology.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Public Health", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'M5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Who.', false, 1), ('B', 'Where. APER III: SUBJECT SPECIALIZATION PAPER for PUBLIC HEALTH (Technical Category)', false, 2), ('C', 'Why.', false, 3), ('D', 'When.', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'As a public health worker, your main job responsibility would be to', null, 'The core role of the public health worker is to prevent disease and promote health.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Public Health", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'M8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Prevent diseases and promote health.', true, 1), ('B', 'Provide curative measures to the clients.', false, 2), ('C', 'Advocate rigorously the ministry of health strategies.', false, 3), ('D', 'Bridge the gap between the ministry of health and the local health care workers.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Gender is a ____________ variable.', null, 'Gender (male/ female) is a nominal (categorical) variable: categories with no order.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Public Health", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'M9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Continuous', false, 1), ('B', 'Quantitative', false, 2), ('C', 'Ordinal', false, 3), ('D', 'Nominal', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '"Impact of Social support during grieving on life and job satisfaction" . In this proposed study topic the independent variable is', null, 'The independent (exposure) variable is the one thought to affect the outcome: social support. Life and job satisfaction is the dependent variable.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Public Health", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'M10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Social support.', true, 1), ('B', 'Impact.', false, 2), ('C', 'Grieving.', false, 3), ('D', 'Life and job satisfaction.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The first contact with a pregnant woman and instituting antenatal care in Bhutan is followed by drawing up a table with each row representing one pregnant woman and each column representing variables such as identity, age, education level, etc. This method of arranging data is called', null, 'A line list is a table with one row per case/person and one column per variable.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Public Health", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'M11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M11' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Simple data collection.', false, 1), ('B', 'Line listing.', true, 2), ('C', 'Antenatal booking. APER III: SUBJECT SPECIALIZATION PAPER for PUBLIC HEALTH (Technical Category)', false, 3), ('D', 'Basic information of all pregnant women.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The importance of pharmacoepidemiology in public health sphere is to', null, 'Pharmacoepidemiology studies the use and effects (effectiveness and safety) of drugs in large populations.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Public Health", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'M12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M12' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Provide an autonomy to the treating physician.', false, 1), ('B', 'Predict and explain the interaction of drugs to patient’s health.', false, 2), ('C', 'Ensure steady drug supply chain.', false, 3), ('D', 'Study the effectiveness of drugs in a health setup.', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A total of 140 guests was invited to a birthday party. Following day 60 guests developed symptoms of food poisoning. An investigation by a health officer found that the source of infection was the Dal that was served to the guests. It was reported that out of 140 guests only 120 of them consumed dal. Specific attack rate would be then', null, 'Food-specific attack rate = ill among those who ate dal / all who ate dal = 60/120 = 50%.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Public Health", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'M14', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M14' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '50%', true, 1), ('B', '30%', false, 2), ('C', '40%', false, 3), ('D', '60%', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'An odds ratio (and the lower and upper bound of its 95%CI) of less than 1 suggests', null, 'An odds ratio below 1, with the whole 95% confidence interval below 1, means the exposure is associated with lower odds of the outcome: protective.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Public Health", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'M16', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M16' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The need to repeat the study.', false, 1), ('B', 'No effect.', false, 2), ('C', 'Protective effect.', true, 3), ('D', 'Harmful effect.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The following are essential environmental public health services EXCEPT', null, 'The essential environmental public health services are assessment and policy functions (assess, assure, link, mobilise); treating patients is clinical care, not one of them.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Public Health", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'M17', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M17' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Link.', false, 1), ('B', 'Assure.', false, 2), ('C', 'Mobilize.', false, 3), ('D', 'Treat. APER III: SUBJECT SPECIALIZATION PAPER for PUBLIC HEALTH (Technical Category)', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Late maternal death in community can be defined as death of women', null, 'WHO: a late maternal death is from direct or indirect obstetric causes more than 42 days but less than one year after the end of pregnancy.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Public Health", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'M21', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M21' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'From direct or indirect causes within 42 days of termination of pregnancy.', false, 1), ('B', 'While pregnant or within 24 hrs of termination of pregnancy.', false, 2), ('C', 'From indirect cause, more than one year but less than 24 months.', false, 3), ('D', 'From direct or indirect cause, more than 42 days but less than one year after termination of pregnancy.', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Reproductive-age mortality studies (RAMOS) requires all data sources EXCEPT', null, 'RAMOS combines vital registration, facility records and interviews with family members and informants; the sisterhood (siblings'' survival) method is a separate indirect survey method.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Public Health", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'M22', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M22' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Vital registration.', false, 1), ('B', 'Family members interviews.', false, 2), ('C', 'Interviewing a representative respondent about the survival of their siblings.', true, 3), ('D', 'Health facility records.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M22';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Identify viral Sexually transmitted infection (STIs)', null, 'Genital warts and cervical cancer are caused by human papillomavirus (HPV), a virus; gonorrhoea, syphilis and chancroid are bacterial.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Public Health", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'M25', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M25' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Genital warts and cervical cancer.', true, 1), ('B', 'Gonorrhea.', false, 2), ('C', 'Syphilis.', false, 3), ('D', 'Chancroid.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M25';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'If the formula Ro=β x c x D measure the rate of spread of STIs where β - Mean probability of transmission per exposure C- Mean rate of sexual partner change within the population D- mean duration of infectiousness of the newly infected person Then Ro <1 from the above equation would imply that the infection will', null, 'If R0 is below 1, each case infects fewer than one other person on average, so the infection dies out in time.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Public Health", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'M26', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M26' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Increase in population.', false, 1), ('B', 'Not require any rigorous screening and treatment.', false, 2), ('C', 'Eventually disappears from the population.', true, 3), ('D', 'Enhance the rate of spread of STIs.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M26';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In a community with high incidence of Malaria, surveillance is carried out to recognize person with disease and ensure that adequate treatment is given. To achieve this objective the data collection should be:', null, 'To find as many ill people as possible and treat them, case detection must be sensitive (few cases missed).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Public Health", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'M27', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M27' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Validated.', false, 1), ('B', 'With minimum bias.', false, 2), ('C', 'Sensitive.', true, 3), ('D', 'More Frequently.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M27';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is a statistical artifice that always predicts the absence of a relationship between the variable?', null, 'The null hypothesis states there is no relationship or difference between the variables.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Public Health", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'M29', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M29' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Power. APER III: SUBJECT SPECIALIZATION PAPER for PUBLIC HEALTH (Technical Category)', false, 1), ('B', 'Null hypothesis.', true, 2), ('C', 'Theory.', false, 3), ('D', 'Hypothesis.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M29';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'If the P value is <0.05 then one can state that there is', null, 'By convention, p < 0.05 means a less than 5% probability (5 in 100) that the observed result arose by chance, i.e. of a false-positive (type I) finding.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Public Health", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'M30', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M30' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'More than 5 chances in 100 that the result is a false positive.', false, 1), ('B', 'Less than 5 chances in 100 that the result is a false positive.', true, 2), ('C', 'More than 5 chances in 100 that the result is false negative. ----------------------------------------------------------------------------------------------------', false, 3), ('D', 'Less than 5 chances in 100 that the result is false negative.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M30';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 1. Alternative response: write True or False for each of the following statements.

a) When calculating the attack rate for measles, people who have been vaccinated against it are included in the denominator. (1 mark)', 'a) True. The attack rate is the number of new cases divided by the population at risk during the outbreak; vaccinated people are part of the population at risk (vaccine failure is possible), so they stay in the denominator.', null, '[{"point": "True: the attack rate is cases among the whole population at risk (the exposed, including vaccinated people who could still be affected); the denominator is everyone at risk", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Public Health", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ph2015-s1', 1, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'S1a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'S1a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S1a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 1. Alternative response: write True or False for each of the following statements.

b) Risk of contracting gonorrhoea, syphilis and HPV is higher among circumcised men than among uncircumcised ones. (1 mark)', 'b) False. Male circumcision is associated with a lower risk of HIV, HPV and genital herpes (and some other STIs), not a higher risk; the evidence for gonorrhoea and syphilis is weaker but there is no higher risk.', null, '[{"point": "False: circumcision is associated with lower, not higher, risk of HPV, herpes and some other STIs (and HIV)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Public Health", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ph2015-s1', 2, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'S1b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'S1b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S1b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 1. Alternative response: write True or False for each of the following statements.

c) In epidemiology, ratios are used as descriptive measures and as analytical tools. (1 mark)', 'c) True. Ratios such as the sex ratio describe a population, while risk ratio and odds ratio compare groups analytically.', null, '[{"point": "True: ratios (e.g. sex ratio, odds ratio, risk ratio) describe and also compare groups analytically", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Public Health", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ph2015-s1', 3, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'S1c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'S1c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S1c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 1. Alternative response: write True or False for each of the following statements.

d) Stratified random sampling increases the precision of the sample by guarding against the chance of under- or over-representation of certain groups in the population. (1 mark)', 'd) True. Stratified random sampling divides the population into groups (strata) and samples from each, so that no group is under- or over-represented, which increases precision.', null, '[{"point": "True: stratification ensures every subgroup (stratum) is represented, so estimates are more precise", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Public Health", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ph2015-s1', 4, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'S1d', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'S1d' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S1d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 1. Alternative response: write True or False for each of the following statements.

e) Analytical epidemiology is usually associated with statistical analysis using multiple logistic regression. (1 mark)', 'e) True. Analytical epidemiology tests hypotheses about associations and uses multivariable methods such as multiple logistic regression to adjust for confounders.', null, '[{"point": "True: analytical studies assess associations and adjust for confounders, often with multiple logistic regression", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Public Health", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ph2015-s1', 5, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'S1e', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'S1e' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S1e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 2. Match each environmental exposure with its adverse effect. Choose from the list of adverse effects (each letter may be used once; there are more effects than exposures).
Adverse effects: A. Neurological damage; B. Cancers; C. Scrotal cancer; D. Carcinogen; E. Learning disabilities; F. Vaginal cancer; G. Mental retardation; H. Phocomelia.

a) Thalidomide for morning sickness (1 mark)', 'a) H - Phocomelia: thalidomide taken in early pregnancy caused severe limb malformations in babies.', null, '[{"point": "H - Phocomelia (limb malformation after thalidomide in pregnancy)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Matching key (a-e) is the intended one; options A, C and G are distractors. Check lead: E vs G."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Public Health", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ph2015-s2', 1, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'S2a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'S2a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S2a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 2. Match each environmental exposure with its adverse effect. Choose from the list of adverse effects (each letter may be used once; there are more effects than exposures).
Adverse effects: A. Neurological damage; B. Cancers; C. Scrotal cancer; D. Carcinogen; E. Learning disabilities; F. Vaginal cancer; G. Mental retardation; H. Phocomelia.

b) Diethylstilbestrol (DES) to prevent miscarriage (1 mark)', 'b) F - Vaginal cancer: daughters of women who took DES in pregnancy developed clear-cell vaginal cancer.', null, '[{"point": "F - Vaginal cancer (clear-cell adenocarcinoma in daughters exposed in utero)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Matching key (a-e) is the intended one; options A, C and G are distractors. Check lead: E vs G."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Public Health", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ph2015-s2', 2, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'S2b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'S2b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S2b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 2. Match each environmental exposure with its adverse effect. Choose from the list of adverse effects (each letter may be used once; there are more effects than exposures).
Adverse effects: A. Neurological damage; B. Cancers; C. Scrotal cancer; D. Carcinogen; E. Learning disabilities; F. Vaginal cancer; G. Mental retardation; H. Phocomelia.

c) Radon gas: everyday living (1 mark)', 'c) B - Cancers: radon, a radioactive gas seeping from soil and rock into homes, causes lung cancer, especially with smoking.', null, '[{"point": "B - Cancers (radon is a lung-cancer risk)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Matching key (a-e) is the intended one; options A, C and G are distractors. Check lead: E vs G."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Public Health", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ph2015-s2', 3, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'S2c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'S2c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S2c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 2. Match each environmental exposure with its adverse effect. Choose from the list of adverse effects (each letter may be used once; there are more effects than exposures).
Adverse effects: A. Neurological damage; B. Cancers; C. Scrotal cancer; D. Carcinogen; E. Learning disabilities; F. Vaginal cancer; G. Mental retardation; H. Phocomelia.

d) Lead-based paint, plumbing, lead-tainted toys (1 mark)', 'd) E - Learning disabilities: lead damages the developing nervous system of children and lowers intelligence and learning.', null, '[{"point": "E - Learning disabilities (lead damages the developing brain)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Matching key (a-e) is the intended one; options A, C and G are distractors. Check lead: E vs G."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Public Health", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ph2015-s2', 4, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'S2d', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'S2d' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S2d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 2. Match each environmental exposure with its adverse effect. Choose from the list of adverse effects (each letter may be used once; there are more effects than exposures).
Adverse effects: A. Neurological damage; B. Cancers; C. Scrotal cancer; D. Carcinogen; E. Learning disabilities; F. Vaginal cancer; G. Mental retardation; H. Phocomelia.

e) Aflatoxins: fungal toxins found in foods (1 mark)', 'e) D - Carcinogen: aflatoxins from Aspergillus moulds on stored grain and nuts are carcinogens (liver cancer).
(Scrotal cancer was Percival Pott''s finding in chimney sweeps (soot); neurological damage and mental retardation are not the best match for any exposure here.)', null, '[{"point": "D - Carcinogen (aflatoxin causes liver cancer)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Matching key (a-e) is the intended one; options A, C and G are distractors. Check lead: E vs G."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Public Health", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ph2015-s2', 5, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'S2e', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'S2e' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S2e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 3. Column A lists measures used in public health and epidemiology; the figure shows the formulas (Column B, A to H). Match each measure with its formula.
Formulas: A. mortality (frequency of a given disease) / population size at midpoint of the time period x 100,000; B. number of persons ill during a time period / average population; C. number of persons ill at a time point / total number in the group; D. deaths among those aged 5-14 years / persons aged 5-14 years (during the time period) x 100,000; E. number of live births within a given period / population size at the middle of the period x 1,000; F. deaths assigned to causes related to childbirth / number of live births x 100,000 live births (during a year); G. live births within a year / number of women aged 15-44 years at the midpoint of the year x 1,000 women aged 15-44; H. number of deaths in a given year / reference population (at the midpoint of the year) x 100,000.

a) Crude death rate (1 mark)', 'a) Crude death rate = H: total deaths in a given year divided by the midyear population, times a constant (here 100,000 as printed; usually 1,000).', null, '[{"point": "H - deaths in a year / midyear population x 100,000", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Formulas are as printed in the paper''s figure (the printed ''Nuber'' and ''poultaion'' are corrected in the text list). H is printed per 100,000 although crude death rates are usually per 1,000."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Public Health", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ph2015-s3', 1, null, null, (select id from public.specialisations where code = 'public-health'), '/papers/me/tech3-publichealth-2015-formulas.png')
  returning id
)
insert into me_q select 'S3a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'S3a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S3a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 3. Column A lists measures used in public health and epidemiology; the figure shows the formulas (Column B, A to H). Match each measure with its formula.
Formulas: A. mortality (frequency of a given disease) / population size at midpoint of the time period x 100,000; B. number of persons ill during a time period / average population; C. number of persons ill at a time point / total number in the group; D. deaths among those aged 5-14 years / persons aged 5-14 years (during the time period) x 100,000; E. number of live births within a given period / population size at the middle of the period x 1,000; F. deaths assigned to causes related to childbirth / number of live births x 100,000 live births (during a year); G. live births within a year / number of women aged 15-44 years at the midpoint of the year x 1,000 women aged 15-44; H. number of deaths in a given year / reference population (at the midpoint of the year) x 100,000.

b) Crude birth rate (1 mark)', 'b) Crude birth rate = E: live births in the period divided by the midperiod population, times 1,000.', null, '[{"point": "E - live births in the period / midperiod population x 1,000", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Formulas are as printed in the paper''s figure (the printed ''Nuber'' and ''poultaion'' are corrected in the text list). H is printed per 100,000 although crude death rates are usually per 1,000."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Public Health", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ph2015-s3', 2, null, null, (select id from public.specialisations where code = 'public-health'), '/papers/me/tech3-publichealth-2015-formulas.png')
  returning id
)
insert into me_q select 'S3b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'S3b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S3b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 3. Column A lists measures used in public health and epidemiology; the figure shows the formulas (Column B, A to H). Match each measure with its formula.
Formulas: A. mortality (frequency of a given disease) / population size at midpoint of the time period x 100,000; B. number of persons ill during a time period / average population; C. number of persons ill at a time point / total number in the group; D. deaths among those aged 5-14 years / persons aged 5-14 years (during the time period) x 100,000; E. number of live births within a given period / population size at the middle of the period x 1,000; F. deaths assigned to causes related to childbirth / number of live births x 100,000 live births (during a year); G. live births within a year / number of women aged 15-44 years at the midpoint of the year x 1,000 women aged 15-44; H. number of deaths in a given year / reference population (at the midpoint of the year) x 100,000.

c) General fertility rate (1 mark)', 'c) General fertility rate = G: live births in a year divided by the number of women aged 15-44, times 1,000.', null, '[{"point": "G - live births in a year / women aged 15-44 x 1,000", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Formulas are as printed in the paper''s figure (the printed ''Nuber'' and ''poultaion'' are corrected in the text list). H is printed per 100,000 although crude death rates are usually per 1,000."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Public Health", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ph2015-s3', 3, null, null, (select id from public.specialisations where code = 'public-health'), '/papers/me/tech3-publichealth-2015-formulas.png')
  returning id
)
insert into me_q select 'S3c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'S3c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S3c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 3. Column A lists measures used in public health and epidemiology; the figure shows the formulas (Column B, A to H). Match each measure with its formula.
Formulas: A. mortality (frequency of a given disease) / population size at midpoint of the time period x 100,000; B. number of persons ill during a time period / average population; C. number of persons ill at a time point / total number in the group; D. deaths among those aged 5-14 years / persons aged 5-14 years (during the time period) x 100,000; E. number of live births within a given period / population size at the middle of the period x 1,000; F. deaths assigned to causes related to childbirth / number of live births x 100,000 live births (during a year); G. live births within a year / number of women aged 15-44 years at the midpoint of the year x 1,000 women aged 15-44; H. number of deaths in a given year / reference population (at the midpoint of the year) x 100,000.

d) Age-specific rate (1 mark)', 'd) Age-specific rate = D: deaths (or cases) in one age group divided by the population of that age group, e.g. deaths at 5-14 years per 100,000 persons aged 5-14.', null, '[{"point": "D - deaths among those aged 5-14 / persons aged 5-14 x 100,000", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Formulas are as printed in the paper''s figure (the printed ''Nuber'' and ''poultaion'' are corrected in the text list). H is printed per 100,000 although crude death rates are usually per 1,000."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Public Health", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ph2015-s3', 4, null, null, (select id from public.specialisations where code = 'public-health'), '/papers/me/tech3-publichealth-2015-formulas.png')
  returning id
)
insert into me_q select 'S3d', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'S3d' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S3d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 3. Column A lists measures used in public health and epidemiology; the figure shows the formulas (Column B, A to H). Match each measure with its formula.
Formulas: A. mortality (frequency of a given disease) / population size at midpoint of the time period x 100,000; B. number of persons ill during a time period / average population; C. number of persons ill at a time point / total number in the group; D. deaths among those aged 5-14 years / persons aged 5-14 years (during the time period) x 100,000; E. number of live births within a given period / population size at the middle of the period x 1,000; F. deaths assigned to causes related to childbirth / number of live births x 100,000 live births (during a year); G. live births within a year / number of women aged 15-44 years at the midpoint of the year x 1,000 women aged 15-44; H. number of deaths in a given year / reference population (at the midpoint of the year) x 100,000.

e) Period prevalence (1 mark)', 'e) Period prevalence = B: all persons ill (old and new cases) during a time period divided by the average population; point prevalence is C. (A is a cause-specific mortality rate and F is the maternal mortality ratio.)', null, '[{"point": "B - persons ill during a time period / average population", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Formulas are as printed in the paper''s figure (the printed ''Nuber'' and ''poultaion'' are corrected in the text list). H is printed per 100,000 although crude death rates are usually per 1,000."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Public Health", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ph2015-s3', 5, null, null, (select id from public.specialisations where code = 'public-health'), '/papers/me/tech3-publichealth-2015-formulas.png')
  returning id
)
insert into me_q select 'S3e', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'S3e' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S3e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 4. Answer the following questions. Figure 2 shows disease X observed over time; A and B are two points in time, and each line is one case (arrow down = first contact with the disease, + = died, arrow up = survived).

a) Define public health as defined by Charles Edward Amory Winslow. (1 mark)', 'a) Winslow (1920) defined public health as the science and art of preventing disease, prolonging life and promoting physical health and efficiency through organised community efforts for the sanitation of the environment, the control of community infections, the education of individuals in personal hygiene, the organisation of medical and nursing services for early diagnosis and preventive treatment of disease, and the development of the social machinery to ensure everyone a standard of living adequate for the maintenance of health.', null, '[{"point": "Winslow (1920): the science and art of preventing disease, prolonging life and promoting health and efficiency through organised community effort (sanitation, control of infections, health education, services for diagnosis and treatment, social machinery for a standard of living adequate for health)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Figure 2 read from the printed picture: cases 1-2 start before A, cases 3-5 start between A and B; all five are still ill at B. Populations are not given, so answers are counts."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Public Health", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ph2015-s4', 1, null, null, (select id from public.specialisations where code = 'public-health'), '/papers/me/tech3-publichealth-2015-figure2.png')
  returning id
)
insert into me_q select 'S4a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'S4a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S4a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 4. Answer the following questions. Figure 2 shows disease X observed over time; A and B are two points in time, and each line is one case (arrow down = first contact with the disease, + = died, arrow up = survived).

b) A major cause of cervical cancer is infection with human papillomavirus (HPV), a sexually transmitted infection. Mention at least one prevention effort at each of the three levels of prevention. (2 marks)', 'b) Primary prevention: HPV vaccination of girls (before sexual activity), health education, promoting condom use. Secondary prevention: screening of women (visual inspection with acetic acid, Pap smear, HPV DNA test) and treatment of pre-cancerous lesions. Tertiary prevention: treatment of invasive cervical cancer (surgery, radiotherapy, chemotherapy), palliative care and rehabilitation.', null, '[{"point": "Primary: HPV vaccination of girls, health education, condoms, delaying sexual debut; secondary: cervical screening (VIA/ Pap smear/ HPV test) and early treatment of pre-cancer; tertiary: treatment of invasive cancer (surgery, radiotherapy, chemotherapy), palliative care and rehabilitation (one example per level: 2 marks)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Figure 2 read from the printed picture: cases 1-2 start before A, cases 3-5 start between A and B; all five are still ill at B. Populations are not given, so answers are counts."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Public Health", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ph2015-s4', 2, null, null, (select id from public.specialisations where code = 'public-health'), '/papers/me/tech3-publichealth-2015-figure2.png')
  returning id
)
insert into me_q select 'S4b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'S4b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S4b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S4b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S4b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 4. Answer the following questions. Figure 2 shows disease X observed over time; A and B are two points in time, and each line is one case (arrow down = first contact with the disease, + = died, arrow up = survived).

c) What is the prevalence of disease X at point of time A and at B? (1 mark)', 'c) Prevalence counts all existing cases (old and new) at a point in time. At A, cases 1 and 2 are ill, so 2 cases (prevalence = 2 / population at risk). At B, all five cases are ill, so 5 cases (5 / population at risk).', null, '[{"point": "Point prevalence at A = 2 cases (cases 1 and 2 are ill at A); at B = 5 cases (all five are ill at B); the denominator (population at risk) is not given", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Figure 2 read from the printed picture: cases 1-2 start before A, cases 3-5 start between A and B; all five are still ill at B. Populations are not given, so answers are counts."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Public Health", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ph2015-s4', 3, null, null, (select id from public.specialisations where code = 'public-health'), '/papers/me/tech3-publichealth-2015-figure2.png')
  returning id
)
insert into me_q select 'S4c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'S4c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S4c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 4. Answer the following questions. Figure 2 shows disease X observed over time; A and B are two points in time, and each line is one case (arrow down = first contact with the disease, + = died, arrow up = survived).

d) What is the incidence of disease X over the time period between A and B? (1 mark)', 'd) Incidence counts only new cases in a period. Between A and B, cases 3, 4 and 5 begin their illness, so the incidence is 3 new cases (3 / population at risk during the period); cases 1 and 2 began before A.', null, '[{"point": "Incidence between A and B = 3 new cases (cases 3, 4 and 5 first fall ill after A and before B); cases 1 and 2 are existing cases", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Figure 2 read from the printed picture: cases 1-2 start before A, cases 3-5 start between A and B; all five are still ill at B. Populations are not given, so answers are counts."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Public Health", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ph2015-s4', 4, null, null, (select id from public.specialisations where code = 'public-health'), '/papers/me/tech3-publichealth-2015-figure2.png')
  returning id
)
insert into me_q select 'S4d', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'S4d' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S4d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1: Outbreak of diarrhoea in Tokari village, Mongar
Tashi Phuntsho reported the following case in Kuensel, the national daily newspaper of Bhutan, on 23 July 2015.
"... The first case was reported in a three-year-old boy on June 14. After seeing similar cases over the days, Tsamang basic health unit''s health assistant reported the outbreak to the dzongkhag health officer and Mongar regional referral hospital on June 17. ..."
During this outbreak of diarrhoea, 21 residents of Tokari village in Tsamang, Mongar, reported being sick on June 14, of whom 12 were children. People reported being sick to the BHU the day after the village''s kharphu festival. By 22 July 2015 the outbreak appeared to have subsided. Hypothetical consideration: 250 people attended the village festival, of whom 50 were children (below 18 years). Two deaths were reported among the cases referred to Mongar hospital.

1. What is diarrhoea? What do you understand by an infectious disease? (2 marks)', 'Diarrhoea is the passage of three or more loose or watery stools in 24 hours (or more often than normal for the person). It can be acute, persistent or chronic, and the main danger is dehydration. An infectious disease is an illness caused by a specific infectious agent (bacterium, virus, parasite or fungus) or its toxins, which enters the host, multiplies and causes disease; communicable infectious diseases can be passed from an infected person, animal or reservoir to a susceptible host, directly or indirectly.', null, '[{"point": "Diarrhoea: passage of three or more loose or watery stools in 24 hours (WHO); acute (< 14 days), persistent, chronic; risk of dehydration", "marks": 1}, {"point": "Infectious disease: illness caused by a pathogen (bacteria, virus, parasite, fungus) or its toxin that enters and multiplies in a host; may be communicable (spreads person to person or through the environment)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Public Health", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ph2015-case1', 1, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1: Outbreak of diarrhoea in Tokari village, Mongar
Tashi Phuntsho reported the following case in Kuensel, the national daily newspaper of Bhutan, on 23 July 2015.
"... The first case was reported in a three-year-old boy on June 14. After seeing similar cases over the days, Tsamang basic health unit''s health assistant reported the outbreak to the dzongkhag health officer and Mongar regional referral hospital on June 17. ..."
During this outbreak of diarrhoea, 21 residents of Tokari village in Tsamang, Mongar, reported being sick on June 14, of whom 12 were children. People reported being sick to the BHU the day after the village''s kharphu festival. By 22 July 2015 the outbreak appeared to have subsided. Hypothetical consideration: 250 people attended the village festival, of whom 50 were children (below 18 years). Two deaths were reported among the cases referred to Mongar hospital.

2. What are the common causes of diarrhoeal disease? (3 marks)', 'Infectious causes (the commonest): viruses such as rotavirus and norovirus; bacteria such as Escherichia coli, Salmonella, Shigella, Campylobacter and Vibrio cholerae; and parasites such as Giardia, Entamoeba histolytica and Cryptosporidium. Contributing factors: unsafe drinking water, poor sanitation and hygiene, contaminated food, lack of hand washing, malnutrition, absence of breastfeeding and measles. Non-infectious causes: food intolerance and allergy, some drugs (antibiotics, laxatives), toxins and chronic bowel disease.', null, '[{"point": "Infectious: viruses (rotavirus, norovirus), bacteria (E. coli, Salmonella, Shigella, Vibrio cholerae, Campylobacter), parasites (Giardia, Entamoeba, Cryptosporidium)", "marks": 1.5}, {"point": "Environmental/ behavioural: unsafe water, poor sanitation and hygiene, contaminated food, no hand washing, malnutrition, not breastfeeding", "marks": 1}, {"point": "Non-infectious: food intolerance, drugs (antibiotics), toxins, bowel disease", "marks": 0.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Public Health", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ph2015-case1', 2, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1: Outbreak of diarrhoea in Tokari village, Mongar
Tashi Phuntsho reported the following case in Kuensel, the national daily newspaper of Bhutan, on 23 July 2015.
"... The first case was reported in a three-year-old boy on June 14. After seeing similar cases over the days, Tsamang basic health unit''s health assistant reported the outbreak to the dzongkhag health officer and Mongar regional referral hospital on June 17. ..."
During this outbreak of diarrhoea, 21 residents of Tokari village in Tsamang, Mongar, reported being sick on June 14, of whom 12 were children. People reported being sick to the BHU the day after the village''s kharphu festival. By 22 July 2015 the outbreak appeared to have subsided. Hypothetical consideration: 250 people attended the village festival, of whom 50 were children (below 18 years). Two deaths were reported among the cases referred to Mongar hospital.

3. What could be the sources of infection in the above case study? Mention two. (1 marks)', '(1) Contaminated drinking water of the village (the later laboratory result confirmed this); (2) food prepared and served at the festival, contaminated by an infected food handler or by unsafe water or poor hygiene. Other possibilities: an infected person (carrier) and flies.', null, '[{"point": "Any two: contaminated drinking water; food at the kharphu festival (contaminated/ poorly handled); an infected person or food handler; flies/ poor sanitation", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Public Health", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ph2015-case1', 3, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'C1Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C1Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'C1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1: Outbreak of diarrhoea in Tokari village, Mongar
Tashi Phuntsho reported the following case in Kuensel, the national daily newspaper of Bhutan, on 23 July 2015.
"... The first case was reported in a three-year-old boy on June 14. After seeing similar cases over the days, Tsamang basic health unit''s health assistant reported the outbreak to the dzongkhag health officer and Mongar regional referral hospital on June 17. ..."
During this outbreak of diarrhoea, 21 residents of Tokari village in Tsamang, Mongar, reported being sick on June 14, of whom 12 were children. People reported being sick to the BHU the day after the village''s kharphu festival. By 22 July 2015 the outbreak appeared to have subsided. Hypothetical consideration: 250 people attended the village festival, of whom 50 were children (below 18 years). Two deaths were reported among the cases referred to Mongar hospital.

4. When is an outbreak of disease declared and why? (2 marks)', 'An outbreak is declared when the number of cases of a disease in a place and time is clearly higher than expected (above the usual or threshold level), or when even one case of a disease that is normally absent or very serious (cholera, measles, plague) occurs, or a cluster of related cases appears. It is declared to start an investigation and control measures quickly, alert higher authorities and the community, mobilise resources and prevent further spread and deaths.', null, '[{"point": "When the number of cases is clearly more than the expected (usual) number for that place and time, or a single case of a rare/ serious disease (e.g. cholera, measles) or a cluster linked by time and place", "marks": 1}, {"point": "Why: to trigger investigation and control action, inform authorities and the public, mobilise resources and prevent spread", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Public Health", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ph2015-case1', 4, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'C1Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C1Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C1Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1: Outbreak of diarrhoea in Tokari village, Mongar
Tashi Phuntsho reported the following case in Kuensel, the national daily newspaper of Bhutan, on 23 July 2015.
"... The first case was reported in a three-year-old boy on June 14. After seeing similar cases over the days, Tsamang basic health unit''s health assistant reported the outbreak to the dzongkhag health officer and Mongar regional referral hospital on June 17. ..."
During this outbreak of diarrhoea, 21 residents of Tokari village in Tsamang, Mongar, reported being sick on June 14, of whom 12 were children. People reported being sick to the BHU the day after the village''s kharphu festival. By 22 July 2015 the outbreak appeared to have subsided. Hypothetical consideration: 250 people attended the village festival, of whom 50 were children (below 18 years). Two deaths were reported among the cases referred to Mongar hospital.

5. In general, explain the mechanism by which an infectious agent is spread from a source or reservoir to a person, with an example of an epidemiologically significant infectious disease. (12 marks)', 'An infection spreads along the chain of infection: infectious agent -> reservoir (human, animal or environment) -> portal of exit (stool, respiratory secretions, blood) -> mode of transmission -> portal of entry (mouth, respiratory tract, skin, mucosa) -> susceptible host.
Modes of transmission:
1. Direct transmission - immediate transfer from the source to the host: direct contact (touching, kissing, sexual contact: STIs, scabies), droplet spread over a short distance (influenza, meningococcal infection, close-contact TB), transplacental or breastfeeding transmission (HIV, rubella, syphilis), and animal bites (rabies).
2. Indirect transmission - through an intermediate: (i) vehicle-borne through contaminated water, food, milk, blood, instruments or fomites (cholera, typhoid, hepatitis A and the diarrhoeal diseases by the faecal-oral route); (ii) airborne by droplet nuclei or dust (measles, tuberculosis); (iii) vector-borne by arthropods - mechanical (house flies carrying Shigella) or biological, where the agent multiplies or develops in the vector (malaria and dengue by mosquitoes); (iv) parenteral through injections and transfusion (hepatitis B, HIV).
Example: cholera - Vibrio cholerae in the stool of a case (reservoir) leaves through the faeces, contaminates water or food (vehicle), is swallowed (portal of entry) and infects a susceptible person; hand washing, safe water and sanitation break the chain. Control is aimed at the weakest link: the reservoir (treatment, isolation), transmission (sanitation, vector control) or the host (vaccination, nutrition).', null, '[{"point": "Chain of infection: agent, reservoir, portal of exit, mode of transmission, portal of entry, susceptible host (1 mark each, brief)", "marks": 3}, {"point": "Direct transmission: person to person contact (touching, kissing, sexual), droplet spread (influenza, TB with close contact), transplacental, bite: examples", "marks": 3}, {"point": "Indirect transmission: vehicle-borne (water, food, fomites - cholera, typhoid, hepatitis A), airborne (measles, TB), vector-borne (mosquito - malaria, dengue; mechanical/ biological), parenteral: examples", "marks": 4}, {"point": "Application to the case: faecal-oral transmission through water/ food; control at each link", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 12,
    1296, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Public Health", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ph2015-case1', 5, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'C1Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C1Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 7.0, 1 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 3.0, 2 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C1Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1: Outbreak of diarrhoea in Tokari village, Mongar
Tashi Phuntsho reported the following case in Kuensel, the national daily newspaper of Bhutan, on 23 July 2015.
"... The first case was reported in a three-year-old boy on June 14. After seeing similar cases over the days, Tsamang basic health unit''s health assistant reported the outbreak to the dzongkhag health officer and Mongar regional referral hospital on June 17. ..."
During this outbreak of diarrhoea, 21 residents of Tokari village in Tsamang, Mongar, reported being sick on June 14, of whom 12 were children. People reported being sick to the BHU the day after the village''s kharphu festival. By 22 July 2015 the outbreak appeared to have subsided. Hypothetical consideration: 250 people attended the village festival, of whom 50 were children (below 18 years). Two deaths were reported among the cases referred to Mongar hospital.

6. What is inapparent infection? Give at least two examples. Explain its epidemiological importance. (3 marks)', 'An inapparent (subclinical) infection is one where the agent infects the host and multiplies, but no recognisable signs or symptoms develop; it is found only by laboratory tests (e.g. a rise in antibody) or skin tests. Examples: most poliovirus infections (more than 90%), hepatitis A in young children, latent tuberculosis, and many cholera or meningococcal infections. Importance: (1) infected people feel well and unknowingly spread the infection (carriers), so they are important sources that are hard to control; (2) they hide the true size of the problem (the iceberg of disease, so surveillance of clinical cases underestimates it); (3) they can produce immunity and contribute to herd immunity; (4) they need serological surveys or screening to be detected.', null, '[{"point": "Definition: infection with no recognisable clinical signs (subclinical); detected only by laboratory tests (antibody rise) or skin tests", "marks": 1}, {"point": "Examples: polio (most infections), hepatitis A in children, latent TB, hepatitis B, HIV early stage, cholera, typhoid carriers", "marks": 0.5}, {"point": "Importance: hidden source and carriers spread infection; underestimate of true burden (iceberg); immunity/ herd immunity; hard to control and detect; screening needed", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Public Health", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ph2015-case1', 6, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'C1Q6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C1Q6' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'C1Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C1Q6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1: Outbreak of diarrhoea in Tokari village, Mongar
Tashi Phuntsho reported the following case in Kuensel, the national daily newspaper of Bhutan, on 23 July 2015.
"... The first case was reported in a three-year-old boy on June 14. After seeing similar cases over the days, Tsamang basic health unit''s health assistant reported the outbreak to the dzongkhag health officer and Mongar regional referral hospital on June 17. ..."
During this outbreak of diarrhoea, 21 residents of Tokari village in Tsamang, Mongar, reported being sick on June 14, of whom 12 were children. People reported being sick to the BHU the day after the village''s kharphu festival. By 22 July 2015 the outbreak appeared to have subsided. Hypothetical consideration: 250 people attended the village festival, of whom 50 were children (below 18 years). Two deaths were reported among the cases referred to Mongar hospital.

7. Discuss host response to infectious disease agents. (5 marks)', 'The host responds in two ways. Innate (non-specific) defences act at once: intact skin and mucous membranes, cilia, gastric acid, normal flora, inflammation, fever, phagocytes, complement and interferons. Adaptive (specific) immunity takes days and has memory: humoral immunity (B cells and antibodies) and cell-mediated immunity (T cells); it can be active (after infection or vaccination) or passive (maternal antibodies, immunoglobulins). The outcome depends on the dose and virulence of the agent and on host factors (age, nutrition, immune status, genetics, co-infection): it may be no infection, an inapparent infection, clinical disease from mild to severe, recovery with immunity, a carrier state, latent infection (e.g. TB), chronic disease or death.', null, '[{"point": "First line: innate defences - skin, mucous membranes, cilia, gastric acid, normal flora, inflammation, phagocytes, fever, complement, interferon", "marks": 1.5}, {"point": "Adaptive immunity: humoral (B cells, antibodies) and cell-mediated (T cells); memory; active (natural/ vaccine) and passive (maternal antibody, immunoglobulin) immunity", "marks": 1.5}, {"point": "Outcomes: no infection, inapparent infection, clinical disease (mild to severe), carrier state, latency, death; depends on dose, virulence, host factors (age, nutrition, immune status, genetics)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Public Health", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ph2015-case1', 7, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'C1Q7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C1Q7' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C1Q7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1: Outbreak of diarrhoea in Tokari village, Mongar
Tashi Phuntsho reported the following case in Kuensel, the national daily newspaper of Bhutan, on 23 July 2015.
"... The first case was reported in a three-year-old boy on June 14. After seeing similar cases over the days, Tsamang basic health unit''s health assistant reported the outbreak to the dzongkhag health officer and Mongar regional referral hospital on June 17. ..."
During this outbreak of diarrhoea, 21 residents of Tokari village in Tsamang, Mongar, reported being sick on June 14, of whom 12 were children. People reported being sick to the BHU the day after the village''s kharphu festival. By 22 July 2015 the outbreak appeared to have subsided. Hypothetical consideration: 250 people attended the village festival, of whom 50 were children (below 18 years). Two deaths were reported among the cases referred to Mongar hospital.

8. Calculate the attack rate and determine the severity of the outbreak from the case presented. (2 marks)', 'Attack rate = number of new cases / population at risk x 100 = 21 / 250 x 100 = 8.4%. By age: children 12 / 50 = 24%; adults 9 / 200 = 4.5%, so children are far more affected. Severity: the overall attack rate is moderate, but two deaths among 21 cases (case fatality 9.5%) and the high attack rate in children show that it is a serious outbreak for a diarrhoeal disease, which normally has a very low fatality, so it needs urgent investigation and control.', null, '[{"point": "Attack rate = 21 / 250 x 100 = 8.4% (children 12/50 = 24%; adults 9/200 = 4.5%)", "marks": 1}, {"point": "Severity: attack rate is modest overall but high in children; 2 deaths (CFR 9.5%) make it a severe outbreak for diarrhoea", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Public Health", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ph2015-case1', 8, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'C1Q8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C1Q8' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'C1Q8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'C1Q8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C1Q8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1: Outbreak of diarrhoea in Tokari village, Mongar
Tashi Phuntsho reported the following case in Kuensel, the national daily newspaper of Bhutan, on 23 July 2015.
"... The first case was reported in a three-year-old boy on June 14. After seeing similar cases over the days, Tsamang basic health unit''s health assistant reported the outbreak to the dzongkhag health officer and Mongar regional referral hospital on June 17. ..."
During this outbreak of diarrhoea, 21 residents of Tokari village in Tsamang, Mongar, reported being sick on June 14, of whom 12 were children. People reported being sick to the BHU the day after the village''s kharphu festival. By 22 July 2015 the outbreak appeared to have subsided. Hypothetical consideration: 250 people attended the village festival, of whom 50 were children (below 18 years). Two deaths were reported among the cases referred to Mongar hospital.

9. Define and calculate the case fatality rate (CFR) per 100. (2 marks)', 'The case fatality rate is the proportion of people diagnosed with a disease who die of it, within a stated time: CFR = (number of deaths from the disease / number of cases of the disease) x 100. Here CFR = 2 / 21 x 100 = 9.5 per 100 cases.', null, '[{"point": "CFR = deaths from a disease among diagnosed cases / total number of cases x 100 (the proportion of cases that die)", "marks": 1}, {"point": "CFR = 2 / 21 x 100 = 9.5%", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Public Health", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ph2015-case1', 9, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'C1Q9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C1Q9' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'C1Q9';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'C1Q9';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C1Q9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1: Outbreak of diarrhoea in Tokari village, Mongar
Tashi Phuntsho reported the following case in Kuensel, the national daily newspaper of Bhutan, on 23 July 2015.
"... The first case was reported in a three-year-old boy on June 14. After seeing similar cases over the days, Tsamang basic health unit''s health assistant reported the outbreak to the dzongkhag health officer and Mongar regional referral hospital on June 17. ..."
During this outbreak of diarrhoea, 21 residents of Tokari village in Tsamang, Mongar, reported being sick on June 14, of whom 12 were children. People reported being sick to the BHU the day after the village''s kharphu festival. By 22 July 2015 the outbreak appeared to have subsided. Hypothetical consideration: 250 people attended the village festival, of whom 50 were children (below 18 years). Two deaths were reported among the cases referred to Mongar hospital.

10. To investigate this outbreak, what steps should be followed? Prioritise and explain your actions briefly as a public health worker. (13 marks)', 'Steps (CDC) in order of priority, acting on control early in parallel:
1. Prepare and organise a team (health assistant, health officer, laboratory, sanitarian), with supplies (ORS, zinc, sample kits) and the authority to act.
2. Verify the diagnosis and confirm the outbreak: examine cases, collect stool (and water) samples for laboratory confirmation, compare the number of cases with the usual number for the village.
3. Start treatment and immediate control for the ill (ORS, zinc, referral of severe cases) and emergency measures (safe water by boiling or chlorination, hand washing, stop common food or water source) without waiting for the investigation to finish.
4. Define a case and find cases actively (house-to-house search); make a line list with name, age, sex, address, onset date, symptoms and exposures.
5. Describe the outbreak by time (epidemic curve from dates of onset), place (spot map of cases, water sources) and person (attack rates by age and sex).
6. Develop hypotheses (drinking water, festival food) from the description and test them by comparing attack rates among those exposed and not exposed or by a case-control study; environmental inspection of the water source, kitchen and toilets, and laboratory tests of water samples.
7. Implement and refine control measures: chlorination or repair of the water supply, sanitation and hygiene promotion, food-handler control, health education, treatment of cases.
8. Communicate findings to the dzongkhag health officer, hospital, MoH, the local government and the community, and write a report with recommendations.
9. Continue surveillance until the outbreak is over (two incubation periods without new cases) and follow up prevention.', null, '[{"point": "Prepare, verify the diagnosis and confirm the outbreak (compare with expected cases; lab confirmation, stool/ water samples)", "marks": 3}, {"point": "Define a case, find cases and make a line list; describe by time (epidemic curve), place (map) and person (age, sex, food/ water)", "marks": 3}, {"point": "Develop hypotheses (water, festival food), test them (attack rates by food/ water source, case-control study), environmental and laboratory studies", "marks": 3}, {"point": "Implement control measures early (treat cases, ORS, safe water, chlorination, hygiene, food handlers) and prevent further spread", "marks": 2}, {"point": "Communicate (report to dzongkhag/ MoH, community) and write a report; follow-up surveillance", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 13,
    1404, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Public Health", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ph2015-case1', 10, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'C1Q10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C1Q10' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 8.0, 1 from me_q where key = 'C1Q10';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 3.0, 2 from me_q where key = 'C1Q10';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C1Q10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1: Outbreak of diarrhoea in Tokari village, Mongar
Tashi Phuntsho reported the following case in Kuensel, the national daily newspaper of Bhutan, on 23 July 2015.
"... The first case was reported in a three-year-old boy on June 14. After seeing similar cases over the days, Tsamang basic health unit''s health assistant reported the outbreak to the dzongkhag health officer and Mongar regional referral hospital on June 17. ..."
During this outbreak of diarrhoea, 21 residents of Tokari village in Tsamang, Mongar, reported being sick on June 14, of whom 12 were children. People reported being sick to the BHU the day after the village''s kharphu festival. By 22 July 2015 the outbreak appeared to have subsided. Hypothetical consideration: 250 people attended the village festival, of whom 50 were children (below 18 years). Two deaths were reported among the cases referred to Mongar hospital.

11. ''Laboratory tests yesterday confirmed that the contaminated village drinking water had caused diarrhoea in 21 residents of Tokari village in Tsamang, Mongar on June 14.'' What strategy would you suggest to address this issue? Give the rationale. (5 marks)', 'Strategy: (1) immediately stop the use of the contaminated source and supply safe water (boiling, chlorine tablets or bleaching powder, water from a safe source) and treat cases with ORS and zinc; (2) disinfect (shock-chlorinate) the water tank and pipes, repair damaged or leaking pipes, fence and protect the source from animals and latrines, and test the water for chlorine residual and bacteria regularly; (3) improve sanitation - toilets built away from the source - and form a village water and sanitation committee trained to maintain the supply (a water safety plan); (4) health education on boiling or chlorinating water, safe storage, hand washing with soap and food hygiene, using local leaders, schools and the BHU. Rationale: the outbreak is waterborne, spread by the faecal-oral route, so the most effective and lasting way to stop it and prevent a repeat is to break the chain at the water link; safe water protects the whole community at lower cost than treating repeated outbreaks.', null, '[{"point": "Immediate: stop use of the contaminated source, boil/ chlorinate/ provide safe water, treat cases", "marks": 1.5}, {"point": "Long term: protect and maintain the water source and pipes, regular chlorination and water quality testing, water safety plan, community water committee, sanitation (toilets) away from source", "marks": 2}, {"point": "Education and rationale: hand washing, safe water storage, health education; the faecal-oral route is broken at the water link; prevention is cheaper than treatment and protects all", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Public Health", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ph2015-case1', 11, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'C1Q11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C1Q11' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C1Q11';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q11';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2: Intrauterine device (IUD) and pelvic inflammatory disease (PID)
A total of 3,050 women in the age group 18-44 years were studied for the association between the intrauterine device (IUD) and pelvic inflammatory disease (PID). The table gives the data.

                  PID: Yes   PID: No   Total
Exposed (IUD)       841        518      1,359
Non-exposed         724        967      1,691
Total             1,565      1,485      3,050

1. What kind of epidemiological study is it? (2 marks)', 'The questions treat it as a case-control study: it is an analytical, observational and retrospective study that starts from the outcome - 1,565 women with PID (cases) and 1,485 without (controls) - and looks back at past exposure to an IUD, estimated by the odds ratio. (The passage says the women were ''observed''; if the 1,359 IUD users and 1,691 non-users had been followed forward, it would be a cohort study and the relative risk would be used.)', null, '[{"point": "Case-control study (analytical, observational, retrospective): women with PID (cases) compared with women without PID (controls) for past IUD use", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Public Health", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ph2015-case2', 1, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2: Intrauterine device (IUD) and pelvic inflammatory disease (PID)
A total of 3,050 women in the age group 18-44 years were studied for the association between the intrauterine device (IUD) and pelvic inflammatory disease (PID). The table gives the data.

                  PID: Yes   PID: No   Total
Exposed (IUD)       841        518      1,359
Non-exposed         724        967      1,691
Total             1,565      1,485      3,050

2. Who are the cases? Mention the source to select the cases. (3 marks)', 'The cases are the women aged 18-44 years who have pelvic inflammatory disease (1,565 in the table), diagnosed by agreed clinical criteria (and laparoscopy or laboratory tests where available). They can be selected from hospital and health centre records, gynaecology and family-planning clinics, disease registers or by community surveys.', null, '[{"point": "Cases: women aged 18-44 years with pelvic inflammatory disease (PID), confirmed by clinical criteria/ laparoscopy/ lab (n = 1,565)", "marks": 1.5}, {"point": "Sources: hospital/ clinic records, gynaecology outpatient clinics, disease registers, community surveys", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Public Health", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ph2015-case2', 2, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2: Intrauterine device (IUD) and pelvic inflammatory disease (PID)
A total of 3,050 women in the age group 18-44 years were studied for the association between the intrauterine device (IUD) and pelvic inflammatory disease (PID). The table gives the data.

                  PID: Yes   PID: No   Total
Exposed (IUD)       841        518      1,359
Non-exposed         724        967      1,691
Total             1,565      1,485      3,050

3. Who should have been the control in the study? How should the controls be selected? (5 marks)', 'Controls are women aged 18-44 years who do not have PID but come from the same source population as the cases, so that they would have been included as cases had they developed PID (the 1,485 in the table). They should be selected independently of exposure (IUD use), preferably by random sampling from the same population (population or neighbourhood controls) or from the same hospital or clinic (with other conditions not related to IUD use); they may be matched to cases on age and other factors, one to four controls per case, applying the same eligibility criteria, and the exposure should be measured in the same way for both groups.', null, '[{"point": "Controls: women of the same age group (18-44 years) and population who do not have PID but could have developed it (same source population as the cases)", "marks": 2}, {"point": "Selection: random selection from the same source population or hospital/ community; matching on age, parity etc.; same inclusion/ exclusion criteria; right number (1:1 to 1:4); avoid selection bias; interviewed in the same way", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Public Health", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ph2015-case2', 3, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2: Intrauterine device (IUD) and pelvic inflammatory disease (PID)
A total of 3,050 women in the age group 18-44 years were studied for the association between the intrauterine device (IUD) and pelvic inflammatory disease (PID). The table gives the data.

                  PID: Yes   PID: No   Total
Exposed (IUD)       841        518      1,359
Non-exposed         724        967      1,691
Total             1,565      1,485      3,050

4. Mention at least two sources to identify the controls. (2 marks)', 'Sources of controls: (1) the general population or neighbourhood of the cases (a random sample from the village or household list, or health records); (2) patients in the same hospital or health centre with other conditions unrelated to IUD use; (3) women attending the same family planning or antenatal clinics; (4) friends or relatives of the cases.', null, '[{"point": "Any two: general population/ neighbourhood (random sample from census or health records); hospital or clinic patients without PID; friends or relatives of cases; women attending family planning/ ANC clinics", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Public Health", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ph2015-case2', 4, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'C2Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C2Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C2Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2: Intrauterine device (IUD) and pelvic inflammatory disease (PID)
A total of 3,050 women in the age group 18-44 years were studied for the association between the intrauterine device (IUD) and pelvic inflammatory disease (PID). The table gives the data.

                  PID: Yes   PID: No   Total
Exposed (IUD)       841        518      1,359
Non-exposed         724        967      1,691
Total             1,565      1,485      3,050

5. What are the exposure and the outcome in the study? (4 marks)', 'The exposure is the use of an intrauterine device (IUD) - ''exposed'' means IUD users and ''non-exposed'' means non-users. The outcome is pelvic inflammatory disease (PID).', null, '[{"point": "Exposure: use of an intrauterine device (IUD)", "marks": 2}, {"point": "Outcome: pelvic inflammatory disease (PID)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Public Health", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ph2015-case2', 5, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'C2Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C2Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 2.5, 1 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C2Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2: Intrauterine device (IUD) and pelvic inflammatory disease (PID)
A total of 3,050 women in the age group 18-44 years were studied for the association between the intrauterine device (IUD) and pelvic inflammatory disease (PID). The table gives the data.

                  PID: Yes   PID: No   Total
Exposed (IUD)       841        518      1,359
Non-exposed         724        967      1,691
Total             1,565      1,485      3,050

6. From the data table, calculate the odds of exposure for controls and for cases. (4 marks)', 'Odds of exposure = exposed / non-exposed within the group. Cases (PID yes): exposed 841, not exposed 724, so odds = 841 / 724 = 1.16. Controls (PID no): exposed 518, not exposed 967, so odds = 518 / 967 = 0.54.', null, '[{"point": "Odds of exposure in cases = 841 / 724 = 1.16", "marks": 2}, {"point": "Odds of exposure in controls = 518 / 967 = 0.54", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Public Health", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ph2015-case2', 6, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'C2Q6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C2Q6' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 2.5, 1 from me_q where key = 'C2Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C2Q6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2: Intrauterine device (IUD) and pelvic inflammatory disease (PID)
A total of 3,050 women in the age group 18-44 years were studied for the association between the intrauterine device (IUD) and pelvic inflammatory disease (PID). The table gives the data.

                  PID: Yes   PID: No   Total
Exposed (IUD)       841        518      1,359
Non-exposed         724        967      1,691
Total             1,565      1,485      3,050

7. Calculate the odds ratio from the data presented in the table. (3 marks)', 'Odds ratio = odds of exposure in cases / odds of exposure in controls = (841 / 724) / (518 / 967) = (841 x 967) / (518 x 724) = 813,247 / 375,032 = 2.17 (about 2.2).', null, '[{"point": "OR = (841 x 967) / (518 x 724) or 1.16 / 0.54", "marks": 1.5}, {"point": "= 813,247 / 375,032 = about 2.17", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Public Health", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ph2015-case2', 7, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'C2Q7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C2Q7' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'C2Q7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C2Q7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2: Intrauterine device (IUD) and pelvic inflammatory disease (PID)
A total of 3,050 women in the age group 18-44 years were studied for the association between the intrauterine device (IUD) and pelvic inflammatory disease (PID). The table gives the data.

                  PID: Yes   PID: No   Total
Exposed (IUD)       841        518      1,359
Non-exposed         724        967      1,691
Total             1,565      1,485      3,050

8. Why is the odds ratio used? Draw a conclusion from the odds ratio. (4 marks)', 'Why: in a case-control study the investigator chooses the numbers of cases and controls, so incidence and relative risk cannot be calculated directly; the odds ratio is the valid measure of association and approximates the relative risk when the disease is rare. It is also the natural output of logistic regression. Conclusion: the OR of about 2.2 (greater than 1) means that women with PID had about 2.2 times the odds of having used an IUD than women without PID - a positive association, so IUD use appears to be a risk factor for PID. To be sure, the 95% confidence interval (it should exclude 1) and p-value must be checked, and confounding and bias considered; an association does not by itself prove cause.', null, '[{"point": "Why: in a case-control study the incidence (risk) cannot be measured, as the numbers of cases and controls are fixed by the investigator, so relative risk cannot be calculated; the OR estimates the relative risk when the disease is rare; also used in logistic regression", "marks": 2}, {"point": "Conclusion: OR 2.17 > 1: the odds of PID are about 2.2 times higher in IUD users - a positive association (risk factor); need the 95% CI, p-value, and control of confounding and bias; association is not proof of cause", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Public Health", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ph2015-case2', 8, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'C2Q8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C2Q8' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 2.5, 1 from me_q where key = 'C2Q8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C2Q8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2: Intrauterine device (IUD) and pelvic inflammatory disease (PID)
A total of 3,050 women in the age group 18-44 years were studied for the association between the intrauterine device (IUD) and pelvic inflammatory disease (PID). The table gives the data.

                  PID: Yes   PID: No   Total
Exposed (IUD)       841        518      1,359
Non-exposed         724        967      1,691
Total             1,565      1,485      3,050

9. Define a confounder. Mention at least two confounders in the above study. (4 marks)', 'A confounder is a variable that is associated with both the exposure and the outcome, is not an effect of the exposure (not on the causal pathway) and so can distort (exaggerate, hide or reverse) the true association. In this study: a history of sexually transmitted infection (chlamydia, gonorrhoea) and number of sexual partners (they raise PID risk and influence who gets an IUD), age, parity, smoking and vaginal douching, condom use and socio-economic status.', null, '[{"point": "Definition: a factor associated with both the exposure and the outcome, not on the causal pathway, that distorts the association", "marks": 2}, {"point": "Any two: age, number of sexual partners/ sexual behaviour, previous sexually transmitted infection (chlamydia, gonorrhoea), parity, smoking, douching, socio-economic status, use of condoms", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Public Health", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ph2015-case2', 9, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'C2Q9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C2Q9' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 2.5, 1 from me_q where key = 'C2Q9';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q9';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C2Q9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2: Intrauterine device (IUD) and pelvic inflammatory disease (PID)
A total of 3,050 women in the age group 18-44 years were studied for the association between the intrauterine device (IUD) and pelvic inflammatory disease (PID). The table gives the data.

                  PID: Yes   PID: No   Total
Exposed (IUD)       841        518      1,359
Non-exposed         724        967      1,691
Total             1,565      1,485      3,050

10. How can bias be reduced? (5 marks)', '1. Selection bias: define cases and controls clearly, use the same eligibility criteria, select controls at random from the same source population as the cases, and keep non-response and loss to follow-up low.
2. Information bias: use a standard, pretested questionnaire, train interviewers, blind interviewers and (where possible) respondents to the case-control status and the hypothesis, collect exposure from medical records, and measure exposure in the same way in both groups; reduce recall bias by using objective records.
3. Confounding: restriction (e.g. one age group), matching of controls to cases, stratified analysis and multivariable (logistic regression) analysis; a large enough sample.
4. Pilot testing, quality control of data and (in trials) randomisation and blinding.', null, '[{"point": "Selection bias: clear case definition and eligibility criteria, random selection of controls from the same source population, high participation/ response", "marks": 1.5}, {"point": "Information bias (recall and interviewer bias): standard validated questionnaire, trained interviewers blinded to case status, use of records, same method for cases and controls", "marks": 1.5}, {"point": "Confounding: restriction, matching, stratification, multivariable analysis; larger sample; pilot test; standard procedures; randomisation in trials", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Public Health", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ph2015-case2', 10, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'C2Q10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C2Q10' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q10';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q10';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2: Intrauterine device (IUD) and pelvic inflammatory disease (PID)
A total of 3,050 women in the age group 18-44 years were studied for the association between the intrauterine device (IUD) and pelvic inflammatory disease (PID). The table gives the data.

                  PID: Yes   PID: No   Total
Exposed (IUD)       841        518      1,359
Non-exposed         724        967      1,691
Total             1,565      1,485      3,050

11. Identify one aspect that the author used to deal with confounders. (1 marks)', 'Restriction: the study was limited to women aged 18-44 years, which removes confounding by age and by very different reproductive stages.', null, '[{"point": "Restriction: only women aged 18-44 years were studied (limits confounding by age)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Public Health", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ph2015-case2', 11, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'C2Q11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C2Q11' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'C2Q11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2: Intrauterine device (IUD) and pelvic inflammatory disease (PID)
A total of 3,050 women in the age group 18-44 years were studied for the association between the intrauterine device (IUD) and pelvic inflammatory disease (PID). The table gives the data.

                  PID: Yes   PID: No   Total
Exposed (IUD)       841        518      1,359
Non-exposed         724        967      1,691
Total             1,565      1,485      3,050

12. Discuss the advantages and disadvantages of this type of study design. (6 marks)', 'Advantages: relatively quick, cheap and easy to do; needs a small number of subjects; the best design for rare diseases and for diseases with a long latent period; many possible exposures can be examined for one outcome; there is no follow-up, so no loss to follow-up; it is ethical because nobody is exposed on purpose.
Disadvantages: prone to recall (information) bias and selection bias, especially in choosing suitable controls; it cannot measure incidence or relative risk directly (only the odds ratio); the time order of exposure and disease may be unclear; it is not suitable for rare exposures or for studying more than one outcome; and confounding may be present.', null, '[{"point": "Advantages (any three): quick and cheap; good for rare diseases; small sample; many exposures can be studied for one outcome; suited to diseases with a long latent period; no loss to follow-up; ethical (no exposure assigned)", "marks": 3}, {"point": "Disadvantages (any three): recall bias and selection bias; difficult to select controls; cannot calculate incidence or relative risk (only OR); cannot study several outcomes; temporal relationship unclear; not good for rare exposures; confounding", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 6,
    648, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Public Health", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ph2015-case2', 12, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'C2Q12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C2Q12' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.5, 1 from me_q where key = 'C2Q12';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.5, 2 from me_q where key = 'C2Q12';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2: Intrauterine device (IUD) and pelvic inflammatory disease (PID)
A total of 3,050 women in the age group 18-44 years were studied for the association between the intrauterine device (IUD) and pelvic inflammatory disease (PID). The table gives the data.

                  PID: Yes   PID: No   Total
Exposed (IUD)       841        518      1,359
Non-exposed         724        967      1,691
Total             1,565      1,485      3,050

13. If the study suggests that women who use an IUD are at greater risk of developing PID, discuss the impact on public health and how you and other players of public health can address this problem. (7 marks)', 'Impact: PID can cause infertility, ectopic pregnancy, chronic pelvic pain and costly hospital care, so a higher risk among IUD users matters because the IUD is a very effective, long-acting and widely used contraceptive. Fear of the IUD could reduce use and increase unintended pregnancies, unsafe abortions and maternal deaths, and damage the family planning programme. (Note: current WHO evidence shows the extra risk is small and mostly in the first 20 days after insertion, mainly when an STI is already present.)
Actions by me and other players:
1. Provider level: screen for and treat STIs (chlamydia, gonorrhoea) before insertion, use strict aseptic technique by trained providers, choose suitable clients, counsel on warning signs (lower abdominal pain, discharge, fever) and follow up, treat PID early.
2. Prevention: promote condom use with the IUD (dual protection), safer sex, a limited number of partners and early STI treatment, and offer other methods when risk is high.
3. Health system: guidelines and training for providers, infection-control supplies, surveillance and reporting of PID, and further good studies.
4. Community: health education and balanced communication of benefits and risks.
Players: the Ministry of Health (reproductive health and STI programmes), hospitals and BHUs, doctors, nurses and health assistants, village health workers, women''s organisations, schools, media and researchers.', null, '[{"point": "Impact: PID leads to infertility, ectopic pregnancy, chronic pelvic pain, health costs; IUD is a widely used, effective, long-acting contraceptive, so loss of confidence may increase unintended pregnancy and abortion; affects reproductive health programmes", "marks": 2.5}, {"point": "Actions: screen and treat STIs (chlamydia, gonorrhoea) before insertion, aseptic insertion by trained providers, counselling, follow-up and early treatment of PID, condom use (dual protection), choose suitable clients, offer other methods, health education, surveillance", "marks": 3}, {"point": "Players: MoH/ reproductive health programme, doctors, nurses, community health workers, RENEW/ women''s groups, researchers (further studies), policy and guidelines, media; balanced communication of benefits and risks", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 7,
    756, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Public Health", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ph2015-case2', 13, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'C2Q13', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C2Q13' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 4.0, 1 from me_q where key = 'C2Q13';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C2Q13';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In a village, 30 new cases of dengue occurred in a year among 6,000 people who were free of the disease at the start of the year. The incidence rate (risk) per 1,000 is', null, '30 / 6,000 x 1,000 = 5 per 1,000 population per year.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2015, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '50 per 1,000', false, 1), ('B', '0.5 per 1,000', false, 2), ('C', '5 per 1,000', true, 3), ('D', '20 per 1,000', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is a live attenuated vaccine?', null, 'MMR contains weakened live viruses; hepatitis B is a recombinant protein vaccine, tetanus is a toxoid and IPV is inactivated.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2015, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Measles-mumps-rubella (MMR) vaccine', true, 1), ('B', 'Inactivated polio vaccine', false, 2), ('C', 'Hepatitis B vaccine', false, 3), ('D', 'Tetanus toxoid', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A study follows a group of smokers and a group of non-smokers for 10 years and compares how many in each group develop lung cancer. This is a', null, 'Groups selected by exposure and followed forward in time to see the outcome form a cohort study.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2015, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Cohort study', true, 1), ('B', 'Case report', false, 2), ('C', 'Cross-sectional study', false, 3), ('D', 'Case-control study', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is a measure of particulate air pollution that can be breathed deep into the lungs?', null, 'PM2.5 (particles under 2.5 micrometres) penetrates deep into the lungs; BOD, pH and TDS are water-quality measures.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2015, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'N4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'pH', false, 1), ('B', 'TDS', false, 2), ('C', 'PM2.5', true, 3), ('D', 'BOD', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The chain of infection is broken at the ''mode of transmission'' link by', null, 'Hand washing, safe water, food hygiene, vector control and masks interrupt the way an agent travels from the reservoir to the host; immunisation acts on the susceptible host.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2015, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'N5', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Immunising the susceptible host', false, 1), ('B', 'Hand washing and safe drinking water', true, 2), ('C', 'Treating the reservoir only', false, 3), ('D', 'Registering births', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The infant mortality rate is the number of deaths of children under one year of age per', null, 'IMR = deaths under 1 year / live births in the same year x 1,000.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2015, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'N6', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '1,000 population', false, 1), ('B', '100,000 live births', false, 2), ('C', '100 children under five', false, 3), ('D', '1,000 live births', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The Alma-Ata Declaration (1978) set the goal of ''Health for All'' through', null, 'The Declaration of Alma-Ata identified primary health care as the key to achieving Health for All.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2015, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'N7', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Private insurance', false, 1), ('B', 'Primary health care', true, 2), ('C', 'Tertiary care', false, 3), ('D', 'Hospital expansion', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A confounder in an epidemiological study is a factor that is', null, 'A confounder is linked to both exposure and outcome, is not an effect of the exposure, and can distort the apparent association.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2015, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'N8', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Always the same in cases and controls', false, 1), ('B', 'Associated only with the outcome', false, 2), ('C', 'Associated with both the exposure and the outcome and not on the causal pathway', true, 3), ('D', 'Another name for the outcome', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The sensitivity of a screening test is the proportion of', null, 'Sensitivity = true positives / all with disease; specificity is the proportion of people without disease who test negative.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2015, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'N9', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Positive tests that are true', false, 1), ('B', 'All people tested who are healthy', false, 2), ('C', 'People without the disease who test negative', false, 3), ('D', 'People with the disease who test positive', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N9';
commit;
