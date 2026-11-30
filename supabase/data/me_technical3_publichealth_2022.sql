-- ME Paper III (Technical, Public Health): BCSE 2022, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'public-health', 'Public Health' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'public-health') is null then raise exception 'unknown specialisation public-health'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is NOT TRUE about communicable diseases?', null, 'Public health measures act on all three parts of the triad - agent, host (e.g. vaccination) and environment/ transmission - not only on the agent.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Public Health", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'M1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Account the highest burden of diseases in many developing countries', false, 1), ('B', 'Portals of entry and means of transmission may differ', false, 2), ('C', 'Need host-agent-environment interactions', false, 3), ('D', 'Public health measures target only to eliminate the etiologic agent', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A ______________ is a table with selected critical items such as name or identification number, age, sex, and case classification, while each row represents a different case, by number.', null, 'A line listing is a table in which each row is one case and the columns are key variables (ID, age, sex, onset date, case classification).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Public Health", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'M2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Two by two table', false, 1), ('B', 'Epidemic curve', false, 2), ('C', 'Line listing', true, 3), ('D', 'Chi square', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The hypothesis “Oral contraceptive pill use causes ovarian cancer”. In this study, oral contraceptive pill is:', null, 'The suspected cause (oral contraceptive pill use) is the exposure; ovarian cancer is the outcome.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Public Health", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'M3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Case', false, 1), ('B', 'Exposure', true, 2), ('C', 'Control', false, 3), ('D', 'Outcome', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A t-test in research is a statistical test that can be used to', null, 'A t-test compares the means of two groups to see whether the difference is statistically significant; (a) describes the chi-square test and (b) logistic regression.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Public Health", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'M4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'predict a binary outcome, such as yes or no, based on prior observations of a data set.', false, 1), ('B', 'determine the number of occurrences of distinct values distributed within a given period.', false, 2), ('C', 'determine if there is a significant difference between the means of two groups and how they are related.', true, 3), ('D', 'determine if there is a difference between observed data and expected data is due to chance, or if it is due to a relationship between the variables you are studying.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The ICD-10 code for Human immunodeficiency virus (HIV) disease is:', null, 'In ICD-10, HIV disease is coded B20-B24 (B20: HIV disease resulting in infectious and parasitic diseases).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Public Health", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'M5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'B30', false, 1), ('B', 'B40', false, 2), ('C', 'B10', false, 3), ('D', 'B20', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which one of the following is NOT correct about characteristic of infectious agents?', null, 'Not all infectious agents cause severe disease - many cause mild or inapparent (subclinical) infection.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Public Health", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'All infectious agents cause severe diseases', true, 1), ('B', 'Can enter, survive and multiply in the host', false, 2), ('C', 'Some may cause inapparent infection', false, 3), ('D', 'Have capacity to cause infection', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'All are quantitative methods of data collection EXCEPT', null, 'Focus group discussions are a qualitative method; surveys, experiments and structured observations give quantitative data.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Public Health", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'M7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Observations', false, 1), ('B', 'Experiments', false, 2), ('C', 'Surveys', false, 3), ('D', 'Focus groups', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A cohort study differs from a case-control study:', null, 'In a cohort study people are selected (grouped) by exposure status and followed for the outcome; in a case-control study they are selected by disease status.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Public Health", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'M8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Cohort studies are conducted to investigate chronic diseases, case-control studies are used for infectious diseases.', false, 1), ('B', 'Subjects are enrolled or categorized on the basis of their exposure status in a cohort study but not in a case-control study.', true, 2), ('C', 'Subjects are asked about their exposure status in a cohort study but not in a case-control study.', false, 3), ('D', 'Cohort studies require many years to conduct, but case-control studies do not.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The UN Sustainable Development Goals (SDG) contains:', null, 'The 2030 Agenda has 17 Sustainable Development Goals (169 targets).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Public Health", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'M9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '17 goals', true, 1), ('B', '15 goals', false, 2), ('C', '18 goals', false, 3), ('D', '16 goals', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '_______________ studies compare the occurrence of disease and exposure among people who are ill and people who are not ill.', null, 'Case-control studies compare past exposure in people with the disease (cases) and without it (controls).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Public Health", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'M10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Experimental', false, 1), ('B', 'Descriptive', false, 2), ('C', 'Cohort', false, 3), ('D', 'Case control', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In a study to find out the association between smoking and bladder cancer, 100 adult males with bladder cancer are recruited to the study group. The control group consists of 100 similar individuals without bladder cancer. The calculated odds ratio is 2.7. Which of the following statements best describes the study?', null, 'A case-control study gives an odds ratio of exposure: the odds of smoking among cases are 2.7 times the odds among controls (it cannot directly give risk).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Public Health", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'M11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M11' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The smokers have 2.7 times increased risk of developing bladder cancer when compared to the non-smokers.', false, 1), ('B', 'Odds of smoking are 2.7 times higher in patients who have a risk of developing bladder cancer in the future.', false, 2), ('C', 'Odds of smoking in bladder cancer patients are 2.7 times higher than in those without bladder cancer.', true, 3), ('D', 'Bladder cancer patients have 2.7 times increased risk of smoking when compared to that of those without bladder cancer.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'All the following are cervical cancer screening tests EXCEPT', null, 'Cervical cancer screening uses HPV DNA testing, Pap smear (cytology) and VIA; ''cervical compression test'' is not a screening test (it is a neck/ spine examination).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Public Health", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'M13', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M13' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Cervical compression test', true, 1), ('B', 'Pap smear test', false, 2), ('C', 'VIA test', false, 3), ('D', 'HPV DNA test', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The Governing Body of the World Health Organization Framework Convention on Tobacco Control (WHO-FCTC) is:', null, 'The Conference of the Parties (COP) is the governing body of the WHO FCTC.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Public Health", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'M14', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M14' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The Conference of the Parties.', true, 1), ('B', 'The Director General of WHO.', false, 2), ('C', 'The World Health Assembly.', false, 3), ('D', 'The WHO Executive Committee.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '________________epidemiology deals with an unexplained event and a timely response is needed to control an outbreak.', null, 'Field epidemiology applies epidemiology in the field to unexpected health problems when a timely response (e.g. outbreak control) is needed.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Public Health", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'M15', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M15' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Applied', false, 1), ('B', 'Analytical', false, 2), ('C', 'Field', true, 3), ('D', 'Descriptive', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which one is a metabolic risk factor?', null, 'Obesity (with raised BP, raised blood glucose and raised lipids) is a metabolic risk factor; the others are behavioural risk factors.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Public Health", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'M16', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M16' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Tobacco use', false, 1), ('B', 'Physical inactivity', false, 2), ('C', 'Unhealthy diet', false, 3), ('D', 'Obesity', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The WHO recommended level of daily salt intake is:', null, 'WHO recommends adults eat less than 5 g of salt (under 2 g sodium) a day.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Public Health", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'M17', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M17' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'less than 10 grams/day.', false, 1), ('B', 'less than 5 grams/day.', true, 2), ('C', 'less than 5 milligrams/day.', false, 3), ('D', 'less than 10 milligrams/day.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Disability-adjusted life years (DALY) represents', null, 'DALYs = years of life lost to premature death (YLL) + years lived with disability (YLD): the total healthy years lost in a population.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Public Health", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'M18', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M18' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'years of healthy life lost due to disability.', false, 1), ('B', 'how many extra months or years of life of reasonable quality a person might gain as result of treatment.', false, 2), ('C', 'the total number of years lost to an illness, disability or premature death within a given population.', true, 3), ('D', 'years of life lost due to premature mortality.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A TB patient is considered non-infectious when he/she has', null, 'A patient on treatment is considered non-infectious after three consecutive negative sputum smears (with clinical improvement); a normal X-ray or no symptoms alone is not enough.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Public Health", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'M21', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M21' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'three sequential negative sputum smears.', true, 1), ('B', 'no physical symptoms.', false, 2), ('C', 'a negative chest x-rays.', false, 3), ('D', 'All of the above', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which rate is produced by dividing the number of deaths among 45 to 64-years-old during one year by the population aged 45-64 years?', null, 'Deaths in a specific age group divided by the population of that age group is an age-specific death rate.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Public Health", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'M22', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M22' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Cause-specific death rate', false, 1), ('B', 'Crude death rate', false, 2), ('C', 'Morbidity incidence', false, 3), ('D', 'Age-specific death rate', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M22';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A ______________ contains conditions to determine if a person has the disease that you are studying.', null, 'A case definition is a standard set of criteria (clinical, laboratory, time, place, person) for deciding whether a person has the disease under study.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Public Health", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'M23', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M23' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Possible case', false, 1), ('B', 'Case definition', true, 2), ('C', 'Confirmed case', false, 3), ('D', 'Case study', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M23';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'As a general guide, what percentage of a program''s budget should go toward M&E?', null, 'As a rule of thumb, about 5-10% of a programme''s budget should be set aside for monitoring and evaluation.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Public Health", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'M24', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M24' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '1%-2%', false, 1), ('B', '10%-20%', false, 2), ('C', '5%-10%', true, 3), ('D', '10%-15%', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M24';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Results based management includes', null, 'Results-based management covers the whole cycle of planning, monitoring and evaluation focused on results (as in the UNDP handbook on planning, monitoring and evaluating for development results).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Public Health", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'M25', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M25' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'planning and monitoring and evaluation.', true, 1), ('B', 'planning, implementing and monitoring.', false, 2), ('C', 'the planning and implementing phase only.', false, 3), ('D', 'the monitoring and evaluation phase only.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M25';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which one of the following is a measure of incidence?', null, 'Incidence counts new cases in a period: ''first diagnosed in 2020'' identifies new cases; the others ask about existing (prevalent) asthma.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Public Health", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'M27', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M27' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Were you first diagnosed with asthma in 2020?', true, 1), ('B', 'Have you had asthma during the last 5 years?', false, 2), ('C', 'Have you ever had asthma?', false, 3), ('D', 'Do you currently have asthma?', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M27';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A researcher is interested in recording the number of individuals in a particular geographic region who have common cold at some point during the month of July 2011. Which of the following measures of morbidity would be most appropriate in answering this question?', null, 'Anyone who had a cold at any time during a stated period (the month of July) is a period prevalence.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Public Health", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'M28', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M28' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Point prevalence', false, 1), ('B', 'Cumulative incidence', false, 2), ('C', 'Period prevalence', true, 3), ('D', 'Incidence', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M28';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'At what stage of a program should monitoring take place?', null, 'Monitoring is a continuous process throughout the life of a programme; evaluation is done at set points.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Public Health", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'M29', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M29' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'At the end of the program.', false, 1), ('B', 'Throughout the life of the program.', true, 2), ('C', 'At the mid-point of the program.', false, 3), ('D', 'At the beginning of the program.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M29';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which one of the following is FALSE?', null, 'The FALSE statement: evidence shows illicit trade is driven mainly by weak governance and enforcement, not by tobacco taxes; taxation is a key tool to prevent use and help smokers quit.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Public Health", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'M30', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M30' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Tobacco taxation is an important tool to encourage smokers to quit.', false, 1), ('B', 'Tobacco taxation is the main driver of illicit trade in tobacco products', true, 2), ('C', 'Levying taxes on tobacco products discourages the purchase and subsequent use of tobacco products', false, 3), ('D', 'Tobacco taxation is a central tool of prevention efforts', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M30';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'In an Asian country with a population of 6 million people, 60,000 deaths occurred during the year ending December 31, 2020. These included 30,000 deaths from Covid-19 in 100,000 people who were sick with Covid-19.

a) What was the cause-specific mortality rate from Covid-19 in 2020? (2 marks)', 'a) Cause-specific mortality rate = deaths from Covid-19 in the year / mid-year population x 1000 = 30 000 / 6 000 000 x 1000 = 5 per 1000 population per year (= 500 per 100 000).', null, '[{"point": "30 000 Covid-19 deaths / 6 000 000 population = 5 per 1000 (500 per 100 000) population per year (formula 1, answer with units 1)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Public Health", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-publichealth2022-s1', 1, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'S1a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'S1a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S1a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'In an Asian country with a population of 6 million people, 60,000 deaths occurred during the year ending December 31, 2020. These included 30,000 deaths from Covid-19 in 100,000 people who were sick with Covid-19.

b) What was the case fatality rate from Covid-19 in 2020? (2 marks)', 'b) Case fatality rate = deaths from Covid-19 / number of people with Covid-19 x 100 = 30 000 / 100 000 x 100 = 30%. (It measures how deadly the disease is among those who have it.)', null, '[{"point": "30 000 deaths / 100 000 cases = 30% (formula 1, answer 1)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Public Health", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-publichealth2022-s1', 2, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'S1b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'S1b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S1b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'In an Asian country with a population of 6 million people, 60,000 deaths occurred during the year ending December 31, 2020. These included 30,000 deaths from Covid-19 in 100,000 people who were sick with Covid-19.

c) Calculate the crude death rate. (1 mark)', 'c) Crude death rate = all deaths in the year / mid-year population x 1000 = 60 000 / 6 000 000 x 1000 = 10 per 1000 population per year.', null, '[{"point": "60 000 / 6 000 000 x 1000 = 10 per 1000 population per year", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Public Health", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-publichealth2022-s1', 3, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'S1c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'S1c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S1c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Universal Health Coverage and health financing.

a) What is Universal Health Coverage (UHC)? (1 mark)', 'a) Universal Health Coverage means that all people and communities can use the promotive, preventive, curative, rehabilitative and palliative health services they need, of sufficient quality to be effective, without suffering financial hardship when paying for them (WHO; SDG target 3.8).', null, '[{"point": "All people get the quality health services they need (promotion to palliation) without suffering financial hardship", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Public Health", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-publichealth2022-s2', 1, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'S2a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'S2a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S2a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Universal Health Coverage and health financing.

b) What are the implications of high out-of-pocket expenditure as a share of health spending for progress toward Universal Health Coverage? (2 marks)', 'b) When a large share of health spending is paid out of pocket at the point of use, households are not protected financially: more families face catastrophic or impoverishing health expenditure (SDG indicator 3.8.2); poor people delay or go without care, so coverage of needed services falls and inequity widens; illness pushes families into poverty. High out-of-pocket spending therefore shows weak pooling and pre-payment and slows progress toward UHC; countries reduce it through public funding, insurance or pooled pre-payment.', null, '[{"point": "High OOP = weak financial protection: catastrophic/ impoverishing spending, people delay or forgo care, inequity (poor hit hardest) - slows UHC (SDG 3.8.2)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Public Health", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-publichealth2022-s2', 2, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'S2b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'S2b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S2b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S2b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S2b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Universal Health Coverage and health financing.

c) What is the source of health funding that constitutes the largest share of health spending in Bhutan? (2 marks)', 'c) Government (public) funding is the largest source: Bhutan''s Constitution (Article 9.21) requires the State to provide free access to basic public health services, financed mainly through general government revenue in the national budget. Out-of-pocket payments (e.g. for private care and treatment abroad) and external development partners make up the smaller shares.', null, '[{"point": "Government (public/ general government revenue through the national budget) - free basic health services under the Constitution; OOP and external aid are smaller shares", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Public Health", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-publichealth2022-s2', 3, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'S2c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'S2c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S2c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S2c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S2c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Write the formula for calculating the following measurements:

a) Attack rate (1 mark)', 'a) Attack rate = number of new cases of the disease during the outbreak period / population at risk at the beginning of the period x 100 (a cumulative incidence, expressed as a per cent).', null, '[{"point": "Number of new cases during the outbreak period / population at risk at the start x 100", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Parts c) risk ratio and d) relative risk are the same measure (printed as two parts in the paper)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Public Health", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-publichealth2022-s3', 1, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'S3a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'S3a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S3a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Write the formula for calculating the following measurements:

b) Odds ratio (1 mark)', 'b) Odds ratio = (a/c) / (b/d) = (a x d) / (b x c) - the odds of exposure among cases divided by the odds of exposure among controls (used in case-control studies).', null, '[{"point": "OR = (a x d) / (b x c) from the 2 x 2 table = odds of exposure in cases / odds of exposure in controls", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Parts c) risk ratio and d) relative risk are the same measure (printed as two parts in the paper)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Public Health", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-publichealth2022-s3', 2, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'S3b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'S3b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S3b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Write the formula for calculating the following measurements:

c) Risk ratio (1 mark)', 'c) Risk ratio = risk (incidence) in the exposed / risk in the unexposed = [a/(a+b)] / [c/(c+d)].', null, '[{"point": "RR = incidence in exposed / incidence in unexposed = [a/(a+b)] / [c/(c+d)]", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Parts c) risk ratio and d) relative risk are the same measure (printed as two parts in the paper)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Public Health", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-publichealth2022-s3', 3, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'S3c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'S3c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S3c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Write the formula for calculating the following measurements:

d) Relative risk (1 mark)', 'd) Relative risk = incidence in the exposed group / incidence in the unexposed group = [a/(a+b)] / [c/(c+d)]. (Relative risk and risk ratio are the same measure.)', null, '[{"point": "Relative risk = same as risk ratio: incidence (risk) in exposed / incidence in unexposed", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Parts c) risk ratio and d) relative risk are the same measure (printed as two parts in the paper)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Public Health", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-publichealth2022-s3', 4, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'S3d', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'S3d' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S3d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Write the formula for calculating the following measurements:

e) Attributable risk among exposed (1 mark)', 'e) Attributable risk among the exposed = incidence in the exposed - incidence in the unexposed = a/(a+b) - c/(c+d); as a proportion, attributable risk per cent = (Ie - Iu) / Ie x 100.', null, '[{"point": "AR = incidence in exposed - incidence in unexposed (AR% = (Ie - Iu) / Ie x 100)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Parts c) risk ratio and d) relative risk are the same measure (printed as two parts in the paper)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Public Health", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-publichealth2022-s3', 5, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'S3e', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'S3e' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S3e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Define the following:

a) Health system (1 mark)', 'a) Health system: all the organisations, institutions, people and actions whose primary intent is to promote, restore or maintain health (WHO, 2000). It is described by six building blocks: service delivery, health workforce, health information, medical products and technologies, financing, and leadership/ governance.', null, '[{"point": "All organisations, people and actions whose primary intent is to promote, restore or maintain health (WHO six building blocks)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Public Health", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-publichealth2022-s4', 1, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'S4a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'S4a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S4a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Define the following:

b) SDG 3 (1 mark)', 'b) SDG 3: Sustainable Development Goal 3 - "Ensure healthy lives and promote well-being for all at all ages", with targets on maternal and child mortality, communicable and non-communicable diseases, substance abuse, road traffic injuries, sexual and reproductive health, universal health coverage and environmental health.', null, '[{"point": "Ensure healthy lives and promote well-being for all at all ages", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Public Health", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-publichealth2022-s4', 2, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'S4b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'S4b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S4b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Define the following:

c) Sensitivity of screening test (1 mark)', 'c) Sensitivity: the ability of a screening test to correctly identify people who have the disease (true positive rate) = true positives / (true positives + false negatives) x 100.', null, '[{"point": "Ability of the test to correctly identify those who have the disease: true positives / (true positives + false negatives)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Public Health", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-publichealth2022-s4', 3, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'S4c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'S4c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S4c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Define the following:

d) Specificity of screening test (1 mark)', 'd) Specificity: the ability of a screening test to correctly identify people who do not have the disease (true negative rate) = true negatives / (true negatives + false positives) x 100.', null, '[{"point": "Ability of the test to correctly identify those without the disease: true negatives / (true negatives + false positives)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Public Health", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-publichealth2022-s4', 4, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'S4d', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'S4d' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S4d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Define the following:

e) Determinants of health (1 mark)', 'e) Determinants of health: the range of personal, social, economic and environmental factors that determine the health status of individuals and populations - e.g. income and social status, education, employment, physical environment (water, sanitation, housing), social support, genetics, personal behaviour (diet, tobacco, alcohol), culture, gender and access to health services.', null, '[{"point": "Personal, social, economic and environmental factors that influence health status (income, education, environment, genetics, behaviour, health services)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Public Health", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-publichealth2022-s4', 5, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'S4e', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'S4e' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S4e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
Research is a systematic inquiry that uses disciplined methods to answer questions and solve problems. The ultimate goal of research is to develop, refine, and expand a body of knowledge. Health care providers today are increasingly engaged in disciplined studies that benefit the profession and its clients. They are expected to adopt an evidence-based practice (EBP) based on the emerging evidences from their research. EBP is broadly defined as the use of the best clinical evidence in making patient care decisions, and such evidence typically comes from research conducted by doctors, nurses and other health care professionals.

Question 1. What are the different types of research design? How is it different from study design? (10 marks)', 'Research design is the overall plan or strategy that links the research question to the evidence to be collected and how it will be analysed. The main types are:
1. Quantitative designs - descriptive (surveys describing a situation), correlational (relationships between variables), quasi-experimental (intervention without random allocation) and experimental (intervention with random allocation and control).
2. Qualitative designs - phenomenology (lived experience), grounded theory (building theory from data), ethnography (culture of a group), case study and narrative research, using in-depth interviews, focus groups and observation.
3. Mixed-methods designs - combining quantitative and qualitative data (convergent, explanatory sequential, exploratory sequential).
By purpose research may also be exploratory, descriptive or explanatory, and by time cross-sectional or longitudinal.
Difference from study design: research design is the broad blueprint of the whole project - approach (quantitative/ qualitative/ mixed), setting, population and sampling, data collection tools, analysis and ethics. Study design is narrower: it is the specific type of study used to answer an epidemiological question - observational descriptive designs (case report, case series, ecological, cross-sectional), observational analytical designs (case-control, cohort) and experimental designs (randomised controlled trial, field and community trials). For example, the research design of a project on hypertension in Thimphu may be quantitative, and within it the study design chosen is a cross-sectional survey. The choice of study design depends on the research question, how common the disease is, time, cost and ethics.', null, '[{"point": "Types of research design: quantitative (descriptive, correlational, quasi-experimental, experimental), qualitative (phenomenology, grounded theory, ethnography, case study), mixed methods; or exploratory/ descriptive/ explanatory", "marks": 5}, {"point": "Difference: research design = overall strategy/ plan of the whole research (approach, data, sampling, analysis) to answer the question; study design = specific epidemiological type of study (descriptive - case report/ series, cross-sectional, ecological; analytical - case-control, cohort; experimental - RCT, field/ community trials) within it", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Public Health", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-publichealth2022-case1', 1, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
Research is a systematic inquiry that uses disciplined methods to answer questions and solve problems. The ultimate goal of research is to develop, refine, and expand a body of knowledge. Health care providers today are increasingly engaged in disciplined studies that benefit the profession and its clients. They are expected to adopt an evidence-based practice (EBP) based on the emerging evidences from their research. EBP is broadly defined as the use of the best clinical evidence in making patient care decisions, and such evidence typically comes from research conducted by doctors, nurses and other health care professionals.

Question 2. What is Sampling? Explain different sampling techniques with examples? (10 marks)', 'Sampling is the process of selecting a part (sample) of a population so that by studying the sample we can draw conclusions about the whole population. It saves time and cost. Terms: target population, sampling frame (list of all units), sampling unit and sample size.
Probability (random) sampling - every unit has a known, non-zero chance of selection, so results can be generalised:
- Simple random sampling: units drawn by lottery or random numbers from the frame, e.g. 200 students chosen by random numbers from the school register.
- Systematic sampling: every k-th unit after a random start (k = N/n), e.g. every 5th patient attending an OPD.
- Stratified random sampling: population divided into strata (sex, urban/ rural, dzongkhag) and a random sample taken from each, e.g. sampling households separately in urban and rural areas.
- Cluster sampling: groups (villages, schools) are randomly selected and everyone in them studied, e.g. 30-cluster immunisation coverage survey.
- Multistage sampling: random selection in stages, e.g. dzongkhags -> gewogs -> villages -> households in a national survey.
Non-probability sampling - selection is not random, quicker and cheaper but prone to selection bias:
- Convenience sampling: whoever is easily available, e.g. patients in the waiting room on one day.
- Purposive (judgemental) sampling: chosen for specific knowledge, e.g. key informant interviews with health assistants.
- Quota sampling: fixed numbers from each group until quotas are filled, e.g. 50 men and 50 women.
- Snowball sampling: participants recruit others, e.g. people who inject drugs or sex workers who are hard to reach.', null, '[{"point": "Definition: process of selecting a subset (sample) from the population so that results can be generalised; sampling frame, unit", "marks": 2}, {"point": "Probability sampling: simple random, systematic, stratified, cluster, multistage - each with an example", "marks": 4}, {"point": "Non-probability sampling: convenience, purposive (judgemental), quota, snowball - each with an example; probability allows generalisation, non-probability prone to bias", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Public Health", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-publichealth2022-case1', 2, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
Research is a systematic inquiry that uses disciplined methods to answer questions and solve problems. The ultimate goal of research is to develop, refine, and expand a body of knowledge. Health care providers today are increasingly engaged in disciplined studies that benefit the profession and its clients. They are expected to adopt an evidence-based practice (EBP) based on the emerging evidences from their research. EBP is broadly defined as the use of the best clinical evidence in making patient care decisions, and such evidence typically comes from research conducted by doctors, nurses and other health care professionals.

Question 3. What are the strategies to determine sample size? Using Cochran''s formula, calculate the required sample size, given the confidence level = 95%, sampling error = 5% and variability = 0.5? (10 marks)', 'Strategies to determine sample size:
1. Use the whole population (census) when it is small.
2. Use the sample size of similar published studies.
3. Use published tables (e.g. Krejcie and Morgan) for a given precision and confidence.
4. Use formulas: Cochran''s formula for proportions, Yamane''s simplified formula n = N / (1 + N e^2), and formulas for comparing two means or proportions (which include power, usually 80%).
5. Use software such as Epi Info, OpenEpi or G*Power.
The size depends on the confidence level, the precision (margin of error), the expected variability (proportion p), power, the design effect for cluster samples and the expected non-response rate.
Cochran''s formula: n0 = Z^2 x p x q / e^2, where Z = 1.96 for 95% confidence, p = 0.5 (maximum variability), q = 1 - p = 0.5 and e = 0.05.
n0 = (1.96)^2 x 0.5 x 0.5 / (0.05)^2 = 3.8416 x 0.25 / 0.0025 = 0.9604 / 0.0025 = 384.16, rounded up to 385 respondents (often quoted as 384).
If the population is small, apply the finite population correction n = n0 / (1 + (n0 - 1)/N), and increase the sample for expected non-response (e.g. 385 / 0.9 = 428 for 10% non-response).', null, '[{"point": "Strategies: census for small populations; imitate sample size of similar studies; published tables; formulas (Cochran, Yamane, comparison of means/ proportions); software (Epi Info, OpenEpi, G*Power); factors - confidence, precision, variability, power, design effect, non-response", "marks": 4}, {"point": "Formula n0 = Z^2 p q / e^2 with Z = 1.96, p = 0.5, q = 0.5, e = 0.05", "marks": 3}, {"point": "n0 = (1.96^2 x 0.5 x 0.5) / 0.05^2 = 0.9604 / 0.0025 = 384.16 -> 385 (about 384); finite population correction/ non-response adjustment if needed", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Public Health", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-publichealth2022-case1', 3, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'C1Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C1Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
Research is a systematic inquiry that uses disciplined methods to answer questions and solve problems. The ultimate goal of research is to develop, refine, and expand a body of knowledge. Health care providers today are increasingly engaged in disciplined studies that benefit the profession and its clients. They are expected to adopt an evidence-based practice (EBP) based on the emerging evidences from their research. EBP is broadly defined as the use of the best clinical evidence in making patient care decisions, and such evidence typically comes from research conducted by doctors, nurses and other health care professionals.

Question 4. What are the basic steps in writing a research proposal? Elaborate each step with detailed explanation and examples wherever appropriate. (20 marks)', 'A research proposal is the plan of a study, written before the study begins, to get approval and funding. Using the example "Prevalence of and factors associated with hypertension among adults in a dzongkhag", the basic steps are:
1. Title: short, clear and informative, showing the topic, population, place and design, e.g. "Prevalence and risk factors of hypertension among adults aged 25-64 years in Trongsa: a cross-sectional study".
2. Abstract (summary): about 250-300 words covering the background, objectives, methods and expected use of the results.
3. Introduction/ background and statement of the problem: describe the problem and its size globally and nationally (e.g. NCDs are a leading cause of death in Bhutan), what is known and what gap exists, and the justification - why the study is needed and how the results will be used (e.g. to plan screening in BHUs).
4. Literature review: summarise and critically appraise previous studies to show what is known, the methods used and the gaps; it helps refine the question and methods. Cite sources properly.
5. Research question, objectives and hypothesis: general objective (e.g. to determine the prevalence of hypertension and associated factors) and specific objectives that are SMART (e.g. to estimate prevalence by sex and age; to assess the association with salt intake, tobacco and alcohol use, obesity); hypotheses for analytical studies. A conceptual framework shows how the variables are related, and operational definitions say how each is measured (e.g. hypertension = BP 140/90 mmHg or more, or on treatment).
6. Methodology - the core of the proposal:
 - Study design (e.g. community-based cross-sectional) and why it was chosen;
 - Study setting and period;
 - Study population with inclusion and exclusion criteria;
 - Sample size calculation (e.g. Cochran''s formula with expected prevalence, precision and design effect) and sampling technique (e.g. multistage cluster sampling of villages and households);
 - Variables: dependent (hypertension) and independent (age, sex, diet, tobacco, alcohol, BMI, physical activity);
 - Data collection tools and methods (structured questionnaire based on WHO STEPS, BP measurement with a calibrated device, training of data collectors, pre-testing of tools);
 - Data management and analysis plan (double entry in EpiData, analysis in STATA/ SPSS; descriptive statistics, chi-square, logistic regression with odds ratios and 95% confidence intervals; p < 0.05).
7. Ethical considerations: approval from the Research Ethics Board of Health (REBH) and the administration; written informed consent; voluntary participation; privacy and confidentiality (codes instead of names); referral of people found with high BP; no harm.
8. Limitations and how bias will be reduced (e.g. recall bias, non-response).
9. Work plan/ timeline: activities and dates in a Gantt chart (proposal approval, training, data collection, analysis, report writing).
10. Budget with justification: personnel, travel, equipment (BP machines), printing, data entry, dissemination.
11. Dissemination plan: report to the ministry and dzongkhag, presentations, publication in a journal.
12. References in a standard style (Vancouver or APA) and annexes: questionnaire, consent form, information sheet, maps and ethical approval letters.
A good proposal is logical, feasible, ethical and clearly linked from the problem to the objectives, methods and expected outcomes.', null, '[{"point": "Title, abstract; introduction/ background and statement of the problem with magnitude and justification/ rationale", "marks": 4}, {"point": "Literature review; research question(s), objectives (general and specific, SMART), hypothesis; conceptual framework, operational definitions", "marks": 4}, {"point": "Methodology: study design, setting, population, inclusion/ exclusion, sampling and sample size, variables, data collection tools/ methods, pre-test, data management and analysis plan", "marks": 6}, {"point": "Ethical considerations (ethics committee approval - REBH, informed consent, confidentiality), limitations, work plan/ timeline (Gantt chart), budget, dissemination plan, references, annexes (questionnaire, consent form)", "marks": 4}, {"point": "Examples given for steps (e.g. a study on hypertension or another Bhutan health problem)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Public Health", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-publichealth2022-case1', 4, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'C1Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C1Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 12.0, 1 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.0, 2 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.0, 3 from me_q where key = 'C1Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
Some new infectious diseases have the potential to produce a pandemic, spreading beyond political boundaries. Such infectious diseases spread quickly and widely, sometimes in a very short period of time, to many nations as international travel and trade pick up speed and volume. Recent experiences with Covid-19, SARS and avian influenza show how such rapidly spreading new infectious illnesses have the potential to have catastrophic effects on human health and the global economy. Most emerging infectious disease pathogens are bacterial, viral, fungal, helminths, or protozoan. Nearly 40 previously unknown infections have emerged just within the past three decades, including SARS, the first new infectious disease of the twenty-first century.

Question 1. Describe factors responsible for emergence and re-emergence of infectious diseases in the world? (5 marks)', 'Factors responsible for emergence and re-emergence of infectious diseases include:
1. Microbial adaptation and change - mutation and recombination (new influenza strains, SARS-CoV-2 variants), antimicrobial resistance (MDR-TB) and insecticide resistance in vectors.
2. Increased contact between humans and animals - deforestation, land-use change, expanding agriculture, bush-meat and wildlife trade, intensive livestock farming (zoonoses such as avian influenza, Nipah, SARS).
3. International travel and trade - people and goods move pathogens and vectors around the world within hours.
4. Rapid urbanisation, crowding, poverty, poor housing, unsafe water and sanitation.
5. Climate change and ecological change - spread of vectors (Aedes mosquitoes - dengue) to new altitudes and areas, floods.
6. Breakdown of public health measures - falling vaccination coverage (measles, diphtheria, pertussis re-emerging), weak surveillance and health systems, war, conflict and disasters.
7. Increased host susceptibility - ageing populations, HIV, malnutrition, immunosuppressive treatment.
8. Changes in human behaviour and technology - unsafe sex, injecting drug use, blood transfusion and organ transplants, mass food production.', null, '[{"point": "Microbial adaptation and change (mutation, antimicrobial/ insecticide resistance); human-animal contact and zoonoses, land-use change, deforestation, agriculture", "marks": 2}, {"point": "International travel and trade, urbanisation and crowding, poverty, poor water/ sanitation; climate change and vectors", "marks": 2}, {"point": "Breakdown of public health measures (falling vaccination, weak surveillance), war/ disasters, population susceptibility (ageing, immunosuppression, HIV)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Public Health", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-publichealth2022-case2', 1, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
Some new infectious diseases have the potential to produce a pandemic, spreading beyond political boundaries. Such infectious diseases spread quickly and widely, sometimes in a very short period of time, to many nations as international travel and trade pick up speed and volume. Recent experiences with Covid-19, SARS and avian influenza show how such rapidly spreading new infectious illnesses have the potential to have catastrophic effects on human health and the global economy. Most emerging infectious disease pathogens are bacterial, viral, fungal, helminths, or protozoan. Nearly 40 previously unknown infections have emerged just within the past three decades, including SARS, the first new infectious disease of the twenty-first century.

Question 2. Explain what is meant by the epidemiological triangle. Define the three elements of the triangle. (10 marks)', 'The epidemiological triangle (epidemiologic triad) is the traditional model of how infectious diseases are caused. It shows that disease results from the interaction of three components - an external agent, a susceptible host and an environment that brings the host and agent together. Many models place time (incubation, duration) in the centre and include vectors as part of the environment. Health is a state of balance; when a change in any component (e.g. a more virulent agent, a host with low immunity, or a favourable environment such as flooding) upsets the balance, disease occurs. Control and prevention aim to break at least one side of the triangle - e.g. treat or eliminate the agent, protect the host by vaccination, or change the environment by providing safe water.
Agent: the factor whose presence (or absence) is necessary for the disease - mainly microorganisms (bacteria, viruses, fungi, protozoa, helminths, prions); in a wider sense also physical, chemical and nutritional agents. Important agent characteristics are infectivity, pathogenicity, virulence, infective dose, ability to survive outside the host and antimicrobial resistance.
Host: the human (or animal) who harbours the agent and can become ill. Host factors affect exposure, susceptibility and response: age, sex, genetic make-up, immune status (vaccination, prior infection), nutritional status, pre-existing disease, behaviour and habits, and occupation.
Environment: all the external conditions that affect the agent and the opportunity for exposure - physical (climate, season, altitude, water, housing), biological (vectors such as mosquitoes, animal reservoirs, plants) and socio-economic (crowding, sanitation, poverty, access to health care).', null, '[{"point": "Epidemiological triangle: traditional model of infectious disease causation - disease results from interaction of agent, host and environment (with vector/ time); balance or imbalance; basis for prevention by breaking a side", "marks": 4}, {"point": "Agent: the cause - biological (bacteria, virus, parasite, fungi), physical, chemical, nutritional; properties - infectivity, pathogenicity, virulence, dose", "marks": 2}, {"point": "Host: the human (or animal) who gets the disease - age, sex, genetics, immunity, nutrition, behaviour, occupation", "marks": 2}, {"point": "Environment: external factors that allow/ affect exposure - physical (climate, water, housing), biological (vectors, animals), social and economic (crowding, sanitation, health services)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Public Health", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-publichealth2022-case2', 2, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
Some new infectious diseases have the potential to produce a pandemic, spreading beyond political boundaries. Such infectious diseases spread quickly and widely, sometimes in a very short period of time, to many nations as international travel and trade pick up speed and volume. Recent experiences with Covid-19, SARS and avian influenza show how such rapidly spreading new infectious illnesses have the potential to have catastrophic effects on human health and the global economy. Most emerging infectious disease pathogens are bacterial, viral, fungal, helminths, or protozoan. Nearly 40 previously unknown infections have emerged just within the past three decades, including SARS, the first new infectious disease of the twenty-first century.

Question 3. Describe the steps in the investigating an infectious disease outbreak. Why do investigators collect information about clinical symptoms, attack rates, and the incubation period? (20 marks)', 'Steps of an outbreak investigation (CDC; steps may overlap or be done together):
1. Prepare for field work - form a team (epidemiologist, clinician, laboratory, environmental health), arrange logistics, sampling materials and administrative authority, and consult experts.
2. Establish the existence of an outbreak - compare the current number of cases with the expected number for the place and season (from surveillance records); rule out artefacts such as changes in reporting or new diagnostic tests.
3. Verify the diagnosis - review clinical findings, examine patients, and confirm with laboratory tests.
4. Construct a working case definition - clinical criteria plus time, place and person, classified as confirmed, probable and possible.
5. Find cases systematically and record information - active case search in health facilities and the community; enter cases in a line list.
6. Perform descriptive epidemiology - by time (epidemic curve to show the type of outbreak and probable exposure period), place (spot map) and person (age, sex, occupation, exposures).
7. Develop hypotheses about the source, mode of transmission and exposures.
8. Evaluate hypotheses analytically - cohort study (attack rates, relative risk) for a defined group or case-control study (odds ratio) when the population is not defined; test for statistical significance.
9. Reconcile and refine hypotheses and carry out additional studies - laboratory and environmental studies (water, food, vectors).
10. Implement control and prevention measures - as early as possible, aimed at the source, transmission and susceptible hosts (e.g. remove contaminated food, chlorinate water, vaccinate, isolate).
11. Initiate or maintain surveillance - to check the effect of the measures and detect new cases.
12. Communicate findings - verbal briefing and a written report with recommendations to authorities and the community.
Why the information is collected:
- Clinical symptoms (signs, symptoms, severity, laboratory results) help to verify the diagnosis, form the case definition, suggest the possible agent (e.g. vomiting within hours suggests a preformed toxin; bloody diarrhoea with fever suggests Shigella) and decide treatment and case management.
- Attack rates (number of cases / population at risk) show which groups are most affected; comparing attack rates in people who were and were not exposed to a food, water source or event identifies the likely source or vehicle (the exposure with the highest attack rate among the exposed, low among the unexposed and the largest difference/ relative risk), and identifies high-risk groups for control.
- The incubation period (time from exposure to onset of symptoms) helps identify the likely agent, estimate the probable time and place of exposure by counting back from the epidemic curve, tell a point-source outbreak from a propagated one, and decide how long to watch exposed people (quarantine/ follow-up) and when the outbreak can be declared over (usually twice the maximum incubation period without new cases).', null, '[{"point": "Preparation for field work (team, logistics, lab, authority) and establish the existence of an outbreak (compare with expected numbers)", "marks": 2}, {"point": "Verify the diagnosis (clinical, lab confirmation); construct a working case definition (confirmed/ probable/ possible)", "marks": 2}, {"point": "Find cases systematically and record information (line list); describe by time (epidemic curve), place (spot map) and person", "marks": 3}, {"point": "Develop hypotheses; evaluate hypotheses analytically (cohort/ case-control, RR/ OR); refine and do additional studies (lab, environmental)", "marks": 3}, {"point": "Implement control and prevention measures (as early as possible); communicate findings (report, recommendations); maintain surveillance", "marks": 3}, {"point": "Clinical symptoms: verify diagnosis, case definition, suggest agent (toxin vs infection), severity", "marks": 2.5}, {"point": "Attack rates: measure who is at risk, compare exposed vs unexposed, identify source/ vehicle and high-risk groups", "marks": 2}, {"point": "Incubation period: identify agent, estimate time of exposure (point source vs propagated), find source, define period for control/ quarantine", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Public Health", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-publichealth2022-case2', 3, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 12.0, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.0, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.0, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
Some new infectious diseases have the potential to produce a pandemic, spreading beyond political boundaries. Such infectious diseases spread quickly and widely, sometimes in a very short period of time, to many nations as international travel and trade pick up speed and volume. Recent experiences with Covid-19, SARS and avian influenza show how such rapidly spreading new infectious illnesses have the potential to have catastrophic effects on human health and the global economy. Most emerging infectious disease pathogens are bacterial, viral, fungal, helminths, or protozoan. Nearly 40 previously unknown infections have emerged just within the past three decades, including SARS, the first new infectious disease of the twenty-first century.

Question 4. Discuss and interpret the following surveillance data using descriptive epidemiology. The table shows the number of Pertussis cases by age group.
Age group: frequency (per cent, cumulative per cent)
< 6 months: 57 (36.1%, 36.1%)
6-12 months: 41 (25.9%, 62.0%)
13-18 months: 6 (3.8%, 65.8%)
19-23 months: 6 (3.8%, 69.6%)
2-5 years: 18 (11.4%, 81.0%)
6-9 years: 17 (10.8%, 91.8%)
10 years and over: 12 (7.6%, 99.4%)
Age unknown: 1 (0.6%, 100.0%)
Total: 158 (100.0%) (5 marks)', 'Description (person - age): 158 pertussis cases were reported. Infants form the majority: 57 cases (36.1%) were under 6 months and 41 (25.9%) were 6-12 months, so 62% of cases were in the first year of life and about 70% were under 2 years. Only 12 cases (7.6%) were aged 13-23 months. 35 cases (22.2%) were aged 2-9 years and 12 (7.6%) were 10 years or older; the age of one case (0.6%) is unknown.
Interpretation: pertussis mainly affects young infants, who are too young to have completed the primary series of pertussis-containing vaccine (DTP/ pentavalent at 6, 10 and 14 weeks), so they have little protection and also suffer the most severe disease and deaths. The small number at 13-23 months suggests that completed primary vaccination protects. Cases in school-age children and those 10 years and over show waning immunity after vaccination or natural infection; these older children, adolescents and adults often have mild, unrecognised cough and are the usual source of infection for infants. Limitations: these are counts and proportions, not rates - there are no population denominators and the age bands are of unequal width (6 months versus several years), so the risk in each group cannot be compared directly; time and place information is also needed.
Public health action: improve timely vaccination and booster doses, consider maternal Tdap vaccination and ''cocooning'' of infants, find cases early and give antibiotic prophylaxis to close contacts, and review vaccination coverage.', null, '[{"point": "Description: 158 cases; infants most affected - 36.1% under 6 months, 62% under 1 year, about 70% under 2 years; few at 13-23 months (7.6%), 22% at 2-9 years, 7.6% 10+ years, 1 unknown", "marks": 2}, {"point": "Interpretation: young infants not yet fully protected (primary DTP/ pentavalent series at 6, 10, 14 weeks incomplete) and most severe disease; older children/ adolescents/ adults with waning immunity are sources; counts not rates (no denominators, unequal age bands)", "marks": 2}, {"point": "Implications: timely vaccination and boosters, maternal Tdap/ cocooning, case finding and prophylaxis of contacts, check coverage", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Public Health", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-publichealth2022-case2', 4, null, null, (select id from public.specialisations where code = 'public-health'), '/papers/me/tech3-ph-2022-pertussis-table.png')
  returning id
)
insert into me_q select 'C2Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C2Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
Some new infectious diseases have the potential to produce a pandemic, spreading beyond political boundaries. Such infectious diseases spread quickly and widely, sometimes in a very short period of time, to many nations as international travel and trade pick up speed and volume. Recent experiences with Covid-19, SARS and avian influenza show how such rapidly spreading new infectious illnesses have the potential to have catastrophic effects on human health and the global economy. Most emerging infectious disease pathogens are bacterial, viral, fungal, helminths, or protozoan. Nearly 40 previously unknown infections have emerged just within the past three decades, including SARS, the first new infectious disease of the twenty-first century.

Question 5. What are the different levels of prevention in epidemiology? Discuss each one with examples. Why should we identify high risk subgroups in the population? (10 marks)', 'Levels of prevention (Leavell and Clark, with primordial added):
1. Primordial prevention - preventing the emergence of risk factors in a population through social, economic and environmental policies, e.g. tobacco control legislation, taxes on alcohol, salt and trans-fat reduction in food, safe built environments that encourage physical activity, healthy school meals.
2. Primary prevention - preventing the onset of disease in healthy people by health promotion (health education, nutrition, physical activity, safe water and sanitation) and specific protection (immunisation, iodised salt, condoms, insecticide-treated bed nets, helmets and seat belts).
3. Secondary prevention - early detection and prompt treatment to stop or slow progression and prevent complications, e.g. screening for hypertension and diabetes, cervical cancer screening (Pap smear, VIA, HPV DNA), active TB case finding and contact tracing, newborn screening.
4. Tertiary prevention - reducing complications, disability and suffering in people with established disease, through disability limitation and rehabilitation, e.g. physiotherapy after stroke, cardiac rehabilitation, diabetic foot care, palliative care.
(Quaternary prevention - protecting patients from over-medicalisation and unnecessary interventions - is sometimes added.)
Why identify high-risk subgroups: (1) resources are limited, so targeting people at highest risk (e.g. infants for pertussis, migrant workers for malaria, adults with family history for diabetes) gives the greatest benefit for the cost; (2) screening is more efficient - the yield and positive predictive value are higher where prevalence is higher; (3) interventions can be tailored to their specific risks and needs; (4) it reduces health inequities and protects the most vulnerable; (5) in outbreaks, early protection of high-risk groups (vaccination, prophylaxis) reduces severe disease and deaths and slows spread. This high-risk approach should complement the population-wide approach (Rose).', null, '[{"point": "Primordial: prevent emergence of risk factors (policies, healthy environments, e.g. tobacco control law, salt reduction)", "marks": 2}, {"point": "Primary: prevent onset of disease in healthy people - health promotion and specific protection (vaccination, condoms, bed nets, safe water)", "marks": 2}, {"point": "Secondary: early diagnosis and prompt treatment to stop progression (screening - BP, Pap/ VIA, TB case finding)", "marks": 2}, {"point": "Tertiary: reduce disability and complications, rehabilitation (physiotherapy after stroke, diabetic foot care) (quaternary: avoid overmedicalisation)", "marks": 2}, {"point": "High-risk subgroups: target limited resources, greatest benefit/ cost-effectiveness, screening yield, tailored interventions, equity, early outbreak control", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Public Health", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-publichealth2022-case2', 5, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'C2Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C2Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In HIV testing, the ''window period'' is the time between', null, 'During the window period a person is infected (and can transmit HIV) but the test is still negative because antibodies/ antigen are not yet detectable.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2022, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'diagnosis and the first CD4 count', false, 1), ('B', 'starting antiretroviral therapy and viral suppression', false, 2), ('C', 'infection and the onset of AIDS', false, 3), ('D', 'infection and the point when a test can detect it', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is a BEHAVIOURAL risk factor for cardiovascular disease?', null, 'Tobacco use, harmful use of alcohol, unhealthy diet and physical inactivity are behavioural risk factors; the other three are metabolic risk factors.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2022, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Harmful use of alcohol', true, 1), ('B', 'Raised blood cholesterol', false, 2), ('C', 'Raised blood pressure', false, 3), ('D', 'Raised blood glucose', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Reporting of a disease from a limited number of selected health facilities chosen to give early, good-quality data on trends is called', null, 'Sentinel surveillance uses selected reporting sites (e.g. hospitals for influenza-like illness) to obtain high-quality data on trends instead of reports from every facility.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'public-health'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Public Health): BCSE 2022, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'public-health'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Event-based surveillance', false, 1), ('B', 'Sentinel surveillance', true, 2), ('C', 'Syndromic surveillance', false, 3), ('D', 'Passive surveillance', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
commit;
